---
id: onestepproverhostio-93f64468-fault-proof-blob-opening
format: 2
title: Arbitrum-stack chain disputes can be won on a forged blob opening
status: candidate
severity: LOW
justification: A sequencer setting (calldata, not blobs) protects new batches; posted blobs stay disputable until windows close.
category: classical-exposure
pattern: PQ-8
study:
as_of: 2026-12-08
block: 26588000
contract:
  address: "0x93f64468ff52ba8b92ca574284e960ee8e4ecd76"
  name: "OneStepProverHostIo"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x93f64468ff52ba8b92ca574284e960ee8e4ecd76#code
  proxy_of:
  copies: 1
  family:
  upgradeable:
  admin:
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: Have each sequencer post batches as calldata, not blobs, and let disputes over earlier blobs run out their windows before KZG can break.
evidence_level: source
checks:
- id: kzg-call
  source: "0x93f64468ff52ba8b92ca574284e960ee8e4ecd76"
  file: src/osp/OneStepProverHostIo.sol
  line: 199
  has: "(bool success, bytes memory kzgParams) = address(0x0A).staticcall(kzgProof);"
  says: a blob word is accepted once the point-evaluation precompile accepts its KZG proof
  for: [what, evidence-1]
- id: fixed-z
  source: "0x93f64468ff52ba8b92ca574284e960ee8e4ecd76"
  file: src/osp/OneStepProverHostIo.sol
  line: 235
  has: 'require(bytes32(kzgProof[32:64]) == bytes32(z), "KZG_PROOF_WRONG_Z");'
  says: the evaluation point is fixed by the requested offset
  for: [notes]
- id: extracted
  source: "0x93f64468ff52ba8b92ca574284e960ee8e4ecd76"
  file: src/osp/OneStepProverHostIo.sol
  line: 237
  has: "extracted = kzgProof[64:96];"
  says: the value the proof claims at that point becomes the answer
  for: [what, evidence-1]
- id: entry-hostio
  call: "0x922597a6c219d65a3b96e647644a0412056611b3"
  fn: proverHostIo()(address)
  is: "0x93f64468ff52ba8b92ca574284e960ee8e4ecd76"
  says: the one-step-proof entry 0x922597a6 uses this contract as its HostIo prover
  for: [what, evidence-2]
- id: cm-entry
  call: "0x19a6ffc45dde55d93c99114ddc3b277025e5fdf3"
  fn: osp()(address)
  is: "0x922597a6c219d65a3b96e647644a0412056611b3"
  says: the challenge manager 0x19a6ffc4 uses that entry
  for: [evidence-2]
- id: rollup-cm
  call: "0x6fa8b24c85409a4fcb541c9964766862aa007f39"
  fn: challengeManager()(address)
  is: "0x19a6ffc45dde55d93c99114ddc3b277025e5fdf3"
  says: the rollup 0x6fa8b24c uses that challenge manager
  for: [evidence-2]
- id: inbox-rollup
  call: "0xb7d188eb30e7984f93bec34ee8b45a148bd594c6"
  fn: rollup()(address)
  is: "0x6fa8b24c85409a4fcb541c9964766862aa007f39"
  says: the sequencer inbox 0xb7d188eb belongs to that rollup
  for: [evidence-2, evidence-3]
- id: batch
  tx: "0x89c4ad54077834164a850f77dee71564166ed3a8e779747984f20dc23e8afb94"
  to: "0xb7d188eb30e7984f93bec34ee8b45a148bd594c6"
  ok: true
  says: a batch posted to that inbox as calldata, through addSequencerL2BatchFromOrigin
  for: [evidence-3, notes]
- id: inbox-impl
  storage: "0xb7d188eb30e7984f93bec34ee8b45a148bd594c6"
  slot: "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"
  is: "0x0000000000000000000000004642231e4b36e7468efa3754aee8e9fdf9ad86f8"
  says: the inbox runs the implementation at 0x4642231e
  for: [action, justification]
- id: calldata-path
  selector: "0x4642231e4b36e7468efa3754aee8e9fdf9ad86f8"
  fn: addSequencerL2BatchFromOrigin(uint256,bytes,uint256,address,uint256,uint256)
  says: "that implementation takes a batch poster's batch as calldata: blobs can stop with no contract change"
  for: [action, justification]
sources:
- who: "parithosh:01a25a43-beea"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews: []
related: []
---

## What happens

This prover settles single steps of Arbitrum-stack chains' fraud proofs. A 32-byte word of an L1 blob is accepted once the point-evaluation precompile accepts its KZG proof; whoever holds the setup's secret can open a posted commitment to any value, and the dispute follows it.

## Evidence

- Lines 199-237 of the [verified source](https://sourcify.dev/server/repo-ui/1/0x93f64468ff52ba8b92ca574284e960ee8e4ecd76) accept a blob word once precompile 0x0a accepts its KZG proof.
- The [inbox](https://etherscan.io/address/0xb7d188eb30e7984f93bec34ee8b45a148bd594c6) belongs to a rollup whose challenge manager's one-step-proof entry uses this prover.
- The chain [posts batches as calldata](https://etherscan.io/tx/0x89c4ad54077834164a850f77dee71564166ed3a8e779747984f20dc23e8afb94); a blob batch would open this path.

## Reviewer notes

### Mechanism

executeReadPreImage handles an Ethereum versioned-hash preimage (argumentData 2): the KZG proof's first word must equal the leaf's hash, the evaluation point z is derived from the requested offset and checked (line 235), and the value claimed at z (line 237) is written into machine memory once precompile 0x0a accepts the proof (line 199). The leaf comes from the real batch, fixed before the dispute; the setup's secret lets a prover open that commitment at that z to any value. one rollup's inbox reaches it: inbox 0xb7d188eb, rollup 0x6fa8b24c, challenge manager 0x19a6ffc4, entry 0x922597a6. Its chain posts calldata: no blob batch from block 25,000,000.

### Checks

- eth_getCode at block 26,588,000: 15,257 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,588,000: no answer
- Sourcify/Blockscout for 0x93f64468ff52ba8b92ca574284e960ee8e4ecd76: verified, name OneStepProverHostIo
- value at block 26,588,000: 0.00 ETH + 0 priced tokens = $0

- Found from the SequencerInboxes that took a batch from block 24,500,000 (XATU traces), each walked at block 26,588,000 through rollup(), challengeManager(), osp() or oneStepProofEntry(), and proverHostIo().
- Not read: whether each rollup lets anyone dispute, or only whitelisted validators.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26588000.
- 2026-12-09: judgment written for issue #417, as a candidate, LOW (as onestepproverhostio-a07cd154: a sequencer setting).

### Questions

- Which chains these rollups are, and who runs them: the team is not established from verified source.
- Whether each rollup's validators are whitelisted, which decides who could play a forged step.

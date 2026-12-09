---
id: onestepproverhostio-ddad5e59-fault-proof-blob-opening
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
  address: "0xddad5e59d056078a4e67a9d42e21ce8057f22d60"
  name: "OneStepProverHostIo"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xddad5e59d056078a4e67a9d42e21ce8057f22d60#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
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
  source: "0xddad5e59d056078a4e67a9d42e21ce8057f22d60"
  file: src/osp/OneStepProverHostIo.sol
  line: 183
  has: "(bool success, bytes memory kzgParams) = address(0x0A).staticcall(kzgProof);"
  says: a blob word is accepted once the point-evaluation precompile accepts its KZG proof
  for: [what, evidence-1]
- id: fixed-z
  source: "0xddad5e59d056078a4e67a9d42e21ce8057f22d60"
  file: src/osp/OneStepProverHostIo.sol
  line: 219
  has: 'require(bytes32(kzgProof[32:64]) == bytes32(z), "KZG_PROOF_WRONG_Z");'
  says: the evaluation point is fixed by the requested offset
  for: [notes]
- id: extracted
  source: "0xddad5e59d056078a4e67a9d42e21ce8057f22d60"
  file: src/osp/OneStepProverHostIo.sol
  line: 221
  has: "extracted = kzgProof[64:96];"
  says: the value the proof claims at that point becomes the answer
  for: [what, evidence-1]
- id: entry-hostio
  call: "0x91cb57f200bd5f897e41c164425ab4db0991a64f"
  fn: proverHostIo()(address)
  is: "0xddad5e59d056078a4e67a9d42e21ce8057f22d60"
  says: the one-step-proof entry 0x91cb57f2 uses this contract as its HostIo prover
  for: [what, evidence-2]
- id: cm-entry
  call: "0x1791edf1415432195d737d067b2118c3f303d2c3"
  fn: oneStepProofEntry()(address)
  is: "0x91cb57f200bd5f897e41c164425ab4db0991a64f"
  says: the challenge manager 0x1791edf1 uses that entry
  for: [evidence-2]
- id: rollup-cm
  call: "0x0aeae1a2a6f24284aa676b1e93f44adc1a712850"
  fn: challengeManager()(address)
  is: "0x1791edf1415432195d737d067b2118c3f303d2c3"
  says: the rollup 0x0aeae1a2 uses that challenge manager
  for: [evidence-2]
- id: inbox-rollup
  call: "0x93ca3db0df3e78e798004bbe14e1ade222b14dfa"
  fn: rollup()(address)
  is: "0x0aeae1a2a6f24284aa676b1e93f44adc1a712850"
  says: the sequencer inbox 0x93ca3db0 belongs to that rollup
  for: [evidence-2, evidence-3]
- id: batch
  tx: "0x3b3c35778d8061781cd32931290d0b970159b142d7277cfcead8c7eecc032a87"
  to: "0x93ca3db0df3e78e798004bbe14e1ade222b14dfa"
  ok: true
  says: a batch posted to that inbox as blobs
  for: [evidence-3, notes]
- id: inbox-impl
  storage: "0x93ca3db0df3e78e798004bbe14e1ade222b14dfa"
  slot: "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"
  is: "0x0000000000000000000000006f2e7f9b5db5e4e9b5b1181d2eb0e4972500c324"
  says: the inbox runs the implementation at 0x6f2e7f9b
  for: [action, justification]
- id: calldata-path
  selector: "0x6f2e7f9b5db5e4e9b5b1181d2eb0e4972500c324"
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

- Lines 183-221 of the [verified source](https://sourcify.dev/server/repo-ui/1/0xddad5e59d056078a4e67a9d42e21ce8057f22d60) accept a blob word once precompile 0x0a accepts its KZG proof.
- The [inbox](https://etherscan.io/address/0x93ca3db0df3e78e798004bbe14e1ade222b14dfa) belongs to a rollup whose challenge manager's one-step-proof entry uses this prover.
- The chain [posts batches as blobs](https://etherscan.io/tx/0x3b3c35778d8061781cd32931290d0b970159b142d7277cfcead8c7eecc032a87).

## Reviewer notes

### Mechanism

executeReadPreImage handles an Ethereum versioned-hash preimage (argumentData 2): the KZG proof's first word must equal the leaf's hash, the evaluation point z is derived from the requested offset and checked (line 219), and the value claimed at z (line 221) is written into machine memory once precompile 0x0a accepts the proof (line 183). The leaf comes from the real batch, fixed before the dispute; the setup's secret lets a prover open that commitment at that z to any value. 21 rollups' inboxes reach it: inbox 0x93ca3db0, rollup 0x0aeae1a2, challenge manager 0x1791edf1, entry 0x91cb57f2. Other inboxes on it: 0x6ca2a628 (70,624 batches from block 25,000,000), 0x9b26957a, 0xff3e828f, 0x85ec1b91, 0x2fccc2de, 0x661b39a5, 0x325acf46, 0x5fd4f8c1, 0xa80dd081, 0x357b846f, 0x37c6a6d9, 0x8d993726, and 0x903af716, 0x702a2205, 0x4ad144ea, 0xf15c3b45, 0x37deb412, 0xcc9d7150, 0xefe6a392, 0xf9c3ee18, which stopped before block 26,290,000. Its chains post calldata, except the inbox 0x93ca3db0, which also took 10 blob batches from block 25,000,000, the last in block 26,089,069.

### Checks

- eth_getCode at block 26,588,000: 16,960 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,588,000: no answer
- Sourcify/Blockscout for 0xddad5e59d056078a4e67a9d42e21ce8057f22d60: verified, name OneStepProverHostIo
- value at block 26,588,000: 0.00 ETH + 0 priced tokens = $0

- Found from the SequencerInboxes that took a batch from block 24,500,000 (XATU traces), each walked at block 26,588,000 through rollup(), challengeManager(), osp() or oneStepProofEntry(), and proverHostIo().
- Not read: whether each rollup lets anyone dispute, or only whitelisted validators.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26588000.
- 2026-12-09: judgment written for issue #417, as a candidate, LOW (as onestepproverhostio-a07cd154: a sequencer setting).

### Questions

- Which chains these rollups are, and who runs them: the team is not established from verified source.
- Whether each rollup's validators are whitelisted, which decides who could play a forged step.

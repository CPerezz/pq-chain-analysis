---
id: onestepproverhostio-e1aafafb-fault-proof-blob-opening
format: 2
title: Arbitrum-stack chain disputes can be won on a forged blob opening
status: confirmed
severity: LOW
justification: A sequencer setting (calldata, not blobs) protects new batches; posted blobs stay disputable until windows close.
category: classical-exposure
pattern: PQ-8
study:
as_of: 2026-12-08
block: 26588000
contract:
  address: "0xe1aafafbde42f043495b39d1a15a58e91c894fbf"
  name: "OneStepProverHostIo"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xe1aafafbde42f043495b39d1a15a58e91c894fbf#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: Have each sequencer post batches as calldata, not blobs, and let disputes over earlier blobs run out their windows before KZG can break.
evidence_level: source
checks:
- id: kzg-call
  source: "0xe1aafafbde42f043495b39d1a15a58e91c894fbf"
  file: src/osp/OneStepProverHostIo.sol
  line: 196
  has: "(bool success, bytes memory kzgParams) = address(0x0A).staticcall(kzgProof);"
  says: a blob word is accepted once the point-evaluation precompile accepts its KZG proof
  for: [what, evidence-1]
- id: fixed-z
  source: "0xe1aafafbde42f043495b39d1a15a58e91c894fbf"
  file: src/osp/OneStepProverHostIo.sol
  line: 232
  has: 'require(bytes32(kzgProof[32:64]) == bytes32(z), "KZG_PROOF_WRONG_Z");'
  says: the evaluation point is fixed by the requested offset
  for: [notes]
- id: extracted
  source: "0xe1aafafbde42f043495b39d1a15a58e91c894fbf"
  file: src/osp/OneStepProverHostIo.sol
  line: 234
  has: "extracted = kzgProof[64:96];"
  says: the value the proof claims at that point becomes the answer
  for: [what, evidence-1]
- id: entry-hostio
  call: "0x5087a6fd526efd5c6770d94d0c325de0e2a2c44d"
  fn: proverHostIo()(address)
  is: "0xe1aafafbde42f043495b39d1a15a58e91c894fbf"
  says: the one-step-proof entry 0x5087a6fd uses this contract as its HostIo prover
  for: [what, evidence-2]
- id: cm-entry
  call: "0x6f38fc91105fc9a43931dca33450ab3315e3d4fa"
  fn: oneStepProofEntry()(address)
  is: "0x5087a6fd526efd5c6770d94d0c325de0e2a2c44d"
  says: the challenge manager 0x6f38fc91 uses that entry
  for: [evidence-2]
- id: rollup-cm
  call: "0x23a19d23e89166adedbdcb432518ab01e4272d94"
  fn: challengeManager()(address)
  is: "0x6f38fc91105fc9a43931dca33450ab3315e3d4fa"
  says: the rollup 0x23a19d23 uses that challenge manager
  for: [evidence-2]
- id: inbox-rollup
  call: "0xbd0d173eeb87d57a09521c24388a12789f33ba96"
  fn: rollup()(address)
  is: "0x23a19d23e89166adedbdcb432518ab01e4272d94"
  says: the sequencer inbox 0xbd0d173e belongs to that rollup
  for: [evidence-2, evidence-3]
- id: batch
  tx: "0x06a5ed67dab8046272ab65c086ab9988baf2570654d34ea0b6c28eddcbaac505"
  to: "0xbd0d173eeb87d57a09521c24388a12789f33ba96"
  ok: true
  says: a batch posted to that inbox as blobs
  for: [evidence-3, notes]
- id: inbox-impl
  storage: "0xbd0d173eeb87d57a09521c24388a12789f33ba96"
  slot: "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"
  is: "0x000000000000000000000000b015d78fb9b890e96fd3e23819b2c8d9fffa3cc5"
  says: the inbox runs the implementation at 0xb015d78f
  for: [action, justification]
- id: calldata-path
  selector: "0xb015d78fb9b890e96fd3e23819b2c8d9fffa3cc5"
  fn: addSequencerL2BatchFromOrigin(uint256,bytes,uint256,address,uint256,uint256)
  says: "that implementation takes a batch poster's batch as calldata: blobs can stop with no contract change"
  for: [action, justification]
- id: blob-poster
  call: "0xbd0d173eeb87d57a09521c24388a12789f33ba96"
  fn: isBatchPoster(address)(bool)
  args: ["0xdaa526086787d9debe1d7f3ffdb1fe50cf8687f4"]
  is: true
  says: "the sender of the recent blob batch is an authorized batch poster of that inbox"
  for: [evidence-3, notes]
- id: confirm-period
  call: "0x23a19d23e89166adedbdcb432518ab01e4272d94"
  fn: confirmPeriodBlocks()(uint64)
  is: 45818
  says: "an assertion is confirmed after 45,818 blocks: a blob batch posted within that many blocks of the block is still disputable"
  for: [notes]
- id: live
  logs: "0x23a19d23e89166adedbdcb432518ab01e4272d94"
  topic: "0xfc42829b29c259a7370ab56c8f69fce23b5f351a9ce151da453281993ec0090c"
  from: 26586001
  to: 26588000
  min: 1
  says: "the rollup confirmed an assertion in the days before the block: the chain is live"
  for: [notes]
sources:
- who: "parithosh:01a25a43-beea"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews:
- who: "CPerezz:01a25132, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: KZG opening via 0x0A (lines 199,235,237) and the entry/challenge manager/rollup/inbox chain to this prover all re-read ok at block 26588000; blob/calldata posture stated"
  claims: "80e6b0c026d2027146b264f57f074403e6d40838e87569241004096eeb6c246d"
related: []
---

## What happens

This prover settles single steps of Arbitrum-stack chains' fraud proofs. A 32-byte word of an L1 blob is accepted once the point-evaluation precompile accepts its KZG proof; whoever holds the setup's secret can open a posted commitment to any value, and the dispute follows it.

## Evidence

- Lines 196-234 of the [verified source](https://sourcify.dev/server/repo-ui/1/0xe1aafafbde42f043495b39d1a15a58e91c894fbf) accept a blob word once precompile 0x0a accepts its KZG proof.
- The [inbox](https://etherscan.io/address/0xbd0d173eeb87d57a09521c24388a12789f33ba96) belongs to a rollup whose challenge manager's one-step-proof entry uses this prover.
- The chain [posts batches as blobs](https://etherscan.io/tx/0x06a5ed67dab8046272ab65c086ab9988baf2570654d34ea0b6c28eddcbaac505).

## Reviewer notes

### Mechanism

executeReadPreImage handles an Ethereum versioned-hash preimage (argumentData 2): the KZG proof's first word must equal the leaf's hash, the evaluation point z is derived from the requested offset and checked (line 232), and the value claimed at z (line 234) is written into machine memory once precompile 0x0a accepts the proof (line 196). The leaf comes from the real batch, fixed before the dispute; the setup's secret lets a prover open that commitment at that z to any value. Chain 4663 (Nova): inbox 0xbd0d173e, rollup 0x23a19d23, challenge manager 0x6f38fc91, entry 0x5087a6fd; one known batch poster (0xdaa52608), still posting blobs through the block (the inbox took 524,484 blob batches from block 25,000,000, the last at block 26,587,996, 4 blocks before it, within the 45,818-block confirm period: that batch stays disputable). The filer's XATU walk found 20 other inboxes reaching this prover, not re-read here.

### Checks

- eth_getCode at block 26,588,000: 19,592 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,588,000: no answer
- Sourcify/Blockscout for 0xe1aafafbde42f043495b39d1a15a58e91c894fbf: verified, name OneStepProverHostIo
- value at block 26,588,000: 0.00 ETH + 0 priced tokens = $0

- Found from the SequencerInboxes that took a batch from block 24,500,000 (XATU traces), each walked at block 26,588,000 through rollup(), challengeManager(), osp() or oneStepProofEntry(), and proverHostIo().
- Chain 4663's batcher keeps posting type-3 blob batches through the block, the last 4 blocks before it, well inside the 45,818-block confirm period: a dispute over it can still be won on a forged opening today.
- The rollup confirmed an assertion in the 2,000 blocks to the block: the chain is live.
- Rating: step 1, the sequencer is one known, already-identified operator and the SequencerInbox already supports plain calldata with no contract change; step 2/3, a setting fixes new batches, matching the Arbitrum One/Nova and OP Stack cards on this mechanism. LOW, even while a posted blob stays open to a forged opening until its window closes.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26588000.
- 2026-12-09: judgment written for issue #417, as a candidate, LOW (as onestepproverhostio-a07cd154: a sequencer setting).
- 2026-12-09: second reading: re-read the prover chain, chain 4663's batch poster, its still-active blob posting (last block 26,587,996, inside the confirm period) and that the chain is live; project left empty (not on chain); rated LOW at step 1/2, matching the precedent cards.

---
id: contract-0e4e985e-payout-signer-threshold
format: 2
title: Payouts rest on a threshold of stored signer keys
status: confirmed
severity: LOW
justification: Forging the payout signer quorum takes the pool.
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0x0e4e985e7c849ea3551a2e8a34f17e44efeba693"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0xabc7550350c7ae5d3e986063133e8ff8f1d789c8#code
  proxy_of: "0xabc7550350c7ae5d3e986063133e8ff8f1d789c8"
  copies: 1
  family: "0x0b0a2c5c4967c5f01760f95bfa68469824c055a2def4be7f73274092ff7565a2"
  upgradeable: "yes"
  admin:
value:
  usd: 464
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action:
evidence_level: bytecode
checks:
- id: slot
  storage: "0x0e4e985e7c849ea3551a2e8a34f17e44efeba693"
  slot: "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"
  is: "0x000000000000000000000000abc7550350c7ae5d3e986063133e8ff8f1d789c8"
  says: the EIP-1967 implementation slot names 0xabc75503, so the address is an upgradeable proxy
  for: [proxy_of, upgradeable]
- id: count
  call: "0x0e4e985e7c849ea3551a2e8a34f17e44efeba693"
  fn: signerCount()(uint256)
  is: 3
  says: three signers are enrolled at the block
  for: [what, evidence-1]
- id: threshold
  call: "0x0e4e985e7c849ea3551a2e8a34f17e44efeba693"
  fn: threshold()(uint256)
  is: 2
  says: the payout threshold is two of the stored signers
  for: [what, evidence-1, justification]
- id: signer0
  call: "0x0e4e985e7c849ea3551a2e8a34f17e44efeba693"
  fn: signers(uint256)(address)
  args: [0]
  is: "0xade41bbf80acee92f52acdf794252bec2de51bed"
  says: the first stored signer
  for: [what, evidence-1]
- id: signer1
  call: "0x0e4e985e7c849ea3551a2e8a34f17e44efeba693"
  fn: signers(uint256)(address)
  args: [1]
  is: "0x8401811ff8213b96869826372ef33db183284347"
  says: the second stored signer
  for: [what, evidence-1]
- id: signer2
  call: "0x0e4e985e7c849ea3551a2e8a34f17e44efeba693"
  fn: signers(uint256)(address)
  args: [2]
  is: "0x237c7a71499523995906e1f0c51d61cb8eed4985"
  says: the third stored signer
  for: [what, evidence-1]
- id: ecdsa
  bytecode: "0xabc7550350c7ae5d3e986063133e8ff8f1d789c8"
  has: "7fffffffffffffffffffffffffffffff5d576e7357a4501ddfe92f46681b20a0"
  says: the code carries the OZ ECDSA recover routine with the secp256k1 group-order constant, so the recovery is a raw ecrecover precompile call
  for: [what, evidence-2]
- id: vsig
  bytecode: "0xabc7550350c7ae5d3e986063133e8ff8f1d789c8"
  has: "6c626164207369676e61747572656098"
  says: the verification loop extracts v from the packed call and reverts "bad signature" unless v is 27 or 28
  for: [what, evidence-2]
- id: membership
  bytecode: "0xabc7550350c7ae5d3e986063133e8ff8f1d789c8"
  has: "6020019081526020015f20549050805f03"
  says: after the recovery the code reads a mapping keyed by the recovered address and fails it unless the entry is nonzero
  for: [what, evidence-2, justification]
- id: selector
  bytecode: "0xabc7550350c7ae5d3e986063133e8ff8f1d789c8"
  has: "7ca548c6"
  says: the code dispatches its signerCount getter, the payout threshold the signature check reads
  for: [what, evidence-1]
- id: nopaused
  bytecode: "0xabc7550350c7ae5d3e986063133e8ff8f1d789c8"
  has: "5c975abb"
  absent: true
  says: the code dispatches no paused() getter, so the claim path carries no pause guard at the block
  for: [what]
- id: noowner
  bytecode: "0xabc7550350c7ae5d3e986063133e8ff8f1d789c8"
  has: "8da5cb5b"
  absent: true
  says: the code dispatches no owner() getter
  for: [notes]
sources:
- who: "skylenet:T-01a25b90-97ea-7272-b943-a895a55a9cab"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
  pattern: PQ-5
reviews:
- who: "parithosh:01a25b36-9d47, Zhipu (GLM)"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: threshold 2 of 3 stored signers read at the block, raw ecrecover with mapping membership, and no pause or owner getter in the bytecode"
  claims: "df728186a8136111aa22987b3f741aff870361ea54a0767c951afffaeae503ca"
related: []
---

## What happens

This payout vault releases claims on a threshold of stored signer keys; two of three stored secp256k1 keys must recover for a claim to pass. Forging the quorum takes the pool.

## Evidence

- The [proxy](https://etherscan.io/address/0x0e4e985e7c849ea3551a2e8a34f17e44efeba693#code) holds three enrolled signers and a threshold of two at the block (signers, signerCount, threshold).
- The [implementation bytecode](https://etherscan.io/address/0xabc7550350c7ae5d3e986063133e8ff8f1d789c8#code) recovers with the ecrecover precompile and fails any signature whose recovered address has no entry in the signer mapping.

## Reviewer notes

### Mechanism

An EIP-1967 proxy (implementation slot names 0xabc7550350c7ae5d3e986063133e8ff8f1d789c8). The claim entry unpacks v from the packed signature bytes, reverts "bad signature" unless v is 27 or 28, recovers with the ecrecover precompile (the OZ ECDSA routine, group-order constant present), and then reads a mapping keyed by the recovered address: a zero entry fails the signature. The stored signer set is enumerable as signers(0..2) with signerCount 3, and the payout threshold reads as 2, so two of the three stored keys must recover. The setter for the signer storage is not identified in the bytecode read, and the code dispatches no owner getter. Path state at the block: live as far as its read guards go — the signer set is enrolled (3 keys) with a threshold of 2, and the code dispatches no pause getter, so no guard read at the block holds the claim path back.

### Checks

- State read at the block through the proxy: signerCount 3, threshold 2, and the three signer addresses above.
- Bytecode: the OZ ECDSA group-order constant, the v 27/28 checks with the "bad signature" revert, and the recovered-address mapping read whose zero entry fails the signature.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-10: read the signer set, threshold and verification loop at the block; the compare target is the stored signer mapping and the guard is the threshold loop. parithosh:01a25b36-9d47 (Zhipu (GLM)).
- 2026-12-11: confirmed at the stamp; dropped the owner re-key and direct-path wording the checks do not back, and emptied the action. parithosh:01a25b36-9d47 (Zhipu (GLM)).

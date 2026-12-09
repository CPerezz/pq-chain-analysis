---
id: ethcustodian-6bfad42c-near-validator-signatures
format: 2
title: Rainbow bridge custodian pays ETH on NEAR blocks a quantum computer can forge
status: candidate
severity: MEDIUM
justification: Forged admin or NEAR producer keys release its funds; the admin Safe can change the logic.
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-08
block: 26588000
contract:
  address: "0x6bfad42cfc4efc96f529d786d643ff4a8b89fa52"
  name: "EthCustodian"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x6bfad42cfc4efc96f529d786d643ff4a8b89fa52#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0x2468603819bf09ed3fb6f3efeff24b1955f3cde1"
value:
  usd: 78631
  whose: users
  basis: held
activity:
  txs_90d: 180
  last: 2026-11-28
impact: funds-loss
action: Have NEAR blocks checked by a post-quantum proof or signature, and move the admin to post-quantum keys.
evidence_level: source
checks:
- id: admin-logic
  source: "0x6bfad42cfc4efc96f529d786d643ff4a8b89fa52"
  file: AdminControlled.sol
  line: 49
  has: "function adminDelegatecall(address target, bytes memory data) public payable onlyAdmin returns (bytes memory) {"
  says: the admin can run any code in the custodian's context, so its logic can change
  for: [upgradeable, action, justification]
- id: proof
  source: "0x6bfad42cfc4efc96f529d786d643ff4a8b89fa52"
  file: ProofKeeper.sol
  line: 57
  has: "prover_.proveOutcome(proofData,proofBlockHeight),"
  says: a withdrawal needs a NEAR outcome proof the prover accepts
  for: [what, evidence-1]
- id: withdraw-proof
  source: "0x6bfad42cfc4efc96f529d786d643ff4a8b89fa52"
  file: EthCustodian.sol
  line: 114
  has: "ProofDecoder.ExecutionStatus memory status = _parseAndConsumeProof(proofData, proofBlockHeight);"
  says: withdraw runs that proof check
  for: [what, evidence-1]
- id: pays
  source: "0x6bfad42cfc4efc96f529d786d643ff4a8b89fa52"
  file: EthCustodian.sol
  line: 121
  has: "payable(result.recipient).transfer(result.amount);"
  says: withdraw then pays the ETH amount and recipient the proven NEAR burn names
  for: [what, evidence-1]
- id: prover
  call: "0x6bfad42cfc4efc96f529d786d643ff4a8b89fa52"
  fn: prover_()(address)
  is: "0x051ad3f020274910065dcb421629cd2e6e5b46c4"
  says: the custodian's prover is NearProver
  for: [what]
- id: withdraw-open
  call: "0x6bfad42cfc4efc96f529d786d643ff4a8b89fa52"
  fn: paused()(uint256)
  is: 251
  says: the custodian's flags are 251; the withdraw flag (4) is clear, so withdrawals run (deposits are paused)
  for: [what, notes]
- id: prover-root
  source: "0x051ad3f020274910065dcb421629cd2e6e5b46c4"
  file: NearProver.sol
  line: 902
  has: "bytes32 expectedBlockMerkleRoot = bridge.blockMerkleRoots(blockHeight);"
  says: NearProver checks a proof against a NEAR block root that NearBridge stores
  for: [what, evidence-1]
- id: prover-bridge
  call: "0x051ad3f020274910065dcb421629cd2e6e5b46c4"
  fn: bridge()(address)
  is: "0x3fefc5a4b1c02f21cbc8d3613643ba0635b9a873"
  says: the prover reads NearBridge
  for: [what]
- id: ed25519
  source: "0x3fefc5a4b1c02f21cbc8d3613643ba0635b9a873"
  file: NearBridge.sol
  line: 113
  has: "return edwards.check(untrustedEpoch.keys[signatureIndex], signature.r, signature.s, arg1, arg2);"
  says: NearBridge checks NEAR block producers' ed25519 signatures, only when a block is challenged
  for: [what, evidence-2, notes]
- id: add-pausable
  source: "0x3fefc5a4b1c02f21cbc8d3613643ba0635b9a873"
  file: NearBridge.sol
  line: 168
  has: "function addLightClientBlock(bytes memory data) public override pausable(PAUSED_ADD_BLOCK) {"
  says: adding a NEAR block is pausable
  for: [evidence-2, notes]
- id: bridge-paused
  call: "0x3fefc5a4b1c02f21cbc8d3613643ba0635b9a873"
  fn: paused()(uint256)
  is: 13
  says: NearBridge's flags at the block are 13, which pause adding blocks (4) and challenges (8)
  for: [evidence-2, notes]
- id: admin-bypass
  source: "0x3fefc5a4b1c02f21cbc8d3613643ba0635b9a873"
  file: AdminControlled.sol
  line: 19
  has: "require((paused & flag) == 0 || msg.sender == admin);"
  says: the admin passes any pause, so today only the admin adds NEAR blocks, unchallenged
  for: [evidence-2, notes]
- id: bridge-admin
  call: "0x3fefc5a4b1c02f21cbc8d3613643ba0635b9a873"
  fn: admin()(address)
  is: "0x2468603819bf09ed3fb6f3efeff24b1955f3cde1"
  says: NearBridge's admin
  for: [notes]
- id: admin-threshold
  call: "0x2468603819bf09ed3fb6f3efeff24b1955f3cde1"
  fn: getThreshold()(uint256)
  is: 3
  says: the admin is a Safe needing 3 signatures
  for: [notes, evidence-2]
sources:
- who: "parithosh:01a257ba-645f"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews: []
related: []
---

## What happens

This Rainbow bridge custodian holds 47.75 ETH and pays burns proven against NEAR blocks. Those
blocks rest on NEAR producers' ed25519 signatures, and today on the bridge admin, a 3-of-5 Safe, the only one who may
add blocks. Forging either set of keys with a quantum computer empties it.

## Evidence

- In the [verified source](https://etherscan.io/address/0x6bfad42cfc4efc96f529d786d643ff4a8b89fa52#code), withdraw pays after NearProver accepts an outcome proof against NearBridge's block roots.
- [NearBridge](https://etherscan.io/address/0x3fefc5a4b1c02f21cbc8d3613643ba0635b9a873#code) checks producers' ed25519 signatures only on challenge; adding blocks and challenges are paused, and only its admin, a 3-of-5 Safe, passes the pause.

## Reviewer notes

### Mechanism

withdraw (EthCustodian.sol 107-123) runs _parseAndConsumeProof (114; ProofKeeper.sol 57): NearProver.proveOutcome
checks the outcome against bridge.blockMerkleRoots (NearProver.sol 902), then the custodian pays the burn's ETH (121). NearBridge is optimistic: addLightClientBlock (168) sums the stake of present approvals without checking them;
challenge recovers one with ed25519 (113) and slashes a bad submitter. At the block, flags 13 pause adding (4) and
challenges (8); pausable lets the admin through (AdminControlled.sol 19). So blocks come only from the admin, Safe
0x2468...cde1 (3 of 5 ECDSA owners), unchallenged. A quantum computer forging 3 owners adds a false block, or uses
adminSendEth and adminDelegatecall directly. If adding reopens, forging over two thirds of producers' ed25519 keys
passes even a challenge. The admin can replace the logic (adminDelegatecall): MEDIUM.

### Checks

- Block 26,588,000: flags of custodian (251) and bridge (13), prover wiring, admin and threshold.
- XATU: 180 transactions in the 90 days to the block, 48 of them withdraw.

### Questions

- With block submission paused, is this PQ-5 (ed25519 producers) or the admin Safe's keys (PQ-12)? Both reach the funds.

### History

- 2026-12-09: filed from issue #324 (foreign validator signatures) by parithosh:01a257ba-645f.

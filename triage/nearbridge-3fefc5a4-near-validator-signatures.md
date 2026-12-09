---
id: nearbridge-3fefc5a4-near-validator-signatures
format: 2
title: NEAR light client accepts blocks a quantum computer could forge
status: candidate
severity: MEDIUM
justification: Forged admin or NEAR producer keys pass a false block that the bridge pays against; the admin can change the logic.
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-08
block: 26588000
contract:
  address: "0x3fefc5a4b1c02f21cbc8d3613643ba0635b9a873"
  name: "NearBridge"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x3fefc5a4b1c02f21cbc8d3613643ba0635b9a873#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0x2468603819bf09ed3fb6f3efeff24b1955f3cde1"
value:
  usd: 10771
  whose: users
  basis: held
activity:
  txs_90d: 355
  last: 2026-12-04
impact: funds-loss
action: Check NEAR blocks with a post-quantum proof or signature, and move the admin to post-quantum keys.
evidence_level: source
checks:
- id: admin-logic
  source: "0x3fefc5a4b1c02f21cbc8d3613643ba0635b9a873"
  file: AdminControlled.sol
  line: 50
  has: "function adminDelegatecall(address target, bytes memory data) public payable onlyAdmin returns (bytes memory) {"
  says: the admin can run any code in NearBridge's context, so its logic can change
  for: [upgradeable, action, justification]
- id: locker-prover
  call: "0x23ddd3e3692d1861ed57ede224608875809e127f"
  fn: prover_()(address)
  is: "0x051ad3f020274910065dcb421629cd2e6e5b46c4"
  says: the Rainbow ERC-20 locker proves burns through NearProver
  for: [what, evidence-1]
- id: custodian-prover
  call: "0x6bfad42cfc4efc96f529d786d643ff4a8b89fa52"
  fn: prover_()(address)
  is: "0x051ad3f020274910065dcb421629cd2e6e5b46c4"
  says: so does the ETH custodian
  for: [what, evidence-1]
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

NearBridge stores the NEAR block roots the Rainbow locker and ETH custodian pay against. It checks NEAR
producers' ed25519 signatures only when a block is challenged, and today only its admin, a 3-of-5 Safe, adds blocks.
Forging either set of keys with a quantum computer passes a false block.

## Evidence

- NearProver checks proofs against this contract's block roots, and both the [locker](https://etherscan.io/address/0x23ddd3e3692d1861ed57ede224608875809e127f#code) and the custodian prove burns through it.
- The [verified source](https://etherscan.io/address/0x3fefc5a4b1c02f21cbc8d3613643ba0635b9a873#code) checks ed25519 only on challenge; adding blocks and challenges are paused, and only the admin passes the pause.

## Reviewer notes

### Mechanism

addLightClientBlock (NearBridge.sol 168-260) sums the stake of present approvals without checking them and opens a
challenge window; challenge (91-98) recovers one approval with ed25519 (113) and slashes the submitter's bond. Flags 13
pause adding (4) and challenges (8); pausable lets the admin through (AdminControlled.sol 19), so blocks come only
from Safe 0x2468...cde1 (3 of 5 ECDSA owners), unchallenged. NearProver (902) reads blockMerkleRoots for the locker
(about $55,000) and the custodian (47.75 ETH), each filed on its own. The 7.5 ETH held here are relayers' bonds. The
admin can change the logic (adminDelegatecall): MEDIUM.

### Checks

- Block 26,588,000: flags 13, admin and threshold, the prover wiring of locker and custodian.
- XATU: 355 calls in the 90 days to the block, all blockMerkleRoots reads from NearProver.

### Questions

- With block submission paused, is this PQ-5 (ed25519 producers) or the admin Safe's keys (PQ-12)?

### History

- 2026-12-09: filed from issue #324 (foreign validator signatures) by parithosh:01a257ba-645f.

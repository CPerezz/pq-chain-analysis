---
id: nearbridge-3fefc5a4-near-validator-signatures
format: 2
title: NEAR light client accepts blocks a quantum computer could forge
status: confirmed
severity: MEDIUM
justification: Forged producer and admin keys admit false blocks; the admin can change the verification logic.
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
- id: locker-proof
  source: "0x23ddd3e3692d1861ed57ede224608875809e127f"
  file: ERC20Locker.sol
  line: 1194
  has: 'require(prover_.proveOutcome(proofData, proofBlockHeight), "Proof should be valid");'
  says: the locker requires its prover to accept the burn proof
  for: [what, evidence-1, notes]
- id: locker-release
  source: "0x23ddd3e3692d1861ed57ede224608875809e127f"
  file: ERC20Locker.sol
  lines: [1279, 1281]
  has: 'IERC20(result.token).safeTransfer(result.recipient, result.amount);'
  says: the accepted burn proof determines the token, recipient and amount released
  for: [what, evidence-1, justification, notes]
- id: custodian-proof
  source: "0x6bfad42cfc4efc96f529d786d643ff4a8b89fa52"
  file: ProofKeeper.sol
  line: 57
  has: 'prover_.proveOutcome(proofData,proofBlockHeight),'
  says: the custodian requires its prover to accept the burn proof
  for: [what, evidence-1, notes]
- id: custodian-release
  source: "0x6bfad42cfc4efc96f529d786d643ff4a8b89fa52"
  file: EthCustodian.sol
  lines: [114, 121]
  has: 'payable(result.recipient).transfer(result.amount);'
  says: withdraw parses the accepted proof and pays its recipient the proven ETH amount
  for: [what, evidence-1, justification, notes]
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
- id: admin-owners
  call: "0x2468603819bf09ed3fb6f3efeff24b1955f3cde1"
  fn: getOwners()(address[])
  is: ["0xed9cb50304991951cbee747900484e9a041da464", "0xf58096a602c960c841bd83a29de21c808a9c1ac9", "0xcfb9c137e21e199757ae3ce705b199cb26a3b91d", "0x1180c536465413ee05b206b3a99d4c6a9934d2b7", "0x8f3a347eb3eb62fea4975d293e052cd96abd36c6"]
  says: the admin Safe has these five owners
  for: [what, evidence-2, justification, notes]
- id: owner-one-exposed
  nonce: "0xed9cb50304991951cbee747900484e9a041da464"
  is: 7
  says: the first owner's transactions expose its public key
  for: [what, justification, notes]
- id: owner-two-exposed
  nonce: "0xf58096a602c960c841bd83a29de21c808a9c1ac9"
  is: 4
  says: the second owner's transactions expose its public key
  for: [what, justification, notes]
- id: owner-three-exposed
  nonce: "0xcfb9c137e21e199757ae3ce705b199cb26a3b91d"
  is: 4
  says: the third owner's transactions expose its public key, reaching the threshold
  for: [what, justification, notes]
sources:
- who: "parithosh:01a257ba-645f"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a25ad7-b947-72e8-b301-3725f781c131, OpenAI GPT"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Pinned pause/admin/owner reads and the source establish the quantum-compromisable submission gate, challenge-only Ed25519 enforcement, and roots consumed by both withdrawal paths."
  claims: "65403e5ecb32438d8260fe05e92b66e8d8a3b00ddabb279880d30a3295c71158"
related: []
---

## What happens

NearBridge stores roots the Rainbow bridge pays against. Producer signatures are checked on challenge. Submission is paused: a quantum forger of producer keys also needs three admin Safe owners' keys to submit false blocks. Those owners have exposed public keys.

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
- The Safe has five owners and a threshold of three. Three owners have nonzero nonces (7, 4, 4), establishing sufficient exposed keys for the paused submission path.

### History

- 2026-12-09: filed from issue #324 (foreign validator signatures) by parithosh:01a257ba-645f.
- 2026-12-09: #453's lead retains PQ-5 and requires both producer and admin-key exposure while submission is paused; added owner and nonce checks. MEDIUM follows the admin's logic-change path.

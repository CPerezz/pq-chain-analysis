---
id: erc20locker-23ddd3e3-near-validator-signatures
format: 2
title: Rainbow bridge locker pays out on NEAR blocks a quantum computer can forge
status: confirmed
severity: MEDIUM
justification: Forged producer and admin keys admit false withdrawals; the admin Safe can change the verification logic.
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-08
block: 26588000
contract:
  address: "0x23ddd3e3692d1861ed57ede224608875809e127f"
  name: "ERC20Locker"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x23ddd3e3692d1861ed57ede224608875809e127f#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0x2468603819bf09ed3fb6f3efeff24b1955f3cde1"
value:
  usd: 52397
  whose: users
  basis: held
activity:
  txs_90d: 170
  last: 2026-11-09
impact: funds-loss
action: Have NEAR blocks checked by a post-quantum proof or signature, and move the admin to post-quantum keys.
evidence_level: source
checks:
- id: admin-logic
  source: "0x23ddd3e3692d1861ed57ede224608875809e127f"
  file: ERC20Locker.sol
  line: 604
  has: "function adminDelegatecall(address target, bytes memory data) public payable onlyAdmin returns (bytes memory) {"
  says: the admin can run any code in the locker's context, so its logic can change
  for: [upgradeable, action, justification]
- id: proof
  source: "0x23ddd3e3692d1861ed57ede224608875809e127f"
  file: ERC20Locker.sol
  line: 1194
  has: "require(prover_.proveOutcome(proofData, proofBlockHeight), \"Proof should be valid\");"
  says: an unlock needs a NEAR outcome proof the prover accepts
  for: [what, evidence-1]
- id: pays
  source: "0x23ddd3e3692d1861ed57ede224608875809e127f"
  file: ERC20Locker.sol
  line: 1281
  has: "IERC20(result.token).safeTransfer(result.recipient, result.amount);"
  says: unlockToken then pays the token, amount and recipient the proven NEAR burn names
  for: [what, evidence-1]
- id: prover
  call: "0x23ddd3e3692d1861ed57ede224608875809e127f"
  fn: prover_()(address)
  is: "0x051ad3f020274910065dcb421629cd2e6e5b46c4"
  says: the locker's prover is NearProver
  for: [what]
- id: unlock-open
  call: "0x23ddd3e3692d1861ed57ede224608875809e127f"
  fn: paused()(uint256)
  is: 253
  says: the locker's flags are 253; the unlock flag (2) is clear, so unlocks run (locking is paused)
  for: [what, notes]
- id: unlock-tx
  tx: "0x5acafb2090d55e9f97204ed101b95c2caa8149f1e5fbe5ff3a01ab35f81db002"
  to: "0x23ddd3e3692d1861ed57ede224608875809e127f"
  ok: true
  says: an unlock succeeded in the window
  for: [evidence-1]
- id: usdt
  call: "0xdac17f958d2ee523a2206206994597c13d831ec7"
  fn: balanceOf(address)(uint256)
  args: ["0x23ddd3e3692d1861ed57ede224608875809e127f"]
  is: 31572913645
  says: it holds 31,572.91 USDT
  for: [whose, what]
- id: usdc
  call: "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
  fn: balanceOf(address)(uint256)
  args: ["0x23ddd3e3692d1861ed57ede224608875809e127f"]
  is: 15475693036
  says: it holds 15,475.69 USDC
  for: [whose, what]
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
  note: "tools/verify_card.py, another model, from --prepare: Verified payout/root linkage, admin pause bypass, and pinned 3-of-5 Safe ownership with three exposed keys establish the stated quantum-forgery path; no duplicate is listed."
  claims: "34ec65ab800df93014ff2a41100d24a38e8431ec502f90c1aed263db5d41d19c"
related: []
---

## What happens

The Rainbow locker pays tokens against NEAR block proofs. Submission is paused: a quantum forger of NEAR producer keys also needs three admin Safe owners' keys to submit false blocks and release the tokens. Those owners have exposed public keys.

## Evidence

- In the [verified source](https://etherscan.io/address/0x23ddd3e3692d1861ed57ede224608875809e127f#code), unlockToken pays after NearProver accepts an outcome proof against NearBridge's block roots.
- [NearBridge](https://etherscan.io/address/0x3fefc5a4b1c02f21cbc8d3613643ba0635b9a873#code) checks producers' ed25519 signatures only on challenge; adding blocks and challenges are paused, and only its admin, a 3-of-5 Safe, passes the pause.

## Reviewer notes

### Mechanism

unlockToken (ERC20Locker.sol 1275-1283) runs _parseAndConsumeProof (1189-1213): NearProver.proveOutcome checks the
outcome against bridge.blockMerkleRoots (NearProver.sol 902), then the locker pays the burn's token and recipient
(1281). NearBridge is optimistic: addLightClientBlock (168) sums the stake of present approvals without checking them;
challenge recovers one with ed25519 (113) and slashes a bad submitter. At the block, flags 13 pause adding (4) and
challenges (8); pausable lets the admin through (AdminControlled.sol 19). So blocks come only from the admin, Safe
0x2468...cde1 (3 of 5 ECDSA owners), unchallenged. A quantum computer forging 3 owners adds a false block, or uses
adminSendEth and adminDelegatecall directly. If adding reopens, forging over two thirds of producers' ed25519 keys
passes even a challenge. The admin can replace the logic (adminDelegatecall): MEDIUM.

### Checks

- Block 26,588,000: flags of locker (253) and bridge (13), prover wiring, admin and threshold, USDT and USDC
  balances; the scaffold's value counts all priced tokens.
- The Safe has five owners and a threshold of three. Three owners have nonzero nonces (7, 4, 4), establishing sufficient exposed keys for the paused submission path.

### History

- 2026-12-09: filed from issue #324 (foreign validator signatures) by parithosh:01a257ba-645f.
- 2026-12-09: #453's lead retains PQ-5 and requires both producer and admin-key exposure while submission is paused; added owner and nonce checks. MEDIUM follows the admin's logic-change path.

---
id: wgcredemptiongateway-62ed1b6c-redemption-signer
format: 2
title: WGC redemption gateway lets one ECDSA key approve who may redeem
status: confirmed
severity: LOW
justification: A forged signer key only lets someone lock their own WGC for redemption; payout needs the executor. LOW.
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0x62ed1b6c46b8cb781d8d1a1151c16a4ac6ed96d0"
  name: "WGCRedemptionGateway"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x62ed1b6c46b8cb781d8d1a1151c16a4ac6ed96d0#code
  proxy_of: "0x9f6e3cb4bacb3ddc5a94ed34759df36061a2b25d"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0xd4451403996b6348bbfd22db5a79446d6d5e2b79"
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: Upgrade the signer check so a post-quantum contract signer can approve requests through ERC-1271.
evidence_level: source
checks:
- id: recover
  source: '0x9f6e3cb4bacb3ddc5a94ed34759df36061a2b25d'
  file: v3/WGCRedemptionGateway.sol
  lines:
  - 576
  - 577
  has: address signer = ECDSA.recover(digest, signature); if (!hasRole(REDEMPTION_SIGNER_ROLE, signer)) revert InvalidRedemptionSignature();
  says: a redemption request needs an ECDSA signature from a redemption signer
  for:
  - what
  - evidence-1
  - justification
  - action
- id: request
  source: '0x9f6e3cb4bacb3ddc5a94ed34759df36061a2b25d'
  file: v3/WGCRedemptionGateway.sol
  line: 359
  has: _verifyRedemptionAuth(orderId, stablecoin, wgcAmount, userGoldPrice, slippageBps, expiresAt, signature);
  says: requestRedemption checks that signature
  for:
  - what
- id: own-wgc
  source: '0x9f6e3cb4bacb3ddc5a94ed34759df36061a2b25d'
  file: v3/WGCRedemptionGateway.sol
  line: 595
  has: wgc.safeTransferFrom(msg.sender, address(this), pullAmount);
  says: the request locks the caller's own WGC
  for:
  - what
  - justification
- id: executor
  source: '0x9f6e3cb4bacb3ddc5a94ed34759df36061a2b25d'
  file: v3/WGCRedemptionGateway.sol
  line: 385
  has: function executeRedemption(bytes32 orderId) external whenNotPaused nonReentrant onlyRole(REDEMPTION_EXECUTOR_ROLE)
    {
  says: only the executor role settles a request
  for:
  - evidence-2
  - justification
- id: locked-price
  source: '0x9f6e3cb4bacb3ddc5a94ed34759df36061a2b25d'
  file: v3/WGCRedemptionGateway.sol
  line: 392
  has: _settleRedemption(orderId, req, req.lockedGoldPrice, req.lockedGoldUpdatedAt);
  says: settlement uses the oracle price locked at request time
  for:
  - evidence-2
  - what
- id: signer1
  call: '0x62ed1b6c46b8cb781d8d1a1151c16a4ac6ed96d0'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x315a3cee4cbbdd5d9ffd132f1ea7316823441f22f745758f664479ea20eaf740'
  - '0x55b5866a18f012f3144198fd743e14cbafb9db94'
  is: true
  says: first redemption signer
  for:
  - evidence-3
- id: signer2
  call: '0x62ed1b6c46b8cb781d8d1a1151c16a4ac6ed96d0'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x315a3cee4cbbdd5d9ffd132f1ea7316823441f22f745758f664479ea20eaf740'
  - '0x354b2b4596e67371bc3dfd49f143f0e874e2a38a'
  is: true
  says: second redemption signer
  for:
  - evidence-3
- id: signer1-code
  code: '0x55b5866a18f012f3144198fd743e14cbafb9db94'
  is: empty
  says: the first signer has no code
  for:
  - evidence-3
- id: signer2-code
  code: '0x354b2b4596e67371bc3dfd49f143f0e874e2a38a'
  is: empty
  says: the second signer has no code
  for:
  - evidence-3
- id: grants
  logs: '0x62ed1b6c46b8cb781d8d1a1151c16a4ac6ed96d0'
  topic: '0x2f8788117e7eff1d82e926ec794901d17c78024a50270940304540a733656f0d'
  topics:
  - '0x315a3cee4cbbdd5d9ffd132f1ea7316823441f22f745758f664479ea20eaf740'
  from: 26576403
  count: 2
  says: the redemption signer role was granted twice
  for:
  - evidence-3
  - notes
- id: no-revoke
  logs: '0x62ed1b6c46b8cb781d8d1a1151c16a4ac6ed96d0'
  topic: '0xf6391f5c32d9c69d2a47ea670b442974b53935d1edc7fd64eb21e047a839171b'
  topics:
  - '0x315a3cee4cbbdd5d9ffd132f1ea7316823441f22f745758f664479ea20eaf740'
  from: 26576403
  count: 0
  says: the redemption signer role was never revoked
  for:
  - evidence-3
  - notes
sources:
- who: "parithosh:01a25a43-beea"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews:
- who: "qu0b:coord-20261209, DeepSeek"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: WGCRedemptionGateway.sol:576-577 recover the signer and require the role, and the request locks the caller's own WGC for the executor to settle."
  claims: "1264e7f5892986e68ce16a00390a2b4c069fd43140fa71787575d046096e6768"
related: []
---

## What happens

This gateway lets a holder lock WGC for redemption into a stablecoin only with an ECDSA signature from a redemption signer key. A quantum attacker who recovers such a key can approve any request, but a request pays nothing until an executor settles it, at the oracle price locked when it was made.

## Evidence

- [_verifyRedemptionAuth](https://etherscan.io/address/0x9f6e3cb4bacb3ddc5a94ed34759df36061a2b25d#code) recovers the signer with ECDSA and requires the redemption signer role.
- [executeRedemption](https://etherscan.io/address/0x9f6e3cb4bacb3ddc5a94ed34759df36061a2b25d#code) settles a request only for the executor role, at the gold price locked at request time.
- [RoleGranted](https://etherscan.io/address/0x62ed1b6c46b8cb781d8d1a1151c16a4ac6ed96d0#events) gives the redemption signer role to two addresses without code.

## Reviewer notes

### Mechanism

requestRedemption and requestRedemptionWithPermit (lines 350 and 363) call _verifyRedemptionAuth (lines 551 to 578), which hashes the order, the caller, the stablecoin, the amount, the user's gold price, the slippage and an expiry, recovers with ECDSA.recover and requires REDEMPTION_SIGNER_ROLE. _lockRedemption then pulls the caller's own WGC (line 595) and records the oracle price. Only REDEMPTION_EXECUTOR_ROLE settles (line 385), paying the stablecoin from the treasury at the locked price; the user can cancel an expired request. A forged approval therefore lets an unapproved holder queue a redemption of its own WGC, which the executor can still decline. The default admin can grant the role to other keys, and the proxy admin can upgrade the logic.

### Checks

- eth_getCode at block 26,590,000: 1,051 bytes
- EIP-1967 implementation slot at block 26,590,000: 0x9f6e3cb4bacb3ddc5a94ed34759df36061a2b25d
- EIP-1967 admin slot at block 26,590,000: 0xd4451403996b6348bbfd22db5a79446d6d5e2b79
- Sourcify/Blockscout for 0x62ed1b6c46b8cb781d8d1a1151c16a4ac6ed96d0: verified, name TransparentUpgradeableProxy
- Sourcify/Blockscout for 0x9f6e3cb4bacb3ddc5a94ed34759df36061a2b25d: verified, name WGCRedemptionGateway
- value at block 26,590,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out under EIP-8151: a signer whose account takes code stops approving until the admin grants the role to another key; a migration notice at most.
- Ruled out: a role revocation; no RoleRevoked event was seen.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-09: judgment filled from verified source and the contract's event history.
- 2026-12-10: checked again and confirmed for issue #961, every check re-run at block 26,590,000.

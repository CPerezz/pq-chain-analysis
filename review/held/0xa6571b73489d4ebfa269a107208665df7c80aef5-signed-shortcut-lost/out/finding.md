---
id: bridgecontroller-a6571b73-rotate-signer-before-migrating
format: 2
title: Pearl bridge attesters must be replaced before moving to real code
status: confirmed
severity: INFORMATIONAL
justification: Works until two attesters move to real code; the admin can grant the role to new keys first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa6571b73489d4ebfa269a107208665df7c80aef5'
  name: BridgeController
  label: 'deployed by PearlBridge Bridged WPRL (Ethereum): Deployer'
  code: verified
  code_url: https://etherscan.io/address/0xf73ed14e53c834ad06353b44be3dbcac74d96620#code
  proxy_of: '0xf73ed14e53c834ad06353b44be3dbcac74d96620'
  copies: 3
  family: 87ffbc11da5a708dab38516eb7a86356
  upgradeable: 'yes'
  admin: '0xc07c5b10fa35c0db94ab47484b9f667b7b649762'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 4264
impact: liveness
action: Grant the attester role to a new key and revoke the old one before an attester moves its account to real
  code.
evidence_level: executed
checks:
- id: mint
  source: '0xf73ed14e53c834ad06353b44be3dbcac74d96620'
  file: contracts/BridgeController.sol
  line: 838
  has: _verifyMintSignatures(pearlTxId, recipient, grossAmount, deadline, signatures);
  says: executeMint verifies the attester signatures before minting
  for:
  - evidence-1
  - what
  - whose
- id: recover
  source: '0xf73ed14e53c834ad06353b44be3dbcac74d96620'
  file: contracts/BridgeController.sol
  line: 1492
  has: address signer = ECDSA.recover(digest, signatures[i]);
  says: each signature is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: role
  source: '0xf73ed14e53c834ad06353b44be3dbcac74d96620'
  file: contracts/BridgeController.sol
  line: 1493
  has: if (!hasRole(RELAYER_ROLE, signer)) revert BC_NotAttester();
  says: the recovered address must hold the attester role
  for:
  - evidence-1
  - justification
  - what
- id: count
  source: '0xf73ed14e53c834ad06353b44be3dbcac74d96620'
  file: contracts/BridgeController.sol
  line: 1482
  has: if (signatures.length < threshold) revert BC_BelowThreshold();
  says: at least threshold signatures are required
  for:
  - evidence-1
  - what
- id: floor
  source: '0xf73ed14e53c834ad06353b44be3dbcac74d96620'
  file: contracts/BridgeController.sol
  line: 1090
  has: if (newThreshold < MIN_THRESHOLD) revert BC_ThresholdTooLow();
  says: the threshold cannot be set below the minimum of 2
  for:
  - what
- id: mintto
  source: '0xf73ed14e53c834ad06353b44be3dbcac74d96620'
  file: contracts/BridgeController.sol
  line: 1029
  has: wpearl.mint(recipient, netAmount);
  says: the minted WPRL goes to the recipient named in the signed mint
  for:
  - whose
- id: grant
  source: '0xf73ed14e53c834ad06353b44be3dbcac74d96620'
  file: contracts/BridgeController.sol
  lines:
  - 1587
  - 1593
  has: AccessControlDefaultAdminRulesUpgradeable.grantRole(role, account);
  says: grantRole is public and delegates to OpenZeppelin's role-admin-gated grantRole
  for:
  - action
  - evidence-2
  - justification
  - what
- id: grantoz
  source: '0xf73ed14e53c834ad06353b44be3dbcac74d96620'
  file: '@openzeppelin/contracts-upgradeable/access/AccessControlUpgradeable.sol'
  line: 141
  has: function grantRole(bytes32 role, address account) public virtual onlyRole(getRoleAdmin(role)) {
  says: the role's admin role may grant it
  for:
  - action
  - evidence-2
  - justification
  - what
- id: revoke
  source: '0xf73ed14e53c834ad06353b44be3dbcac74d96620'
  file: contracts/BridgeController.sol
  lines:
  - 1595
  - 1601
  has: AccessControlDefaultAdminRulesUpgradeable.revokeRole(role, account);
  says: revokeRole is public and delegates to OpenZeppelin's role-admin-gated revokeRole
  for:
  - action
  - evidence-2
- id: revokeoz
  source: '0xf73ed14e53c834ad06353b44be3dbcac74d96620'
  file: '@openzeppelin/contracts-upgradeable/access/AccessControlUpgradeable.sol'
  line: 156
  has: function revokeRole(bytes32 role, address account) public virtual onlyRole(getRoleAdmin(role)) {
  says: the role's admin role may revoke it
  for:
  - action
  - evidence-2
- id: roleadmin
  call: '0xa6571b73489d4ebfa269a107208665df7c80aef5'
  fn: getRoleAdmin(bytes32)(bytes32)
  args:
  - '0xe2b7fb3b832174769106daebcfd6d1970523240dda11281102db9363b83b0dc4'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the attester role (RELAYER_ROLE) is administered by the default admin role
  for:
  - action
  - evidence-2
  - justification
  - what
- id: admin
  call: '0xa6571b73489d4ebfa269a107208665df7c80aef5'
  fn: defaultAdmin()(address)
  is: '0xc07c5b10fa35c0db94ab47484b9f667b7b649762'
  says: the default admin at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: admincode
  code: '0xc07c5b10fa35c0db94ab47484b9f667b7b649762'
  is: contract
  says: the admin is a contract
  for:
  - evidence-2
- id: mindelay
  call: '0xc07c5b10fa35c0db94ab47484b9f667b7b649762'
  fn: getMinDelay()(uint256)
  is: 86400
  says: the admin contract's minimum delay is one day
  for:
  - evidence-2
- id: threshold
  call: '0xa6571b73489d4ebfa269a107208665df7c80aef5'
  fn: threshold()(uint256)
  is: 2
  says: two attester signatures are needed at the block
  for:
  - evidence-1
  - justification
  - what
- id: members
  call: '0xa6571b73489d4ebfa269a107208665df7c80aef5'
  fn: getRoleMemberCount(bytes32)(uint256)
  args:
  - '0xe2b7fb3b832174769106daebcfd6d1970523240dda11281102db9363b83b0dc4'
  is: 3
  says: three addresses hold the attester role
  for:
  - justification
  - what
- id: tx
  tx: '0x88e523dc1ebcd19235da058ef694a34f92e4ea697c68920fb63ab1023b9b6663'
  to: '0xa6571b73489d4ebfa269a107208665df7c80aef5'
  ok: true
  says: a real executeMint sent straight to this bridge succeeded
  for:
  - evidence-3
- id: rplain
  replay: '0x88e523dc1ebcd19235da058ef694a34f92e4ea697c68920fb63ab1023b9b6663'
  run: eip8151
  ok: true
  says: under EIP-8151 alone the mint still succeeds
  for:
  - evidence-3
- id: rcode
  replay: '0x88e523dc1ebcd19235da058ef694a34f92e4ea697c68920fb63ab1023b9b6663'
  run: eip8151_signer_code
  ok: false
  says: with real code at a signing attester the mint reverts
  for:
  - evidence-3
  - what
- id: rdeleg
  replay: '0x88e523dc1ebcd19235da058ef694a34f92e4ea697c68920fb63ab1023b9b6663'
  run: eip8151_signer_delegated
  ok: true
  says: with an EIP-7702 delegation at the attester the mint succeeds
  for:
  - evidence-3
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews: []
related: []
---

## What happens

This bridge mints wrapped Pearl when at least two of its three attesters sign the mint with ECDSA. An attester whose account takes real code stops counting, while an EIP-7702 delegation keeps working; if two attesters move, mints stop until the admin grants the role to new keys.

## Evidence

- [executeMint](https://etherscan.io/address/0xf73ed14e53c834ad06353b44be3dbcac74d96620#code) recovers each signature with ECDSA, requires the attester role, and needs at least the threshold, 2.
- The [admin](https://etherscan.io/address/0xc07c5b10fa35c0db94ab47484b9f667b7b649762), a contract with a one-day minimum delay, can grant and revoke the attester role.
- A [real mint](https://etherscan.io/tx/0x88e523dc1ebcd19235da058ef694a34f92e4ea697c68920fb63ab1023b9b6663) still succeeds under the change, and reverts once one of its signing attesters has real code.

## Reviewer notes

### Mechanism

executeMint (BridgeController.sol line 820, signature check at line 838) builds the EIP-712 Mint digest and calls _verifyAttesterQuorum (lines 1478-1497): it needs at least `threshold` signatures (line 1482), recovers each with OpenZeppelin ECDSA.recover (line 1492) and requires the recovered address to hold RELAYER_ROLE (line 1493), in ascending order. The same quorum gates cancelPendingMint for non-admins and adminRefund. At block 26,438,999 the threshold is 2 and RELAYER_ROLE has three members. setThreshold cannot go below MIN_THRESHOLD = 2 (line 1090), so with two of three attesters on real code no quorum can form. RELAYER_ROLE's admin role is DEFAULT_ADMIN_ROLE; grantRole and revokeRole (lines 1587-1601, delegating to OpenZeppelin's onlyRole(getRoleAdmin(role)) versions) let the default admin, 0xc07c…9762, add new attester keys and remove old ones. That admin is a contract whose getMinDelay is 86,400 seconds. Minted WPRL goes to the depositor named in the signed message (line 1029).

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: an ERC-1271 or code-size path for attesters with code: _verifyAttesterQuorum calls only ECDSA.recover and hasRole (lines 1491-1496).
- Ruled out: a direct mint by an attester without signatures: executeMint always verifies the quorum (line 838); finalizeMint only releases mints already queued by a signed executeMint.
- Ruled out: a break with nobody migrating: the replay of the real mint succeeds under EIP-8151 alone, and the recovery is not given a fixed gas amount (OpenZeppelin ECDSA uses a plain ecrecover).
- Ruled out: a signature another party already relies on (PQ-15): the attesters' signatures are checked in the same call that mints, within a 24-hour deadline; the depositor acts on the Pearl side before anyone signs.
- Ruled out: unused implementation: this address is the proxy in use, with 4,264 transactions in the 90 days to the block; the same code runs at 2 other addresses, judged in their own rows.
- Ruled out: the row's old root issue (a signed shortcut beside a direct call): no direct-call alternative to the attester quorum exists, so the stored signer set decides the pattern.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.

---
id: contract-b645f432-rotate-signer-before-migrating
format: 2
title: Token mint signer must rotate its key before its account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Signed mints stop once the one minter's account takes real code; an admin can grant the role to another
  key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb645f43266969ff209dd2962fbcb0ad9f54109fe'
  code: bytecode
  code_url: https://etherscan.io/address/0xb645f43266969ff209dd2962fbcb0ad9f54109fe#code
  copies: 450
  family: 983471807104f545e2deed96eb3a24b9
value:
  usd: 0
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Grant MINTER_ROLE to a new key before moving the minter account to real code, then revoke the old one.
evidence_level: source
checks:
- id: verify
  source: '0xe9417fbe4e1d1e70aae00b76e9b54599707c49e0'
  file: contracts/prebuilts/token/TokenERC20.sol
  lines:
  - 173
  - 176
  has: return (!minted[_req.uid] && hasRole(MINTER_ROLE, signer), signer);
  says: a request is valid when the recovered signer holds the minter role and the id is unused
  for:
  - evidence-1
  - justification
  - what
- id: ecdsa
  source: '0xe9417fbe4e1d1e70aae00b76e9b54599707c49e0'
  file: lib/openzeppelin-contracts-upgradeable/contracts/utils/cryptography/ECDSAUpgradeable.sol
  line: 139
  has: address signer = ecrecover(hash, v, r, s);
  says: the signer is recovered with ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: mint
  source: '0xe9417fbe4e1d1e70aae00b76e9b54599707c49e0'
  file: contracts/prebuilts/token/TokenERC20.sol
  lines:
  - 179
  - 181
  has: address signer = verifyRequest(_req, _signature);
  says: mintWithSignature calls verifyRequest first
  for:
  - evidence-2
- id: vreq
  source: '0xe9417fbe4e1d1e70aae00b76e9b54599707c49e0'
  file: contracts/prebuilts/token/TokenERC20.sol
  lines:
  - 251
  - 254
  has: require(success, "invalid signature");
  says: verifyRequest requires verify to succeed
  for:
  - evidence-2
- id: grant
  source: '0xe9417fbe4e1d1e70aae00b76e9b54599707c49e0'
  file: lib/openzeppelin-contracts-upgradeable/contracts/access/AccessControlUpgradeable.sol
  line: 151
  has: function grantRole(bytes32 role, address account) public virtual override onlyRole(getRoleAdmin(role))
  says: the role's admin role grants it
  for:
  - action
  - justification
- id: role-admin
  call: '0xb645f43266969ff209dd2962fbcb0ad9f54109fe'
  fn: getRoleAdmin(bytes32)(bytes32)
  args:
  - '0x9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a6'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the minter role is administered by the default admin role
  for:
  - notes
- id: minter
  call: '0xb645f43266969ff209dd2962fbcb0ad9f54109fe'
  fn: getRoleMemberCount(bytes32)(uint256)
  args:
  - '0x9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a6'
  is: '1'
  says: one account holds the minter role
  for:
  - justification
  - what
  - whose
- id: admin
  call: '0xb645f43266969ff209dd2962fbcb0ad9f54109fe'
  fn: getRoleMember(bytes32,uint256)(address)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0'
  is: '0xD5Bb2cA25C77cEb5F7d903B431fE2497E754d383'
  says: the default admin is the account that holds the minter role
  for:
  - action
  - justification
  - whose
- id: signer-eoa
  code: '0xd5bb2ca25c77ceb5f7d903b431fe2497e754d383'
  is: empty
  says: that account has no code
  for:
  - justification
  - what
- id: signer-nonce
  nonce: '0xd5bb2ca25c77ceb5f7d903b431fe2497e754d383'
  min: 203
  says: that account has sent transactions
  for:
  - what
- id: ctype
  call: '0xb645f43266969ff209dd2962fbcb0ad9f54109fe'
  fn: contractType()(bytes32)
  is: '0x546f6b656e455243323000000000000000000000000000000000000000000000'
  says: the contract reports type TokenERC20
  for:
  - notes
- id: clone
  bytecode: '0xb645f43266969ff209dd2962fbcb0ad9f54109fe'
  has: 73e9417fbe4e1d1e70aae00b76e9b54599707c49e05af4
  says: the runtime code delegates to a constant implementation address; its 44 bytes hold no setter
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-b645f432, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-84, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: re-rated from LOW to INFORMATIONAL (PQ-17): the signed mint recovers its signer with ecrecover
    and requires the minter role; the one minter is a code-less account that has sent transactions and the default
    admin can grant the role first; no name, proxy or upgradeable facts are stated (a clone gives no call or storage
    read).'
- who: "reader-84"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: verify (TokenERC20.sol:173-176) recovers via ecrecover and needs MINTER_ROLE; the one minter is a code-less EOA (nonce 203) and the admin can grant; no pause/cap/1271 in source."
  claims: "18f4c00c2f5f51cbde907425477aa81d30e80ee476755fa6c3227dddc95cad84"
related: []
---

## What happens

This token mints on a request signed off chain by an account holding the minter role. One account holds that role and has sent transactions; it has no real code. If it takes real code, its signatures stop counting; an EIP-7702 delegation keeps recovering.

## Evidence

- [verify](https://etherscan.io/address/0xe9417fbe4e1d1e70aae00b76e9b54599707c49e0#code) recovers the signer of a mint request and requires the minter role.
- [mintWithSignature](https://etherscan.io/address/0xe9417fbe4e1d1e70aae00b76e9b54599707c49e0#code) mints only after that check passes.

## Reviewer notes

### Mechanism

clone: the 44-byte runtime code delegates to the constant implementation. verify and vreq: a mint request is accepted when the recovered signer holds the minter role and the request id is unused and in its window. ecdsa: recovery is ecrecover with the zero address refused. minter, admin, signer-eoa, signer-nonce: one minter, the same account as the one default admin, no code, sent transactions. grant: the role admin of the minter role is the default admin role (role-admin), which grants roles.

### Checks

- Header facts: this address alone, at block 26,438,999; 450 addresses run this code.
- Ruled out: pause or supply cap on the signed mint: mint and vreq show none in the function (lines 179-190, 251-265).
- Ruled out: an ERC-1271 path for a minter with real code: verify has none (check verify).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.

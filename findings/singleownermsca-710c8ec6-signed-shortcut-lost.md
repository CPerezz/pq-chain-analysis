---
id: singleownermsca-710c8ec6-signed-shortcut-lost
format: 2
title: SingleOwnerMSCA owner loses user operations if its account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the owner's account takes real code that does not answer ERC-1271; it can still call execute directly.
category: migration-notice
pattern: PQ-19
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0x710c8ec6355091fcfbb5d0a32560e39b6cdb61de"
  name: "SingleOwnerMSCA"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x710c8ec6355091fcfbb5d0a32560e39b6cdb61de#code
  proxy_of: "0x9c6e09bc32d1e012dcaa2623e66d2cc9860c1aed"
  copies: 1095
  family: "0x60ecaaadc845f14626e77541b390bd36a7f5c35efdee5c30471f0eb08626019e"
  upgradeable: "yes"
  admin: "0x9ffa28e82be4244f4f08477731e563e063a12df8"
value:
  usd: 43330
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: Use execute directly, or upgrade to logic with another signer, before the owner's account takes real code.
evidence_level: source
checks:
- id: impl
  storage: "0x710c8ec6355091fcfbb5d0a32560e39b6cdb61de"
  slot: "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"
  is: "0x0000000000000000000000009c6e09bc32d1e012dcaa2623e66d2cc9860c1aed"
  says: the proxy runs the verified SingleOwnerMSCA implementation
  for:
  - notes
- id: ep
  call: "0x710c8ec6355091fcfbb5d0a32560e39b6cdb61de"
  fn: ENTRY_POINT()(address)
  is: "0x0000000071727de22e5e9d8baf0edac6f37da032"
  says: the EntryPoint the wallet trusts is v0.7
  for:
  - notes
- id: owner
  call: "0x710c8ec6355091fcfbb5d0a32560e39b6cdb61de"
  fn: getNativeOwner()(address)
  is: "0x9ffa28e82be4244f4f08477731e563e063a12df8"
  says: the wallet's native owner
  for:
  - justification
  - what
  - whose
  - admin
- id: owner-code
  code: "0x9ffa28e82be4244f4f08477731e563e063a12df8"
  is: empty
  says: the owner is a plain address
  for:
  - justification
  - what
- id: owner-nonce
  nonce: "0x9ffa28e82be4244f4f08477731e563e063a12df8"
  is: 0
  says: the owner has never sent a transaction
  for:
  - notes
- id: validate
  source: "0x9c6e09bc32d1e012dcaa2623e66d2cc9860c1aed"
  file: src/msca/6900/v0.7/account/BaseMSCA.sol
  lines: [180, 188]
  has: validationData = _authenticateAndAuthorizeUserOp(userOp, userOpHash);
  says: validateUserOp hands the operation to the account's own validation
  for:
  - evidence-1
- id: recover
  source: "0x9c6e09bc32d1e012dcaa2623e66d2cc9860c1aed"
  file: src/msca/6900/v0.7/account/semi/SingleOwnerMSCA.sol
  line: 245
  has: if (SignatureChecker.isValidSignatureNow(owner, userOpHash.toEthSignedMessageHash(), userOp.signature)) {
  says: a user operation passes only if ECDSA, or ERC-1271 against the owner's address as a fallback, recovers the owner
  for:
  - evidence-1
  - justification
  - what
- id: runtime-owner
  source: "0x9c6e09bc32d1e012dcaa2623e66d2cc9860c1aed"
  file: src/msca/6900/v0.7/account/semi/SingleOwnerMSCA.sol
  lines: [326, 333]
  has: if (msg.sender == owner || msg.sender == address(this)) {
  says: a direct, non-EntryPoint call to execute or upgradeToAndCall needs only the owner's address as caller, no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: exec-src
  source: "0x9c6e09bc32d1e012dcaa2623e66d2cc9860c1aed"
  file: src/msca/6900/v0.7/account/BaseMSCA.sol
  lines: [242, 249]
  has: function execute(address target, uint256 value, bytes calldata data)
  says: execute is gated by validateNativeFunction, which runs the owner-or-self check for a direct call
  for:
  - evidence-2
  - what
- id: exec-owner
  call: "0x710c8ec6355091fcfbb5d0a32560e39b6cdb61de"
  data: "0xb61d27f6000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000000"
  from: "0x9ffa28e82be4244f4f08477731e563e063a12df8"
  is: "0x00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000"
  says: the owner can call execute directly with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
  - whose
- id: exec-other
  call: "0x710c8ec6355091fcfbb5d0a32560e39b6cdb61de"
  data: "0xb61d27f6000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000000"
  from: "0x000000000000000000000000000000000000dead"
  reverts: true
  says: another address cannot call execute
  for:
  - evidence-2
- id: init
  call: "0x710c8ec6355091fcfbb5d0a32560e39b6cdb61de"
  fn: initializeSingleOwnerMSCA(address)
  args:
  - "0x000000000000000000000000000000000000dead"
  from: "0x000000000000000000000000000000000000dead"
  reverts: true
  says: initializeSingleOwnerMSCA cannot set another owner
  for:
  - notes
- id: usdc
  call: "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
  fn: balanceOf(address)(uint256)
  args:
  - "0x710c8ec6355091fcfbb5d0a32560e39b6cdb61de"
  is: "20146540000"
  says: the wallet holds 20,146.54 USDC
  for:
  - evidence-3
  - whose
- id: usdt
  call: "0xdac17f958d2ee523a2206206994597c13d831ec7"
  fn: balanceOf(address)(uint256)
  args:
  - "0x710c8ec6355091fcfbb5d0a32560e39b6cdb61de"
  is: "23200000000"
  says: the wallet holds 23,200.00 USDT
  for:
  - evidence-3
  - whose
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - what
sources:
- who: "CPerezz:01a257f1"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
  rating: INFORMATIONAL
  pattern: PQ-19
reviews:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The native-owner branch runs SignatureChecker (ECDSA, then ERC-1271) against the owner (line 245); execute passes a direct owner call (326-333); checks ok."
  claims: "c512f9f3f790a625fc79bfdd3a81be4593f616f5577d9397d6cf5712fca0c239"
related: []
---

## What happens

This Circle SingleOwnerMSCA wallet runs user operations signed by its owner, a plain address, by ECDSA or ERC-1271. If that owner's account takes real code that does not answer ERC-1271, signed operations revert; the owner can still call execute or upgrade directly, with no signature.

## Evidence

- [_authenticateAndAuthorizeUserOp](https://sourcify.dev/server/repo-ui/1/0x9c6e09bc32d1e012dcaa2623e66d2cc9860c1aed) accepts a user operation only if ECDSA, or ERC-1271 as a fallback, recovers the owner.
- [execute](https://sourcify.dev/server/repo-ui/1/0x9c6e09bc32d1e012dcaa2623e66d2cc9860c1aed) accepts a direct call from the owner, with no signature at all; the owner can also upgrade the wallet directly.
- The [wallet](https://etherscan.io/address/0x710c8ec6355091fcfbb5d0a32560e39b6cdb61de) holds 20,146.54 USDC and 23,200.00 USDT.

## Reviewer notes

### Mechanism

The address is an EIP-1967 proxy of SingleOwnerMSCA 0x9c6e09bc32d1e012dcaa2623e66d2cc9860c1aed (ERC-6900 v0.7 modular account, EntryPoint v0.7 0x0000000071727de22e5e9d8baf0edac6f37da032), initialized. validateUserOp (BaseMSCA.sol lines 180-188) hands the operation to _authenticateAndAuthorizeUserOp (SingleOwnerMSCA.sol lines 203-259), whose native-owner branch (line 245) runs SignatureChecker.isValidSignatureNow(owner, the eth-signed hash, the signature): ECDSA.tryRecover first, then isValidERC1271SignatureNow(owner, ...) as a fallback, both against the stored owner's address. execute, executeBatch and upgradeToAndCall (BaseMSCA.sol lines 242-256; SingleOwnerMSCA.sol lines 337-345) are gated by validateNativeFunction, whose runtime check for a direct, non-EntryPoint call (_processPreRuntimeHooksAndValidation, SingleOwnerMSCA.sol lines 326-333) accepts the owner or the account itself as caller, with no signature at all. The owner 0x9ffa28e82be4244f4f08477731e563e063a12df8 has no code and nonce 0.

### Checks

- Header facts: this address alone, at block 26,590,000; the family counts 1,095 addresses running this proxy code, each its own wallet; this is the family's richest by stablecoin holdings.
- Ruled out: a wallet fully locked by its stored key (PQ-17): the owner keeps every act by direct call (execute, executeBatch, upgradeToAndCall), bypassing the signature entirely, so this is a lost signed shortcut, not a key the wallet refuses until it is replaced.
- Ruled out: an ERC-1271 route: there is one, but it answers only if the owner's new code implements it; SignatureChecker.isValidSignatureNow tries ECDSA first unconditionally, then asks the owner's address through ERC-1271 only if that fails, so the direct-call escape, not the fallback, is what the action relies on.
- Ruled out: a break with nobody migrating: recovery gets no fixed gas; ECDSA.recover and the ERC-1271 staticcall forward ordinary gas.
- Ruled out: an unset owner: getNativeOwner() returns a non-zero address and initializeSingleOwnerMSCA reverts as already initialized.

### History

- 2026-12-09: filed as the parent of a post-snapshot family, from the verified source and reads at block 26,590,000.

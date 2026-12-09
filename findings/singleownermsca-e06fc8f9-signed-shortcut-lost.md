---
id: singleownermsca-e06fc8f9-signed-shortcut-lost
format: 2
title: Smart account owner loses user operations if its account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the owner's account takes real code that answers no ERC-1271; it can still call the account directly.
category: migration-notice
pattern: PQ-19
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0xe06fc8f90f07a42dcc3cd53ab9fa4364168f095d"
  name: "SingleOwnerMSCA"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xe06fc8f90f07a42dcc3cd53ab9fa4364168f095d#code
  proxy_of: "0xd206ac7fef53d83ed4563e770b28dba90d0d9ec8"
  copies: 104
  family: "0x491c065559650e64988c11ac6fb90a72bec27afa3b112a4962fded431a603352"
  upgradeable: "yes"
  admin:
value:
  usd: 80467130
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: Call the account directly, or make the owner's new code answer ERC-1271, once the owner's account takes real code.
evidence_level: source
checks:
- id: userop-owner
  source: "0xd206ac7fef53d83ed4563e770b28dba90d0d9ec8"
  file: src/msca/6900/v0.7/account/semi/SingleOwnerMSCA.sol
  line: 243
  has: "if (SignatureChecker.isValidSignatureNow(owner, userOpHash.toEthSignedMessageHash(), userOp.signature)) {"
  says: a user operation counts only if its signature is the stored owner's
  for: [what, evidence-1]
- id: ecdsa-first
  source: "0xd206ac7fef53d83ed4563e770b28dba90d0d9ec8"
  file: node_modules/@openzeppelin/contracts/utils/cryptography/SignatureChecker.sol
  line: 25
  has: "(address recovered, ECDSA.RecoverError error) = ECDSA.tryRecover(hash, signature);"
  says: the check recovers the signature with ECDSA first
  for: [what, evidence-1]
- id: erc1271-then
  source: "0xd206ac7fef53d83ed4563e770b28dba90d0d9ec8"
  file: node_modules/@openzeppelin/contracts/utils/cryptography/SignatureChecker.sol
  line: 28
  has: "isValidERC1271SignatureNow(signer, hash, signature);"
  says: and otherwise asks the owner's account through ERC-1271
  for: [what, evidence-1, action]
- id: owner-direct
  source: "0xd206ac7fef53d83ed4563e770b28dba90d0d9ec8"
  file: src/msca/6900/v0.7/account/semi/SingleOwnerMSCA.sol
  line: 326
  has: "if (msg.sender == owner || msg.sender == address(this)) {"
  says: a direct call by the owner passes the account's checks without a signature
  for: [what, evidence-2, justification]
- id: owner
  call: "0xe06fc8f90f07a42dcc3cd53ab9fa4364168f095d"
  fn: getNativeOwner()(address)
  is: "0x0be793c4b81aa0975ab2e4af104d792e986c45e8"
  says: the owner is 0x0be7...45e8
  for: [what, evidence-2]
- id: owner-code
  code: "0x0be793c4b81aa0975ab2e4af104d792e986c45e8"
  is: empty
  says: the owner has no code, so its signatures go to ECDSA today
  for: [justification]
- id: owner-moves-funds
  call: "0xe06fc8f90f07a42dcc3cd53ab9fa4364168f095d"
  data: "0xb61d27f6000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb48000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000049314655338900000000000000000000000000000000000000000000000000000000"
  from: "0x0be793c4b81aa0975ab2e4af104d792e986c45e8"
  is: "0x000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000001"
  says: the owner can call execute directly and transfer the account's whole USDC balance
  for: [evidence-2, justification]
- id: other-cannot
  call: "0xe06fc8f90f07a42dcc3cd53ab9fa4364168f095d"
  data: "0xb61d27f6000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb48000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000049314655338900000000000000000000000000000000000000000000000000000000"
  from: "0x000000000000000000000000000000000000dead"
  reverts_with: "0x5c427cd9"
  says: another caller is refused (UnauthorizedCaller)
  for: [notes]
- id: owner-transfer
  call: "0xe06fc8f90f07a42dcc3cd53ab9fa4364168f095d"
  data: "0xf95d04b0000000000000000000000000000000000000000000000000000000000000beef"
  from: "0x0be793c4b81aa0975ab2e4af104d792e986c45e8"
  is: "0x"
  says: the owner can move ownership directly
  for: [action]
- id: entry-point
  call: "0xe06fc8f90f07a42dcc3cd53ab9fa4364168f095d"
  fn: ENTRY_POINT()(address)
  is: "0x5ff137d4b0fdcd49dca30c7cf57e578a026d2789"
  says: user operations come through the ERC-4337 EntryPoint v0.6
  for: [what]
- id: usdc
  call: "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
  fn: balanceOf(address)(uint256)
  args: ["0xe06fc8f90f07a42dcc3cd53ab9fa4364168f095d"]
  is: "80475982214025"
  says: the account holds 80,475,982.21 USDC
  for: [evidence-2]
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for: [what]
sources:
- who: "CPerezz:01a257ad (Claude)"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
  rating: INFORMATIONAL
- who: "CPerezz:01a257fe (post-snapshot scan, #524)"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a25b3b-c678, Zhipu (GLM)"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks settle it: validateUserOp takes ECDSA then the owner's ERC-1271, native functions take the owner directly, and the owner has no code."
  claims: "a8dd4fdbf714521a442d74550aef7869c682d9218d7b3217b7c05628e950ce5f"
related: []
---

## What happens

This smart account runs user operations signed by its one owner, checked with ECDSA, else through ERC-1271 on the
owner's account. If the owner's account takes real code that answers no ERC-1271, user operations stop; the owner
can still call the account directly.

## Evidence

- [validateUserOp](https://etherscan.io/address/0xd206ac7fef53d83ed4563e770b28dba90d0d9ec8#code) accepts a user operation only with the owner's signature,
  recovered with ECDSA or confirmed through ERC-1271.
- [The account](https://etherscan.io/address/0xe06fc8f90f07a42dcc3cd53ab9fa4364168f095d) holds 80.5M USDC, which its owner `0x0be7…45e8` can move by calling
  execute directly.

## Reviewer notes

### Mechanism

The address is an ERC-1967 proxy of SingleOwnerMSCA `0xd206ac7f`, an ERC-6900 modular account with one native owner.
After the pre-validation hooks, the native check (line 243) calls OpenZeppelin's SignatureChecker 4.9: ECDSA
tryRecover first (line 25), then the owner's ERC-1271 (line 28). Runtime calls to native functions (execute,
transferNativeOwnership, upgradeTo) pass when the caller is the owner or the account (line 326). Under EIP-8151 the
recovery returns nothing for an owner with real code, so user operations depend on that code answering ERC-1271; the
owner's direct calls keep working, so nothing locks.

### Checks

- Header facts at block 26,590,000; 104 proxies created in blocks 26,438,000 to 26,588,999 run this implementation
  (the post-snapshot proxy rows of #524). They hold $580.65M in total, 11 of them over $1M; this one holds the most.
- The owner `0x0be793c4` has no code and nonce 1.
- Ruled out: a locked balance: the owner's direct execute moves the whole USDC balance.
- Not judged here: the owner key's quantum exposure (a single ECDSA key over these balances), a different issue.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-09: judged from the verified source (task #554, family 11 of the post-snapshot proxy rows); PQ-19 as the
  registry's SimpleAccount cards: every act stays open to the owner by a direct call.

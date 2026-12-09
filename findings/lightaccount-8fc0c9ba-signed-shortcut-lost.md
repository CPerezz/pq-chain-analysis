---
id: lightaccount-8fc0c9ba-signed-shortcut-lost
format: 2
title: LightAccount owner loses user operations if its account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the owner moves its account to real code; it can still call execute directly.
category: migration-notice
pattern: PQ-19
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0x8fc0c9ba099d5b885313743553e3d2fa0639bd9d"
  name: "LightAccount"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x8fc0c9ba099d5b885313743553e3d2fa0639bd9d#code
  proxy_of: "0x6acc8d075ab6fd5f40ec500a5bbc540ff5b723a8"
  copies: 53
  family: "0x29658e7665763b8bf05d18fbed1dd61e824e98f9630db0e585c869123cebc7ea"
  upgradeable: "yes"
  admin: "0xad6972e16fa30e7f6da670a516b5b92b968890c6"
value:
  usd: 694
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: Use execute directly, make the owner's new code answer ERC-1271, or transfer ownership first.
evidence_level: source
checks:
- id: impl
  storage: "0x8fc0c9ba099d5b885313743553e3d2fa0639bd9d"
  slot: "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"
  is: "0x0000000000000000000000006acc8d075ab6fd5f40ec500a5bbc540ff5b723a8"
  says: the proxy runs the verified implementation
  for: [what]
- id: ep
  call: "0x8fc0c9ba099d5b885313743553e3d2fa0639bd9d"
  fn: entryPoint()(address)
  is: "0x5ff137d4b0fdcd49dca30c7cf57e578a026d2789"
  says: the EntryPoint the account trusts
  for: [notes]
- id: recover
  source: "0x6acc8d075ab6fd5f40ec500a5bbc540ff5b723a8"
  file: src/LightAccount.sol
  line: 323
  has: "(address recovered, ECDSA.RecoverError error) = signedHash.tryRecover(signature);"
  says: a user operation's signature is recovered with ECDSA
  for: [what, evidence-1]
- id: match
  source: "0x6acc8d075ab6fd5f40ec500a5bbc540ff5b723a8"
  file: src/LightAccount.sol
  lines: [325, 326]
  has: "SignatureChecker.isValidERC1271SignatureNow(_owner, userOpHash, signature)"
  says: it must recover the owner, else the owner's account must confirm it through ERC-1271
  for: [what, evidence-1, action]
- id: exec-src
  source: "0x6acc8d075ab6fd5f40ec500a5bbc540ff5b723a8"
  file: src/LightAccount.sol
  line: 342
  has: "if (msg.sender != address(entryPoint()) && msg.sender != owner()) {"
  says: execute accepts the EntryPoint or a direct call from the owner
  for: [what, evidence-2, justification]
- id: transfer-src
  source: "0x6acc8d075ab6fd5f40ec500a5bbc540ff5b723a8"
  file: src/LightAccount.sol
  line: 176
  has: "function transferOwnership(address newOwner) external virtual onlyOwner {"
  says: the owner can hand the account to a new owner
  for: [evidence-2, action]
- id: owner
  call: "0x8fc0c9ba099d5b885313743553e3d2fa0639bd9d"
  fn: owner()(address)
  is: "0xad6972e16fa30e7f6da670a516b5b92b968890c6"
  says: the account's owner
  for: [what, evidence-2]
- id: owner-code
  code: "0xad6972e16fa30e7f6da670a516b5b92b968890c6"
  is: empty
  says: the owner is a plain address
  for: [what, justification]
- id: owner-nonce
  nonce: "0xad6972e16fa30e7f6da670a516b5b92b968890c6"
  is: 0
  says: the owner has nonce 0
  for: [notes]
- id: exec-owner
  call: "0x8fc0c9ba099d5b885313743553e3d2fa0639bd9d"
  data: "0xb61d27f6000000000000000000000000c02aaa39b223fe8d0a0e5c4f27ead9083c756cc2000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000022374f247f2e00000000000000000000000000000000000000000000000000000000"
  from: "0xad6972e16fa30e7f6da670a516b5b92b968890c6"
  is: "0x"
  says: the owner can call execute directly and move the balance
  for: [evidence-2, justification]
- id: exec-other
  call: "0x8fc0c9ba099d5b885313743553e3d2fa0639bd9d"
  data: "0xb61d27f6000000000000000000000000c02aaa39b223fe8d0a0e5c4f27ead9083c756cc2000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000022374f247f2e00000000000000000000000000000000000000000000000000000000"
  from: "0x000000000000000000000000000000000000dead"
  reverts_with: "0x4a0bfec1000000000000000000000000000000000000000000000000000000000000dead"
  says: another address cannot call execute
  for: [notes]
- id: own-owner
  call: "0x8fc0c9ba099d5b885313743553e3d2fa0639bd9d"
  data: "0xf2fde38b000000000000000000000000000000000000000000000000000000000000beef"
  from: "0xad6972e16fa30e7f6da670a516b5b92b968890c6"
  is: "0x"
  says: the owner can call transferOwnership directly
  for: [evidence-2, action]
- id: own-other
  call: "0x8fc0c9ba099d5b885313743553e3d2fa0639bd9d"
  data: "0xf2fde38b000000000000000000000000000000000000000000000000000000000000beef"
  from: "0x000000000000000000000000000000000000dead"
  reverts_with: "0x4a0bfec1000000000000000000000000000000000000000000000000000000000000dead"
  says: another address cannot
  for: [notes]
- id: weth
  call: "0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2"
  fn: balanceOf(address)(uint256)
  args: ["0x8fc0c9ba099d5b885313743553e3d2fa0639bd9d"]
  is: "37620946337582"
  says: the account holds 0.0000376 WETH, among other tokens
  for: [notes]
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
  note: "tools/verify_card.py, another model, from --prepare: Checks settle it: _validateSignature recovers with ECDSA then asks the owner's ERC-1271; execute takes the owner directly; the owner has no code."
  claims: "347781bd1badff08d99b9f1d150b2de2675c9ee567de8a68aeae7e2d2ce08668"
related: []
---

## What happens

This LightAccount runs user operations signed by its owner, a plain address: ECDSA, else ERC-1271 on the owner's
account. The owner can also call execute or transfer ownership directly. If the owner's account takes real code
that answers no ERC-1271, its user operations stop.

## Evidence

- [_validateSignature](https://etherscan.io/address/0x6acc8d075ab6fd5f40ec500a5bbc540ff5b723a8#code) accepts a user operation if ECDSA recovers the owner,
  else if the owner's account confirms it through ERC-1271.
- [execute](https://etherscan.io/address/0x6acc8d075ab6fd5f40ec500a5bbc540ff5b723a8#code) accepts the EntryPoint or a direct call from the owner, who can
  also call transferOwnership.

## Reviewer notes

### Mechanism

The address is an ERC-1967 proxy of LightAccount `0x6acc8d07` (EntryPoint v0.6). _validateSignature recovers the
eth-signed user operation hash with ECDSA tryRecover (line 323) and accepts the owner, else asks the owner's
account through ERC-1271 with the full signature (lines 325-326). Under EIP-8151 an owner with real code is not
recovered, so its user operations need that code to answer ERC-1271. execute, executeBatch (line 342) and
transferOwnership (line 176) accept the owner's direct call, so every act stays open to it.

### Checks

- Header facts at block 26,590,000; 53 proxies created in blocks 26,438,000 to 26,588,999 run this implementation (the post-snapshot proxy rows of
  #524), holding $1,559 in total; this one holds the most ($694). Same LightAccount source as family `0x66ad046f`,
  another deployment.
- The owner `0xad6972e1` has no code and nonce 0; the account's EntryPoint nonce for key 0 is 0.
- Ruled out: a locked balance: the owner's direct execute moves what the account holds.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-09: judged from the verified source (task #554, family 17 of the post-snapshot proxy rows).

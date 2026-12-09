---
id: lightaccount-aecf00ec-signed-shortcut-lost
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
  address: "0xaecf00ecaebb46b4d671cc6319a1e648b772dc69"
  name: "LightAccount"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xaecf00ecaebb46b4d671cc6319a1e648b772dc69#code
  proxy_of: "0xae8c656ad28f2b59a196ab61815c16a0ae1c3cba"
  copies: 60
  family: "0x66ad046fa769f432617ae96936a415142cb861844bc388d5f092a525702d9072"
  upgradeable: "yes"
  admin: "0x544c56bdcd0e138239e41741e356a434233f8b5c"
value:
  usd: 124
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
  storage: "0xaecf00ecaebb46b4d671cc6319a1e648b772dc69"
  slot: "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"
  is: "0x000000000000000000000000ae8c656ad28f2b59a196ab61815c16a0ae1c3cba"
  says: the proxy runs the verified implementation
  for: [what]
- id: ep
  call: "0xaecf00ecaebb46b4d671cc6319a1e648b772dc69"
  fn: entryPoint()(address)
  is: "0x5ff137d4b0fdcd49dca30c7cf57e578a026d2789"
  says: the EntryPoint the account trusts
  for: [notes]
- id: recover
  source: "0xae8c656ad28f2b59a196ab61815c16a0ae1c3cba"
  file: src/LightAccount.sol
  line: 323
  has: "(address recovered, ECDSA.RecoverError error) = signedHash.tryRecover(signature);"
  says: a user operation's signature is recovered with ECDSA
  for: [what, evidence-1]
- id: match
  source: "0xae8c656ad28f2b59a196ab61815c16a0ae1c3cba"
  file: src/LightAccount.sol
  lines: [325, 326]
  has: "SignatureChecker.isValidERC1271SignatureNow(_owner, userOpHash, signature)"
  says: it must recover the owner, else the owner's account must confirm it through ERC-1271
  for: [what, evidence-1, action]
- id: exec-src
  source: "0xae8c656ad28f2b59a196ab61815c16a0ae1c3cba"
  file: src/LightAccount.sol
  line: 342
  has: "if (msg.sender != address(entryPoint()) && msg.sender != owner()) {"
  says: execute accepts the EntryPoint or a direct call from the owner
  for: [what, evidence-2, justification]
- id: transfer-src
  source: "0xae8c656ad28f2b59a196ab61815c16a0ae1c3cba"
  file: src/LightAccount.sol
  line: 176
  has: "function transferOwnership(address newOwner) external virtual onlyOwner {"
  says: the owner can hand the account to a new owner
  for: [evidence-2, action]
- id: owner
  call: "0xaecf00ecaebb46b4d671cc6319a1e648b772dc69"
  fn: owner()(address)
  is: "0x544c56bdcd0e138239e41741e356a434233f8b5c"
  says: the account's owner
  for: [what, evidence-2]
- id: owner-code
  code: "0x544c56bdcd0e138239e41741e356a434233f8b5c"
  is: empty
  says: the owner is a plain address
  for: [what, justification]
- id: owner-nonce
  nonce: "0x544c56bdcd0e138239e41741e356a434233f8b5c"
  is: 0
  says: the owner has nonce 0
  for: [notes]
- id: exec-owner
  call: "0xaecf00ecaebb46b4d671cc6319a1e648b772dc69"
  data: "0xb61d27f6000000000000000000000000dac17f958d2ee523a2206206994597c13d831ec7000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000763b34000000000000000000000000000000000000000000000000000000000"
  from: "0x544c56bdcd0e138239e41741e356a434233f8b5c"
  is: "0x"
  says: the owner can call execute directly and move the balance
  for: [evidence-2, justification]
- id: exec-other
  call: "0xaecf00ecaebb46b4d671cc6319a1e648b772dc69"
  data: "0xb61d27f6000000000000000000000000dac17f958d2ee523a2206206994597c13d831ec7000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000763b34000000000000000000000000000000000000000000000000000000000"
  from: "0x000000000000000000000000000000000000dead"
  reverts_with: "0x4a0bfec1000000000000000000000000000000000000000000000000000000000000dead"
  says: another address cannot call execute
  for: [notes]
- id: own-owner
  call: "0xaecf00ecaebb46b4d671cc6319a1e648b772dc69"
  data: "0xf2fde38b000000000000000000000000000000000000000000000000000000000000beef"
  from: "0x544c56bdcd0e138239e41741e356a434233f8b5c"
  is: "0x"
  says: the owner can call transferOwnership directly
  for: [evidence-2, action]
- id: own-other
  call: "0xaecf00ecaebb46b4d671cc6319a1e648b772dc69"
  data: "0xf2fde38b000000000000000000000000000000000000000000000000000000000000beef"
  from: "0x000000000000000000000000000000000000dead"
  reverts_with: "0x4a0bfec1000000000000000000000000000000000000000000000000000000000000dead"
  says: another address cannot
  for: [notes]
- id: usdt
  call: "0xdac17f958d2ee523a2206206994597c13d831ec7"
  fn: balanceOf(address)(uint256)
  args: ["0xaecf00ecaebb46b4d671cc6319a1e648b772dc69"]
  is: "123974464"
  says: the account holds 123.97 USDT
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
  claims: "af5c71899303ff0f56dc7158424254d60e90f274343cf4ac4c0ac737bc7ea9cc"
related: []
---

## What happens

This LightAccount runs user operations signed by its owner, a plain address: ECDSA, else ERC-1271 on the owner's
account. The owner can also call execute or transfer ownership directly. If the owner's account takes real code
that answers no ERC-1271, its user operations stop.

## Evidence

- [_validateSignature](https://etherscan.io/address/0xae8c656ad28f2b59a196ab61815c16a0ae1c3cba#code) accepts a user operation if ECDSA recovers the owner,
  else if the owner's account confirms it through ERC-1271.
- [execute](https://etherscan.io/address/0xae8c656ad28f2b59a196ab61815c16a0ae1c3cba#code) accepts the EntryPoint or a direct call from the owner, who can
  also call transferOwnership.

## Reviewer notes

### Mechanism

The address is an ERC-1967 proxy of LightAccount `0xae8c656a` (EntryPoint v0.6). _validateSignature recovers the
eth-signed user operation hash with ECDSA tryRecover (line 323) and accepts the owner, else asks the owner's
account through ERC-1271 with the full signature (lines 325-326). Under EIP-8151 an owner with real code is not
recovered, so its user operations need that code to answer ERC-1271. execute, executeBatch (line 342) and
transferOwnership (line 176) accept the owner's direct call, so every act stays open to it.

### Checks

- Header facts at block 26,590,000; 60 proxies created in blocks 26,438,000 to 26,588,999 run this implementation (the post-snapshot proxy rows of
  #524), holding $560 in total; this one holds the most (123.97 USDT).
- The owner `0x544c56bd` has no code and nonce 0; the account's EntryPoint nonce for key 0 is 2.
- Ruled out: a locked balance: the owner's direct execute moves what the account holds.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-09: judged from the verified source (task #554, family 15 of the post-snapshot proxy rows).

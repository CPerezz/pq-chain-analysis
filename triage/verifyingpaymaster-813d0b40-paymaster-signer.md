---
id: verifyingpaymaster-813d0b40-paymaster-signer
format: 2
title: Paymaster sponsorship relies on a quantum-exposed ECDSA key
status: candidate
severity: MEDIUM
justification: The exposed sponsor key is forgeable, but submission also needs an allowed sender; the owner can upgrade.
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-08
block: 26588900
contract:
  address: "0x813d0b40cf2022ccaf7451220abe7c7efb01d0ee"
  name: "VerifyingPaymaster"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x813d0b40cf2022ccaf7451220abe7c7efb01d0ee#code
  proxy_of: "0x084d630715520df7be84ed75cf7b5b4744669868"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0x4f0cf2a1d11de183e989ff6287cc0973670f0583"
value:
  usd: 0
  whose: operator
  basis: held
activity:
  txs_90d:
  last:
impact:
action: Upgrade the implementation so that it verifies sponsor signatures with a post-quantum scheme.
evidence_level: source
checks:
- id: origin-gate
  source: '0x084d630715520df7be84ed75cf7b5b4744669868'
  file: 'src/VerifyingPaymaster.sol'
  lines: [192, 196]
  has: 'ISenderRegistry(allowedSenderRegistryAddress).isAllowedSender(tx.origin), SenderNotAllowed(tx.origin)'
  says: 'a sponsorship is refused unless the transaction origin is allowed in the sender registry'
  for:
  - what
  - notes
- id: registry-owner
  call: '0xf37b4b630927341b06bc1b1d0e8b693827f823a3'
  fn: 'owner()(address)'
  is: '0x4f0cf2a1d11de183e989ff6287cc0973670f0583'
  says: 'the sender registry has the same owner as the paymaster, so one key decides who may submit'
  for:
  - notes
- id: registry-signer-denied
  call: '0xf37b4b630927341b06bc1b1d0e8b693827f823a3'
  fn: 'isAllowedSender(address)(bool)'
  args: ['0x39672a635902b0bcef20a20a986064f2fcb1c3ee']
  is: false
  says: 'the sponsor signer itself is not an allowed origin'
  for:
  - notes
- id: registry-owner-denied
  call: '0xf37b4b630927341b06bc1b1d0e8b693827f823a3'
  fn: 'isAllowedSender(address)(bool)'
  args: ['0x4f0cf2a1d11de183e989ff6287cc0973670f0583']
  is: false
  says: 'the owner is not an allowed origin'
  for:
  - notes
- id: registry-updatable
  source: '0x084d630715520df7be84ed75cf7b5b4744669868'
  file: 'src/VerifyingPaymaster.sol'
  line: 118
  has: 'function updateAllowedSenderRegistryAddress(address newAllowedSenderRegistryAddress) external onlyOwner {'
  says: 'the owner can point the gate at another registry, so the gate is a reopening condition'
  for:
  - notes
- id: published-signer
  call: '0x0000000000000000000000000000000000000001'
  data: '0xe6e5aeb581c55753f675564e13b6752ba7333951998653a125bf4273e838adaa000000000000000000000000000000000000000000000000000000000000001c785acd0429e79e41a860a24b2f1431205e24582c25517efca6b8b8ab83c2156e5bf552e5a12e66c8a63ad098efcf9b49ecbea385b978540039189e34589a1cea'
  is: '0x00000000000000000000000039672a635902b0bcef20a20a986064f2fcb1c3ee'
  says: a published signature recovers the current sponsor signer
  for: [what, notes]
- id: registry
  call: '0x813d0b40cf2022ccaf7451220abe7c7efb01d0ee'
  fn: allowedSenderRegistryAddress()(address)
  is: '0xf37b4b630927341b06bc1b1d0e8b693827f823a3'
  says: the sender registry gate is configured
  for: [what, notes]
- id: former-bundler
  call: '0xf37b4b630927341b06bc1b1d0e8b693827f823a3'
  fn: isAllowedSender(address)(bool)
  args: ['0x695926b7445a2dd7b20ff4eb994708df2e7bd165']
  is: false
  says: the historical sender is not allowed at the pinned block
  for: [notes]
- id: recover
  source: '0x084d630715520df7be84ed75cf7b5b4744669868'
  file: 'src/VerifyingPaymaster.sol'
  line: 221
  has: 'if (verifyingSigner != hash.toEthSignedMessageHash().recover(paymasterData)) {'
  says: 'sponsorship is valid only if ECDSA recovers verifyingSigner'
  for:
  - what
  - evidence-1
- id: update
  source: '0x084d630715520df7be84ed75cf7b5b4744669868'
  file: 'src/VerifyingPaymaster.sol'
  line: 112
  has: 'function updateVerifyingSigner(address newVerifyingSigner) external onlyOwner {'
  says: 'the owner can replace the signer, but only with another address checked by ECDSA'
  for:
  - evidence-2
  - justification
- id: upgrade
  source: '0x084d630715520df7be84ed75cf7b5b4744669868'
  file: 'src/VerifyingPaymaster.sol'
  line: 403
  has: 'function _authorizeUpgrade('
  says: 'the owner authorizes UUPS upgrades, the fix path'
  for:
  - action
  - justification
- id: signer
  call: '0x813d0b40cf2022ccaf7451220abe7c7efb01d0ee'
  fn: 'verifyingSigner()(address)'
  is: '0x39672A635902B0BcEF20a20A986064F2fCb1c3EE'
  says: 'the current sponsor signer; submission separately requires an allowed origin'
  for:
  - what
  - notes
- id: deposit
  call: '0x4337084d9e255ff0702461cf8895ce9e3b5ff108'
  fn: 'balanceOf(address)(uint256)'
  args:
  - '0x813d0b40cf2022ccaf7451220abe7c7efb01d0ee'
  is: '3703782796507'
  says: 'the paymaster''s deposit at EntryPoint v0.8, which pays the gas of the operations it sponsors'
  for:
  - what
  - justification
  - evidence-3
sources:
- who: "parithosh:01a257b2-46d3"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a25bf2-fcf0-7683-b6fd-bf216e7c50ec, Z.ai GLM"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, cmd:python3 -I /home/user/glm-reader glm-5.3-flash-uncensored {prompt} {folder}: recover check settles it: sponsorship passes only if ECDSA recovers stored verifyingSigner (line 221); signer and deposit checks confirm the live funded path; no ERC-1271 alternative."
  claims: "abbc80ca8e13f861ca808b970cbe3d6ab94a38bb18d5429b363cdc136f63444e"
related: []
---

## What happens

This paymaster checks an ECDSA sponsor signature and a registry of allowed transaction senders. A published signature exposes its current sponsor key to quantum recovery. Whether an attacker can pass the sender restriction and spend its deposit remains unestablished.

## Evidence

- [_validatePaymasterUserOp](https://etherscan.io/address/0x084d630715520df7be84ed75cf7b5b4744669868#code) fails the operation unless ECDSA recovers verifyingSigner from the sponsor signature.
- [updateVerifyingSigner](https://etherscan.io/address/0x084d630715520df7be84ed75cf7b5b4744669868#code) lets the owner swap in another address, which is again checked with ECDSA.
- The paymaster's [deposit at EntryPoint v0.8](https://etherscan.io/address/0x4337084d9e255ff0702461cf8895ce9e3b5ff108#readContract) pays gas for operations that pass both checks.

## Reviewer notes

### Mechanism

The address is an ERC-1967 proxy to VerifyingPaymaster 0x084d630715520df7be84ed75cf7b5b4744669868. _validatePaymasterUserOp (line 187) hashes the operation and, in the sponsorship mode, compares verifyingSigner with the address recovered from the signature (line 221); on a match EntryPoint v0.8 charges the gas to the paymaster's deposit. updateVerifyingSigner (line 112, onlyOwner) only replaces the address; _authorizeUpgrade (line 403, onlyOwner) gates the upgrade that is the fix. verifyingSigner is 0x39672A635902B0BcEF20a20A986064F2fCb1c3EE at the block. Nothing here asks an ERC-1271 contract or a post-quantum signer.

### Checks

- Decoded handleOps in transaction 0xcae5e53636712eefa239091cc8dc8f06b00435e57b19aae20343c1921f5fe288, called getHash at block 25,521,876 and applied EIP-191. published-signer recovers the current signer. The registry guard at implementation lines 192-197 remains active, but that transaction's origin is now disallowed. No current allowed origin was established.
- Found among the paymasters named in UserOperationEvent logs of EntryPoint v0.6, v0.7 and v0.8 (XATU, blocks 17,000,000 to 26,589,000), ranked by sponsored operations; none had a card, entry or row on main.
- Value: value.usd counts what the address holds; the deposit it can lose sits in the EntryPoint (check `deposit`).
- eth_getCode at block 26,588,900: 183 bytes
- EIP-1967 implementation slot at block 26,588,900: 0x084d630715520df7be84ed75cf7b5b4744669868
- EIP-1967 admin slot empty; the implementation has an upgrade function; owner() at block 26,588,900: 0x4f0cf2a1d11de183e989ff6287cc0973670f0583
- Sourcify/Blockscout for 0x813d0b40cf2022ccaf7451220abe7c7efb01d0ee: verified, name ERC1967Proxy
- Sourcify/Blockscout for 0x084d630715520df7be84ed75cf7b5b4744669868: verified, name VerifyingPaymaster
- value at block 26,588,900: 0.00 ETH + 0 priced tokens = $0

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26588900.
- 2026-12-09: the gate re-read: tx.origin must be allowed by registry 0xf37b..., whose owner is the paymaster's owner; the registry is unverified, exposes no list, and answers false for the signer, the owner and the historical sender, so no allowed origin can be named from the chain or verified source.

### Questions

- Which origin the sender registry allows cannot be read: the registry 0xf37b... is unverified and has no enumerable getter, and the signer, the owner and the historical sender all answer false at the block. Its owner, the paymaster's owner, alone can say whether any is allowed; impact stays empty until one is named.

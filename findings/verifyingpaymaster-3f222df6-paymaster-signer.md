---
id: verifyingpaymaster-3f222df6-paymaster-signer
format: 2
title: Alchemy-style paymaster deposit open to a quantum-forged ECDSA sponsor signature
status: confirmed
severity: MEDIUM
justification: One ECDSA key authorizes spending the deposit; the owner can fix it by a UUPS upgrade, so MEDIUM.
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-08
block: 26588900
contract:
  address: "0x3f222df6ab18c1e10d0ec136503c3b0dfd929048"
  name: "VerifyingPaymaster"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x3f222df6ab18c1e10d0ec136503c3b0dfd929048#code
  proxy_of: "0xb4e809ab8e9990ab0465a2edb80a907aa5c2a3e4"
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
impact: funds-loss
action: Upgrade the implementation so that it verifies sponsor signatures with a post-quantum scheme.
evidence_level: source
checks:
- id: published-signer
  call: '0x0000000000000000000000000000000000000001'
  data: '0x26ea9074f4a42372f47baa596d0099ce73658675095f2d7b99bc3291b35d7c9c000000000000000000000000000000000000000000000000000000000000001c62df4fc69f8eda78931d5563864bcfa8325c0064fc67f2e2bc97dd053d17505149a7e93333eef9e7ed3df24a9d1f7ddf0a8ed22520ba4f69652c42f651b6ef68'
  is: '0x00000000000000000000000039672a635902b0bcef20a20a986064f2fcb1c3ee'
  says: a published sponsorship signature recovers the current signer, exposing its public key
  for: [what, notes]
- id: signature-tx
  tx: '0xb3b1ca979bc428b5e14766afe6d5a7681de5b4255f6d8bad6a86275101b29061'
  to: '0x0000000071727de22e5e9d8baf0edac6f37da032'
  ok: true
  says: the transaction containing the recovered sponsor signature succeeded
  for: [notes]
- id: registry
  call: '0x3f222df6ab18c1e10d0ec136503c3b0dfd929048'
  fn: allowedSenderRegistryAddress()(address)
  is: '0x462b59d612e01b3065167ed8a3181e758d88696a'
  says: submission is gated by this registry
  for: [what, notes]
- id: allowed-bundler
  call: '0x462b59d612e01b3065167ed8a3181e758d88696a'
  fn: isAllowedSender(address)(bool)
  args: ['0xfc1f6fb64122b916a79112009530e9239f6bba45']
  is: true
  says: this transaction origin is allowed to submit
  for: [what, notes]
- id: bundler-exposed
  nonce: '0xfc1f6fb64122b916a79112009530e9239f6bba45'
  is: 4007
  says: the allowed bundler has exposed its ECDSA public key by signing transactions
  for: [what, notes]
- id: bundler-code
  code: '0xfc1f6fb64122b916a79112009530e9239f6bba45'
  is: empty
  says: the allowed bundler is an account without code
  for: [what, notes]
- id: live-entrypoint
  call: '0x3f222df6ab18c1e10d0ec136503c3b0dfd929048'
  fn: entryPoint()(address)
  is: '0x0000000071727de22e5e9d8baf0edac6f37da032'
  says: the EntryPoint has not been zeroed by pause
  for: [what, notes]
- id: recover
  source: '0xb4e809ab8e9990ab0465a2edb80a907aa5c2a3e4'
  file: 'src/VerifyingPaymaster.sol'
  line: 221
  has: 'if (verifyingSigner != hash.toEthSignedMessageHash().recover(paymasterData)) {'
  says: 'sponsorship is valid only if ECDSA recovers verifyingSigner'
  for:
  - what
  - evidence-1
- id: update
  source: '0xb4e809ab8e9990ab0465a2edb80a907aa5c2a3e4'
  file: 'src/VerifyingPaymaster.sol'
  line: 112
  has: 'function updateVerifyingSigner(address newVerifyingSigner) external onlyOwner {'
  says: 'the owner can replace the signer, but only with another address checked by ECDSA'
  for:
  - evidence-2
  - justification
- id: upgrade
  source: '0xb4e809ab8e9990ab0465a2edb80a907aa5c2a3e4'
  file: 'src/VerifyingPaymaster.sol'
  line: 403
  has: 'function _authorizeUpgrade('
  says: 'the owner authorizes UUPS upgrades, the fix path'
  for:
  - action
  - justification
- id: signer
  call: '0x3f222df6ab18c1e10d0ec136503c3b0dfd929048'
  fn: 'verifyingSigner()(address)'
  is: '0x39672A635902B0BcEF20a20A986064F2fCb1c3EE'
  says: 'the one key whose signature spends the deposit'
  for:
  - what
  - notes
- id: deposit
  call: '0x0000000071727de22e5e9d8baf0edac6f37da032'
  fn: 'balanceOf(address)(uint256)'
  args:
  - '0x3f222df6ab18c1e10d0ec136503c3b0dfd929048'
  is: '3857637546435'
  says: 'the paymaster''s deposit at EntryPoint v0.7, which pays the gas of the operations it sponsors'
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
- who: "skylenet:T-01a25ad7-b947-72e8-b301-3725f781c131, OpenAI GPT"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Source confirms ECDSA sponsorship and owner-only upgrades; pinned checks expose the current signer and an allowed bundler, establishing a quantum-forged path to spending the deposit."
  claims: "1b69a844b322a003b32d4c063dd071e22604c155f9c8fbfdf1b15addf53506be"
related: []
---

## What happens

This paymaster pays gas when an allowed bundler submits an operation with its sponsor's ECDSA signature. A quantum attacker can recover the exposed sponsor key and an exposed allowed bundler key, then spend the paymaster's EntryPoint deposit on its own operations.

## Evidence

- [_validatePaymasterUserOp](https://etherscan.io/address/0xb4e809ab8e9990ab0465a2edb80a907aa5c2a3e4#code) fails the operation unless ECDSA recovers verifyingSigner from the sponsor signature.
- [updateVerifyingSigner](https://etherscan.io/address/0xb4e809ab8e9990ab0465a2edb80a907aa5c2a3e4#code) lets the owner swap in another address, which is again checked with ECDSA.
- The paymaster's [deposit at EntryPoint v0.7](https://etherscan.io/address/0x0000000071727de22e5e9d8baf0edac6f37da032#readContract) is 0.0000 ETH at the block, what a forged sponsorship can spend.

## Reviewer notes

### Mechanism

The address is an ERC-1967 proxy to VerifyingPaymaster 0xb4e809ab8e9990ab0465a2edb80a907aa5c2a3e4. _validatePaymasterUserOp (line 187) hashes the operation and, in the sponsorship mode, compares verifyingSigner with the address recovered from the signature (line 221); on a match EntryPoint v0.7 charges the gas to the paymaster's deposit. updateVerifyingSigner (line 112, onlyOwner) only replaces the address; _authorizeUpgrade (line 403, onlyOwner) gates the upgrade that is the fix. verifyingSigner is 0x39672A635902B0BcEF20a20A986064F2fCb1c3EE at the block. Nothing here asks an ERC-1271 contract or a post-quantum signer.

### Checks

- Decoded signature-tx's handleOps input and standard-mode signature, called getHash at block 26,216,325, then applied EIP-191. published-signer recovers the current signer. The transaction's origin remains allowed, has no code and has nonce 4,007. The registry guard at implementation lines 192-197 is passable with its exposed bundler key; entryPoint remains nonzero.
- Found among the paymasters named in UserOperationEvent logs of EntryPoint v0.6, v0.7 and v0.8 (XATU, blocks 17,000,000 to 26,589,000), ranked by sponsored operations; none had a card, entry or row on main.
- Value: value.usd counts what the address holds; the deposit it can lose sits in the EntryPoint (check `deposit`).
- eth_getCode at block 26,588,900: 144 bytes
- EIP-1967 implementation slot at block 26,588,900: 0xb4e809ab8e9990ab0465a2edb80a907aa5c2a3e4
- EIP-1967 admin slot empty; the implementation has an upgrade function; owner() at block 26,588,900: 0x4f0cf2a1d11de183e989ff6287cc0973670f0583
- Sourcify/Blockscout for 0x3f222df6ab18c1e10d0ec136503c3b0dfd929048: verified, name ERC1967Proxy
- Sourcify/Blockscout for 0xb4e809ab8e9990ab0465a2edb80a907aa5c2a3e4: verified, name VerifyingPaymaster
- value at block 26,588,900: 0.00 ETH + 0 priced tokens = $0

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26588900.

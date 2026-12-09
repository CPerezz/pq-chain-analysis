---
id: verifyingpaymaster-3f222df6-paymaster-signer
format: 2
title: Alchemy-style paymaster deposit open to a quantum-forged ECDSA sponsor signature
status: candidate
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
reviews: []
related: []
---

## What happens

This ERC-4337 paymaster pays gas for a user operation when the paymaster data carries an ECDSA signature that recovers to its verifyingSigner. A quantum attacker who derives that key signs sponsorships for its own operations and spends the paymaster's EntryPoint deposit.

## Evidence

- [_validatePaymasterUserOp](https://etherscan.io/address/0xb4e809ab8e9990ab0465a2edb80a907aa5c2a3e4#code) fails the operation unless ECDSA recovers verifyingSigner from the sponsor signature.
- [updateVerifyingSigner](https://etherscan.io/address/0xb4e809ab8e9990ab0465a2edb80a907aa5c2a3e4#code) lets the owner swap in another address, which is again checked with ECDSA.
- The paymaster's [deposit at EntryPoint v0.7](https://etherscan.io/address/0x0000000071727de22e5e9d8baf0edac6f37da032#readContract) is 0.0000 ETH at the block, what a forged sponsorship can spend.

## Reviewer notes

### Mechanism

The address is an ERC-1967 proxy to VerifyingPaymaster 0xb4e809ab8e9990ab0465a2edb80a907aa5c2a3e4. _validatePaymasterUserOp (line 187) hashes the operation and, in the sponsorship mode, compares verifyingSigner with the address recovered from the signature (line 221); on a match EntryPoint v0.7 charges the gas to the paymaster's deposit. updateVerifyingSigner (line 112, onlyOwner) only replaces the address; _authorizeUpgrade (line 403, onlyOwner) gates the upgrade that is the fix. verifyingSigner is 0x39672A635902B0BcEF20a20A986064F2fCb1c3EE at the block. Nothing here asks an ERC-1271 contract or a post-quantum signer.

### Checks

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

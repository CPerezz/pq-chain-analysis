---
id: lamportwallet-e1c67b7d-ecdsa-beside-lamport
format: 2
title: This Lamport wallet still signs for itself with an ECDSA key
status: candidate
severity: LOW
justification: The ECDSA key only answers ERC-1271 for the wallet; moving its assets still needs the Lamport key.
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-08
block: 26588000
contract:
  address: "0xe1c67b7db6ea02125d4a2d4ec91d382dbf98e3d9"
  name: "LamportWallet"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xe1c67b7db6ea02125d4a2d4ec91d382dbf98e3d9#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 14
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: Give no protocol an approval that this wallet's ERC-1271 signatures can spend; the ECDSA signer is fixed in the code.
evidence_level: source
checks:
- id: 'erc1271'
  source: '0xe1c67b7db6ea02125d4a2d4ec91d382dbf98e3d9'
  file: 'LamportWallet.sol'
  line: 399
  has: 'if (recoverSigner(_hash, _signature) == signer) {'
  says: 'isValidSignature answers valid when ECDSA recovers the stored signer'
  for:
  - what
  - evidence-1
  - justification
- id: 'ecrecover'
  source: '0xe1c67b7db6ea02125d4a2d4ec91d382dbf98e3d9'
  file: 'LamportWallet.sol'
  line: 457
  has: '_signer = ecrecover('
  says: 'the recovery is plain ecrecover over a 65-byte signature'
  for:
  - what
  - evidence-1
- id: 'signer-set'
  source: '0xe1c67b7db6ea02125d4a2d4ec91d382dbf98e3d9'
  file: 'LamportWallet.sol'
  line: 383
  has: 'signer = _signer;'
  says: 'the signer is set in the constructor; no other function writes it'
  for:
  - action
  - notes
- id: 'signer'
  call: '0xe1c67b7db6ea02125d4a2d4ec91d382dbf98e3d9'
  fn: 'getSigner()(address)'
  is: '0xda31e39df3b98f0fcd4598e78278d9525c14632f'
  says: 'the wallet''s ECDSA signer'
  for:
  - what
  - evidence-2
- id: 'signer-code'
  code: '0xda31e39df3b98f0fcd4598e78278d9525c14632f'
  is: 'empty'
  says: 'the signer is a plain account, so its key is secp256k1'
  for:
  - what
  - evidence-2
- id: 'lamport-gate'
  source: '0xe1c67b7db6ea02125d4a2d4ec91d382dbf98e3d9'
  file: 'LamportWallet.sol'
  line: 2029
  has: 'keccak256(abi.encodePacked(currentpub)) == pkh,'
  says: 'execute and sendEther need the Lamport key whose hash is stored'
  for:
  - justification
  - evidence-3
- id: 'no-reuse'
  source: '0xe1c67b7db6ea02125d4a2d4ec91d382dbf98e3d9'
  file: 'LamportWallet.sol'
  line: 1976
  has: 'require(!usedPKHs[newPKH], "LamportBase: PKH already used");'
  says: 'a Lamport key hash used once is refused as the next key'
  for:
  - evidence-3
  - notes
- id: 'rotate'
  source: '0xe1c67b7db6ea02125d4a2d4ec91d382dbf98e3d9'
  file: 'LamportWallet.sol'
  line: 2042
  has: 'setPKH(nextPKH);'
  says: 'every Lamport-signed call moves the wallet to the next key'
  for:
  - evidence-3
  - notes
- id: 'failed-1'
  tx: '0x5445b0082f704f0690eef3ba98be1bb4df7e203e9099b58f9020592e6d6580c4'
  to: '0xe1c67b7db6ea02125d4a2d4ec91d382dbf98e3d9'
  ok: false
  says: 'an execute call failed at block 17,118,991'
  for:
  - notes
- id: 'recover-1'
  tx: '0x8f2900939f6b2bc92c23f49083fe1f9d63cd927467a04310b0d6f8e158b4d8a4'
  to: '0xe1c67b7db6ea02125d4a2d4ec91d382dbf98e3d9'
  ok: true
  says: 'the next call was recover, which set a new key'
  for:
  - notes
- id: 'failed-2'
  tx: '0x715ac0a381c9f085ca1359ede250076a4d31560680869786892d46f9d6c1580c'
  to: '0xe1c67b7db6ea02125d4a2d4ec91d382dbf98e3d9'
  ok: false
  says: 'a second execute call failed at block 17,120,199'
  for:
  - notes
- id: 'recover-2'
  tx: '0x875b61b128d1c7c6b31e817350604b53c06eac62002bd51d5f67b42b1b0677fd'
  to: '0xe1c67b7db6ea02125d4a2d4ec91d382dbf98e3d9'
  ok: true
  says: 'it was again followed by recover'
  for:
  - notes
sources:
- who: "parithosh:01a257b2-5f1e"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews: []
related: []
---

## What happens

This Anchor wallet moves its assets only with one-time Lamport signatures, but it answers ERC-1271 with a fixed ECDSA key. A quantum attacker who recovers that key signs messages in the wallet's name to any protocol that accepts ERC-1271, so the wallet is not fully post-quantum.

## Evidence

- [isValidSignature](https://etherscan.io/address/0xe1c67b7db6ea02125d4a2d4ec91d382dbf98e3d9#code) returns the magic value when ecrecover yields the stored signer.
- The wallet's [getSigner](https://etherscan.io/address/0xe1c67b7db6ea02125d4a2d4ec91d382dbf98e3d9#readContract) names a plain account with no code.
- [execute and sendEther](https://etherscan.io/address/0xe1c67b7db6ea02125d4a2d4ec91d382dbf98e3d9#code) need the current Lamport key and move the wallet to a new key that was never used.

## Reviewer notes

### Mechanism

LamportWallet inherits EIP1271SignatureValidation with the signer fixed in the constructor (line 383; no other write). isValidSignature (lines 393-404) compares recoverSigner, a plain ecrecover over (r, s, v) (line 457), with that signer. Assets move only through execute and sendEther, gated by onlyLamportOwner: the published key must hash to pkh (line 2029), the Lamport signature must cover the call data and the next key hash, and setPKH (line 1976) refuses a hash already used before the wallet moves to it (line 2042). So the wallet refuses to reuse a one-time key. The ECDSA key acts alone only through ERC-1271: protocols that take the wallet's contract signature (permits that call isValidSignature, signed orders, off-chain logins) accept a forged ECDSA signature.

### Checks

- eth_getCode at block 26,588,000: 6,038 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,588,000: no answer
- Sourcify/Blockscout for 0xe1c67b7db6ea02125d4a2d4ec91d382dbf98e3d9: verified, name LamportWallet
- value at block 26,588,000: 0.01 ETH + 0 priced tokens = $14
- Same verified source for all seven wallets of factory 0x5d58355aefa81aad5672dd39d6d8c73fdba237a9 (found with XATU contracts by factory, eight contracts in all with the factory); each wallet has had calls (XATU traces).
- Ruled out: an approval the ECDSA path could spend: no Approval or ApprovalForAll log names any of the seven wallets as owner (XATU logs, blocks 16,000,000 to 26,600,000).
- A failed Lamport call publishes its signature but leaves the key in place. Here both failed execute calls (blocks 17,118,991 and 17,120,199) were followed by recover, which set a new key, so no key signed twice on chain.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26588000.
- 2026-12-09: judgment written for issue #260.

### Questions

- LOW or MEDIUM? Nothing it holds can be taken through ERC-1271 today; a later approval or an ERC-1271-aware permit token would change that.
- Does the Pauli Group still run the wallet software, and should the owner move to a wallet without the ECDSA path?

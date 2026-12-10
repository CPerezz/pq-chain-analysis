---
id: arweavesmartaccount-a0b2f47c-rsa-owner-key
format: 2
title: 'Arweave smart account moves funds on one RSA-4096 owner signature'
status: candidate
severity: MEDIUM
justification: 'The owner''s RSA key is fixed in code with no other path; the owner can only move funds to a new account'
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-10
block: 26598000
contract:
  address: "0xa0b2f47cf2da7b8756ac89012db56c8617bbc62f"
  name: "ArweaveSmartAccount"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xa0b2f47cf2da7b8756ac89012db56c8617bbc62f#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: none
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: 'Move what the account holds to an account with a post-quantum signer; this account''s owner key cannot change.'
evidence_level: source
checks:
- id: owner-check
  source: "0xa0b2f47cf2da7b8756ac89012db56c8617bbc62f"
  file: src/ArweaveSmartAccount.sol
  lines: [300, 301]
  has: 'return modulus.length == 512 && sha256(modulus) == ownerId && ArweaveRSAPSS.verify(digest, rsaSignature, modulus);'
  says: 'An owner signature is an RSA-PSS signature under a 4096-bit modulus whose hash is the stored ownerId.'
  for: [what, evidence-1, justification]
- id: owner-immutable
  source: "0xa0b2f47cf2da7b8756ac89012db56c8617bbc62f"
  file: src/ArweaveSmartAccount.sol
  line: 42
  has: 'bytes32 public immutable ownerId;'
  says: 'The owner is fixed in code at deployment.'
  for: [justification, action, admin, evidence-3]
- id: execute
  source: "0xa0b2f47cf2da7b8756ac89012db56c8617bbc62f"
  file: src/ArweaveSmartAccount.sol
  lines: [136, 143]
  has: 'results = _executeCalls(calls);'
  says: 'execute runs any calls, with value, once the owner signature checks out.'
  for: [what, evidence-2]
- id: modexp
  source: "0xa0b2f47cf2da7b8756ac89012db56c8617bbc62f"
  file: src/ArweaveRSAPSS.sol
  line: 14
  has: 'address internal constant MODEXP = address(0x05);'
  says: 'The RSA check uses the modexp precompile.'
  for: [what, evidence-1]
- id: modlen
  source: "0xa0b2f47cf2da7b8756ac89012db56c8617bbc62f"
  file: src/ArweaveRSAPSS.sol
  line: 7
  has: 'uint256 internal constant MODULUS_LENGTH = 512;'
  says: 'The modulus is 512 bytes, 4096 bits.'
  for: [what, evidence-1]
- id: owner-id
  call: "0xa0b2f47cf2da7b8756ac89012db56c8617bbc62f"
  fn: ownerId()(bytes32)
  is: "0x364d660c7e3b6a8f71af9e84430f7915c59f27cb24f503f88a10e3ce4bc08d84"
  says: 'The owner''s key hash at the block.'
  for: [notes]
- id: used
  call: "0xa0b2f47cf2da7b8756ac89012db56c8617bbc62f"
  fn: nonce()(uint256)
  is: "4"
  says: 'The owner has authorised four executions.'
  for: [what, whose]
sources:
- who: "parithosh:01a257b2-46d3"
  date: 2026-12-10
  by: ai-assisted
  verdict: reported
reviews: []
related: []
---

## What happens

This smart account runs any calls its owner authorises with an RSA-PSS signature under a 4096-bit Arweave key. The key is fixed when the account is made. A quantum attacker who factors that modulus can sign calls that empty the account.

## Evidence

- [_isOwnerSignature](https://etherscan.io/address/0xa0b2f47cf2da7b8756ac89012db56c8617bbc62f#code) accepts a 4096-bit RSA-PSS signature from the key whose hash is ownerId.
- [execute](https://etherscan.io/address/0xa0b2f47cf2da7b8756ac89012db56c8617bbc62f#code) runs any calls, with value, once that signature checks out.
- [ownerId](https://etherscan.io/address/0xa0b2f47cf2da7b8756ac89012db56c8617bbc62f#code) is an immutable: no function changes the owner.

## Reviewer notes

### Mechanism

execute and invalidateNonce build an EIP-712 digest and call _isOwnerSignature (lines 289-302): profile 0 signs the digest directly, profile 1 (Wander signMessage) its sha256. Both require a 512-byte modulus whose sha256 equals the immutable ownerId, and ArweaveRSAPSS.verify, which checks the signature with modexp (address 0x05, exponent 65537) and PSS decoding. isValidSignature (ERC-1271) uses the same check. The contract has no owner setter, no proxy and no other signer: an RSA-4096 key is quantum exposure, and only the owner moving its assets to a new account protects them.

### Checks

- eth_getCode at block 26,598,000: 9,321 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,598,000: no answer
- Sourcify/Blockscout for 0xa0b2f47cf2da7b8756ac89012db56c8617bbc62f: verified, name ArweaveSmartAccount
- value at block 26,598,000: 0.00 ETH + 0 priced tokens = $0
- Found by a structlog scan of callers of the modexp precompile with a 4096-bit modulus (task #1139).

### History

- 2026-12-10: scaffolded by tools/new_finding.py at block 26598000.

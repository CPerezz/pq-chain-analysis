---
id: opacitysinglesignerresolver-d5c3748a-bls-attestation
format: 2
title: "Opacity attestations rest on BN254 BLS signatures a quantum computer forges"
status: candidate
severity: LOW
justification: "A forged operator signature records a false attestation; nothing is paid or released on it here."
category: classical-exposure
pattern: PQ-6
study:
as_of: 2026-12-08
block: 26588000
contract:
  address: "0xd5c3748ac244f8ff924bf582c3dccf6c7d815661"
  name: "OpacitySingleSignerResolver"
  project: opacity
  label:
  code: verified
  code_url: https://etherscan.io/address/0xd5c3748ac244f8ff924bf582c3dccf6c7d815661#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact:
action: "Deploy a resolver that checks post-quantum operator signatures and register a new schema that uses it."
evidence_level: source
checks:
- id: attest
  source: "0xd5c3748ac244f8ff924bf582c3dccf6c7d815661"
  file: src/OpacitySingleSignerResolver.sol
  line: 43
  has: "return pairingSuccessful && siganatureIsValid;"
  says: onAttest lets EAS record the attestation only if the BLS signature verifies; it moves no value
  for: [what, evidence-1, justification]
- id: operator
  source: "0xd5c3748ac244f8ff924bf582c3dccf6c7d815661"
  file: src/OpacitySingleSignerResolver.sol
  line: 35
  has: "address operator = blsApkRegistry.getOperatorFromPubkeyHash(BN254.hashG1Point(schema.apk));"
  says: the signing key must belong to a registered EigenLayer operator
  for: [what, evidence-1]
- id: pairing
  source: "0xd5c3748ac244f8ff924bf582c3dccf6c7d815661"
  file: lib/eigenlayer-middleware/src/libraries/BN254.sol
  line: 262
  has: "success := staticcall(pairingGas, 8, input, mul(12, 0x20), out, 0x20)"
  says: the signature check is a BN254 pairing (precompile 0x08)
  for: [what, evidence-1]
- id: only-eas
  source: "0xd5c3748ac244f8ff924bf582c3dccf6c7d815661"
  file: src/OpacitySingleSignerResolver.sol
  line: 33
  has: 'require(msg.sender == address(_eas), "OpacityResolver: Only EAS can call this function");'
  says: only EAS calls the resolver, as part of recording an attestation
  for: [what, notes]
- id: no-owner
  call: "0xd5c3748ac244f8ff924bf582c3dccf6c7d815661"
  fn: "owner()(address)"
  reverts: true
  says: the resolver has no owner function
  for: [action, notes]
- id: no-proxy
  storage: "0xd5c3748ac244f8ff924bf582c3dccf6c7d815661"
  slot: "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"
  is: 0
  says: the EIP-1967 implementation slot is empty
  for: [action, notes]
- id: team
  source: "0xd5c3748ac244f8ff924bf582c3dccf6c7d815661"
  file: src/OpacitySingleSignerResolver.sol
  line: 17
  has: "contract OpacitySingleSignerResolver is SchemaResolver {"
  says: the verified source names Opacity
  for: [notes]
sources:
- who: "parithosh:01a25a43-beea"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews: []
related: []
---

## What happens

This resolver lets the Ethereum Attestation Service record an Opacity attestation only if a registered EigenLayer
operator's BLS signature on BN254 verifies. A quantum computer recovers an operator's key from its public key and gets
false attestations recorded; nothing is paid or released here.

## Evidence

- In the [verified source](https://etherscan.io/address/0xd5c3748ac244f8ff924bf582c3dccf6c7d815661#code), onAttest looks up the operator by its BLS key and returns the result of a BN254 pairing check.

## Reviewer notes

### Mechanism

EAS calls onAttest (lines 32-44) when an attestation uses the schema this resolver guards. It decodes the message
point, the G1 and G2 keys and the signature, requires the key's operator to be registered in the EigenLayer registry
coordinator, and runs trySignatureAndApkVerification (lines 62-79): one BN254 pairing through BN254.safePairing.
Revocation is refused. The resolver has no owner and is not a proxy; the registries are fixed in the constructor.
What reads these attestations, and what it decides on them, is off this contract. Rated LOW: the check guards only a
record; nothing can be taken through it.

### Checks

- eth_getCode at block 26,588,000: 4,837 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,588,000: no answer
- Sourcify/Blockscout for 0xd5c3748ac244f8ff924bf582c3dccf6c7d815661: verified, name OpacitySingleSignerResolver
- value at block 26,588,000: 0.00 ETH + 0 priced tokens = $0
- Source lines above, from the verified source (Sourcify and Blockscout). owner() and the proxy slot at block 26,588,000.
- EAS (0xa1207f3b) called it twice, both at block 21,002,028 (XATU traces).
- Team from the contract's name (line 17): Opacity.

### Questions

- Which schema uses this resolver, and does any contract or service act on its attestations?
- Has Opacity replaced it with a newer resolver?

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26588000.
- 2026-12-09: judgment written for issue #417.

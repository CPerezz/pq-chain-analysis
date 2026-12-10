---
id: opacitysinglesignerresolver-d5c3748a-bls-attestation
format: 2
title: "Opacity attestations rest on BN254 BLS signatures a quantum computer forges"
status: confirmed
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
impact: liveness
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
  for: [notes, project]
- id: schema
  call: "0xa7b39296258348c78294f95b872b282326a97bdf"
  fn: "getSchema(bytes32)((bytes32,address,bool,string))"
  args: ["0x8c204c54e4e534dbad8642097239564211ae4631d3046207b8adc485a75e4eb2"]
  is: ["0x8c204c54e4e534dbad8642097239564211ae4631d3046207b8adc485a75e4eb2", "0xd5c3748ac244f8ff924bf582c3dccf6c7d815661", true, "uint256 msgPointX,uint256 msgPointY,uint256 apkG1X,uint256 apkG1Y,uint256 apkG2X0,uint256 apkG2X1,uint256 apkG2Y0,uint256 apkG2Y1,uint256 sigmaX,uint256 sigmaY"]
  says: the EAS schema registry names this resolver for exactly one registered schema
  for: [what, notes]
sources:
- who: "parithosh:01a25a43-beea"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews:
- who: "CPerezz:01a25132, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: BN254 BLS check settled: onAttest line 35 requires a registered operator key, line 43 returns the pairing result (BN254.sol:262); EAS-only, no owner, no proxy"
  claims: "06e0ba80f6c0caa86764b16c0644d9716e9d92ba8d85c0e739a112b31268f330"
- who: "qu0b:coord-20261209, DeepSeek"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: `project: opacity` is now backed by the existing `team` source check (line 17: \"contract OpacitySingleSignerResolver is SchemaResolver {\"), which re-runs ok at the block."
  claims: "ae9830d06a3ae2d0cf80602dd65fc0d57dd9d40a048702419b7e900ba990373a"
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
What reads these attestations, and what it decides on them, is off this contract: EAS recorded this schema's one
known attestation at block 21,002,028. The resolver has no owner and is not a proxy; the registries are fixed in
the constructor. Rated LOW: the check guards only a record; nothing can be taken through it.

### Checks

- eth_getCode at block 26,588,000: 4,837 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,588,000: no answer
- Sourcify/Blockscout for 0xd5c3748ac244f8ff924bf582c3dccf6c7d815661: verified, name OpacitySingleSignerResolver
- value at block 26,588,000: 0.00 ETH + 0 priced tokens = $0
- Source lines above, from the verified source (Sourcify and Blockscout). owner() and the proxy slot at block 26,588,000.
- EAS (0xa1207f3b) called it once, at block 21,002,028 (XATU traces).
- Team from the contract's name (line 17): Opacity.

### History

- 2026-12-09: team name checked for #926: `project` is now backed by the source check quoted above.
- 2026-12-09: scaffolded by tools/new_finding.py at block 26588000.
- 2026-12-09: judgment written for issue #417.
- 2026-12-09: second reading: the operator lookup and BN254 pairing check, and the schema registry entry naming
  this resolver for its one schema. Rated LOW at step 3 of the quantum-exposure table (the check guards only a
  record through which nothing can be taken).

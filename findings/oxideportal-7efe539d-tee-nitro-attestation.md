---
id: oxideportal-7efe539d-tee-nitro-attestation
format: 2
title: Oxide's L1 bridge trusts AWS Nitro to admit the key that pays withdrawals
status: confirmed
severity: MEDIUM
justification: The Nitro trust root is immutable here; only a new portal that users move to can change it.
category: quantum-exposure
pattern: PQ-32
study:
as_of: 2026-12-10
block: 26598000
contract:
  address: "0x7efe539d2b317f1bc206dc0913253f6cb9a8ecc6"
  name: "OxidePortal"
  project: oxide
  label:
  code: verified
  code_url: https://etherscan.io/address/0x7efe539d2b317f1bc206dc0913253f6cb9a8ecc6#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x8c5ee3f90ca6d24ed2e2c1817f0caee89e521601"
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: Deploy a portal that does not trust AWS Nitro attestation, and have depositors withdraw through it instead of this one.
evidence_level: source
checks:
- id: "project-oxide"
  source: "0x7efe539d2b317f1bc206dc0913253f6cb9a8ecc6"
  file: "src/core/OxidePortal.sol"
  line: 32
  has: "contract OxidePortal is"
  says: "the verified source is Oxide's OxidePortal"
  for: [project]
- id: "cert-manager"
  call: "0x7efe539d2b317f1bc206dc0913253f6cb9a8ecc6"
  fn: "TEE_CERT_MANAGER()(address)"
  is: "0xdfe52fd98aa0cc8ce7778a2b00ac7b7dc9595875"
  says: "the portal's trusted AWS Nitro certificate cache"
  for: [what, evidence-1]
- id: "nitro-validator"
  call: "0x7efe539d2b317f1bc206dc0913253f6cb9a8ecc6"
  fn: "TEE_NITRO_VALIDATOR()(address)"
  is: "0x0119bc52a09ac6e7998378badc16d0e9a866be56"
  says: "the portal's trusted AWS Nitro attestation validator"
  for: [what, evidence-1]
- id: "root-ca"
  source: "0xdfe52fd98aa0cc8ce7778a2b00ac7b7dc9595875"
  file: "src/core/lib/CertManager.sol"
  line: 20
  has: "bytes32 public constant ROOT_CA_CERT_HASH = 0x311d96fcd5c5e0ccf72ef548e2ea7d4c0cd53ad7c4cc49e67471aed41d61f185;"
  says: "the certificate cache pins AWS Nitro's root CA certificate"
  for: [what, evidence-1]
- id: "cert-sig"
  source: "0xdfe52fd98aa0cc8ce7778a2b00ac7b7dc9595875"
  file: "src/core/lib/CertManager.sol"
  line: 281
  has: "require(ECDSA384Jacobian.verify(params, hash, sig, pubKey), \"invalid sig\");"
  says: "each certificate in the chain is checked by an ECDSA P-384 signature from its issuer"
  for: [what, evidence-1]
- id: "curve"
  source: "0xdfe52fd98aa0cc8ce7778a2b00ac7b7dc9595875"
  file: "lib/nitro-validator/src/ECDSA384Curve.sol"
  line: 7
  has: "// ECDSA384 curve parameters (NIST P-384)"
  says: "the curve of every signature in the chain is NIST P-384"
  for: [what]
- id: "attestation-sig"
  source: "0x0119bc52a09ac6e7998378badc16d0e9a866be56"
  file: "src/core/lib/NitroValidator.sol"
  lines: [185, 186]
  has: "bytes memory hash = Sha2Ext.sha384(attestationTbs, 0, attestationTbs.length); _verifySignature(parent.pubKey, hash, signature);"
  says: "the enclave's attestation document is checked against the chain's leaf key, the same P-384 ECDSA"
  for: [what, evidence-1]
- id: "register"
  source: "0x7efe539d2b317f1bc206dc0913253f6cb9a8ecc6"
  file: "src/core/lib/TEERegistrationLib.sol"
  line: 193
  has: "function registerTee("
  says: "the portal's TEE registration goes through the attestation check"
  for: [what]
- id: "assert-active"
  source: "0x7efe539d2b317f1bc206dc0913253f6cb9a8ecc6"
  file: "src/core/OxidePortal.sol"
  line: 749
  has: "function _assertTeeActive(address _tee) internal view {"
  says: "a withdrawal's recovered signer must be an admitted TEE key"
  for: [what, evidence-2]
- id: "withdraw-recover"
  source: "0x7efe539d2b317f1bc206dc0913253f6cb9a8ecc6"
  file: "src/core/OxidePortal.sol"
  line: 787
  has: "address signer = ECDSA.recover(finalDigest, _teeSignature);"
  says: "a withdrawal is released once an admitted TEE key's signature over it checks out"
  for: [what, evidence-2, justification]
- id: "underlying"
  call: "0x7efe539d2b317f1bc206dc0913253f6cb9a8ecc6"
  fn: "UNDERLYING()(address)"
  is: "0x6b175474e89094c44da98b954eedeac495271d0f"
  says: "the token the portal escrows"
  for: [notes]
- id: "owner"
  call: "0x7efe539d2b317f1bc206dc0913253f6cb9a8ecc6"
  fn: "owner()(address)"
  is: "0x8c5ee3f90ca6d24ed2e2c1817f0caee89e521601"
  says: "the portal's owner"
  for: [notes, justification]
- id: "immutable-trust"
  source: "0x7efe539d2b317f1bc206dc0913253f6cb9a8ecc6"
  file: "src/core/OxidePortal.sol"
  lines: [49, 50]
  has: "ICertManager public immutable TEE_CERT_MANAGER; INitroValidator public immutable TEE_NITRO_VALIDATOR;"
  says: "the certificate cache and the attestation validator are immutables, set once at deployment"
  for: [justification, action, notes]
sources:
- who: "casparschwa:T-01a25f50-1b78-7271-be26-94dccc8332eb"
  date: 2026-12-10
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check re-ran ok at block 26598000: withdrawals need a signature by a TEE key admitted through an AWS Nitro attestation checked with P-384 ECDSA against a pinned root; registerTee is permissionless once the PCR0 is approved; trust root immutable, no owner: PQ-32, MEDIUM like the carded sibling."
  claims: "dfb51adb8e13672e807f682db62250bdf7f670c96b026ac4f9307e118629a66e"
related: []
---

## What happens

This bridge pays withdrawals only on a TEE key admitted through an AWS Nitro attestation, checked with P-384 ECDSA against a pinned root. A quantum attacker forging that root can attest its own signer and drain what is escrowed here.

## Evidence

- [CertManager](https://etherscan.io/address/0xdfe52fd98aa0cc8ce7778a2b00ac7b7dc9595875#code) chains every certificate to a pinned AWS root with ECDSA P-384, and [NitroValidator](https://etherscan.io/address/0x0119bc52a09ac6e7998378badc16d0e9a866be56#code) checks the enclave's attestation the same way.
- [Withdrawals](https://etherscan.io/address/0x7efe539d2b317f1bc206dc0913253f6cb9a8ecc6#code) recover the signer of a TEE signature and require it to be an admitted key before releasing funds.

## Reviewer notes

### Mechanism

registerTee (TEERegistrationLib.sol:193) asks the NitroValidator 0x0119bc52 to parse the CBOR attestation, chain its certificates through the CertManager 0xdfe52fd9 up to AWS's pinned root (all ECDSA over NIST P-384) and check the document's COSE signature the same way. Once the owner has approved the enclave measurement (PCR0), the attested key becomes a TEE binding. Withdrawals recover an ECDSA signer and require it to be bound (_assertTeeActive, OxidePortal.sol:749). TEE_CERT_MANAGER and TEE_NITRO_VALIDATOR are immutables. A quantum computer that recovers AWS's root or an intermediate P-384 key signs an attestation naming its own key, with any measurement the portal approved, and then signs withdrawals.

### Checks

- eth_getCode at block 26,598,000: 20,286 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,598,000: 0x8c5ee3f90ca6d24ed2e2c1817f0caee89e521601
- Sourcify/Blockscout for 0x7efe539d2b317f1bc206dc0913253f6cb9a8ecc6: verified, name OxidePortal
- value at block 26,598,000: 0.00 ETH + 0 priced tokens = $0

- Same code as the confirmed card oxideportal-df410ad4-tee-nitro-attestation; this is another OxidePortal deployment, found by the scan of #1140 (P-384 constants in runtime code, then the contracts that embed the CertManager and NitroValidator addresses).
- The owner at the block is 0x8c5ee3f90ca6d24ed2e2c1817f0caee89e521601 (owner check); the certificate cache and the validator are immutables (immutable-trust), so no owner action replaces them.

### History

- 2026-12-10: scaffolded by tools/new_finding.py at block 26598000.
- 2026-12-10: judgment written for issue #1140.

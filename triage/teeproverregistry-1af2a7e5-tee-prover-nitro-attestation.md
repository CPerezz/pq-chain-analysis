---
id: teeproverregistry-1af2a7e5-tee-prover-nitro-attestation
format: 2
title: TEE prover registry admits signers through AWS Nitro's P-384 chain
status: candidate
severity:
justification:
category: quantum-exposure
pattern: PQ-32
study:
as_of: 2026-12-10
block: 26598000
contract:
  address: "0x1af2a7e537de2ee795de5b8bfbb1ad0dd513a5aa"
  name: "TEEProverRegistry"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x1af2a7e537de2ee795de5b8bfbb1ad0dd513a5aa#code
  proxy_of: "0x1d8728cabc8bc022005dd08d02a749b8a32af440"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0x0475cbcaebd9ce8afa5025828d5b98dfb67e059e"
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action:
evidence_level: source
checks:
- id: "nitro-validator"
  call: "0x1af2a7e537de2ee795de5b8bfbb1ad0dd513a5aa"
  fn: "NITRO_VALIDATOR()(address)"
  is: "0x47c1ab20fac92c789d9e5708d06641c79b03c460"
  says: "the registry's AWS Nitro attestation validator"
  for: [what, evidence-1]
- id: "validate"
  source: "0x1d8728cabc8bc022005dd08d02a749b8a32af440"
  file: "src/L1/proofs/tee/TEEProverRegistry.sol"
  line: 164
  has: "INitroValidator.Ptrs memory ptrs = NITRO_VALIDATOR.validateAttestationWithHints(tbs, signature, hints);"
  says: "registerSigner admits a signer only through the Nitro attestation check"
  for: [what, evidence-1]
- id: "register"
  source: "0x1d8728cabc8bc022005dd08d02a749b8a32af440"
  file: "src/L1/proofs/tee/TEEProverRegistry.sol"
  lines: [187, 189]
  has: "address enclaveAddress = address(uint160(uint256(publicKeyHash))); isRegisteredSigner[enclaveAddress] = true;"
  says: "the key named in the attestation becomes a registered signer"
  for: [what, evidence-2]
- id: "root-ca"
  source: "0x7227d8c477cd0a9ec1446a19b1fcf940ba3fba17"
  file: "src/CertManager.sol"
  line: 41
  has: "bytes32 public constant ROOT_CA_CERT_HASH = 0x311d96fcd5c5e0ccf72ef548e2ea7d4c0cd53ad7c4cc49e67471aed41d61f185;"
  says: "the certificate cache pins AWS Nitro's root CA certificate"
  for: [what]
- id: "attestation-sig"
  source: "0x47c1ab20fac92c789d9e5708d06641c79b03c460"
  file: "src/NitroValidator.sol"
  lines: [164, 166]
  has: "p384Verifier.verifyP384SignatureWithHints(hash, signature, leafCert.pubKey, attestationSigHints),"
  says: "the attestation is checked with P-384 ECDSA against the chain's leaf key"
  for: [what, evidence-1]
- id: "factory"
  call: "0x1af2a7e537de2ee795de5b8bfbb1ad0dd513a5aa"
  fn: "DISPUTE_GAME_FACTORY()(address)"
  is: "0x43edb88c4b80fdd2adff2412a7bebf9df42cb40e"
  says: "the dispute game factory whose games consult this registry"
  for: [notes]
sources:
- who: "casparschwa:T-01a25f50-1b78-7271-be26-94dccc8332eb"
  date: 2026-12-10
  by: ai-assisted
  verdict: reported
reviews: []
related: []
---

## What happens

This registry admits a TEE prover's signing key once an AWS Nitro attestation, checked with P-384 ECDSA against a pinned root, names it. A quantum attacker forging that root can have its own key admitted as a prover for the chain's dispute games.

## Evidence

- [registerSigner](https://etherscan.io/address/0x1d8728cabc8bc022005dd08d02a749b8a32af440#code) admits a key only through the [NitroValidator](https://etherscan.io/address/0x47c1ab20fac92c789d9e5708d06641c79b03c460#code), which checks the attestation with P-384 ECDSA.
- The key the attestation names becomes a [registered signer](https://etherscan.io/address/0x1d8728cabc8bc022005dd08d02a749b8a32af440#code) for the dispute games' TEE proofs.

## Reviewer notes

### Mechanism

registerSigner (owner or manager only) passes the attestation to NITRO_VALIDATOR.validateAttestationWithHints, which walks the cached certificate chain to AWS's pinned root and checks the document's P-384 signature, then registers the address of the attested public key with its PCR0. TEEVerifier checks that PCR0 against the AggregateVerifier's image hash when a proof is submitted.

### Checks

- eth_getCode at block 26,598,000: 1,658 bytes
- EIP-1967 implementation slot at block 26,598,000: 0x1d8728cabc8bc022005dd08d02a749b8a32af440
- EIP-1967 admin slot at block 26,598,000: 0x0475cbcaebd9ce8afa5025828d5b98dfb67e059e
- Sourcify/Blockscout for 0x1af2a7e537de2ee795de5b8bfbb1ad0dd513a5aa: verified, name Proxy
- Sourcify/Blockscout for 0x1d8728cabc8bc022005dd08d02a749b8a32af440: verified, name TEEProverRegistry
- value at block 26,598,000: 0.00 ETH + 0 priced tokens = $0

- Found by the scan of #1140: P-384 constants in runtime code, then the contracts that embed the NitroValidator address, then the EIP-1967 Upgraded log naming the implementation.

### History

- 2026-12-10: scaffolded by tools/new_finding.py at block 26598000.
- 2026-12-10: judgment written for issue #1140.
- 2026-12-10: reviewed for #1233 by parithosh:01a257b2-46d3 (Claude): the two questions answered below; severity left open.

### Questions

- Severity, now that both questions are answered (#1233). registerSigner is onlyOwnerOrManager: at block 26,598,000 the owner is a 3-of-6 Safe (0x98550547) and the manager an account with no code that has sent 1,099 transactions (0xd87488db), so a forged Nitro attestation still needs one of them to submit it. The TEEVerifier (0x1fba0c57) accepts a proof signed by any registered signer, and the AggregateVerifier (source at 0x25bc6cc6) needs one proof (PROOF_THRESHOLD = 1): a TEE proof alone resolves a game after its delay unless someone challenges it with a ZK proof, which makes the challenger win. Is that one forgeable path, gated by a trusted submitter and a ZK challenge window, LOW or MEDIUM?

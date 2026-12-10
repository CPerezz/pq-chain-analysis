---
id: oxideportal-cb99c58f-tee-nitro-attestation
format: 2
title: 'Oxide bridge pays withdrawals on keys admitted by AWS Nitro attestation'
status: confirmed
severity: MEDIUM
justification: 'TEE keys from a P-384 attestation sign every payout; nothing here can change them, so only a new portal fixes it'
category: quantum-exposure
pattern: PQ-32
study:
as_of: 2026-12-10
block: 26598000
contract:
  address: "0xcb99c58fe81ae6b2cb4835e46f7b703745879042"
  name: "OxidePortal"
  project: oxide
  label:
  code: verified
  code_url: https://etherscan.io/address/0xcb99c58fe81ae6b2cb4835e46f7b703745879042#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: none
value:
  usd: 97658
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: 'Deploy a portal that does not trust AWS Nitro attestation, and have depositors withdraw through it instead of this one.'
evidence_level: source
checks:
- id: decl
  source: "0xcb99c58fe81ae6b2cb4835e46f7b703745879042"
  file: src/core/OxidePortal.sol
  line: 25
  has: 'contract OxidePortal is Caps, ReentrancyGuardTransient, IOxidePortal {'
  says: 'Oxide''s OxidePortal inherits no owner or upgrade logic.'
  for: [project, upgradeable, admin, justification, action]
- id: registry
  call: "0xcb99c58fe81ae6b2cb4835e46f7b703745879042"
  fn: TEE_REGISTRY()(address)
  is: "0x8b705c3519169f29850d156574ec377b686bd9cd"
  says: 'The portal trusts the TEE keys of this registry, fixed at deployment.'
  for: [what, evidence-1, upgradeable]
- id: reg-decl
  source: "0x8b705c3519169f29850d156574ec377b686bd9cd"
  file: src/core/TeeRegistry.sol
  line: 14
  has: 'contract TeeRegistry is ITeeRegistry {'
  says: 'The registry has no owner either.'
  for: [admin, justification]
- id: cert-manager
  call: "0x8b705c3519169f29850d156574ec377b686bd9cd"
  fn: TEE_CERT_MANAGER()(address)
  is: "0xe3dddf3d4b624f49b4ceb81807338cca14f5dd86"
  says: 'The registry''s AWS Nitro certificate cache.'
  for: [what, evidence-1]
- id: nitro-validator
  call: "0x8b705c3519169f29850d156574ec377b686bd9cd"
  fn: TEE_NITRO_VALIDATOR()(address)
  is: "0x13114c5c847a414d20755dbc2ecbe00cc98039df"
  says: 'The registry''s AWS Nitro attestation validator.'
  for: [what, evidence-1]
- id: register
  source: "0x8b705c3519169f29850d156574ec377b686bd9cd"
  file: src/core/TeeRegistry.sol
  lines: [117, 121]
  has: 'require(pcr0Hash == PCR0_HASH, Errors.TEERegistration__UnapprovedTEEPcr0(pcr0Hash)); (key, index) = _recordTee(keys);'
  says: 'registerTee admits a key whose Nitro attestation passes and names the pinned enclave measurement.'
  for: [what, evidence-1]
- id: root-ca
  source: "0xe3dddf3d4b624f49b4ceb81807338cca14f5dd86"
  file: src/core/lib/CertManager.sol
  line: 20
  has: 'bytes32 public constant ROOT_CA_CERT_HASH = 0x311d96fcd5c5e0ccf72ef548e2ea7d4c0cd53ad7c4cc49e67471aed41d61f185;'
  says: 'The certificate cache pins AWS Nitro''s root certificate.'
  for: [what, evidence-1]
- id: cert-sig
  source: "0xe3dddf3d4b624f49b4ceb81807338cca14f5dd86"
  file: src/core/lib/CertManager.sol
  line: 281
  has: 'require(ECDSA384Jacobian.verify(params, hash, sig, pubKey), "invalid sig");'
  says: 'Each certificate up to that root is checked with ECDSA P-384.'
  for: [what, evidence-1]
- id: att-sig
  source: "0x13114c5c847a414d20755dbc2ecbe00cc98039df"
  file: src/core/lib/NitroValidator.sol
  line: 246
  has: 'require(ECDSA384Jacobian.verify(params, hash, sig, pubKey), "invalid sig");'
  says: 'The attestation document itself is checked with ECDSA P-384.'
  for: [what, evidence-1]
- id: tee-gate
  source: "0xcb99c58fe81ae6b2cb4835e46f7b703745879042"
  file: src/core/OxidePortal.sol
  lines: [469, 470]
  has: 'address signer = ECDSA.recover(finalDigest, _teeSignature); _assertTeeRegistered(signer);'
  says: 'A withdrawal needs a signature from a key the registry admitted.'
  for: [what, evidence-2]
- id: outbox
  source: "0xcb99c58fe81ae6b2cb4835e46f7b703745879042"
  file: src/core/OxidePortal.sol
  lines: [145, 153]
  has: 'OUTBOX.consume(message, Epoch.wrap(_args.epochNumber), _args.numCheckpointsInEpoch, _args.leafIndex, _args.path);'
  says: 'withdraw also needs the message in a proven checkpoint before it pays the executor.'
  for: [what, evidence-2, justification]
- id: rollup
  call: "0xcb99c58fe81ae6b2cb4835e46f7b703745879042"
  fn: ROLLUP()(address)
  is: "0xe37a2663cc9c119ba41572c40fab0bbb23a5402f"
  says: 'The portal reads proven checkpoints from this rollup.'
  for: [notes]
- id: epoch-verifier
  call: "0xe37a2663cc9c119ba41572c40fab0bbb23a5402f"
  fn: getEpochProofVerifier()(address)
  is: "0x09ae3b0362bcce6e447ce4130c4963630b5a67db"
  says: 'The rollup checks its epoch proofs with this verifier.'
  for: [notes]
- id: bn254
  bytecode: "0x09ae3b0362bcce6e447ce4130c4963630b5a67db"
  has: "30644e72e131a029b85045b68181585d2833e84879b9709143e1f593f0000001"
  says: 'The verifier embeds the BN254 field modulus, so the rollup proof is a BN254 SNARK.'
  for: [notes]
- id: refund-proof
  source: "0xcb99c58fe81ae6b2cb4835e46f7b703745879042"
  file: src/core/OxidePortal.sol
  lines: [241, 249]
  has: 'FROZEN_NOTES_REFUND_VERIFIER.verify(_args.proof, publicInputs)'
  says: 'A frozen-notes refund needs both the TEE signature and a ZK proof.'
  for: [notes]
- id: underlying
  call: "0xcb99c58fe81ae6b2cb4835e46f7b703745879042"
  fn: UNDERLYING()(address)
  is: "0x6b175474e89094c44da98b954eedeac495271d0f"
  says: 'The portal escrows depositors'' DAI.'
  for: [whose, notes]
sources:
- who: "parithosh:01a257b2-46d3"
  date: 2026-12-10
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a260aa-5132-7349-92a2-6149216cbec7, DeepSeek"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every payout recovers a signer and requires a registered TEE key whose Nitro P-384 attestation chains to a pinned AWS root; the portal and registry have no owner, and the root is immutable."
  claims: "65ddca87b619bc40c7961b28a6fcbe5625a56203bb89c1a3639ab32da60d971d"
related:
- oxideportal-cb99c58f-rotate-signer-before-migrating
- oxideportal-cb99c58f-sender-gas-limits
---

## What happens

This bridge escrows depositors' DAI and pays a withdrawal or refund only with a signature from a TEE key admitted through an AWS Nitro attestation, checked with P-384 ECDSA against a pinned root. A quantum attacker forging that chain can admit its own key. Nothing here can change that root.

## Evidence

- [registerTee](https://etherscan.io/address/0x8b705c3519169f29850d156574ec377b686bd9cd#code) admits a key once [NitroValidator](https://etherscan.io/address/0x13114c5c847a414d20755dbc2ecbe00cc98039df#code) and [CertManager](https://etherscan.io/address/0xe3dddf3d4b624f49b4ceb81807338cca14f5dd86#code) check its attestation with P-384 ECDSA.
- [withdraw](https://etherscan.io/address/0xcb99c58fe81ae6b2cb4835e46f7b703745879042#code) pays only on a signature from an admitted key, beside a message in a proven rollup checkpoint.

## Reviewer notes

### Mechanism

TeeRegistry.registerTee (lines 106-122) calls TEERegistrationLib.validateAttestation, which has NitroValidator parse the attestation document, chain its certificates through CertManager to AWS's pinned root (CertManager.sol line 20) and check every signature with ECDSA384Jacobian (P-384). The PCR0 must equal the registry's immutable PCR0_HASH; the key is then recorded and sent to L2. The portal's withdraw (lines 127-158) requires the message in a proven checkpoint (OUTBOX.consume) and a secp256k1 signature from a registered TEE key (lines 459-471); refunds after a freeze need a registered key's signature and a ZK proof, and the prover-claim path the same signature. So the TEE key is one of two factors on each path; the other is the rollup's or the refund circuit's proof. The checkpoint a withdrawal proves against is advanced by the rollup's epoch proof, which the verifier at 0x09ae3b… checks; that verifier embeds the BN254 field modulus, so a quantum computer forges the checkpoint proof too, and the TEE key is then the only remaining check on a withdrawal. A quantum attacker who recovers an AWS P-384 key can attest a key of its own, and with the other proof forged drain the escrow up to the transaction and rate caps. The portal and the registry have no owner and hold their trust roots as immutables; this portal family differs from the older one (per-portal bindings, whose owner where set approves the measurement) by its shared TeeRegistry.

### Checks

- eth_getCode at block 26,598,000: 15,648 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no upgradeTo, upgradeToAndCall or upgrade selector; the contract inherits no upgrade logic
- owner() and admin() at block 26,598,000: no answer
- Sourcify/Blockscout for 0xcb99c58fe81ae6b2cb4835e46f7b703745879042: verified, name OxidePortal
- value at block 26,598,000: 0.00 ETH + 1 priced token = $97,658
- Found by a trace scan of callers of the Nitro certificate cache and validator (task #1224); the three portals that use this registry were not among the OxidePortal copies #1140 filed.

### History

- 2026-12-10: scaffolded by tools/new_finding.py at block 26598000.
- 2026-12-10: confirmed at block 26,598,000; the open question resolved: the rollup's epoch proof verifier embeds the BN254 field modulus, so the checkpoint proof is forgeable too.

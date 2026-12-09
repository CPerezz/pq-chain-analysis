---
id: contract-37da4476-bls-snapshot
format: 2
title: "AliceNet snapshots accept a BN254 group signature a quantum computer forges"
status: candidate
severity: MEDIUM
justification: "The validators' group key forged, any side-chain snapshot passes; only the factory's upgrade changes the check."
category: classical-exposure
pattern: PQ-6
study:
as_of: 2026-12-08
block: 26588000
contract:
  address: "0x37da447600e2e005f8fcc3fb31d37bd9eaf8fd4d"
  name:
  project: alicenet
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x37da447600e2e005f8fcc3fb31d37bd9eaf8fd4d#code
  proxy_of:
  copies: 1
  family:
  upgradeable:
  admin:
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact:
action: "Upgrade the snapshots contract through the AliceNet factory to a post-quantum attestation before anything relies on it again."
evidence_level: source
checks:
- id: snapshot
  source: "0x91ca6781f5e7699ec534d5785a751e4c4caf27ca"
  file: "contracts/Snapshots.sol"
  line: 55
  has: "function snapshot("
  says: "validators submit snapshots here"
  for: [what, evidence-1]
- id: validators
  source: "0x91ca6781f5e7699ec534d5785a751e4c4caf27ca"
  file: "contracts/Snapshots.sol"
  line: 59
  has: "IValidatorPool(_validatorPoolAddress()).isValidator(msg.sender)"
  says: "only a validator may submit one"
  for: [what, notes]
- id: master-key
  source: "0x91ca6781f5e7699ec534d5785a751e4c4caf27ca"
  file: "contracts/Snapshots.sol"
  line: 334
  has: "getMasterPublicKeyHash()"
  says: "the signing key must be the master key the distributed key generation published"
  for: [what, evidence-1]
- id: verify
  source: "0x91ca6781f5e7699ec534d5785a751e4c4caf27ca"
  file: "contracts/Snapshots.sol"
  line: 344
  has: "CryptoLibrary.verifySignatureASM("
  says: "the group signature over the block claims must verify against that key"
  for: [what, evidence-1]
- id: pairing
  source: "0x91ca6781f5e7699ec534d5785a751e4c4caf27ca"
  file: "contracts/libraries/math/CryptoLibrary.sol"
  line: 412
  has: "let success := staticcall(gas(), 0x08, ptr, 384, ptr, 32)"
  says: "the signature check is a BN254 pairing, precompile 0x08"
  for: [what, evidence-1]
- id: store
  source: "0x91ca6781f5e7699ec534d5785a751e4c4caf27ca"
  file: "contracts/Snapshots.sol"
  line: 89
  has: "Snapshot(block.number, blockClaims)"
  says: "a verified snapshot is stored"
  for: [what, evidence-1]
- id: factory
  bytecode: "0x37da447600e2e005f8fcc3fb31d37bd9eaf8fd4d"
  has: "b6715606667f3b1164bced93faa030ceeffe7cb1"
  says: "the proxy's code holds the AliceNet factory's address"
  for: [evidence-2, justification, action]
- id: upgrade-gate
  bytecode: "0x37da447600e2e005f8fcc3fb31d37bd9eaf8fd4d"
  has: "ca11c0de"
  says: "and the upgrade call the proxy accepts only from that factory"
  for: [evidence-2, justification, action]
- id: team
  source: "0x91ca6781f5e7699ec534d5785a751e4c4caf27ca"
  file: "contracts/Snapshots.sol"
  line: 219
  has: "function getAliceNetHeightFromSnapshot("
  says: "the source names AliceNet"
  for: [notes]
- id: impl
  call: "0x37da447600e2e005f8fcc3fb31d37bd9eaf8fd4d"
  fn: "getImplementationAddress()(address)"
  is: "0x91ca6781f5e7699ec534d5785a751e4c4caf27ca"
  says: "the proxy's implementation getter returns this implementation"
  for: [evidence-1, evidence-2]
- id: taken
  logs: "0x37da447600e2e005f8fcc3fb31d37bd9eaf8fd4d"
  topic: "0x709e2f13a448a6bdef51a1fcadf45303dee0b6bff5bdf628829f401b019b7e9b"
  from: 15500000
  to: 15500600
  min: 1
  says: "snapshots were taken here"
  for: [notes]
sources:
- who: "parithosh:01a25a43-beea"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews: []
related: [contract-59bfef35-bls-snapshot, contract-c3eb46d9-bls-snapshot, contract-20c633b5-bls-snapshot, contract-4c6ecbc9-bls-snapshot, contract-97d26142-bls-snapshot]
---

## What happens

This AliceNet contract records side-chain snapshots: a validator submits block claims with the validators' group BLS signature, checked by a BN254 pairing against the master key their key generation published. A quantum computer recovers the group secret from that key and signs any snapshot.

## Evidence

- In the [verified implementation](https://etherscan.io/address/0x91ca6781f5e7699ec534d5785a751e4c4caf27ca#code), snapshot checks the group signature against the master key's hash and stores the block claims.
- The [proxy's code](https://etherscan.io/address/0x37da447600e2e005f8fcc3fb31d37bd9eaf8fd4d#code) delegates to that implementation and accepts an upgrade only from the AliceNet factory.

## Reviewer notes

### Mechanism

The proxy (unverified) delegates to 0x91ca6781 and takes a new implementation only from the factory 0xb6715606 named in its code. snapshot (55) lets a validator (59) submit block claims with a group signature; the signer's key must hash to ETHDKG's master public key (334), the signature must pass verifySignatureASM (344, pairing precompile 0x08) and the claims are stored (89). The master key is a BN254 G2 point on chain, so a quantum computer recovers the group secret and signs any claims; a validator could then record a false side-chain state. The fix is an upgrade by the factory's owner: MEDIUM.

### Checks

- eth_getCode at block 26,588,000: 455 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,588,000: no answer
- Sourcify/Blockscout for 0x37da447600e2e005f8fcc3fb31d37bd9eaf8fd4d: not verified
- value at block 26,588,000: 0.00 ETH + 0 priced tokens = $0
- Proxy code at block 26,588,000 (disassembled): the factory address, the 0xca11c0de upgrade call, and the implementation getter; source lines from the verified implementation.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26588000.
- 2026-12-09: judgment written for issue #419.

### Questions

- What reads these snapshots, and what it releases on them, is not established, so impact is left empty.
- Who owns the AliceNet factory that can upgrade this proxy, and whether this deployment is retired.

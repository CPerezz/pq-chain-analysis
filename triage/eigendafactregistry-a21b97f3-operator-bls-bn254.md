---
id: eigendafactregistry-a21b97f3-operator-bls-bn254
format: 2
title: "EigenDA fact registry proves blobs on BN254 quorum records quantum can forge"
status: candidate
severity: MEDIUM
justification: "Forged operator keys let anyone register a blob fact as proved; the registry is fixed, so users must move."
category: classical-exposure
pattern: PQ-6
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0xa21b97f3de1154246ca352866b5f490fbe64effa"
  name: "EigenDAFactRegistry"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xa21b97f3de1154246ca352866b5f490fbe64effa#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: "Verify a post-quantum aggregate certificate instead of the BN254 quorum check, through an upgrade or a new deployment."
evidence_level: source
checks:
- id: entry
  source: '0xa21b97f3de1154246ca352866b5f490fbe64effa'
  file: src/facts/da/EigenDAFactRegistry.sol
  line: 26
  has: ) external {
  says: verifyBlobs has no modifier
  for:
  - what
  - evidence-1
- id: record
  source: '0xa21b97f3de1154246ca352866b5f490fbe64effa'
  file: src/facts/da/EigenDAFactRegistry.sol
  line: 44
  has: _registeredFact[fact] = T.FactState.FINALIZED_PROVED;
  says: it registers the fact as proved
  for:
  - what
  - evidence-1
- id: batch
  source: '0xa21b97f3de1154246ca352866b5f490fbe64effa'
  file: src/dep/eigenda/EigenDARollupUtils.sol
  line: 69
  has: eigenDAServiceManager.batchIdToBatchMetadataHash(blobVerificationProof.batchId)
  says: each blob must match the batch the ServiceManager stored
  for:
  - what
  - evidence-1
- id: fixed
  source: '0xa21b97f3de1154246ca352866b5f490fbe64effa'
  file: src/facts/da/EigenDAFactRegistry.sol
  line: 11
  has: address public immutable EIGENDA_SERVICE_MANAGER;
  says: the ServiceManager is immutable
  for:
  - evidence-2
  - justification
  - action
- id: sm
  call: '0xa21b97f3de1154246ca352866b5f490fbe64effa'
  fn: EIGENDA_SERVICE_MANAGER()(address)
  is: '0x870679e138bcdf293b7ff14dd44b70fc97e12fc0'
  says: it reads EigenDA's ServiceManager 0x870679e1
  for:
  - what
  - evidence-2
sources:
- who: "parithosh:01a257b2-5f1e"
  date: 2026-12-11
  by: ai-assisted
  verdict: reported
reviews: []
related: []
---

## What happens

Anyone can call verifyBlobs here: it checks each blob against the batch EigenDA's ServiceManager stored after its BN254 BLS quorum check, then registers the blobs' commitment as FINALIZED_PROVED. Forged operator keys get a batch stored, and its blobs registered, for data nobody holds.

## Evidence

- [verifyBlobs](https://etherscan.io/address/0xa21b97f3de1154246ca352866b5f490fbe64effa#code) checks each blob against the ServiceManager's stored batch and marks the fact proved.
- Its [ServiceManager](https://etherscan.io/address/0x870679e138bcdf293b7ff14dd44b70fc97e12fc0#code) is fixed in this contract.

## Reviewer notes

### Mechanism

verifyBlobs (EigenDAFactRegistry.sol lines 23-45) checks each blob with EigenDARollupUtils.verifyBlob, which compares it with batchIdToBatchMetadataHash of the ServiceManager (EigenDARollupUtils.sol line 69), and stores the sha256 of their commitments as FINALIZED_PROVED (line 44). The ServiceManager stores a batch only after its BN254 quorum check, which is its own card.

### Checks

- Path state: open (no modifier), idle: XATU's traces show its last calls at block 21,080,565, by 0x42d0227d (a MultiFacetProxy) and 0xcf267701 (read from XATU, not a check).
- Nothing here can be changed.
- eth_getCode at block 26,590,000: 5,910 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,590,000: no answer
- Sourcify/Blockscout for 0xa21b97f3de1154246ca352866b5f490fbe64effa: verified, name EigenDAFactRegistry
- value at block 26,590,000: 0.00 ETH + 0 priced tokens = $0

### Questions

- What acts on a fact this registry proves, and what does it hold? A check cannot settle it.

### History

- 2026-12-11: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-11: second reading on #1693: stays a candidate; a check cannot settle its question.

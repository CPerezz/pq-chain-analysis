---
id: eigendacertverifier-787c88e7-operator-bls-bn254
format: 2
title: "EigenDA V1/V2 certificate verifier trusts BN254 quorums quantum can forge"
status: candidate
severity: MEDIUM
justification: "A forged operator quorum passes any V2 certificate; the verifier is fixed, so its users must move to a new one."
category: classical-exposure
pattern: PQ-6
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0x787c88e70900f6ae10e7b9d18024482895ebd1eb"
  name: "EigenDACertVerifier"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x787c88e70900f6ae10e7b9d18024482895ebd1eb#code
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
impact: liveness
action: "Verify a post-quantum aggregate certificate instead of the BN254 quorum check, through an upgrade or a new deployment."
evidence_level: source
checks:
- id: call
  source: '0x787c88e70900f6ae10e7b9d18024482895ebd1eb'
  file: src/libraries/EigenDACertVerificationUtils.sol
  line: 188
  has: signatureVerifier.checkSignatures(
  says: the V2 check calls checkSignatures on the signature verifier
  for:
  - what
  - evidence-1
- id: v1
  source: '0x787c88e70900f6ae10e7b9d18024482895ebd1eb'
  file: src/libraries/EigenDACertVerificationUtils.sol
  line: 35
  has: batchIdToBatchMetadataHash(blobVerificationProof.batchId)
  says: the V1 check compares with the batch the ServiceManager stored after its own BLS check
  for:
  - what
- id: entry
  source: '0x787c88e70900f6ae10e7b9d18024482895ebd1eb'
  file: src/core/EigenDACertVerifier.sol
  line: 115
  has: function verifyDACertV2(
  says: the V2 entry point
  for:
  - evidence-1
- id: fixed
  source: '0x787c88e70900f6ae10e7b9d18024482895ebd1eb'
  file: src/core/EigenDACertVerifier.sol
  line: 30
  has: IEigenDASignatureVerifier public immutable eigenDASignatureVerifier;
  says: the signature verifier is immutable
  for:
  - evidence-2
  - justification
  - action
- id: sigver
  call: '0x787c88e70900f6ae10e7b9d18024482895ebd1eb'
  fn: eigenDASignatureVerifier()(address)
  is: '0x870679e138bcdf293b7ff14dd44b70fc97e12fc0'
  says: the signature verifier is EigenDA's ServiceManager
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

This verifier checks EigenDA V1 and V2 data certificates for rollups. V2 calls EigenDA's ServiceManager to check the operators' aggregate BLS signature on BN254; V1 relies on the batch the ServiceManager stored. Forged operator keys pass certificates for data nobody stores.

## Evidence

- [verifyDACertV2](https://etherscan.io/address/0x787c88e70900f6ae10e7b9d18024482895ebd1eb#code) checks the quorum with signatureVerifier.checkSignatures.
- Its [signature verifier](https://etherscan.io/address/0x870679e138bcdf293b7ff14dd44b70fc97e12fc0#code) is EigenDA's ServiceManager, fixed in this contract.

## Reviewer notes

### Mechanism

verifyDACertV2 (EigenDACertVerifier.sol line 115) runs EigenDACertVerificationUtils, which calls checkSignatures on the immutable signature verifier (line 188); verifyDACertV1 (line 75) compares the blob's batch with batchIdToBatchMetadataHash, which the ServiceManager stores after its own BLS check (line 35). The ServiceManager 0x870679e1's pairing check is its own card.

### Checks

- Path state: live. XATU's traces show the Orbit SequencerInbox 0x12ad349e calling it 1,330 times in the 200,000 blocks to 24,348,353 (read from XATU, not a check).
- Nothing here can be changed; a user replaces it by pointing its own contract at another verifier.
- eth_getCode at block 26,590,000: 19,639 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,590,000: no answer
- Sourcify/Blockscout for 0x787c88e70900f6ae10e7b9d18024482895ebd1eb: verified, name EigenDACertVerifier
- value at block 26,590,000: 0.00 ETH + 0 priced tokens = $0

### Questions

- Which rollups besides the Orbit inbox 0x12ad349e rely on this verifier?

### History

- 2026-12-11: scaffolded by tools/new_finding.py at block 26590000.

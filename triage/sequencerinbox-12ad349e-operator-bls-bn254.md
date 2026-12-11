---
id: sequencerinbox-12ad349e-operator-bls-bn254
format: 2
title: "Orbit sequencer inbox accepts EigenDA batches on BN254 quorums quantum can forge"
status: candidate
severity: MEDIUM
justification: "A forged EigenDA certificate lets a batch poster add a batch nobody can read; the rollup owner can swap the verifier."
category: classical-exposure
pattern: PQ-6
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0x12ad349e5d72b582856290736e0f13fe5fa57aa4"
  name: "SequencerInbox"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x12ad349e5d72b582856290736e0f13fe5fa57aa4#code
  proxy_of: "0xf3dacb6e4d53b21dbeea21dc76378bf84cd92e18"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0x481d290473e4f6929aa45cfb7ef7c7847abed007"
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
  source: '0xf3dacb6e4d53b21dbeea21dc76378bf84cd92e18'
  file: src/bridge/SequencerInbox.sol
  line: 501
  has: eigenDACertVerifier.verifyDACertV1(cert.blobHeader, cert.blobVerificationProof);
  says: the EigenDA path verifies the certificate with the verifier
  for:
  - what
  - evidence-1
- id: gate
  source: '0xf3dacb6e4d53b21dbeea21dc76378bf84cd92e18'
  file: src/bridge/SequencerInbox.sol
  line: 514
  has: if (!isBatchPoster[msg.sender]) revert NotBatchPoster();
  says: only a batch poster may add a batch
  for:
  - what
  - notes
- id: setter
  source: '0xf3dacb6e4d53b21dbeea21dc76378bf84cd92e18'
  file: src/bridge/SequencerInbox.sol
  line: 922
  has: function setEigenDACertVerifier(address newCertVerifier) external onlyRollupOwner {
  says: the rollup owner can replace the verifier
  for:
  - evidence-2
  - justification
  - action
- id: verifier
  call: '0x12ad349e5d72b582856290736e0f13fe5fa57aa4'
  fn: eigenDACertVerifier()(address)
  is: '0x787c88e70900f6ae10e7b9d18024482895ebd1eb'
  says: the verifier is EigenDA certificate verifier 0x787c88e7
  for:
  - what
  - notes
- id: batches
  call: '0x12ad349e5d72b582856290736e0f13fe5fa57aa4'
  fn: batchCount()(uint256)
  is: 37447
  says: 37,447 batches have been added
  for:
  - notes
- id: bridge
  call: '0x12ad349e5d72b582856290736e0f13fe5fa57aa4'
  fn: bridge()(address)
  is: '0x3c8cf0ae6e89ac0796f29b3a58e7dea1cd072277'
  says: the chain's bridge
  for:
  - notes
- id: bridge-syn
  call: '0x1bab804803159ad84b8854581aa53ac72455614e'
  fn: balanceOf(address)(uint256)
  args:
  - '0x3c8cf0ae6e89ac0796f29b3a58e7dea1cd072277'
  is: 473722258461452200010000
  says: the bridge holds 473,722.2584614522 of the chain's native token 0x1bab8048 (SYND)
  for:
  - notes
sources:
- who: "parithosh:01a257b2-5f1e"
  date: 2026-12-11
  by: ai-assisted
  verdict: reported
reviews: []
related: []
---

## What happens

This Arbitrum Orbit chain's sequencer inbox adds a batch from EigenDA only after its certificate verifier checks it, and that verifier rests on EigenDA operators' BN254 BLS quorum. Forged operator keys and a batch poster's key add batches whose data nobody holds.

## Evidence

- [addSequencerL2BatchFromEigenDA](https://etherscan.io/address/0xf3dacb6e4d53b21dbeea21dc76378bf84cd92e18#code) verifies the certificate with eigenDACertVerifier.verifyDACertV1.
- The rollup owner can [set the verifier](https://etherscan.io/address/0xf3dacb6e4d53b21dbeea21dc76378bf84cd92e18#code) with setEigenDACertVerifier.

## Reviewer notes

### Mechanism

addSequencerL2BatchFromEigenDA (SequencerInbox.sol line 505) requires a batch poster (line 514), verifies the certificate through verifyEigenDACert (line 486), which calls verifyDACertV1 on eigenDACertVerifier (line 501), then adds the batch (line 532). V1 certificates are checked against the batch EigenDA's ServiceManager stored after its BN254 quorum check. setEigenDACertVerifier (line 922) is onlyRollupOwner.

### Checks

- Path state: live: 37,447 batches, and XATU's traces show it calling the verifier 1,330 times in the 200,000 blocks to 24,348,353.
- The chain's bridge 0x3c8cf0ae holds 473,722 SYND (unpriced here). A batch whose data nobody holds cannot be replayed by validators; what that does to withdrawals was not judged.
- eth_getCode at block 26,590,000: 2,147 bytes
- EIP-1967 implementation slot at block 26,590,000: 0xf3dacb6e4d53b21dbeea21dc76378bf84cd92e18
- EIP-1967 admin slot at block 26,590,000: 0x481d290473e4f6929aa45cfb7ef7c7847abed007
- Sourcify/Blockscout for 0x12ad349e5d72b582856290736e0f13fe5fa57aa4: verified, name TransparentUpgradeableProxy
- Sourcify/Blockscout for 0xf3dacb6e4d53b21dbeea21dc76378bf84cd92e18: verified, name SequencerInbox
- value at block 26,590,000: 0.00 ETH + 0 priced tokens = $0

### Questions

- Who is the rollup owner behind rollup 0x451bd781 (owner 0xfa4d1d30), and can it act quickly?

### History

- 2026-12-11: scaffolded by tools/new_finding.py at block 26590000.

---
id: eigendacertverifier-a4f38615-operator-bls-bn254
format: 2
title: "EigenDA V3 certificate verifier trusts BN254 quorums quantum can forge"
status: candidate
severity: MEDIUM
justification: "A forged operator quorum passes any certificate; the verifier is fixed, so its users must move to a new one."
category: classical-exposure
pattern: PQ-6
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0xa4f38615e6a1846ccd7ff08e8179cbdac8f5ff3b"
  name: "EigenDACertVerifier"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xa4f38615e6a1846ccd7ff08e8179cbdac8f5ff3b#code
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
- id: call
  source: '0xa4f38615e6a1846ccd7ff08e8179cbdac8f5ff3b'
  file: src/integrations/cert/libraries/EigenDACertVerificationLib.sol
  line: 214
  has: signatureVerifier.checkSignatures(
  says: the certificate check calls the signature verifier's checkSignatures
  for:
  - what
  - evidence-1
- id: entry
  source: '0xa4f38615e6a1846ccd7ff08e8179cbdac8f5ff3b'
  file: src/integrations/cert/EigenDACertVerifier.sol
  line: 102
  has: function checkDACert(bytes calldata abiEncodedCert) external view
  says: checkDACert is open to any caller
  for:
  - what
  - evidence-1
- id: fixed
  source: '0xa4f38615e6a1846ccd7ff08e8179cbdac8f5ff3b'
  file: src/integrations/cert/EigenDACertVerifier.sol
  line: 31
  has: IEigenDASignatureVerifier internal immutable _eigenDASignatureVerifier;
  says: the signature verifier is immutable
  for:
  - evidence-2
  - justification
  - action
- id: sigver
  call: '0xa4f38615e6a1846ccd7ff08e8179cbdac8f5ff3b'
  fn: eigenDASignatureVerifier()(address)
  is: '0x870679e138bcdf293b7ff14dd44b70fc97e12fc0'
  says: the signature verifier is EigenDA's ServiceManager, whose BN254 check is carded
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

This verifier checks EigenDA V3 data certificates for rollups: it calls EigenDA's ServiceManager to check the operators' aggregate BLS signature on BN254. A quantum attacker who derives the operator keys signs a certificate for data nobody stores, and it passes.

## Evidence

- [checkDACert](https://etherscan.io/address/0xa4f38615e6a1846ccd7ff08e8179cbdac8f5ff3b#code) checks the certificate's quorum with signatureVerifier.checkSignatures.
- Its [signature verifier](https://etherscan.io/address/0x870679e138bcdf293b7ff14dd44b70fc97e12fc0#code) is EigenDA's ServiceManager, fixed in this contract.

## Reviewer notes

### Mechanism

checkDACert (EigenDACertVerifier.sol line 102) and checkDACertReverts (line 149) decode a V3 certificate and run EigenDACertVerificationLib.checkDACertV2, which calls checkSignatures on the immutable signature verifier (line 214). That verifier is EigenDA's ServiceManager 0x870679e1, whose BN254 pairing check is its own card.

### Checks

- Path state: live. XATU's traces show BunnyInbox 0x02b8d132 calling it 12,592 times in the 200,000 blocks to 24,875,098, and it calling the ServiceManager's checkSignatures 28,834 times (read from XATU, not a check).
- Nothing here can be changed; a user replaces it by pointing its own contract at another verifier.
- eth_getCode at block 26,590,000: 11,046 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,590,000: no answer
- Sourcify/Blockscout for 0xa4f38615e6a1846ccd7ff08e8179cbdac8f5ff3b: verified, name EigenDACertVerifier
- value at block 26,590,000: 0.00 ETH + 0 priced tokens = $0

### Questions

- Which rollups derive their batches from this verifier's answer, and what do their bridges hold?

### History

- 2026-12-11: scaffolded by tools/new_finding.py at block 26590000.

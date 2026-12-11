---
id: eigendacertverifier-46766c64-operator-bls-bn254
format: 2
title: "Second EigenDA V3 certificate verifier trusts BN254 quorums quantum can forge"
status: candidate
severity: MEDIUM
justification: "A forged operator quorum passes any certificate; the verifier is fixed, so its users must move to a new one."
category: classical-exposure
pattern: PQ-6
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0x46766c6426ef4d3092f73f72660a8b7b510e6846"
  name: "EigenDACertVerifier"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x46766c6426ef4d3092f73f72660a8b7b510e6846#code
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
  source: '0x46766c6426ef4d3092f73f72660a8b7b510e6846'
  file: "src/integrations/cert/libraries/EigenDACertVerificationLib.sol"
  line: 202
  has: "signatureVerifier.checkSignatures("
  says: "the certificate check calls the signature verifier's checkSignatures"
  for:
  - what
  - evidence-1
- id: fixed
  source: '0x46766c6426ef4d3092f73f72660a8b7b510e6846'
  file: "src/integrations/cert/EigenDACertVerifier.sol"
  line: 34
  has: "IEigenDASignatureVerifier internal immutable _eigenDASignatureVerifier;"
  says: "the signature verifier is immutable"
  for:
  - evidence-2
  - justification
  - action
- id: sigver
  call: '0x46766c6426ef4d3092f73f72660a8b7b510e6846'
  fn: "eigenDASignatureVerifier()(address)"
  is: '0x870679e138bcdf293b7ff14dd44b70fc97e12fc0'
  says: "the signature verifier is EigenDA's ServiceManager"
  for:
  - what
  - evidence-2
- id: router
  call: '0x1be7258230250bc6a4548f8d59d576a87d216c12'
  fn: "getCertVerifierAt(uint32)(address)"
  args:
  - 24000000
  is: '0x46766c6426ef4d3092f73f72660a8b7b510e6846'
  says: "the router 0x1be72582 sends a certificate with reference block 24,000,000 to this verifier"
  for:
  - notes
- id: router-from
  call: '0x1be7258230250bc6a4548f8d59d576a87d216c12'
  fn: "certVerifierABNs(uint256)(uint32)"
  args:
  - 1
  is: 23786550
  says: "the router's second verifier, this one, starts at reference block 23,786,550"
  for:
  - notes
- id: router-to
  call: '0x1be7258230250bc6a4548f8d59d576a87d216c12'
  fn: "certVerifierABNs(uint256)(uint32)"
  args:
  - 2
  is: 25575801
  says: "its third verifier starts at reference block 25,575,801"
  for:
  - notes
- id: router-now
  call: '0x1be7258230250bc6a4548f8d59d576a87d216c12'
  fn: "getCertVerifierAt(uint32)(address)"
  args:
  - 26589999
  is: '0xd2e690d08db56fb648b1340457281ede7b6f53fe'
  says: "a certificate with reference block 26,589,999 goes to 0xd2e690d0, not here"
  for:
  - notes
- id: router-owner
  call: '0x1be7258230250bc6a4548f8d59d576a87d216c12'
  fn: "owner()(address)"
  is: '0x002721b4790d97dc140a049936aa710152ba92d5'
  says: "the router's owner, who adds verifiers"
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

This verifier checks EigenDA V3 data certificates: it calls EigenDA's ServiceManager to check the operators' aggregate BLS signature on BN254. A quantum attacker who derives the operator keys signs a certificate for data nobody stores, and it passes.

## Evidence

- [checkDACert](https://etherscan.io/address/0x46766c6426ef4d3092f73f72660a8b7b510e6846#code) checks the certificate's quorum with signatureVerifier.checkSignatures.
- Its [signature verifier](https://etherscan.io/address/0x870679e138bcdf293b7ff14dd44b70fc97e12fc0#code) is EigenDA's ServiceManager, fixed in this contract.

## Reviewer notes

### Mechanism

checkDACert decodes a V3 certificate and runs EigenDACertVerificationLib, which calls checkSignatures on the immutable signature verifier (line 202), EigenDA's ServiceManager 0x870679e1, whose pairing check is its own card. A router, 0x1be72582 (verified as EigenDACertVerifierRouter behind a proxy), picks a verifier by the certificate's reference block: this one from block 23,786,550 to 25,575,800, and 0xd2e690d0 from 25,575,801.

### Checks

- Path state: open. A view with no guard; nothing here can be changed. Through the router it is reached only by a certificate whose reference block is in the range above, which ended about a million blocks before the card's block.
- The finder's traces: 8 calls by two proxies, 0x35b419ee and 0x62f3fc01, to block 24,388,803 (read from XATU, not a check). Neither prefix is the router's.
- A user replaces it by pointing its own contract at another verifier.
- eth_getCode at block 26,590,000: 9,897 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,590,000: no answer
- Sourcify/Blockscout for 0x46766c6426ef4d3092f73f72660a8b7b510e6846: verified, name EigenDACertVerifier
- value at block 26,590,000: 0.00 ETH + 0 priced tokens = $0

### Questions

- What acts on this verifier's answer today? The finder's traces name two calling proxies only by 8 hex digits, 0x35b419ee and 0x62f3fc01: their full addresses are needed to read what they are and hold. Through the router 0x1be72582 it is reached only for reference blocks 23,786,550 to 25,575,800: does any consumer still accept a certificate that old?

### History

- 2026-12-11: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-11: second reading on #1693: stays a candidate. The source and the signature verifier re-read; the router that reaches it and its range of reference blocks read; the question narrowed to the two callers' full addresses and to old reference blocks.

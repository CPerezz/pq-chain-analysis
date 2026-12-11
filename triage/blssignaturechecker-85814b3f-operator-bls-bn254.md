---
id: blssignaturechecker-85814b3f-operator-bls-bn254
format: 2
title: "Mach's BLS signature checker verifies BN254 quorums quantum can forge"
status: candidate
severity: LOW
justification: "A forged quorum passes this check, but the only record it guards is Mach's alert list."
category: classical-exposure
pattern: PQ-6
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0x85814b3ff84da95363c15879b605f3c47fa6a762"
  name: "BLSSignatureChecker"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x85814b3ff84da95363c15879b605f3c47fa6a762#code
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
- id: fn
  source: '0x85814b3ff84da95363c15879b605f3c47fa6a762'
  file: lib/eigenlayer-middleware/src/BLSSignatureChecker.sol
  line: 88
  has: function checkSignatures(
  says: the quorum check
  for:
  - what
  - evidence-1
- id: pairing
  source: '0x85814b3ff84da95363c15879b605f3c47fa6a762'
  file: lib/eigenlayer-middleware/src/libraries/BN254.sol
  line: 218
  has: staticcall(sub(gas(), 2000), 8
  says: it ends in the BN254 pairing precompile
  for:
  - what
  - evidence-1
  - justification
- id: user
  call: '0x203b9acb40dfbb911f1e39c784eab639418dae04'
  fn: signatureChecker()(address)
  is: '0x85814b3ff84da95363c15879b605f3c47fa6a762'
  says: the Mach service manager uses this checker
  for:
  - what
  - evidence-2
  - justification
sources:
- who: "parithosh:01a257b2-5f1e"
  date: 2026-12-11
  by: ai-assisted
  verdict: reported
reviews: []
related: []
---

## What happens

This EigenLayer BLSSignatureChecker checks an operator quorum's aggregate BLS signature on BN254 with a pairing for Mach service manager 0x203b9acb, which records an alert when it passes. A quantum attacker who derives the operator keys passes the check.

## Evidence

- [checkSignatures](https://etherscan.io/address/0x85814b3ff84da95363c15879b605f3c47fa6a762#code) ends in the BN254 pairing precompile.
- Mach service manager [0x203b9acb](https://etherscan.io/address/0x203b9acb40dfbb911f1e39c784eab639418dae04#code) names it as its signatureChecker.

## Reviewer notes

### Mechanism

checkSignatures (BLSSignatureChecker.sol line 88) subtracts non-signers from the stored quorum keys and checks the aggregate signature with BN254.pairing (BN254.sol line 218). Mach service manager 0x203b9acb40dfbb911f1e39c784eab639418dae04 calls it from confirmAlert and records the alert; that manager has its own card.

### Checks

- Path state: a view; it runs whenever its Mach manager confirms an alert.
- eth_getCode at block 26,590,000: 9,924 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,590,000: no answer
- Sourcify/Blockscout for 0x85814b3ff84da95363c15879b605f3c47fa6a762: verified, name BLSSignatureChecker
- value at block 26,590,000: 0.00 ETH + 0 priced tokens = $0

### Questions

- Does anything besides its Mach manager call it?

### History

- 2026-12-11: scaffolded by tools/new_finding.py at block 26590000.

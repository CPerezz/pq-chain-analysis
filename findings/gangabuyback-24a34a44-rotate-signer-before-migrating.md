---
id: gangabuyback-24a34a44-rotate-signer-before-migrating
format: 2
title: 'GangaBuyback: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a signer moves its account to real code, and the signer can be replaced first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x24a34a4422a9a053b7fe7238ca7b3a6860c433c1'
  name: GangaBuyback
  code: verified
  code_url: https://etherscan.io/address/0x24a34a4422a9a053b7fe7238ca7b3a6860c433c1#code
  copies: 1
  upgradeable: 'no'
  admin: '0x377cd1a239dd56a79307ffad7e05034efaa4af90'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with updateSignerAddress before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x24a34a4422a9a053b7fe7238ca7b3a6860c433c1'
  file: contracts/GangaBuyback.sol
  line: 88
  has: address signerOwner = signatureWallet(wallet, _amount, _tokenIds, _signature);
  says: buyback recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x24a34a4422a9a053b7fe7238ca7b3a6860c433c1'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x24a34a4422a9a053b7fe7238ca7b3a6860c433c1'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0x24a34a4422a9a053b7fe7238ca7b3a6860c433c1'
  file: contracts/GangaBuyback.sol
  line: 89
  has: 'require(signerOwner == signerAddress, "GangaBuyback: Invalid data provided");'
  says: the recovered address must be the signer it keeps in storage
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x24a34a4422a9a053b7fe7238ca7b3a6860c433c1'
  file: contracts/GangaBuyback.sol
  line: 112
  has: function updateSignerAddress
  says: updateSignerAddress changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: "reader-12"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: buyback recovers with ECDSA.recover and requires signerAddress (lines 88-89, no 1271 selector); updateSignerAddress (line 112) is onlyOwner and the owner is a live EOA (nonce 351)."
  claims: "525614135f0c742221c82f1207d2fa789806534b0bad45c6b44a086968679827"
related: []
---

## What happens

GangaBuyback accepts a call to buyback only with an ECDSA signature of the signer it keeps in storage. If that account takes real code its signatures are refused; an EIP-7702 delegation keeps working. updateSignerAddress changes the signer.

## Evidence

- [buyback](https://etherscan.io/address/0x24a34a4422a9a053b7fe7238ca7b3a6860c433c1#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [updateSignerAddress](https://etherscan.io/address/0x24a34a4422a9a053b7fe7238ca7b3a6860c433c1#code) changes the signer; only the owner can call it.

## Reviewer notes

### Mechanism

buyback (contracts/GangaBuyback.sol, line 83) recovers a signer on line 88 and tests it on line 89 against the signer it keeps in storage. Neither isValidSignature selector is in the code, so that account is never asked. updateSignerAddress (contracts/GangaBuyback.sol, line 112) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- Ruled out: Not read here: whether the signed function can still run (a sale that ended, a cap reached, a one-time call). No signature recovery by this address is on record; calls in the last 90 days were not read.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.

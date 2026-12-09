---
id: heroz-4213fed9-rotate-signer-before-migrating
format: 2
title: 'HEROZ: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a signer moves its account to real code, and the signer can be replaced first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x4213fed91421c969f15690fbf8ffdc75b5af758c'
  name: HEROZ
  code: verified
  code_url: https://etherscan.io/address/0x4213fed91421c969f15690fbf8ffdc75b5af758c#code
  copies: 1
  upgradeable: 'no'
  admin: '0x8173c53598ed874edb97bb8b81c860d1a8fd702b'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setSignerAddress before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x4213fed91421c969f15690fbf8ffdc75b5af758c'
  file: contracts/HEROZ.sol
  line: 135
  has: return _signerAddress == getSignatureAddress(hash, signature);
  says: matchAddresSigner recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x4213fed91421c969f15690fbf8ffdc75b5af758c'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x4213fed91421c969f15690fbf8ffdc75b5af758c'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0x4213fed91421c969f15690fbf8ffdc75b5af758c'
  file: contracts/HEROZ.sol
  line: 87
  has: function setSignerAddress
  says: setSignerAddress changes the signer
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: matchAddresSigner (HEROZ.sol:135) checks the ECDSA result against stored _signerAddress, neither 1271 selector is in the code, and live owner can rotate via setSignerAddress (line 87)."
  claims: "dea7656f799c919f0b8e80f0063d564d5f02a4a0ee0b3609b3113d18870a6c28"
related: []
---

## What happens

HEROZ checks an ECDSA signature in matchAddresSigner and accepts only the signer it keeps in storage. If that account takes real code its signatures are refused; an EIP-7702 delegation keeps working. setSignerAddress changes the signer.

## Evidence

- [matchAddresSigner](https://etherscan.io/address/0x4213fed91421c969f15690fbf8ffdc75b5af758c#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setSignerAddress](https://etherscan.io/address/0x4213fed91421c969f15690fbf8ffdc75b5af758c#code) changes the signer; only the owner can call it.

## Reviewer notes

### Mechanism

matchAddresSigner (contracts/HEROZ.sol, line 130) recovers a signer on line 135 and tests it on line 135 against the signer it keeps in storage. Neither isValidSignature selector is in the code, so that account is never asked. setSignerAddress (contracts/HEROZ.sol, line 87) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- Ruled out: Not read here: whether the signed function can still run (a sale that ended, a cap reached, a one-time call). No signature recovery by this address is on record; calls in the last 90 days were not read.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.

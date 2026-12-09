---
id: blackandbluecosmos-07880289-rotate-signer-before-migrating
format: 2
title: 'BlackandBlueCosmos: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a signer moves its account to real code, and the signer can be replaced first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x07880289bf4ba8060a4dd2bb26b6b9da4f511d74'
  name: BlackandBlueCosmos
  code: verified
  code_url: https://etherscan.io/address/0x07880289bf4ba8060a4dd2bb26b6b9da4f511d74#code
  copies: 1
  upgradeable: 'no'
  admin: '0x8bd8dab69a6f07f57b44fccf13a89751863e10e1'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x07880289bf4ba8060a4dd2bb26b6b9da4f511d74'
  file: contracts/BlackandBlueCosmos.sol
  line: 180
  has: address recoveredAddr = ECDSA.recover(_hashTypedDataV4(keccak256(abi.encode(
  says: isWhiteListSaleEligible recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x07880289bf4ba8060a4dd2bb26b6b9da4f511d74'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x07880289bf4ba8060a4dd2bb26b6b9da4f511d74'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0x07880289bf4ba8060a4dd2bb26b6b9da4f511d74'
  file: contracts/BlackandBlueCosmos.sol
  line: 188
  has: return _signer == recoveredAddr;
  says: the recovered address must be the signer it keeps in storage
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x07880289bf4ba8060a4dd2bb26b6b9da4f511d74'
  file: contracts/BlackandBlueCosmos.sol
  line: 292
  has: function setSigner
  says: setSigner changes the signer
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: Source settles it: isWhiteListSaleEligible recovers via ECDSA (line 180) and compares with stored _signer (188); no 1271 selector; owner-only setSigner (292) rotates it; owner is a live EOA."
  claims: "cc0b092b6512b187a0d6a9345c70bc412c4333cf2e2bb32569181df08c27e129"
related: []
---

## What happens

BlackandBlueCosmos checks an ECDSA signature in isWhiteListSaleEligible and accepts only the signer it keeps in storage. If that account takes real code its signatures are refused; an EIP-7702 delegation keeps working. setSigner changes the signer.

## Evidence

- [isWhiteListSaleEligible](https://etherscan.io/address/0x07880289bf4ba8060a4dd2bb26b6b9da4f511d74#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setSigner](https://etherscan.io/address/0x07880289bf4ba8060a4dd2bb26b6b9da4f511d74#code) changes the signer; only the owner can call it.

## Reviewer notes

### Mechanism

isWhiteListSaleEligible (contracts/BlackandBlueCosmos.sol, line 179) recovers a signer on line 180 and tests it on line 188 against the signer it keeps in storage. Neither isValidSignature selector is in the code, so that account is never asked. setSigner (contracts/BlackandBlueCosmos.sol, line 292) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- Ruled out: Not read here: whether the signed function can still run (a sale that ended, a cap reached, a one-time call). No signature recovery by this address is on record; calls in the last 90 days were not read.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-08: reviewed again and rewritten from checks that were re-run.

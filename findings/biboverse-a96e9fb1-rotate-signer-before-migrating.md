---
id: biboverse-a96e9fb1-rotate-signer-before-migrating
format: 2
title: 'BIBOVERSE: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a signer moves its account to real code, and the signer can be replaced first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa96e9fb137bce3f04c80295448cc0761e403001b'
  name: BIBOVERSE
  code: verified
  code_url: https://etherscan.io/address/0xa96e9fb137bce3f04c80295448cc0761e403001b#code
  copies: 1
  upgradeable: 'no'
  admin: '0x07a4cda9115827b2823fb6186b2c6c05152f3bc5'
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
  source: '0xa96e9fb137bce3f04c80295448cc0761e403001b'
  file: contracts/BIBOVERSE .sol
  line: 96
  has: address recoveredAddr = ECDSA.recover(_hashTypedDataV4(keccak256(abi.encode(keccak256("NFT(address addressForC
  says: verify recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xa96e9fb137bce3f04c80295448cc0761e403001b'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xa96e9fb137bce3f04c80295448cc0761e403001b'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0xa96e9fb137bce3f04c80295448cc0761e403001b'
  file: contracts/BIBOVERSE .sol
  line: 98
  has: return signer == recoveredAddr;
  says: the recovered address must be the signer it keeps in storage
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0xa96e9fb137bce3f04c80295448cc0761e403001b'
  file: contracts/BIBOVERSE .sol
  line: 231
  has: function setSigner
  says: setSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0xa96e9fb137bce3f04c80295448cc0761e403001b'
  fn: signer()(address)
  is: '0x4fa955eda10a162c714756485ba0f38ee2af01ce'
  says: The signer it keeps in storage is 0x4fa955eda10a162c714756485ba0f38ee2af01ce at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0x4fa955eda10a162c714756485ba0f38ee2af01ce'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: verify (line 96-98) checks ECDSA.recover against the stored signer with no 1271 path; the owner-only setSigner (line 231) can replace it; the signer and the owner are EOAs"
  claims: "2b0b6a0e21e764b7f582ecece7f79887c5a09415da3dcdf9e27bcc99e63f7667"
related: []
---

## What happens

BIBOVERSE checks an ECDSA signature in verify and accepts only the signer it keeps in storage. If that account takes real code its signatures are refused; an EIP-7702 delegation keeps working. setSigner changes the signer.

## Evidence

- [verify](https://etherscan.io/address/0xa96e9fb137bce3f04c80295448cc0761e403001b#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setSigner](https://etherscan.io/address/0xa96e9fb137bce3f04c80295448cc0761e403001b#code) changes the signer; only the owner can call it.
- The signer at the block is [0x4fa9…01ce](https://etherscan.io/address/0x4fa955eda10a162c714756485ba0f38ee2af01ce), an account without code.

## Reviewer notes

### Mechanism

verify (contracts/BIBOVERSE .sol, line 95) recovers a signer on line 96 and tests it on line 98 against the signer it keeps in storage (signer() returns 0x4fa955eda10a162c714756485ba0f38ee2af01ce). Neither isValidSignature selector is in the code, so that account is never asked. setSigner (contracts/BIBOVERSE .sol, line 231) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- Ruled out: Not read here: whether the signed function can still run (a sale that ended, a cap reached, a one-time call). No signature recovery by this address is on record; calls in the last 90 days were not read.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.

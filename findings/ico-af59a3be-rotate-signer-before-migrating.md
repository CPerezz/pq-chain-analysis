---
id: ico-af59a3be-rotate-signer-before-migrating
format: 2
title: 'ICO: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a signer moves its account to real code, and the signer can be replaced first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xaf59a3be12fde3614083afbee3c787e61f2c97d0'
  name: ICO
  code: verified
  code_url: https://etherscan.io/address/0xaf59a3be12fde3614083afbee3c787e61f2c97d0#code
  copies: 1
  upgradeable: 'no'
  admin: '0xf7a5ec2fe40866cbca8c0c39ea5193c3eea67337'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setAuthorizer before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0xaf59a3be12fde3614083afbee3c787e61f2c97d0'
  file: contracts/ICO.sol
  line: 109
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: buyWithPermission recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xaf59a3be12fde3614083afbee3c787e61f2c97d0'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xaf59a3be12fde3614083afbee3c787e61f2c97d0'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0xaf59a3be12fde3614083afbee3c787e61f2c97d0'
  file: contracts/ICO.sol
  line: 110
  has: if (signer != authorizer)
  says: the recovered address must be the signer it keeps in storage
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0xaf59a3be12fde3614083afbee3c787e61f2c97d0'
  file: contracts/ICO.sol
  line: 154
  has: function setAuthorizer
  says: setAuthorizer changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0xaf59a3be12fde3614083afbee3c787e61f2c97d0'
  fn: authorizer()(address)
  is: '0xcf33208823c3b6e872a006f37d5e6102f6fccc66'
  says: The signer it keeps in storage is 0xcf33208823c3b6e872a006f37d5e6102f6fccc66 at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0xcf33208823c3b6e872a006f37d5e6102f6fccc66'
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: buyWithPermission accepts only ECDSA.recover == stored authorizer (ICO.sol:109-110), no 1271 selector; owner-only setAuthorizer:154 rotates it; signer 0xcf33\u2026cc66 has no code"
  claims: "c35af07a4926a1eda2a68df9830c3dd0f87b044111245db27c7a45c4cfe4df56"
related: []
---

## What happens

ICO accepts a call to buyWithPermission only with an ECDSA signature of the signer it keeps in storage. If that account takes real code its signatures are refused; an EIP-7702 delegation keeps working. setAuthorizer changes the signer.

## Evidence

- [buyWithPermission](https://etherscan.io/address/0xaf59a3be12fde3614083afbee3c787e61f2c97d0#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setAuthorizer](https://etherscan.io/address/0xaf59a3be12fde3614083afbee3c787e61f2c97d0#code) changes the signer; only the owner can call it.
- The signer at the block is [0xcf33…cc66](https://etherscan.io/address/0xcf33208823c3b6e872a006f37d5e6102f6fccc66), an account without code.

## Reviewer notes

### Mechanism

buyWithPermission (contracts/ICO.sol, line 89) recovers a signer on line 109 and tests it on line 110 against the signer it keeps in storage (authorizer() returns 0xcf33208823c3b6e872a006f37d5e6102f6fccc66). Neither isValidSignature selector is in the code, so that account is never asked. setAuthorizer (contracts/ICO.sol, line 154) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- Ruled out: Not read here: whether the signed function can still run (a sale that ended, a cap reached, a one-time call). No signature recovery by this address is on record; calls in the last 90 days were not read.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.

---
id: cskgen-3f72cbc9-rotate-signer-before-migrating
format: 2
title: 'CSKGen: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a signer moves its account to real code, and the signer can be replaced first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x3f72cbc959e11833019b6263c96b5fd0c6e03242'
  name: CSKGen
  code: verified
  code_url: https://etherscan.io/address/0x3f72cbc959e11833019b6263c96b5fd0c6e03242#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setSignWallet before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x3f72cbc959e11833019b6263c96b5fd0c6e03242'
  file: contracts/CSKGen.sol
  line: 259
  has: address signer = _verify(info);
  says: genToken recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x3f72cbc959e11833019b6263c96b5fd0c6e03242'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x3f72cbc959e11833019b6263c96b5fd0c6e03242'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0x3f72cbc959e11833019b6263c96b5fd0c6e03242'
  file: contracts/CSKGen.sol
  line: 260
  has: require(signer == signWallet, "not signed");
  says: the recovered address must be the signer it keeps in storage
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x3f72cbc959e11833019b6263c96b5fd0c6e03242'
  file: contracts/CSKGen.sol
  line: 135
  has: function setSignWallet
  says: setSignWallet changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x3f72cbc959e11833019b6263c96b5fd0c6e03242'
  fn: signWallet()(address)
  is: '0xf12cd914a5e1c74408014b83022ba16f8e95711a'
  says: The signer it keeps in storage is 0xf12cd914a5e1c74408014b83022ba16f8e95711a at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0xf12cd914a5e1c74408014b83022ba16f8e95711a'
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: genToken checks the ECDSA recovery against stored signWallet (CSKGen.sol:259-260), which has no code. The timelock holds TIMELOCK_DEV_ROLE, so setSignWallet (line 135) can still rotate the signer."
  claims: "b4d0010c583d41b3941e8795d64ffacc6b0cb7ff909221cc213e8c6c33eb9fea"
related: []
---

## What happens

CSKGen accepts a call to genToken only with an ECDSA signature of the signer it keeps in storage. If that account takes real code its signatures are refused; an EIP-7702 delegation keeps working. setSignWallet changes the signer.

## Evidence

- [genToken](https://etherscan.io/address/0x3f72cbc959e11833019b6263c96b5fd0c6e03242#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setSignWallet](https://etherscan.io/address/0x3f72cbc959e11833019b6263c96b5fd0c6e03242#code) changes the signer; only a role holder can call it.
- The signer at the block is [0xf12c…711a](https://etherscan.io/address/0xf12cd914a5e1c74408014b83022ba16f8e95711a), an account without code.

## Reviewer notes

### Mechanism

genToken (contracts/CSKGen.sol, line 252) recovers a signer on line 259 and tests it on line 260 against the signer it keeps in storage (signWallet() returns 0xf12cd914a5e1c74408014b83022ba16f8e95711a). Neither isValidSignature selector is in the code, so that account is never asked. setSignWallet (contracts/CSKGen.sol, line 135) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- Ruled out: Not read here: whether the signed function can still run (a sale that ended, a cap reached, a one-time call). No signature recovery by this address is on record; calls in the last 90 days were not read.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.

---
id: contract-0a9b9624-signed-shortcut-lost
format: 2
title: Signed permit approvals fail for holders whose accounts take real code
status: candidate
severity: INFORMATIONAL
justification: A holder whose account takes real code loses the signed permit; approve still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0a9b9624ec97b0ba050e51edc366a8395b2365b5'
  code: bytecode
  code_url: https://etherscan.io/address/0x0a9b9624ec97b0ba050e51edc366a8395b2365b5#code
  copies: 8
  family: 01d1844957aa3074da473614f51c9de9
  upgradeable: 'no'
  admin: '0xfffd25a903b04f2a3f57c80815e54c89095cfaba'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Approve spenders on chain with approve, not permit, before moving an account to real code.
evidence_level: bytecode
checks:
- id: name
  call: '0x0a9b9624ec97b0ba050e51edc366a8395b2365b5'
  fn: name()(string)
  says: the token's name() answers this word
  is: VITALIK
  for:
  - notes
- id: pgood
  call: '0x0a9b9624ec97b0ba050e51edc366a8395b2365b5'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x294c22dF0531af8761E40803f1449c59c70b7CAe'
  - '0x0000000000000000000000000000000000000001'
  - '1'
  - '4102444800'
  - '27'
  - '0x20c4eb6b97c659c536ca8f542bbb4b24639a61c9c436f46d038dc0bd802c0ee5'
  - '0x19a070453c43d8de0bdc8c1eaced71c0bccbeef12a3bfd0397d3a96b92c7e3c1'
  says: permit runs and does not revert for a valid signature of a throwaway key over its own permit
  is: ''
  for:
  - evidence-1
  - justification
  - what
- id: pbad
  call: '0x0a9b9624ec97b0ba050e51edc366a8395b2365b5'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  args:
  - '0x00000000000000000000000000000000000000aa'
  - '0x0000000000000000000000000000000000000001'
  - '1'
  - '4102444800'
  - '27'
  - '0x20c4eb6b97c659c536ca8f542bbb4b24639a61c9c436f46d038dc0bd802c0ee5'
  - '0x19a070453c43d8de0bdc8c1eaced71c0bccbeef12a3bfd0397d3a96b92c7e3c1'
  reverts_with: '0x4b800e46000000000000000000000000794c47220d3c052aea55902622ca5bb6ce486f5200000000000000000000000000000000000000000000000000000000000000aa'
  says: the same signature for another owner reverts, naming the address the signature recovers to
  for:
  - evidence-1
  - what
- id: p1271
  call: '0x0a9b9624ec97b0ba050e51edc366a8395b2365b5'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  args:
  - '0x00000000000000000000000000000000000000aa'
  - '0x0000000000000000000000000000000000000001'
  - '1'
  - '4102444800'
  - '27'
  - '0x20c4eb6b97c659c536ca8f542bbb4b24639a61c9c436f46d038dc0bd802c0ee5'
  - '0x19a070453c43d8de0bdc8c1eaced71c0bccbeef12a3bfd0397d3a96b92c7e3c1'
  reverts_with: '0x4b800e46000000000000000000000000794c47220d3c052aea55902622ca5bb6ce486f5200000000000000000000000000000000000000000000000000000000000000aa'
  override:
    '0x00000000000000000000000000000000000000aa':
      code: '0x7f1626ba7e00000000000000000000000000000000000000000000000000000000600052602060006000f3'
  says: 'a stub answering the ERC-1271 magic value at the owner changes nothing: the owner is never asked'
  for:
  - action
  - justification
  - what
- id: no1271
  bytecode: '0x0a9b9624ec97b0ba050e51edc366a8395b2365b5'
  has: 1626ba7e
  absent: true
  says: the ERC-1271 selector does not occur in the code
  for:
  - what
- id: ecgas
  bytecode: '0x0a9b9624ec97b0ba050e51edc366a8395b2365b5'
  has: 52606082015282805260015afa15
  says: the code calls the precompile at address 1 with the GAS opcode, so all remaining gas, not a fixed amount
  for:
  - notes
- id: approve
  call: '0x0a9b9624ec97b0ba050e51edc366a8395b2365b5'
  fn: approve(address,uint256)(bool)
  args:
  - '0x0000000000000000000000000000000000000001'
  - '1'
  from: '0x294c22dF0531af8761E40803f1449c59c70b7CAe'
  says: the direct approve works from an account
  is: 'true'
  for:
  - action
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0a9b9624, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: 'agree: dsel (delegateBySig selector) backs no card sentence; if the draft claims anything about delegateBySig
    it has no differential: I read delegateBySig at the block: a random signature does not revert (any recovered
    signer is accepted) and an expired expiry reverts, so no 1271 path either; drop dsel or the claim; contract
    has 0 txs and $0: card should keep stating that the activity is zero (the card was edited after this answer)'
- who: reader-84, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: re-rated from LOW to INFORMATIONAL (PQ-19): permit approves only for the signature''s own recovered
    owner with no ERC-1271 fallback; a direct approve works; live as read; unverified code, a candidate at bytecode
    level.'
- who: "reader-84"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: pgood/pbad show permit passes only for the recovered owner, p1271/no1271 show no ERC-1271 branch, approve works directly: PQ-19 fits and the live signed path is stated."
  claims: "c480d9852cb50a7c4a9d9ec46509e599ffd39f999014a80a2ba3623ae6c794e1"
related: []
---

## What happens

Permit accepts a signature only when it recovers to the owner's own address. It never asks an owner that has code, so such an owner cannot sign a permit, but approve still works. The signed path is live, since a valid signature passes.

## Evidence

- [Permit](https://etherscan.io/address/0x0a9b9624ec97b0ba050e51edc366a8395b2365b5#code) runs for a valid signature and reverts for another owner.

## Reviewer notes

### Mechanism

pgood and pbad: permit compares the owner argument with the address the signature recovers to. p1271: a stub answering the ERC-1271 magic value at the owner changes nothing. ecgas: the recovery gets all remaining gas.

### Checks

- Header facts: this address alone, at block 26,438,999; 8 addresses run this code.
- Ruled out: an ERC-1271 branch: p1271 and no1271 show none.
- Ruled out: a fixed gas amount for the recovery: ecgas shows all gas is forwarded.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.

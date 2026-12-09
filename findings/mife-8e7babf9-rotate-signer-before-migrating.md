---
id: mife-8e7babf9-rotate-signer-before-migrating
format: 2
title: 'MIFE: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a signer moves its account to real code, and the signer can be replaced first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x8e7babf9eac40fcd054acad1078a898bd17b529a'
  name: MIFE
  code: verified
  code_url: https://etherscan.io/address/0x8e7babf9eac40fcd054acad1078a898bd17b529a#code
  copies: 1
  upgradeable: 'no'
  admin: '0x2cce1db5b215ce6d15bd3e9606255df86a92a597'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setSignerInfo before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x8e7babf9eac40fcd054acad1078a898bd17b529a'
  file: contracts/BaseControl.sol
  line: 55
  has: return ecrecover(ethSignedMessageHash, v, r, s) == signerAccount;
  says: validSignature recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x8e7babf9eac40fcd054acad1078a898bd17b529a'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x8e7babf9eac40fcd054acad1078a898bd17b529a'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0x8e7babf9eac40fcd054acad1078a898bd17b529a'
  file: contracts/BaseControl.sol
  line: 21
  has: function setSignerInfo
  says: setSignerInfo changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x8e7babf9eac40fcd054acad1078a898bd17b529a'
  fn: signerAccount()(address)
  is: '0x8f9ab1589581250c9d0ba92d3c865e06c9ccfce0'
  says: The signer it keeps in storage is 0x8f9ab1589581250c9d0ba92d3c865e06c9ccfce0 at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0x8f9ab1589581250c9d0ba92d3c865e06c9ccfce0'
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: BaseControl.sol:55 compares ecrecover with stored signerAccount (0x8f9a\u2026fce0, no code); no 1271 selectors; owner-only setSignerInfo (line 21) rotates it."
  claims: "0a1bf92bbe7d7fd0d7b08ca7c836be02f4721302fd6a3d3ca3689a3dbccc3d78"
related: []
---

## What happens

MIFE checks an ECDSA signature in validSignature and accepts only the signer it keeps in storage. If that account takes real code its signatures are refused; an EIP-7702 delegation keeps working. setSignerInfo changes the signer.

## Evidence

- [validSignature](https://etherscan.io/address/0x8e7babf9eac40fcd054acad1078a898bd17b529a#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setSignerInfo](https://etherscan.io/address/0x8e7babf9eac40fcd054acad1078a898bd17b529a#code) changes the signer; only the owner can call it.
- The signer at the block is [0x8f9a…fce0](https://etherscan.io/address/0x8f9ab1589581250c9d0ba92d3c865e06c9ccfce0), an account without code.

## Reviewer notes

### Mechanism

validSignature (contracts/BaseControl.sol, line 52) recovers a signer on line 55 and tests it on line 55 against the signer it keeps in storage (signerAccount() returns 0x8f9ab1589581250c9d0ba92d3c865e06c9ccfce0). Neither isValidSignature selector is in the code, so that account is never asked. setSignerInfo (contracts/BaseControl.sol, line 21) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- Ruled out: Not read here: whether the signed function can still run (a sale that ended, a cap reached, a one-time call). No signature recovery by this address is on record; calls in the last 90 days were not read.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.

---
id: shadowmonkeyminter-d4763c35-rotate-signer-before-migrating
format: 2
title: 'ShadowMonkeyMinter: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a signer moves its account to real code, and the signer can be replaced first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd4763c354ebfefcf470b5d3d46c246fc840d822f'
  name: ShadowMonkeyMinter
  code: verified
  code_url: https://etherscan.io/address/0xd4763c354ebfefcf470b5d3d46c246fc840d822f#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setVerifier before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0xd4763c354ebfefcf470b5d3d46c246fc840d822f'
  file: contracts/ShadowMonkeyMinter.sol
  line: 76
  has: address _recovered = _msg.recover(signature);
  says: mintAllowlist recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xd4763c354ebfefcf470b5d3d46c246fc840d822f'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xd4763c354ebfefcf470b5d3d46c246fc840d822f'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0xd4763c354ebfefcf470b5d3d46c246fc840d822f'
  file: contracts/ShadowMonkeyMinter.sol
  line: 77
  has: 'require(verifier == _recovered, "Minter: Bad signature or invalid data");'
  says: the recovered address must be the signer it keeps in storage
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0xd4763c354ebfefcf470b5d3d46c246fc840d822f'
  file: contracts/ShadowMonkeyMinter.sol
  line: 46
  has: function setVerifier
  says: setVerifier changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0xd4763c354ebfefcf470b5d3d46c246fc840d822f'
  fn: verifier()(address)
  is: '0xad1e7a3316d89d6f6125d819f03fc9ca4ff65f71'
  says: The signer it keeps in storage is 0xad1e7a3316d89d6f6125d819f03fc9ca4ff65f71 at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0xad1e7a3316d89d6f6125d819f03fc9ca4ff65f71'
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: mintAllowlist requires recover == stored verifier (lines 76-77) with no 1271 path; setVerifier (line 46) rotates it, callable by 2 admin role holders; verifier 0xad1e\u20265f71 has no code."
  claims: "3e99619d3011d4be31935cda14f83936deedbe027a356279c90a37a8f3c6c09d"
related: []
---

## What happens

ShadowMonkeyMinter accepts a call to mintAllowlist only with an ECDSA signature of the signer it keeps in storage. If that account takes real code its signatures are refused; an EIP-7702 delegation keeps working. setVerifier changes the signer.

## Evidence

- [mintAllowlist](https://etherscan.io/address/0xd4763c354ebfefcf470b5d3d46c246fc840d822f#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setVerifier](https://etherscan.io/address/0xd4763c354ebfefcf470b5d3d46c246fc840d822f#code) changes the signer; only a role holder can call it.
- The signer at the block is [0xad1e…5f71](https://etherscan.io/address/0xad1e7a3316d89d6f6125d819f03fc9ca4ff65f71), an account without code.

## Reviewer notes

### Mechanism

mintAllowlist (contracts/ShadowMonkeyMinter.sol, line 68) recovers a signer on line 76 and tests it on line 77 against the signer it keeps in storage (verifier() returns 0xad1e7a3316d89d6f6125d819f03fc9ca4ff65f71). Neither isValidSignature selector is in the code, so that account is never asked. setVerifier (contracts/ShadowMonkeyMinter.sol, line 46) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- Ruled out: Not read here: whether the signed function can still run (a sale that ended, a cap reached, a one-time call). No signature recovery by this address is on record; calls in the last 90 days were not read.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.

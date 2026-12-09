---
id: levxstreaming-3b810985-rotate-signer-before-migrating
format: 2
title: 'LevxStreaming: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a signer moves its account to real code, and the signer can be replaced first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x3b8109853b983fe60a4a0a2d03296f94f4c2c026'
  name: LevxStreaming
  code: verified
  code_url: https://etherscan.io/address/0x3b8109853b983fe60a4a0a2d03296f94f4c2c026#code
  copies: 1
  upgradeable: 'no'
  admin: '0x0903f8892c06a99bf1d68088fab597a0762e0bc8'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with changeSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x3b8109853b983fe60a4a0a2d03296f94f4c2c026'
  file: contracts/LevxStreaming.sol
  line: 137
  has: 'require(ECDSA.recover(ECDSA.toEthSignedMessageHash(leaf), v, r, s) == signer, "LEVX: UNAUTHORIZED");'
  says: _parseAuthData recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x3b8109853b983fe60a4a0a2d03296f94f4c2c026'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x3b8109853b983fe60a4a0a2d03296f94f4c2c026'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0x3b8109853b983fe60a4a0a2d03296f94f4c2c026'
  file: contracts/LevxStreaming.sol
  line: 62
  has: function changeSigner
  says: changeSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x3b8109853b983fe60a4a0a2d03296f94f4c2c026'
  fn: signer()(address)
  is: '0x5b8c253517b6bd003369173109693b01cb6841b5'
  says: The signer it keeps in storage is 0x5b8c253517b6bd003369173109693b01cb6841b5 at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0x5b8c253517b6bd003369173109693b01cb6841b5'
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
- who: "reader-13"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: _parseAuthData (LevxStreaming.sol:137) checks ECDSA.recover against stored signer with no 1271 path; changeSigner (line 62) is onlyOwner; signer 0x5b8c\u202641b5 has no code at the block."
  claims: "aec4fe54642e04456e3693c3d2da0f00a3554a864c08b0344dbf94f8854ae085"
related: []
---

## What happens

LevxStreaming checks an ECDSA signature in _parseAuthData and accepts only the signer it keeps in storage. If that account takes real code its signatures are refused; an EIP-7702 delegation keeps working. changeSigner changes the signer.

## Evidence

- [_parseAuthData](https://etherscan.io/address/0x3b8109853b983fe60a4a0a2d03296f94f4c2c026#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [changeSigner](https://etherscan.io/address/0x3b8109853b983fe60a4a0a2d03296f94f4c2c026#code) changes the signer; only the owner can call it.
- The signer at the block is [0x5b8c…41b5](https://etherscan.io/address/0x5b8c253517b6bd003369173109693b01cb6841b5), an account without code.

## Reviewer notes

### Mechanism

_parseAuthData (contracts/LevxStreaming.sol, line 114) recovers a signer on line 137 and tests it on line 137 against the signer it keeps in storage (signer() returns 0x5b8c253517b6bd003369173109693b01cb6841b5). Neither isValidSignature selector is in the code, so that account is never asked. changeSigner (contracts/LevxStreaming.sol, line 62) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- Ruled out: Not read here: whether the signed function can still run (a sale that ended, a cap reached, a one-time call). No signature recovery by this address is on record; calls in the last 90 days were not read.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-08: reviewed again and rewritten from checks that were re-run.

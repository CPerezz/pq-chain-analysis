---
id: agentminer-dab7658d-rotate-signer-before-migrating
format: 2
title: 'AgentMiner: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a signer moves its account to real code, and the signer can be replaced first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xdab7658d4cf074d853cd9e10737cec643a4828ee'
  name: AgentMiner
  code: verified
  code_url: https://etherscan.io/address/0xdab7658d4cf074d853cd9e10737cec643a4828ee#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setTelemetrySigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0xdab7658d4cf074d853cd9e10737cec643a4828ee'
  file: src/AgentMiner.sol
  line: 133
  has: address recovered = ECDSA.recover(batchDigest(prev, rounds), signature);
  says: submitBatch recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xdab7658d4cf074d853cd9e10737cec643a4828ee'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xdab7658d4cf074d853cd9e10737cec643a4828ee'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0xdab7658d4cf074d853cd9e10737cec643a4828ee'
  file: src/AgentMiner.sol
  line: 134
  has: if (recovered != telemetrySigner) revert BadSignature(recovered);
  says: the recovered address must be the signer it keeps in storage
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0xdab7658d4cf074d853cd9e10737cec643a4828ee'
  file: src/AgentMiner.sol
  line: 165
  has: function setTelemetrySigner
  says: setTelemetrySigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0xdab7658d4cf074d853cd9e10737cec643a4828ee'
  fn: telemetrySigner()(address)
  is: '0x533380e495c0638e66f3a42d05ce6feb653f5479'
  says: The signer it keeps in storage is 0x533380e495c0638e66f3a42d05ce6feb653f5479 at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0x533380e495c0638e66f3a42d05ce6feb653f5479'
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: submitBatch recovers with ECDSA (line 133) and compares with stored telemetrySigner (134); setTelemetrySigner rotates it; signer 0x5333\u20265479 has no code; no 1271 selector."
  claims: "467cfce4c2c5e49f958e3f8a76b0aeb574f3e9e223d7e7263db85845d6cfec79"
related: []
---

## What happens

AgentMiner accepts a call to submitBatch only with an ECDSA signature of the signer it keeps in storage. If that account takes real code its signatures are refused; an EIP-7702 delegation keeps working. setTelemetrySigner changes the signer.

## Evidence

- [submitBatch](https://etherscan.io/address/0xdab7658d4cf074d853cd9e10737cec643a4828ee#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setTelemetrySigner](https://etherscan.io/address/0xdab7658d4cf074d853cd9e10737cec643a4828ee#code) changes the signer.
- The signer at the block is [0x5333…5479](https://etherscan.io/address/0x533380e495c0638e66f3a42d05ce6feb653f5479), an account without code.

## Reviewer notes

### Mechanism

submitBatch (src/AgentMiner.sol, line 126) recovers a signer on line 133 and tests it on line 134 against the signer it keeps in storage (telemetrySigner() returns 0x533380e495c0638e66f3a42d05ce6feb653f5479). Neither isValidSignature selector is in the code, so that account is never asked. setTelemetrySigner (src/AgentMiner.sol, line 165) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- Ruled out: Not read here: whether the signed function can still run (a sale that ended, a cap reached, a one-time call). No signature recovery by this address is on record; calls in the last 90 days were not read.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.

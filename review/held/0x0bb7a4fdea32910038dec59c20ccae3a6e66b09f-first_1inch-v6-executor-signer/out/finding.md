---
id: contract-0bb7a4fd-1inch-v6-executor-signer
format: 2
title: 1inch swap executor trusts a fixed ECDSA route signer; it holds only dust
status: candidate
severity: LOW
justification: A forged key reaches only the executor's own balance, which is dust; users approve the router, not
  it.
category: quantum-exposure
pattern: PQ-4
study: top-callers-classification
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0bb7a4fdea32910038dec59c20ccae3a6e66b09f'
  code: bytecode
  code_url: https://etherscan.io/address/0x0bb7a4fdea32910038dec59c20ccae3a6e66b09f#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  whose: operator
  basis: held
activity:
  txs_90d: 2
impact: funds-loss
action: Deploy executors with a post-quantum route check or no signature gate, and route 1inch swaps through them.
evidence_level: bytecode
checks:
- id: sel-execute
  selector: '0x0bb7a4fdea32910038dec59c20ccae3a6e66b09f'
  fn: execute(address)
  says: the executor's execute entry is in its code
  for:
  - justification
  - what
- id: signer-const
  bytecode: '0x0bb7a4fdea32910038dec59c20ccae3a6e66b09f'
  has: 7f0000000000000000000000004447696e7878c0fa2c581768f04c3871a9a57b76
  says: the route signer is a constant pushed by the code
  for:
  - action
  - evidence-1
  - justification
  - what
- id: no-owner
  selector: '0x0bb7a4fdea32910038dec59c20ccae3a6e66b09f'
  fn: owner()
  absent: true
  says: the code has no owner() function
  for:
  - action
  - evidence-1
- id: signer-nonce
  nonce: '0x4447696e7878c0fa2c581768f04c3871a9a57b76'
  is: 0
  says: the signer has sent no transaction
  for:
  - evidence-2
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x0bb7a4fdea32910038dec59c20ccae3a6e66b09f'
  is: '1'
  says: the executor holds 1 wei of ETH
  for:
  - justification
  - what
  - whose
sources:
- study: top-callers-classification
  who: hand classification (Claude Opus agents reading verified source and bytecode)
  date: 2026-11-04
  by: ai-assisted
  verdict: reported
  rating: ''
- study: top-callers-classification
  who: Review09 (finding review)
  date: 2026-11-17
  by: ai-assisted
  verdict: confirmed
  rating: LOW
- study: top-callers-classification
  who: hand classification (Claude Opus agents reading verified source and bytecode), for 0x27934db9
  date: 2026-11-04
  by: ai-assisted
  verdict: reported
  rating: ''
- study: top-callers-classification
  who: Review21 (finding review), for 0x27934db9
  date: 2026-11-17
  by: ai-assisted
  verdict: confirmed
  rating: LOW
reviews: []
related: []
---

## What happens

The 1inch router calls this executor's execute during a swap; it accepts a route only if an ECDSA signature recovers to a key fixed in its code. A quantum attacker who forges that key can run any route through it, but the executor holds only dust between swaps.

## Evidence

- The [runtime code](https://etherscan.io/address/0x0bb7a4fdea32910038dec59c20ccae3a6e66b09f#code) holds the signer 0x4447696e7878c0fa2c581768f04c3871a9a57b76 as a constant and has no owner().
- The [signer](https://etherscan.io/address/0x4447696e7878c0fa2c581768f04c3871a9a57b76) has sent no transaction; it signs routes off chain.

## Reviewer notes

### Mechanism

AggregationRouterV6 swap moves the user's input token to the executor and calls execute (selector 0x4b64e492). execute recovers an ECDSA signature over the route with the precompile and compares the result with a PUSH32 constant, 0x4447696e7878c0fa2c581768f04c3871a9a57b76, before running the encoded route. The constant sits in the code; there is no owner() and no proxy slot, so only a new deployment changes it. The router enforces the user's minimum return, so a user's funds are in the executor only inside the user's own call. Gates before the recovery (disassembly): execute (dispatch to 0x2fdb) checks only the calldata length, decodes its argument and jumps to 0x39f0; no CALLER comparison lies between there and the recovery (signer pushed at offset 15164, STATICCALL at 15384), so anyone, not only the router, can call execute with a signed route.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: rotation of the signer by a setting: the key is a code constant and the code has no owner() selector.
- Ruled out: users' funds: they enter the executor only inside their own router call, which checks the minimum return.

### Questions

- Has any account approved 0x0bb7a4fdea32910038dec59c20ccae3a6e66b09f as a token spender with an allowance still open at block 26,438,999 (ERC-20 Approval logs with this address as spender)?
- What are the 27 tokens the executor holds worth at the block (the tool prices them at $0)?

### History

- 2026-11-04: reported by study top-callers-classification.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.

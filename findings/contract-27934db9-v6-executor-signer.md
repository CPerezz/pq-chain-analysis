---
id: contract-27934db9-v6-executor-signer
format: 2
title: Old 1inch swap executor accepts routes signed by one fixed ECDSA key
status: candidate
severity: LOW
justification: A forged key runs routes here, but the executor holds only dust and its key cannot change.
category: quantum-exposure
pattern: PQ-4
study: top-callers-classification
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x27934db9cd07e6368900d99047c0b39e2a6664ce'
  code: decompiled
  code_url: code/0x9c936bc47e7f905e045bdcc0cbd3b513f2d75fb9931565ba9397e934b16846d4.sol
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: funds-loss
action: Deploy new executors that check routes with a post-quantum signature; this one cannot be changed.
evidence_level: bytecode
checks:
- id: code
  code: '0x27934db9cd07e6368900d99047c0b39e2a6664ce'
  is: contract
  bytes: 18088
  says: the executor is deployed code with no proxy
  for:
  - action
- id: signer
  bytecode: '0x27934db9cd07e6368900d99047c0b39e2a6664ce'
  has: 7f0000000000000000000000004447696e7878c0fa2c581768f04c3871a9a57b76
  says: the signer 0x4447…7b76 is a constant pushed by the code
  for:
  - action
  - evidence-1
  - justification
  - what
- id: prefix
  bytecode: '0x27934db9cd07e6368900d99047c0b39e2a6664ce'
  has: 19457468657265756d205369676e6564204d6573736167653a0a3332
  says: the code hashes a signed message (Ethereum Signed Message prefix)
  for:
  - evidence-1
  - what
- id: recover
  bytecode: '0x27934db9cd07e6368900d99047c0b39e2a6664ce'
  has: 82805260015afa
  says: the code calls the ecrecover precompile at address 1 with all gas
  for:
  - evidence-1
  - what
- id: sel
  selector: '0x27934db9cd07e6368900d99047c0b39e2a6664ce'
  fn: execute(address)
  says: execute (0x4b64e492) is in the dispatcher
  for:
  - notes
- id: eoa
  code: '0x4447696e7878c0fa2c581768f04c3871a9a57b76'
  is: empty
  says: the signer is an account without code
  for:
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x27934db9cd07e6368900d99047c0b39e2a6664ce'
  is: '1'
  says: the executor holds 1 wei of ETH
  for:
  - justification
  - what
- id: tx
  tx: '0x2782d7c98392482bb01b39f28c84ef91c867a18260e0ab31ba1d846ac60f051c'
  to: '0x111111125421ca6dc452d289314280a0f8842a65'
  ok: true
  says: a successful router swap that names this executor
  for:
  - evidence-2
  - what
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
reviews:
- who: r-27934db9, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-20, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: LOW
  note: 're-rated: Unverified 1inch v6 executor: runs routes signed by one ECDSA key fixed in its code (0x4447...7b76,
    plain), not a proxy, and holds only dust (1 wei, about $0.006 in tokens). Re-rated from MEDIUM to LOW PQ-4;
    the old card''s selector check named the contract instead of the selector 0x4b64e492. Stays a candidate with
    its question (whether a forged route can take more than the executor''s own dust). The refuter agreed.'
- who: "reader-20"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The node shows bytecode with the PUSH32 signer 0x4447\u20267b76, the signed-message prefix and an ecrecover call; the signer has no code, 1 wei is held, and the router swap succeeded."
  claims: "e640b2b5af5e698dc0f56503fe725e0764838caa630f7c635c5be0821a231c17"
related: []
---

## What happens

This executor runs swap routes that 1inch's router sends it, after checking an ECDSA signature against one key written into its code. A quantum computer that recovers that key could make it run any route; it holds only dust and nobody has called it in 90 days.

## Evidence

- The [code](https://etherscan.io/address/0x27934db9cd07e6368900d99047c0b39e2a6664ce#code) holds the fixed signer 0x4447…7b76 next to a signed-message hash and an ecrecover call.
- A [swap](https://etherscan.io/tx/0x2782d7c98392482bb01b39f28c84ef91c867a18260e0ab31ba1d846ac60f051c) through 1inch's router used this executor.

## Reviewer notes

### Mechanism

Unverified code; read from the bytecode and a decompiler. Near offset 13645 the code builds the digest with the prefix 'Ethereum Signed Message:\n32', bounds s by half the curve order (offset 13725), calls the ecrecover precompile with all remaining gas (offset 14009), and compares the result with the PUSH32 constant 0x4447696e7878c0fa2c581768f04c3871a9a57b76 (offset 13790), reverting with error 0xddb5de5e otherwise. The entry is execute (selector 0x4b64e492), which AggregationRouterV6 swap (0x07ed2379) calls with the executor's address. The signer is an EOA (no code, nonce 0) whose public key is known from signatures in calldata. No proxy slots and no owner: the key cannot be replaced.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271 for the signer: the signer is fixed in code and is an EOA, and the recovery result is compared directly with it.
- Ruled out: Fixed gas on the recovery: the call forwards GAS (PUSH1 1, GAS, STATICCALL), so EIP-8151's price does not break it.
- Ruled out: The successor executor 0x0bb7a4fd has the same signer constant and its own card.

### Questions

- Unverified code: can a forged route take anything beyond the executor's own dust (for example allowances this executor holds, or user tokens mid-call)? The router checks the user's minimum return, but this is not checked here.

### History

- 2026-11-04: reported by study top-callers-classification.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.

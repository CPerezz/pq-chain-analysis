---
id: chronos-7f585077-rsa-vdf-randomness
format: 2
title: Batch order and prize draw rest on a delay proof a quantum computer can fake
status: candidate
severity: CRITICAL
justification: A forged delay proof picks the trade order and the draw winner; the hook is immutable and has no admin.
category: classical-exposure
pattern: PQ-37
study:
as_of: 2026-12-08
block: 26588000
contract:
  address: "0x7f58507732329dcc57eb647355196026efaa6880"
  name: "Chronos"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x7f58507732329dcc57eb647355196026efaa6880#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 18
  whose: users
  basis: held
activity:
  txs_90d: 8
  last: 2026-10-21
impact: funds-loss
action: Deploy a hook that draws order and winner from a source without an RSA modulus, and move the pool to it.
evidence_level: source
checks:
- id: verify
  source: "0x7f58507732329dcc57eb647355196026efaa6880"
  file: Chronos.sol
  line: 340
  has: "if (!Wesolowski.verify(seedOf(b, skip), DELAY, y, pi, nonce)) revert BadProof();"
  says: settle accepts a batch's delay output y only with a Wesolowski proof
  for: [what, evidence-1, justification]
- id: randomness
  source: "0x7f58507732329dcc57eb647355196026efaa6880"
  file: Chronos.sol
  line: 341
  has: "bytes32 rnd = keccak256(y);"
  says: the batch's randomness is the hash of y
  for: [what, evidence-1]
- id: order
  source: "0x7f58507732329dcc57eb647355196026efaa6880"
  file: Chronos.sol
  line: 351
  has: "uint256 j = uint256(keccak256(abi.encode(rnd, i))) % i;"
  says: the order in which the batch's trades run is shuffled by that randomness
  for: [what, evidence-1, justification]
- id: draw
  source: "0x7f58507732329dcc57eb647355196026efaa6880"
  file: Chronos.sol
  line: 370
  has: "uint256 prize = (drawPot * DRAW_BPS) / 10_000;"
  says: each settled batch pays a quarter of the draw pot to an order picked by the same randomness
  for: [what, justification]
- id: modulus
  source: "0x7f58507732329dcc57eb647355196026efaa6880"
  file: Wesolowski.sol
  line: 11
  has: 'bytes internal constant N = hex"c7970ceedcc3b0754490201a7aa613cd73911081'
  says: the proof works modulo the RSA-2048 challenge number
  for: [what, evidence-2]
- id: check
  source: "0x7f58507732329dcc57eb647355196026efaa6880"
  file: Wesolowski.sol
  line: 25
  has: "return keccak256(c) == keccak256(y) || keccak256(c) == keccak256(_negate(y));"
  says: the proof passes when pi^l times x^r equals plus or minus y modulo N, which anyone who knows the group order can arrange for any y
  for: [what, evidence-2, notes]
- id: immutable-owner
  source: "0x7f58507732329dcc57eb647355196026efaa6880"
  file: Chronos.sol
  line: 96
  has: "address public immutable OWNER;"
  says: the owner is fixed at deployment and only receives fees
  for: [justification, notes]
- id: no-proxy
  storage: "0x7f58507732329dcc57eb647355196026efaa6880"
  slot: "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"
  is: 0
  says: no EIP-1967 implementation slot; the hook is not a proxy
  for: [justification]
- id: settled
  tx: "0xc6aaff23ab596499015cb638eaf69758d4c2e24b49ce08440ddd37b73f9769d8"
  to: "0x7f58507732329dcc57eb647355196026efaa6880"
  ok: true
  says: a batch was settled with a delay proof on chain
  for: [evidence-3]
- id: batches
  call: "0x7f58507732329dcc57eb647355196026efaa6880"
  fn: nextToSettle()(uint256)
  is: 2
  says: two batches have been settled
  for: [evidence-3, notes]
- id: pot
  call: "0x7f58507732329dcc57eb647355196026efaa6880"
  fn: drawPot()(uint256)
  is: 549295837978376
  says: the draw pot holds 0.00055 ETH
  for: [notes]
- id: held
  call: "0x7f58507732329dcc57eb647355196026efaa6880"
  fn: held()(uint256)
  is: 10000000000000000
  says: 0.01 ETH of buy orders waits in an open batch
  for: [notes, whose]
sources:
- who: "parithosh:01a257ba-645f"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews: []
related: []
---

## What happens

This Uniswap v4 hook runs trades in batches. A batch's trade order and its prize draw come from a delay proof over
the RSA-2048 modulus. A quantum computer factors that modulus, proves any output it likes, and so picks the order and
the winner; the hook cannot be changed.

## Evidence

- In the [verified source](https://etherscan.io/address/0x7f58507732329dcc57eb647355196026efaa6880#code), `settle`
  takes the output only with a Wesolowski proof, then uses its hash to order the trades and draw the prize.
- The [Wesolowski check](https://etherscan.io/address/0x7f58507732329dcc57eb647355196026efaa6880#code) works modulo the
  RSA-2048 challenge number; whoever knows its factors can satisfy it for any output.
- The hook is live: a [settlement](https://etherscan.io/tx/0xc6aaff23ab596499015cb638eaf69758d4c2e24b49ce08440ddd37b73f9769d8)
  is one of two batches settled so far.

## Reviewer notes

### Mechanism

`settle` (Chronos.sol 336-381) requires `Wesolowski.verify(seedOf(b, skip), DELAY, y, pi, nonce)` (340), sets
`rnd = keccak256(y)` (341), shuffles the batch's orders with it (351) and pays 25% of `drawPot` to an order drawn
from it (370), plus the 0.5% keeper fee to the caller. `verify` (Wesolowski.sol 15-26) takes l = a prime derived
from (x, y, nonce), r = 2^T mod l, and accepts y when pi^l · x^r = ±y mod N, N the RSA-2048 challenge number (11).
Wesolowski proofs are sound only while the order of the group modulo N is unknown. With N's factors one computes,
for any y, pi = (y · x^-r)^(l^-1 mod φ(N)) mod N, and grinds `nonce` until l is prime. So a holder of a quantum
computer settles every batch with an output of its choice: it orders the batch against the other orders (within
their limit prices) and gives the draw to its own order. Anyone may settle the oldest closed batch, so it only has
to be first. The hook has no admin, no proxy and an immutable OWNER that only collects fees; a fix is a new hook and
pool. Rated CRITICAL by rubric step 3: what it releases is taken by a forged proof, the verification cannot change,
and orders in a closed batch cannot leave except by `abort` 3 hours after nobody settled.

### Checks

- Block 26,588,000: `nextToSettle` 2, `drawPot` 0.00055 ETH, `held` 0.01 ETH, implementation slot empty.
- Header facts from the scaffold; activity counts calls in XATU's traces of the 90 days to the block.

### Questions

- Does a forged order of execution, bounded by each order's limit price, count as funds taken beyond the draw pot?

### History

- 2026-12-09: filed from issue #265 (RSA groups of unknown order) by parithosh:01a257ba-645f.

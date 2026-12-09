---
id: chronos-7f585077-rsa-vdf-randomness
format: 2
title: "Batch order and prize draw rest on a delay proof a classical attacker can fake"
status: confirmed
severity: MEDIUM
justification: "A forged delay proof picks the trade order and the draw winner; the hook is immutable but users can move to a new pool."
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
- id: delay-constructor
  source: "0x7f58507732329dcc57eb647355196026efaa6880"
  file: Chronos.sol
  line: 187
  has: "DELAY = delay;"
  says: the delay the proof uses is written once, in the constructor
  for: [justification, what]
- id: owner-pay
  source: "0x7f58507732329dcc57eb647355196026efaa6880"
  file: Chronos.sol
  line: 494
  has: '(bool ok,) = OWNER.call{value: amt}("");'
  says: OWNER only receives accumulated fees, through a call anyone may make
  for: [justification, notes]
- id: no-proxy
  storage: "0x7f58507732329dcc57eb647355196026efaa6880"
  slot: "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"
  is: 0
  says: no EIP-1967 implementation slot; the hook is not a proxy
  for: [justification, evidence-3]
- id: no-admin-slot
  storage: "0x7f58507732329dcc57eb647355196026efaa6880"
  slot: "0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103"
  is: 0
  says: the EIP-1967 admin slot is empty
  for: [justification]
- id: no-beacon-slot
  storage: "0x7f58507732329dcc57eb647355196026efaa6880"
  slot: "0xa3f0ad74e5423aebfd80d3ef4346578335a9a72aeaee59ff6cb3582b35133d50"
  is: 0
  says: the EIP-1967 beacon slot is empty
  for: [justification]
- id: no-upgrade
  selector: "0x7f58507732329dcc57eb647355196026efaa6880"
  fn: upgradeTo(address)
  absent: true
  says: the runtime code has no upgrade function
  for: [justification, action]
- id: no-upgrade-call
  selector: "0x7f58507732329dcc57eb647355196026efaa6880"
  fn: upgradeToAndCall(address,bytes)
  absent: true
  says: the runtime code has no upgrade-and-call function
  for: [justification, action]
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
reviews:
- who: "qu0b:coord-20261209, DeepSeek"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: settle() takes y only with a Wesolowski proof over the RSA-2048 modulus and uses keccak(y) to order the batch and draw the prize; no proxy, upgrade, owner or admin path can retune it."
  claims: "eb6d0fcad259c536445398d649599e18968674267fe8e1c588dec0469653602d"
related: []
---

## What happens

This Uniswap v4 hook runs trades in batches. A batch's order and its prize draw come from a delay proof over RSA-2048.
An attacker with classical computing at RSA-2048's 112-bit strength factors the modulus, proves any output and picks
the order and the winner; the hook cannot be changed.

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
`rnd = keccak256(y)` (341), shuffles the batch's orders with it (351) and pays 25% of `drawPot` to a filled order
drawn from it (370), plus the 0.5% keeper fee to the caller. `verify` (Wesolowski.sol 15-26) takes l = a prime derived
from (x, y, nonce), r = 2^T mod l, and accepts y when pi^l · x^r = ±y mod N, N the RSA-2048 challenge number (11).
Wesolowski proofs are sound only while the order of the group modulo N is unknown. With N's factors one computes,
for any y, pi = (y · x^-r)^(l^-1 mod φ(N)) mod N, and grinds `nonce` until l is prime. So an attacker who factors N
with classical computing settles every batch with an output of its choice: it orders the batch against the other
orders (within their limit prices) and gives the draw to its own order. Anyone may settle the oldest closed batch, so
it only has to be first. Nothing retunes the hook: no proxy slots, no upgradeTo selector, every setting a constant
(74-93), DELAY immutable (99, 187), OWNER immutable and only paid fees (96, 494). An order cannot be cancelled while
its batch is open; once the batch closes it is either settled or, 3 hours later, aborted with every order refunded in
full. Rated MEDIUM by rubric step 3: one forged output reorders a single closed batch within its orders' limits and
takes a quarter of the draw pot, so the loss is bounded, and the fix is a new hook and pool that users and liquidity
move to, which the table counts as fixable rather than a fix nobody can count on.

### Checks

- Block 26,588,000: `nextToSettle` 2, `drawPot` 0.00055 ETH, `held` 0.01 ETH; the EIP-1967 implementation, admin and beacon slots are zero; no `owner()`, `admin()`, `upgradeTo(address)` or `upgradeToAndCall(address,bytes)` selector in the 17,247-byte runtime code.
- The hook's settings are constants (74-93), `DELAY` is immutable and written in the constructor (99, 187), and `OWNER` is immutable, used only by `payOwner` (490), which anyone may call.
- Header facts from the scaffold; activity counts calls in XATU's traces of the 90 days to the block.

### History

- 2026-12-09: filed from issue #265 (RSA groups of unknown order) by parithosh:01a257ba-645f.
- 2026-12-09: re-rated CRITICAL to MEDIUM by rubric step 3 (classical-exposure): a forged output reorders one closed batch within its orders' limit prices and takes a quarter of the draw pot per settlement, and the fix is a new hook and pool that users move to, which the table counts as fixable.
- 2026-12-09: confirmed at block 26,588,000: every proxy slot zero, no upgrade selector, constant settings and an immutable DELAY; wording read for a classical RSA-2048 attacker.

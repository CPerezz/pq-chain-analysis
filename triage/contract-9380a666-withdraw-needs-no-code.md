---
id: contract-9380a666-withdraw-needs-no-code
format: 2
title: Players who move their account to code can no longer take winnings from this game
status: candidate
severity: INFORMATIONAL
justification: Nothing breaks unless a player moves its account to code; its admin can still pay out the whole balance.
category: migration-notice
pattern: PQ-26
study:
as_of: 2026-12-08
block: 26588000
contract:
  address: "0x9380a66619b5f6ca17629054bfceda879db4268c"
  name:
  project:
  label:
  code: decompiled
  code_url: code/0xf172c1d693365d996650e532eefb40ccad0a1233ddf56e024647ccb70d52f71a.sol
  proxy_of:
  copies: 1
  family:
  upgradeable:
  admin: "0x8c6b5792c04ce7948ea6e676faf3f80624667edb"
value:
  usd: 62182
  whose: users
  basis: held
activity:
  txs_90d: 76
  last: 2026-12-04
impact: liveness
action: Tell players to take their winnings before they move their accounts to code; the admin can pay out the rest.
evidence_level: onchain
checks:
- id: humans-string
  bytecode: "0x9380a66619b5f6ca17629054bfceda879db4268c"
  has: 736f7272792068756d616e73206f6e6c79
  says: the code carries the revert reason "sorry humans only"
  for: [what, evidence-1]
- id: take-with-code
  call: "0x9380a66619b5f6ca17629054bfceda879db4268c"
  data: "0x159090bd"
  from: "0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2"
  reverts_with: sorry humans only
  says: take called from an address with code reverts at the gate
  for: [what, evidence-1, justification]
- id: team-with-code
  call: "0x9380a66619b5f6ca17629054bfceda879db4268c"
  fn: take4Team()()
  from: "0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2"
  reverts_with: sorry humans only
  says: take4Team is gated the same way
  for: [what, evidence-1]
- id: angle-with-code
  call: "0x9380a66619b5f6ca17629054bfceda879db4268c"
  fn: take4Angle()()
  from: "0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2"
  reverts_with: sorry humans only
  says: take4Angle is gated the same way
  for: [what, evidence-1]
- id: parter-with-code
  call: "0x9380a66619b5f6ca17629054bfceda879db4268c"
  fn: take4Parter()()
  from: "0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2"
  reverts_with: sorry humans only
  says: take4Parter is gated the same way
  for: [what, evidence-1]
- id: weth-code
  code: "0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2"
  is: contract
  says: the caller of those checks has code
  for: [evidence-1]
- id: take-without-code
  call: "0x9380a66619b5f6ca17629054bfceda879db4268c"
  data: "0x159090bd"
  from: "0xec1ff72834fd25cfb3ea9381a739c36683164cc1"
  is: "0x"
  says: take from a player's address without code succeeds
  for: [evidence-1, justification]
- id: player-code
  code: "0xec1ff72834fd25cfb3ea9381a739c36683164cc1"
  is: empty
  says: that player has no code today
  for: [evidence-1]
- id: take-tx
  tx: "0x91e29e7b6bbd5d7b19ce104c63f471bc17be1d96b6557a65c3db3f1de0c8c37d"
  to: "0x9380a66619b5f6ca17629054bfceda879db4268c"
  ok: true
  says: that player's take succeeded in the window and paid 0.03 ETH
  for: [evidence-2, notes]
- id: admin-slot
  storage: "0x9380a66619b5f6ca17629054bfceda879db4268c"
  slot: 0
  is: "0x8c6b5792c04ce7948ea6e676faf3f80624667edb"
  says: the admin the code checks for its sweep
  for: [admin, notes]
- id: admin-sweep
  call: "0x9380a66619b5f6ca17629054bfceda879db4268c"
  data: "0x61011a07000000000000000000000000000000000000000000000000000000000000dead"
  from: "0x8c6b5792c04ce7948ea6e676faf3f80624667edb"
  is: "0x"
  says: the admin can send the whole balance to any address
  for: [admin, justification, action, evidence-2]
- id: other-sweep
  call: "0x9380a66619b5f6ca17629054bfceda879db4268c"
  data: "0x61011a07000000000000000000000000000000000000000000000000000000000000dead"
  from: "0x0000000000000000000000000000000000000001"
  reverts: true
  says: anyone else is refused
  for: [admin, evidence-2]
- id: admin-eoa
  code: "0x8c6b5792c04ce7948ea6e676faf3f80624667edb"
  is: empty
  says: the admin is an account without code
  for: [notes]
sources:
- who: "parithosh:01a257ba-645f"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews: []
related: []
---

## What happens

This unverified game holds 43 ETH and pays players' winnings only through take functions that refuse any caller with
code. A player whose account moves to code, as accounts moving to post-quantum keys do, can no longer take them; only
the game's admin, who can send out the whole balance, could still pay that player.

## Evidence

- In the [bytecode](https://etherscan.io/address/0x9380a66619b5f6ca17629054bfceda879db4268c#code), take, take4Team, take4Angle and take4Parter revert with "sorry humans only" when called from a contract, and succeed from a player without code.
- A [take](https://etherscan.io/tx/0x91e29e7b6bbd5d7b19ce104c63f471bc17be1d96b6557a65c3db3f1de0c8c37d) paid a player in the window; the [admin](https://etherscan.io/address/0x8c6b5792c04ce7948ea6e676faf3f80624667edb) can send the whole balance to any address.

## Reviewer notes

### Mechanism

Read from a heimdall 0.9.2 decompile (code/0xf172....sol). take (0x159090bd), take4Team, take4Angle, take4Parter
and buy require the caller to have no code; the take functions pay msg.sender by transfer. The code check refuses an
account that adopted code for good (an EIP-7702 delegation too, which its holder can clear). The admin in slot 0
(0x8c6b...7edb, no code, 3 transactions sent) can send the whole balance to any address (0x61011a07) or a chosen
amount (0xf673011d), so a migrated player depends on the admin: impact liveness, not locked funds.

### Checks

- Block 26,588,000: each take function from WETH reverts "sorry humans only"; take from three players without code
  succeeds (one is checked here); the sweep from the admin succeeds and reverts for others.
- XATU: 76 calls in the 90 days to the block; 1.45 ETH paid to 5 addresses.
- Scaffold: 22,511 bytes, no proxy slots, not verified; 43.30 ETH + 1 priced token = $62,182.

### Questions

- The scaffold left upgradeable empty (a DELEGATECALL opcode or an upgrade selector is present); the decompile shows
  no upgrade function. Is the delegatecall a library call?

### History

- 2026-12-09: filed from issue #204 (code-size gates) by parithosh:01a257ba-645f.

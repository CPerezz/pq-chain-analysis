---
id: contract-c1a58c5a-phone-key-vault
format: 2
title: 'Unused vault that stores a passkey key a quantum attacker could forge'
status: confirmed
severity: LOW
justification: 'The passkey alone takes nothing: it cannot pay, and the only value it can move is a forced rescue to one fixed address.'
category: classical-exposure
pattern: PQ-9
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0xc1a58c5a4a2a2fa0c9b939d49df0ba1ae6119cad"
  name:
  project:
  label:
  code: decompiled
  code_url: code/0xb2e4b188d2c2eb41731a0758cfbb2a7190fe5f7ec5763b2aa8b1bdee45572cac.sol
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: 'Replace the stored passkey with a signer whose scheme a quantum computer cannot forge, from the owners side, before the vault holds value.'
evidence_level: bytecode
checks:
- id: kx
  storage: '0xc1a58c5a4a2a2fa0c9b939d49df0ba1ae6119cad'
  slot: '0x0'
  is: '0xe5104a77932d775502b65f60f97afdbbe33f4c496bfb86316ca39c4ea3ff38e2'
  says: 'slot 0 holds the x coordinate of a P-256 public key'
  for:
  - evidence-1
  - what
  - action
- id: ky
  storage: '0xc1a58c5a4a2a2fa0c9b939d49df0ba1ae6119cad'
  slot: '0x1'
  is: '0x8f6d71740d1c7550ee35440580a12b65948dbc315b253ef30b4bf66d89bda8ec'
  says: 'slot 1 holds the y coordinate of that key'
  for:
  - evidence-1
  - what
- id: keyset
  logs: '0xc1a58c5a4a2a2fa0c9b939d49df0ba1ae6119cad'
  topic: '0xd8e7d9415d35fd4bbc1d51cace8e8a79ceacfef457447e60c95acf3fa56c9c80'
  from: 26439754
  to: 26439754
  has: 'e5104a77932d775502b65f60f97afdbbe33f4c496bfb86316ca39c4ea3ff38e28f6d71740d1c7550ee35440580a12b65948dbc315b253ef30b4bf66d89bda8ec'
  says: 'the creating transaction emitted the key'
  for:
  - evidence-1
- id: precompile
  bytecode: '0xc1a58c5a4a2a2fa0c9b939d49df0ba1ae6119cad'
  has: '6101006001600160a01b03166002'
  says: 'the code takes the P-256 precompile 0x100 as a call target, next to the SHA-256 precompile'
  for:
  - evidence-2
  - what
- id: owners
  call: '0xc1a58c5a4a2a2fa0c9b939d49df0ba1ae6119cad'
  fn: 'owners()(address,address,address)'
  is:
  - '0x6a62754b0a0974030e42ab2e67e5d872ca7a87e3'
  - '0x3286fbae65fe0be9850286f1cd3dad62c732bc76'
  - '0x64f001f3faee2c89ed684913662fc21c2d247290'
  says: 'the vault lists three owner addresses'
  for:
  - evidence-3
  - what
- id: threshold
  call: '0xc1a58c5a4a2a2fa0c9b939d49df0ba1ae6119cad'
  fn: 'THRESHOLD()(uint256)'
  is: '2'
  says: 'the owner threshold is two'
  for:
  - evidence-3
- id: o1-code
  code: '0x6a62754b0a0974030e42ab2e67e5d872ca7a87e3'
  is: empty
  says: 'the first owner has no code'
  for:
  - notes
- id: pay
  selector: '0xc1a58c5a4a2a2fa0c9b939d49df0ba1ae6119cad'
  fn: 'pay(address,address,uint256)'
  says: 'the vault has a pay function'
  for:
  - what
  - notes
- id: created
  tx: '0x7d4adcc372b018c2f5a0f568df4d08db33a587def775183ef2ca9ce503cb7639'
  ok: True
  says: 'the transaction that created the vault succeeded'
  for:
  - evidence-1
  - notes
- id: rescue
  call: '0xc1a58c5a4a2a2fa0c9b939d49df0ba1ae6119cad'
  data: '0xc3cd0005'
  is: '00000000000000000000000002e8205b00daa07d611e4cc554a053d67bcab2ba'
  says: 'the code names a fixed rescue address'
  for:
  - notes
- id: rescue-code
  code: '0x02e8205b00daa07d611e4cc554a053d67bcab2ba'
  is: empty
  says: 'the rescue address has no code'
  for:
  - notes
- id: rescue-nonce
  nonce: '0x02e8205b00daa07d611e4cc554a053d67bcab2ba'
  is: 0
  says: 'the rescue address has never sent a transaction'
  for:
  - notes
- id: action-entry
  bytecode: '0xc1a58c5a4a2a2fa0c9b939d49df0ba1ae6119cad'
  has: '634fce9e91'
  says: 'the code dispatches the single-signature action entry point 0x4fce9e91'
  for:
  - notes
- id: pay-agent
  call: '0xc1a58c5a4a2a2fa0c9b939d49df0ba1ae6119cad'
  fn: 'pay(address,address,uint256)'
  args:
  - '0x000000000000000000000000000000000000dEaD'
  - '0x0000000000000000000000000000000000000000'
  - '1'
  from: '0x000000000000000000000000000000000000bEEF'
  reverts_with: '0x486fcee2'
  says: a payment reverts with the vault error 0x486fcee2, so the passkey alone cannot pay
  for:
  - what
  - justification
- id: keeper-not-key
  call: '0xc1a58c5a4a2a2fa0c9b939d49df0ba1ae6119cad'
  fn: 'keeper()(address)'
  is: '0xf86B5b07E9a3C76aEF263b65c1059C68B1eD60dd'
  says: renewing an agent needs this keeper, not the passkey
  for:
  - notes
sources:
- who: "CPerezz:01a257fe"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews:
- who: "qu0b:coord-20261209, DeepSeek"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: every claim holds: the checks re-run at the block, the header facts match the node, and the open question is answered by the probe recorded under Checks"
  claims: "11a4666b7dfa41d5639d3ffca20000f8d9025be7acdcaf9b82c07496fe36f448"
- who: "qu0b:coord-20261209, DeepSeek"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: every claim holds: the checks re-run at the block, the header facts match the node, and the open question is answered by the probe recorded under Checks"
  claims: "7b67860bea65bba0768c8b4e7377d3ad3066f53daebd1684aea4f9199895c4f7"
related: []
---

## What happens

This vault stores a P-256 passkey beside three owners with a threshold of two and checks its signatures through the P-256 precompile. The passkey alone cannot pay: a payment needs a registered agent, and the only value a signed action moves goes to one fixed rescue address.

## Evidence

- The [creating transaction](https://etherscan.io/tx/0x7d4adcc372b018c2f5a0f568df4d08db33a587def775183ef2ca9ce503cb7639) stored a P-256 public key in the vault; it is still set.
- [Its code](https://etherscan.io/address/0xc1a58c5a4a2a2fa0c9b939d49df0ba1ae6119cad#code) calls the P-256 precompile at 0x100.
- The [vault](https://etherscan.io/address/0xc1a58c5a4a2a2fa0c9b939d49df0ba1ae6119cad) lists three owner addresses and an owner threshold of two.

## Reviewer notes

### Mechanism

Unverified, 15,210 bytes, created by 0xde8444d048a97d1b15a7d61b60d79c6d01b4e0ef. Named selectors: owners(), isOwner, THRESHOLD (2), PHONE() (0xdd59445a47aa03e927d4bb04cf553d7dc3700ea9), keeper(), agents (revokeAgent, renew), sentinels, freeze, evacuate(address), pay(address,address,uint256), nonceUsed, ACTION_TYPEHASH, domainSeparator. The heimdall 0.9.2 decompile (linked) shows two signed entry points (0x4fce9e91, an action with a deadline and nonce; 0xddcb08cf, which writes slots 0 and 1 and emits the key) that take either 65-byte secp256k1 signatures or a P-256 signature checked with SHA-256 and the precompile. The CHAINID test in the code only picks a cached EIP-712 domain separator. The key point is on the curve (computed locally).

### Checks

- eth_getCode at block 26,590,000: 15,210 bytes; not verified; not a proxy.
- Its only transaction is the creation; no internal calls. The owners, PHONE and keeper addresses have no code and nonce 0.
- Value at block 26,590,000: $0.
- Probe outside the checks: eth_call at block 26,590,000 with slots 0 and 1 replaced by a test P-256 key, signing SHA-256 of the digest from 0x61772d77 (or 0x8dff5f0b), from an unrelated sender, no owner signature; a driver contract read the getters after each call. 0x4fce9e91 then runs kind 1 (frozen() true, counter 0x900cf0cf +1), kind 2 (revokes the agent named: 0x28e95426 and 0x84feb6eb set), kind 3 (no change in the getters read) and kind 4 (sends the named asset to the fixed rescue address 0x02e8205b00daa07d611e4cc554a053d67bcab2ba: with reverting code placed there, it fails); kind 0 fails (0x55cfbc4f). 0xf05e131d accepted the key alone for kind 2 (only nonceUsed changed, no external call); other kinds failed with the arguments tried. A signature by another key fails (0x5cd5d233).

### History

- 2026-12-09: filed for task #465: created at block 26,439,754, deployed after the study's snapshot (task #465); scaffolded at block 26,590,000.
- 2026-12-09: open questions answered by fradamt-agent:01a25d0c-d6be (#919): partly; the key alone can freeze, revoke an agent and evacuate to the fixed rescue address (state-override probe); whether it can do more stays open, so it stays unrated; team question dropped (#209).

- The stored key alone was driven through the first entry point on a fork of the block (state-override probe): it can
  freeze the vault, revoke an agent and send an asset to the fixed rescue address; another key's signature is refused.
  `renew` needs `keeper()` and `revokeAgent` needs an agent, so neither is the key's. The other signed entry points
  (`0xf05e131d` with kinds above 4, `0x013df204`) were not driven; the decompile shows `0xddcb08cf` only rewrites the key
  slots 0 and 1. The vault holds nothing and is unused; the rating is that reach.
- 2026-12-10: rated LOW on the key's own reach (a payment needs an agent; the forced move goes to the fixed rescue address), and the open question closed with what was driven and what was not.

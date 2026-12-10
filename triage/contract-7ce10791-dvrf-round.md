---
id: contract-7ce10791-dvrf-round
format: 2
title: Unverified battle game settles stakes on Supra rounds quantum computers foresee
status: candidate
severity:
justification:
category: classical-exposure
pattern: PQ-6
study:
as_of: 2026-12-08
block: 26588000
contract:
  address: "0x7ce1079149934e10bc8812a8cf58fede1b133c6f"
  name:
  project:
  label:
  code: decompiled
  code_url: code/0x4a58678b3abd36905b1dfe132a651be560a8e8c104722f15c5a31c6d361c5eec.sol
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x5823d5c39fd310f8df4b22fe78c7d253210c0915"
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 0
  last:
impact:
action:
evidence_level: bytecode
checks:
- id: router-slot
  storage: "0x7ce1079149934e10bc8812a8cf58fede1b133c6f"
  slot: 6
  is: "0x23726e27ec79d421cf58c815d37748afcafec9e400030d400003000500200004"
  says: the game stores Supra's router (top 20 bytes) as the only caller of its randomness callback
  for: [what, evidence-1]
- id: usdt
  storage: "0x7ce1079149934e10bc8812a8cf58fede1b133c6f"
  slot: 2
  is: "0x0000000000000000000000dac17f958d2ee523a2206206994597c13d831ec701"
  says: USDT is a supported stake token
  for: [what, evidence-1]
- id: router-msg
  bytecode: "0x7ce1079149934e10bc8812a8cf58fede1b133c6f"
  has: 4f6e6c792074686520537570726120526f75746572
  says: the callback carries the revert reason "Only the Supra Router ..." for any other caller
  for: [what, evidence-1]
- id: owner
  call: "0x7ce1079149934e10bc8812a8cf58fede1b133c6f"
  fn: owner()(address)
  is: "0x5823d5c39fd310f8df4b22fe78c7d253210c0915"
  says: the game's owner
  for: [notes]
- id: router-generator
  storage: "0x23726e27ec79d421cf58c815d37748afcafec9e4"
  slot: 4
  is: "0x000000000000000000000001b24efe202dfcd2c0aed293d0078863fbcb84f9eb"
  says: Supra's router forwards rounds only from the generator 0xb24efe20, which checks them with one BN254 BLS key
  for: [what, evidence-1]
- id: gen-pairing
  source: "0x343027e1b7fa744679cd2596b2f7b4c823d939b1"
  file: BLS.sol
  line: 44
  has: "callSuccess := staticcall(precompileGasCost, 8, input, 384, out, 0x20)"
  says: the generator's check is a BN254 pairing
  for: [what, evidence-1]
- id: no-proxy
  storage: "0x7ce1079149934e10bc8812a8cf58fede1b133c6f"
  slot: "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"
  is: 0
  says: not an EIP-1967 proxy
  for: [notes]
- id: withdraw-owner
  call: "0x7ce1079149934e10bc8812a8cf58fede1b133c6f"
  fn: withdraw()
  from: "0x000000000000000000000000000000000000dead"
  reverts_with: "0x118cdaa7000000000000000000000000000000000000000000000000000000000000dead"
  says: the only ETH payout, withdraw(), is owner-only
  for: [what, justification]
- id: battle-words-getter
  selector: "0x7ce1079149934e10bc8812a8cf58fede1b133c6f"
  fn: getBattleRnds(uint256)
  absent: false
  says: the recorded word is reachable only through a view
  for: [what]
- id: battle-callback
  selector: "0x7ce1079149934e10bc8812a8cf58fede1b133c6f"
  fn: fulfillBattleRandomWords(uint256,uint256[])
  absent: false
  says: the router-only callback exists (0x6fde2b2e)
  for: [what, evidence-1]
- id: balance
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  fn: getEthBalance(address)(uint256)
  args: ["0x7ce1079149934e10bc8812a8cf58fede1b133c6f"]
  is: 0
  says: the contract holds no ETH at the block
  for: [notes]
- id: impl-slot
  storage: "0x7ce1079149934e10bc8812a8cf58fede1b133c6f"
  slot: "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"
  is: 0
  says: the EIP-1967 implementation slot is empty
  for: [notes]
- id: admin-slot
  storage: "0x7ce1079149934e10bc8812a8cf58fede1b133c6f"
  slot: "0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103"
  is: 0
  says: the EIP-1967 admin slot is empty
  for: [notes]
- id: beacon-slot
  storage: "0x7ce1079149934e10bc8812a8cf58fede1b133c6f"
  slot: "0xa3f0ad74e5423aebfd80d3ef4346578335a9a72aeaee59ff6cb3582b35133d50"
  is: 0
  says: the beacon slot is empty
  for: [notes]
- id: eip1822-slot
  storage: "0x7ce1079149934e10bc8812a8cf58fede1b133c6f"
  slot: "0xc5f16f0fcc639fa48a6947836d9850f504798523bf8c9a3a87d5876cf622bcf7"
  is: 0
  says: the EIP-1822 proxiable slot is empty
  for: [notes]
- id: zos-impl
  storage: "0x7ce1079149934e10bc8812a8cf58fede1b133c6f"
  slot: "0x7050c9e0f4ca769c69bd3a8ef740bc37934f8e2c036e5a723fd8ee048ed3f8c3"
  is: 0
  says: the ZeppelinOS implementation slot is empty
  for: [notes]
- id: zos-admin
  storage: "0x7ce1079149934e10bc8812a8cf58fede1b133c6f"
  slot: "0x10d6a54a4754c8869d6886b5f5d7fbfa5b4522237ea5c60d11bc4e7a1ff9390b"
  is: 0
  says: the ZeppelinOS admin slot is empty
  for: [notes]
- id: no-upgrade
  selector: "0x7ce1079149934e10bc8812a8cf58fede1b133c6f"
  fn: upgradeTo(address)
  absent: true
  says: there is no upgrade function
  for: [notes]
- id: no-upgrade-call
  selector: "0x7ce1079149934e10bc8812a8cf58fede1b133c6f"
  fn: upgradeToAndCall(address,bytes)
  absent: true
  says: there is no upgrading proxy entry point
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

This unverified game takes players' token stakes, such as USDT, into battles and settles them on random numbers from
Supra's dVRF, which one BN254 BLS key signs. A quantum computer that recovers that key knows each result once it is
requested; whether anyone can still act on it is not established.

## Evidence

- Its [bytecode](https://etherscan.io/address/0x7ce1079149934e10bc8812a8cf58fede1b133c6f#code) accepts randomness only from [Supra's router](https://etherscan.io/address/0x23726e27ec79d421cf58c815d37748afcafec9e4#code) and stores USDT as a stake token.
- The router forwards rounds only from [Supra's generator](https://etherscan.io/address/0x343027e1b7fa744679cd2596b2f7b4c823d939b1#code), which checks them with a BN254 pairing against one key.

## Reviewer notes

### Mechanism

Read from the decompile: joinBattle takes a stake by transferFrom, startBattleByOperator requests randomness, and
fulfillBattleRandomWords (router only) records the rounds that decide the battle; the payout transfers the token.
setVRFConfig changes only gas settings; nothing seen changes the router. Supra's rounds hash the request block, so
they are known only once requested. 10 calls from block 20,840,955 to 20,856,855; none in the 90 days to the block.

### Checks

- Block 26,588,000: the bytecode markers and calls above; the heimdall 0.9.2 decompile under code/.
- Activity from XATU traces of the 90 days to the block.

### Questions

The callback records the words and nothing on chain reads them into a decision: fulfillBattleRandomWords
(0x6fde2b2e) and fulfillRecordRandomWords store the Supra words in a packed array, set a ready flag and emit
BattleVrfReady or RecordVrfReady, and the only transfer-out paths are withdraw() and withdrawToken(address), both
owner-only. What the round decides is therefore settled off chain by the operator; whether that off-chain use counts
as this contract's exposure is the open question, for the lead rather than the chain.

### History

- 2026-12-10: re-read at block 26,588,000: the callback only stores the words and emits; no function reads them into
  a battle or a payout, and withdraw()/withdrawToken(address) are owner-only, so the round gates nothing on chain.
  Six proxy slots and the upgrade selectors are empty/absent. Question narrowed to the off-chain use.
- 2026-12-09: filed from issue #383 (beacon contracts #365 left out) by parithosh:01a257ba-645f.
- 2026-12-09: re-read at block 26,588,000: the randomness callback is gated on Supra's router, the stake token is USDT (slot 2), and setVRFConfig moves only the gas settings; what the word settles is still unestablished, so it stays a candidate.

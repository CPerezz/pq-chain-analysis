---
id: bornhook-df994128-drand-round
format: 2
title: 'BornHook pays each hour''s pot on a drand round a key holder knows early'
status: candidate
severity:
justification: 'A recovered beacon key reveals the measuring moment and seed early; a profitable strategy is not established.'
category: classical-exposure
pattern: PQ-6
study:
as_of: 2026-12-08
block: 26588000
contract:
  address: "0xdf994128a26dd123a07f86ef2ebb7462322498cc"
  name: "BornHook"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xdf994128a26dd123a07f86ef2ebb7462322498cc#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact:
action: 'No upgrade or admin path exists; stakers can only leave their houses. A new hook needs a post-quantum beacon.'
evidence_level: source
checks:
- id: last-shot
  call: '0xdf994128a26dd123a07f86ef2ebb7462322498cc'
  fn: lastShot()(uint256)
  is: 498815
  says: the latest measured shot equals lastDrandShot at this block
  for: [evidence-3, notes]
- id: verify
  source: '0xdf994128a26dd123a07f86ef2ebb7462322498cc'
  file: src/BornHook.sol
  line: 532
  has: 'rand = Drand.verify(round, sig);'
  says: measure takes the hour's randomness from the drand signature the caller supplies
  for:
  - what
  - evidence-1
- id: outcome
  source: '0xdf994128a26dd123a07f86ef2ebb7462322498cc'
  file: src/BornHook.sol
  line: 537
  has: 'landed = uint8(Register.sample(at, uint256(keccak256(abi.encode(rand, OUTCOME)))));'
  says: the randomness draws the house the shot lands on
  for:
  - what
  - evidence-1
- id: prize
  source: '0xdf994128a26dd123a07f86ef2ebb7462322498cc'
  file: src/BornHook.sol
  line: 556
  has: 'acc[landed] += per;'
  says: the landed house's stakers are credited the prize
  for:
  - what
  - justification
- id: pairing
  source: '0xdf994128a26dd123a07f86ef2ebb7462322498cc'
  file: src/libs/Drand.sol
  line: 113
  has: 'let paired := staticcall(400000, 0x0f, q, 0x300, add(q, 0x680), 0x20)'
  says: the signature is checked with one BLS12-381 pairing call against a fixed key
  for:
  - what
  - evidence-2
- id: no-setter
  source: '0xdf994128a26dd123a07f86ef2ebb7462322498cc'
  file: src/BornHook.sol
  line: 110
  has: 'No setter, no pause, no upgrade, no withdraw.'
  says: the source states the hook has no setter, pause or upgrade
  for:
  - justification
  - action
- id: live
  call: '0xdf994128a26dd123a07f86ef2ebb7462322498cc'
  fn: live()(bool)
  is: true
  says: the hook is live
  for:
  - evidence-3
  - notes
- id: last-drand
  call: '0xdf994128a26dd123a07f86ef2ebb7462322498cc'
  fn: lastDrandShot()(uint256)
  is: 498815
  says: the last shot measured was measured with drand
  for:
  - evidence-3
  - notes
- id: pot
  call: '0xdf994128a26dd123a07f86ef2ebb7462322498cc'
  fn: pot()(uint256)
  is: 1150868274878221
  says: the pot holds 0.00115 ETH at the block
  for:
  - notes
- id: quicknet-key
  source: '0xdf994128a26dd123a07f86ef2ebb7462322498cc'
  file: src/libs/Drand.sol
  lines: [85, 88]
  has: '5ed66304de9cf809bd274ca73bab4af5a6e9c76a4bc09e76eae8991ef5ece45a'
  says: the key the library pins is quicknet's published public key, limb by limb
  for:
  - evidence-2
  - notes
- id: no-proxy-impl
  storage: '0xdf994128a26dd123a07f86ef2ebb7462322498cc'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty, so the address is not a proxy
  for:
  - justification
- id: no-proxy-admin
  storage: '0xdf994128a26dd123a07f86ef2ebb7462322498cc'
  slot: '0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103'
  is: 0
  says: the EIP-1967 admin slot is empty
  for:
  - notes
- id: no-proxy-beacon
  storage: '0xdf994128a26dd123a07f86ef2ebb7462322498cc'
  slot: '0xa3f0ad74e5423aebfd80d3ef4346578335a9a72aeaee59ff6cb3582b35133d50'
  is: 0
  says: the beacon slot is empty
  for:
  - notes
- id: no-owner-getter
  selector: '0xdf994128a26dd123a07f86ef2ebb7462322498cc'
  fn: 'owner()'
  absent: true
  says: the code has no owner getter
  for:
  - notes
- id: no-upgrade-and-call
  selector: '0xdf994128a26dd123a07f86ef2ebb7462322498cc'
  fn: 'upgradeToAndCall(address,bytes)'
  absent: true
  says: the code has no upgrade-and-call function either
  for:
  - notes
sources:
- who: "parithosh:01a257b2-5f1e"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a25ad7-b947-72e8-b301-3725f781c131, OpenAI GPT"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Drand.sol:57-124 fixes the BLS key and hashes its round signature; BornHook.sol:531-556 derives the sampling time and seed, samples the trading register and credits the landed house."
  claims: "39d4dda3e3c3726ddfc8b0d143122bd9aa2befadd53f4aae98a2a5a960ea7758"
- who: "skylenet:T-01a25bf2-fcf0-7683-b6fd-bf216e7c50ec, Z.ai GLM"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, cmd:python3 -I /home/user/glm-reader glm-5.3-flash-uncensored {prompt} {folder}: Claims settled: BornHook.sol:532/537/556 verify the drand signature, sample the house and credit it; one pairing vs the fixed key; live, lastShot=lastDrandShot=498815; no setter or upgrade"
  claims: "bd81166b0f8df960275a2531c1ecc294507862f715d84a40d7e58f5281d92232"
related: []
---

## What happens

BornHook samples a house from its trading register using a BLS-verified beacon round and pays that house's stakers from a pot. Recovering the beacon key reveals the sampling time and seed early. The winning house also depends on trades before that time.

## Evidence

- [measure](https://etherscan.io/address/0xdf994128a26dd123a07f86ef2ebb7462322498cc#code) verifies the caller's drand signature, draws the landed house from it, and credits that house the prize.
- The check is one EIP-2537 pairing call against drand quicknet's key, fixed in the hook's [Drand library](https://etherscan.io/address/0xdf994128a26dd123a07f86ef2ebb7462322498cc#code).
- The [hook](https://etherscan.io/address/0xdf994128a26dd123a07f86ef2ebb7462322498cc#readContract) is live and its last shot was measured with drand; its source says it has no setter, pause or upgrade.

## Reviewer notes

### Mechanism

measure (512-560) verifies the beacon signature (532), derives a measuring moment and sampling seed (534-537), and samples the register at that moment. Trades can change that register after stakes lock. The landed house's active stake determines its share of the pot (540-556). Knowing the moment and seed does not by itself establish which house wins when stakes are placed. Whether trading with that foresight permits a profitable strategy remains open. The source states there is no setter, pause or upgrade (110).

### Checks

- eth_getCode at block 26,588,000: 20,859 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,588,000: no answer
- Sourcify/Blockscout for 0xdf994128a26dd123a07f86ef2ebb7462322498cc: verified, name BornHook
- value at block 26,588,000: 0.00 ETH + 0 priced tokens = $0
- live() true, lastDrandShot() 498,815 equal to lastShot(), pot() 0.00115 ETH; the pot is held as PoolManager claims, not in the hook's balance.
- Found from the curve census (bls_map_fp, bls_pairing) and Sourcify: BornHook embeds its own quicknet check (libs/Drand.sol).

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26588000.
- 2026-12-09: judgment written for issue #365; proposed CRITICAL.
- 2026-12-09: withdrew CRITICAL and funds-loss at severity step 1: advance knowledge of the winning house was not established.
- 2026-12-09: read again for #850: the key question is answered — the four 32-byte limbs at Drand.sol:85-88 are drand
  quicknet's published public key (0x83cf0f…5ece45a from the chain's info endpoint), and `pot()` is 0.00115 ETH at the
  block, so the beacon and the prize are real; the profitability question stays open, so no rating and a candidate.

### Questions

- Can early knowledge of the measuring moment and seed produce a profitable strategy once stake timing and the register
  the shooter trades are accounted for? The landed house is sampled from the trading register at the measuring moment,
  which trades still change before it, so whether a final trade can fix the landed house — and so the rating — is not
  established from the source or the chain.
- Which team runs it? The source names none.

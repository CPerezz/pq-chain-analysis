---
id: contract-12f0a9f5-fixed-signer
format: 2
title: This swap router's signed orders check its owner key; the twin is not read
status: candidate
severity:
justification:
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0x12f0a9f57d37d99f6fc17ad5104479e3e15dddd1"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x12f0a9f57d37d99f6fc17ad5104479e3e15dddd1#code
  proxy_of:
  copies: 1
  family:
  upgradeable:
  admin: "0x4f114c3cfe296a4add2c75076f2cc90c5dae16f9"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact:
action:
evidence_level: bytecode
checks:
- id: getter
  call: "0x12f0a9f57d37d99f6fc17ad5104479e3e15dddd1"
  fn: owner()(address)
  is: "0x4f114c3cfe296a4add2c75076f2cc90c5dae16f9"
  says: owner is 0x4f114c3cfe296a4add2c75076f2cc90c5dae16f9
  for:
  - what
  - evidence-1
- id: entry
  selector: "0x12f0a9f57d37d99f6fc17ad5104479e3e15dddd1"
  fn: pancakeV3SwapCallback(int256,int256,bytes)
  says: pancakeV3SwapCallback(int256,int256,bytes) is in the runtime
  for:
  - what
- id: prec
  bytecode: "0x12f0a9f57d37d99f6fc17ad5104479e3e15dddd1"
  has: "60015afa"
  says: it calls the ecrecover precompile with all remaining gas
  for:
  - evidence-2
- id: owner-eoa
  code: "0x4f114c3cfe296a4add2c75076f2cc90c5dae16f9"
  is: empty
  says: the owner has no code
  for: [evidence-1]
- id: no-pull
  bytecode: "0x12f0a9f57d37d99f6fc17ad5104479e3e15dddd1"
  has: "6323b872dd"
  absent: true
  says: the runtime has no transferFrom selector
  for: [notes]
- id: cmp-owner
  bytecode: "0x12f0a9f57d37d99f6fc17ad5104479e3e15dddd1"
  has: "5f546001600160a01b0391821691168114"
  says: a recovered address is compared (EQ) with storage slot 0, the owner slot owner() reads
  for: [evidence-2, what]
sources:
- who: "skylenet:01a26141-773e-73fc-8448-f1b9387575c2"
  date: 2026-12-10
  by: ai-assisted
  verdict: reported
reviews: []
related: []
---

## What happens

A swap router with Uniswap and PancakeSwap callbacks. Its 0x37be1d1e entry takes an order with a deadline and a signature, and goes on only when ecrecover returns owner(). Whether the owner keeps the same swap by a direct call, and whose funds a signed swap spends, is not read.

## Evidence

- owner() is 0x4f11...16f9 at block 26,590,000, an account without code ([contract](https://etherscan.io/address/0x12f0a9f57d37d99f6fc17ad5104479e3e15dddd1#code)).
- 0x37be1d1e recovers the order's signer with ecrecover and compares it with the owner slot ([bytecode](https://etherscan.io/address/0x12f0a9f57d37d99f6fc17ad5104479e3e15dddd1#code)).

## Reviewer notes

### Mechanism

0x37be1d1e checks the order's deadline (transaction expired) and recipient (recipient is zero), then calls OpenZeppelin's tryRecover helper (called at pc 0x31f5) and compares the result with the Ownable owner slot, the one owner() returns and transferOwnership writes (slot 0; the comparison is at pc 0x21e3, read in the disassembly and the sevm 0.7 decompile). That comparison is reached from 0x37be1d1e and from 0x33d8bedd alike. The router pays pools from its own balance: the runtime holds ERC-20 transfer (0xa9059cbb) and neither transferFrom nor a permit2 pull. The owner can hand ownership to another key by a direct call, so the comparison follows the owner.

### Checks

- eth_getCode at block 26,590,000: 17,373 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() at block 26,590,000: 0x4f114c3cfe296a4add2c75076f2cc90c5dae16f9
- Sourcify/Blockscout for 0x12f0a9f57d37d99f6fc17ad5104479e3e15dddd1: not verified
- value at block 26,590,000: 0.00 ETH + 0 priced tokens = $0
- Second reading at block 26,590,000: the recovered address is compared with owner() (slot 0, pc 0x21e3); owner() has no code.
- Not decided: the pattern. A signed swap that only the owner can authorise and a direct owner function for the same swap would make it PQ-19.

### History

- 2026-12-10: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-10: second reading (#1506): the recovered address is owner(); pattern and twin still open.

### Questions

- Who supplies the input of a signed 0x37be1d1e swap: the caller's ETH (msg.value must equal an order field), the router's own balance, or both? That decides whether the owner signs for users (PQ-17) or for itself.
- Does the owner-only 0x33d8bedd (it requires CALLER to be owner()) perform the same swap without a signature? Then the card is PQ-19, else PQ-17.
- 0x33d8bedd reaches the same owner comparison as 0x37be1d1e: is it a second signed entry, or does it pass for the owner calling directly?

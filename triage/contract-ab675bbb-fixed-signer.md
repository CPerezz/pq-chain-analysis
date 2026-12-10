---
id: contract-ab675bbb-fixed-signer
format: 2
title: This pool callback carries a fixed owner whose comparison is not read
status: candidate
severity:
justification:
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0xab675bbb1b17b9694d913e5590aa1299af06b5de"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0xab675bbb1b17b9694d913e5590aa1299af06b5de#code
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
  call: "0xab675bbb1b17b9694d913e5590aa1299af06b5de"
  fn: owner()(address)
  is: "0x4f114c3cfe296a4add2c75076f2cc90c5dae16f9"
  says: owner is 0x4f114c3cfe296a4add2c75076f2cc90c5dae16f9
  for:
  - what
  - evidence-1
- id: entry
  selector: "0xab675bbb1b17b9694d913e5590aa1299af06b5de"
  fn: pancakeV3SwapCallback(int256,int256,bytes)
  says: pancakeV3SwapCallback(int256,int256,bytes) is in the runtime
  for:
  - what
- id: prec
  bytecode: "0xab675bbb1b17b9694d913e5590aa1299af06b5de"
  has: "60015afa"
  says: it calls the ecrecover precompile with all remaining gas
  for:
  - evidence-2
sources:
- who: "skylenet:01a26141-773e-73fc-8448-f1b9387575c2"
  date: 2026-12-10
  by: ai-assisted
  verdict: reported
reviews: []
related: []
---

## What happens

A pool callback with initialize, upgradeToAndCall and an owner, and a PancakeSwap callback. The runtime calls ecrecover. Whether the recovered address is compared with owner() is not read.

## Evidence

- owner() is 0x4f114c3cfe296a4add2c75076f2cc90c5dae16f9 at block 26,590,000 ([contract](https://etherscan.io/address/0xab675bbb1b17b9694d913e5590aa1299af06b5de#code)).
- The runtime calls the ecrecover precompile with all remaining gas and embeds that address ([bytecode](https://etherscan.io/address/0xab675bbb1b17b9694d913e5590aa1299af06b5de#code)).

## Reviewer notes

### Mechanism

pancakeV3SwapCallback(int256,int256,bytes) calls the ecrecover precompile. The runtime embeds 0x4f114c3cfe296a4add2c75076f2cc90c5dae16f9 and the getter returns it. The comparison of the recovered address with that constant is the open question; the disassembly was followed to the ecrecover but not through the caller that compares.

### Checks

- eth_getCode at block 26,590,000: 17,745 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() at block 26,590,000: 0x4f114c3cfe296a4add2c75076f2cc90c5dae16f9
- Sourcify/Blockscout for 0xab675bbb1b17b9694d913e5590aa1299af06b5de: not verified
- value at block 26,590,000: 0.00 ETH + 0 priced tokens = $0

### History

- 2026-12-10: scaffolded by tools/new_finding.py at block 26590000.

### Questions

- Is the address recovered by ecrecover compared with owner() 0x4f114c3cfe296a4add2c75076f2cc90c5dae16f9? Which entry point does that gate, and what does that entry point move, release or lock?

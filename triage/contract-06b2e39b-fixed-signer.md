---
id: contract-06b2e39b-fixed-signer
format: 2
title: This swap router carries a fixed guardian whose comparison is not read
status: candidate
severity:
justification:
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0x06b2e39bff129fe54fc08eb4076d3404fc340604"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x06b2e39bff129fe54fc08eb4076d3404fc340604#code
  proxy_of:
  copies: 1
  family:
  upgradeable:
  admin:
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
  call: "0x06b2e39bff129fe54fc08eb4076d3404fc340604"
  fn: GUARDIAN()(address)
  is: "0x03db85dca97bf47ab4f8dc23d360a700d9a882e9"
  says: GUARDIAN is 0x03db85dca97bf47ab4f8dc23d360a700d9a882e9
  for:
  - what
  - evidence-1
- id: entry
  bytecode: "0x06b2e39bff129fe54fc08eb4076d3404fc340604"
  has: "23a69e75"
  says: the dispatcher has the 0x23a69e75 entry point
  for:
  - what
- id: prec
  bytecode: "0x06b2e39bff129fe54fc08eb4076d3404fc340604"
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

A swap router across several venues, with a guardian and a benchmark attestor. The runtime calls ecrecover. Whether the recovered address is compared with GUARDIAN() is not read.

## Evidence

- GUARDIAN() is 0x03db85dca97bf47ab4f8dc23d360a700d9a882e9 at block 26,590,000 ([contract](https://etherscan.io/address/0x06b2e39bff129fe54fc08eb4076d3404fc340604#code)).
- The runtime calls the ecrecover precompile with all remaining gas and embeds that address ([bytecode](https://etherscan.io/address/0x06b2e39bff129fe54fc08eb4076d3404fc340604#code)).

## Reviewer notes

### Mechanism

the 0x23a69e75 entry point calls the ecrecover precompile. The runtime embeds 0x03db85dca97bf47ab4f8dc23d360a700d9a882e9 and the getter returns it. The comparison of the recovered address with that constant is the open question; the disassembly was followed to the ecrecover but not through the caller that compares.

### Checks

- eth_getCode at block 26,590,000: 23,460 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,590,000: no answer
- Sourcify/Blockscout for 0x06b2e39bff129fe54fc08eb4076d3404fc340604: not verified
- value at block 26,590,000: 0.00 ETH + 0 priced tokens = $0

### History

- 2026-12-10: scaffolded by tools/new_finding.py at block 26590000.

### Questions

- Is the address recovered by ecrecover compared with GUARDIAN() 0x03db85dca97bf47ab4f8dc23d360a700d9a882e9? Which entry point does that gate, and what does that entry point move, release or lock?

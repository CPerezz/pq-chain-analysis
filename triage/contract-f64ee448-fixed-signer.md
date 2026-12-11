---
id: contract-f64ee448-fixed-signer
format: 2
title: This sale contract's two signed entries check a fixed signer key
status: candidate
severity:
justification:
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0xf64ee448f536181ebf691549a5cd5ace2482deab"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0xf64ee448f536181ebf691549a5cd5ace2482deab#code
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
impact:
action:
evidence_level: bytecode
checks:
- id: getter
  call: "0xf64ee448f536181ebf691549a5cd5ace2482deab"
  fn: signer()(address)
  is: "0x35b2b160c2738c862fd69ebc8d62793fa4cc8ddf"
  says: signer is 0x35b2b160c2738c862fd69ebc8d62793fa4cc8ddf
  for:
  - what
  - evidence-1
- id: entry
  selector: "0xf64ee448f536181ebf691549a5cd5ace2482deab"
  fn: pay(uint256)
  says: pay(uint256) is in the runtime
  for:
  - what
- id: prec
  bytecode: "0xf64ee448f536181ebf691549a5cd5ace2482deab"
  has: "60015afa"
  says: it calls the ecrecover precompile with all remaining gas
  for:
  - evidence-2
- id: cmp
  bytecode: "0xf64ee448f536181ebf691549a5cd5ace2482deab"
  has: "7f00000000000000000000000035b2b160c2738c862fd69ebc8d62793fa4cc8ddf6001600160a01b0390811691161415"
  says: a recovered address is compared (EQ) with the signer pushed from code
  for: [evidence-2, what]
- id: ethmsg
  bytecode: "0xf64ee448f536181ebf691549a5cd5ace2482deab"
  has: "19457468657265756d205369676e6564204d6573736167653a0a3332"
  says: the runtime carries the Ethereum Signed Message prefix
  for: [what, notes]
sources:
- who: "skylenet:01a26141-773e-73fc-8448-f1b9387575c2"
  date: 2026-12-10
  by: ai-assisted
  verdict: reported
reviews: []
related: []
---

## What happens

A sale contract with a fixed signer, a Safe, an investor, a gateway and USDT. Its entries 0xaf821a3a and 0x2fb8f03f recover an Ethereum-signed-message signature and compare it with the fixed signer. What those entries move, and whether another party keeps the same act directly, is not read.

## Evidence

- signer() is 0x35b2...8ddf at block 26,590,000 ([contract](https://etherscan.io/address/0xf64ee448f536181ebf691549a5cd5ace2482deab#code)).
- The runtime compares the recovered address with that embedded signer (EQ) at two sites, reached from 0xaf821a3a and 0x2fb8f03f ([bytecode](https://etherscan.io/address/0xf64ee448f536181ebf691549a5cd5ace2482deab#code)).

## Reviewer notes

### Mechanism

Both entries hash the message with the Ethereum Signed Message prefix, recover it through OpenZeppelin's tryRecover helper (ecrecover with all remaining gas) and compare the result with the signer pushed from code (EQ, ISZERO). Each comparison site was walked back through the jump targets to its dispatcher entry. 0x2fb8f03f checks a deadline and queries the GATEWAY 0x3114e048; pay(uint256), the function the scaffold named, takes no signature. No function compares CALLER with anything, so the contract itself has no direct twin.

### Checks

- eth_getCode at block 26,590,000: 11,561 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,590,000: no answer
- Sourcify/Blockscout for 0xf64ee448f536181ebf691549a5cd5ace2482deab: not verified
- value at block 26,590,000: 0.00 ETH + 0 priced tokens = $0
- Second reading at block 26,590,000: the comparison with the fixed signer is read; the signed entries are 0xaf821a3a and 0x2fb8f03f, not pay(uint256).

### History

- 2026-12-10: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-10: second reading (#1506): the recovered address is compared with the fixed signer in 0xaf821a3a and 0x2fb8f03f; what they move is still open.

### Questions

- What do 0xaf821a3a and 0x2fb8f03f move or record (the Safe's USDT up to spendingLimit, filled orders), and for whom?
- Can the Safe or the investor do the same act without the signer, through the Safe directly? That decides PQ-17 against a notice that loses nothing.

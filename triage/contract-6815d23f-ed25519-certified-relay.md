---
id: contract-6815d23f-ed25519-certified-relay
format: 2
title: A cross-chain fact relay trusts one Ed25519 key to certify calls
status: candidate
severity:
justification: One Ed25519 key per registered source certifies calls this contract executes; a quantum computer could forge it.
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0x6815d23f12d3fa2ddc0fccb95e0acbacab8ac6f2"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x6815d23f12d3fa2ddc0fccb95e0acbacab8ac6f2#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x82144e003d7c24e733f5ed77ed7dc6e1d38351e1"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last: 2026-12-07
impact:
action:
evidence_level: bytecode
checks:
- id: ed25519-lib
  bytecode: "0x6815d23f12d3fa2ddc0fccb95e0acbacab8ac6f2"
  has: 8508787a2656c153719e4d7af79bc1b5eb209cab
  says: the contract embeds the address of a standalone Ed25519 library (BasePointMultiply, ecPow128)
  for:
  - what
  - evidence-1
- id: register-gate-admin
  call: "0x6815d23f12d3fa2ddc0fccb95e0acbacab8ac6f2"
  data: "0xf660ab910000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000001"
  from: "0x82144e003d7c24e733f5ed77ed7dc6e1d38351e1"
  is: ""
  says: this one address can register a new source (bind an Ed25519-certified feed)
  for:
  - admin
  - justification
  - evidence-2
  - notes
- id: register-gate-stranger
  call: "0x6815d23f12d3fa2ddc0fccb95e0acbacab8ac6f2"
  data: "0xf660ab910000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000001"
  from: "0x000000000000000000000000000000000000dead"
  reverts_with: "Unauthorized source registration"
  says: anyone else is refused
  for:
  - justification
- id: admin-eoa
  code: "0x82144e003d7c24e733f5ed77ed7dc6e1d38351e1"
  is: empty
  says: the registering address is a key, not a contract
  for:
  - justification
- id: relayer-nonce
  nonce: "0xf28f8a9ab84499424324fb8e43f04ca8f8d533d8"
  min: 1572
  says: a single relayer key has posted every one of this contract's certified calls
  for:
  - notes
sources:
- who: "CPerezz:01a257fe"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews: []
related: []
---

## What happens

This contract is a fact oracle: one Ed25519 key per registered source signs "facts" it submits, checked through an Ed25519 library before being stored. Other contracts can read a source's facts and config hash back out. A quantum computer that recovers a source's key can forge its facts.

## Evidence

- [The contract](https://etherscan.io/address/0x6815d23f12d3fa2ddc0fccb95e0acbacab8ac6f2#code) embeds the address of a standalone Ed25519 library (`BasePointMultiply`, `ecPow128`) and calls it from its `facts` function (selector `0xeddfc069`).
- One key, [0x82144e00…](https://etherscan.io/address/0x82144e003d7c24e733f5ed77ed7dc6e1d38351e1), can register a new source; every other caller is refused with "Unauthorized source registration".

## Reviewer notes

### Mechanism

Decompiled (heimdall 0.9.2; no verified source, decompile incomplete past `facts`' bounds checks). `registerSource` (selector `0xf660ab91`) is gated to one EOA (`0x82144e00…`) and binds a source's address and bootstrap hash in `storage_map_d`, keyed by a hash of the source's identifier. `facts` (`0xeddfc069`) takes a batch of entries (its calldata layout includes an ASCII "facts" tag) and is the only function this contract's bytecode wires to the Ed25519 library at 0x8508787a; `getConfig`/`getConfigHash`/`getEpoch` then read `storage_map_d` back by the same key, for whatever consumer trusts this oracle. A single relayer key (0xf28f8a9a…, 1,572+ transactions) has made every observed `facts` call; no other function or caller was seen.

### Checks


- eth_getCode at block 26,590,000: 13,618 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,590,000: no answer (not a proxy); `registerSource` is gated to 0x82144e00… instead, backed by the `register-gate-admin`/`register-gate-stranger` checks
- Sourcify/Blockscout for 0x6815d23f12d3fa2ddc0fccb95e0acbacab8ac6f2: not verified
- value at block 26,590,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: the contract holds no ETH and no priced token; its ERC-20 activity, if any, was not observed

### Questions

- Which project runs this relay, what the certified calls do downstream, and whether anything of value moves through them.
- A near-identical, byte-shifted copy of the Ed25519 library (0x983c102aa6321187877530723ddf6921ab4861a6) has never been called by anything: likely an abandoned deployment, not filed.
- A sibling instance of this same contract family (0x0655530698a27de0a7f7e1b1d3d84a30380a980e, same Ed25519 library, same creator) has had exactly one transaction ever (its own creator, 0 ETH): not filed, too inactive to be "in use".

### History

- 2026-12-09: reported by CPerezz:01a257fe. Created at block 26,469,849, deployed after the study's snapshot (task #465); scaffolded at block 26,590,000.

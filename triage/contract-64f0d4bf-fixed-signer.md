---
id: contract-64f0d4bf-fixed-signer
format: 2
title: This order book stores a signer its owner can rotate; its comparison is not read
status: candidate
severity:
justification:
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0x64f0d4bf30632fb1694a347e27c6f127e596db83"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x64f0d4bf30632fb1694a347e27c6f127e596db83#code
  proxy_of:
  copies: 1
  family:
  upgradeable:
  admin: "0x4b19d4038c08ca037e99a4920a2b6aeda28fec46"
value:
  usd: 0
  whose: operator
  basis: held
activity:
  txs_90d:
  last:
impact:
action:
evidence_level: bytecode
checks:
- id: signer
  call: "0x64f0d4bf30632fb1694a347e27c6f127e596db83"
  fn: signer()(address)
  is: "0x0b7607ad8b52185a09ae888ac17e9563dffd816c"
  says: signer() is 0x0b7607ad8b52185a09ae888ac17e9563dffd816c
  for:
  - what
  - evidence-1
- id: owner
  call: "0x64f0d4bf30632fb1694a347e27c6f127e596db83"
  fn: owner()(address)
  is: "0x4b19d4038c08ca037e99a4920a2b6aeda28fec46"
  says: owner() is 0x4b19d4038c08ca037e99a4920a2b6aeda28fec46
  for:
  - what
  - evidence-2
  - admin
- id: setter
  selector: "0x64f0d4bf30632fb1694a347e27c6f127e596db83"
  fn: setSigner(address)
  says: setSigner(address) is in the runtime
  for:
  - what
  - evidence-2
- id: settercaller
  bytecode: "0x64f0d4bf30632fb1694a347e27c6f127e596db83"
  has: "7f0000000000000000000000004b19d4038c08ca037e99a4920a2b6aeda28fec466001600160a01b031690611954338314"
  says: at 0x191f-0x194f setSigner pushes the owner constant, masks it and compares CALLER with it, so only that address replaces the signer
  for:
  - what
  - evidence-2
- id: prec
  bytecode: "0x64f0d4bf30632fb1694a347e27c6f127e596db83"
  has: "60015afa"
  says: it calls the ecrecover precompile with all remaining gas
  for:
  - evidence-1
- id: isvalid
  selector: "0x64f0d4bf30632fb1694a347e27c6f127e596db83"
  fn: isValidSignature(bytes32,bytes)
  says: the contract answers ERC-1271 signature checks itself
  for:
  - what
sources:
- who: "skylenet:01a26141-773e-73fc-8448-f1b9387575c2"
  date: 2026-12-10
  by: ai-assisted
  verdict: reported
reviews: []
related: []
---

## What happens

An order book that stores its signer and answers ERC-1271 with it. setSigner replaces that signer, and only the owner 0x4b19d403 can call it; the runtime also calls ecrecover. Whether an order's signature is compared with the stored signer is not read.

## Evidence

- signer() is 0x0b7607ad8b52185a09ae888ac17e9563dffd816c at block 26,590,000 ([contract](https://etherscan.io/address/0x64f0d4bf30632fb1694a347e27c6f127e596db83#code)).
- setSigner compares CALLER with the owner 0x4b19d403..., so that address rotates the signer ([bytecode](https://etherscan.io/address/0x64f0d4bf30632fb1694a347e27c6f127e596db83#code)).

## Reviewer notes

### Mechanism

signer() reads the stored signer, 0x0b7607ad...816c at the block. setSigner(address) (0x6c19e783) writes it, and its body at 0x191f-0x194f pushes the owner constant 0x4b19d403..., masks it and compares CALLER with it before the write. The runtime also calls the ecrecover precompile and carries 0x1626ba7e, so it answers ERC-1271 itself. The comparison of a recovered address with the stored signer is the open question.

### Checks

- eth_getCode at block 26,590,000: 12,620 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no upgradeTo, upgradeToAndCall or upgrade selector; upgradeable left empty
- owner() at block 26,590,000: 0x4b19d4038c08ca037e99a4920a2b6aeda28fec46, the same address setSigner compares CALLER with
- Sourcify/Blockscout for 0x64f0d4bf30632fb1694a347e27c6f127e596db83: not verified
- value at block 26,590,000: 0.00 ETH + 0 priced tokens = $0
- read the runtime as bytecode: signer() and owner() getters, the setSigner body at 0x1905, the ecrecover call and the 0x1626ba7e selector

### History

- 2026-12-10: scaffolded by tools/new_finding.py at block 26590000.

### Questions

- Is an order's signature compared with signer() 0x0b7607ad8b52185a09ae888ac17e9563dffd816c, and which entry point does that gate? Can the owner rotate the signer before it moves to real code?

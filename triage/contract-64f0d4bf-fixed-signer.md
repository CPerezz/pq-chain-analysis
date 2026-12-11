---
id: contract-64f0d4bf-fixed-signer
format: 2
title: This order book's signed jobs check a signer its owner can replace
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
- id: slot
  storage: "0x64f0d4bf30632fb1694a347e27c6f127e596db83"
  slot: "0x2"
  is: "0x00000000000000000000000b7607ad8b52185a09ae888ac17e9563dffd816c00"
  says: slot 2 holds the signer 0x0b7607ad shifted left by 8 bits
  for: [evidence-1, notes]
- id: cmp-signer
  bytecode: "0x64f0d4bf30632fb1694a347e27c6f127e596db83"
  has: "60025460081c6001600160a01b03908116911614"
  says: a recovered address is compared (EQ) with slot 2 shifted right by 8
  for: [evidence-3, what]
- id: cmp-owner
  bytecode: "0x64f0d4bf30632fb1694a347e27c6f127e596db83"
  has: "7f0000000000000000000000004b19d4038c08ca037e99a4920a2b6aeda28fec46"
  says: the runtime pushes the owner constant at eight sites, among them isValidSignature's comparison
  for: [evidence-3, notes]
sources:
- who: "skylenet:01a26141-773e-73fc-8448-f1b9387575c2"
  date: 2026-12-10
  by: ai-assisted
  verdict: reported
reviews: []
related: []
---

## What happens

An order book for solvers with a stored signer that only its fixed owner replaces (setSigner). Its 0xf05de9ef entry compares an ecrecover result with that signer; its ERC-1271 answer accepts only the owner's own signature. What 0xf05de9ef does on a mismatch, and what it moves, is not read.

## Evidence

- signer() is 0x0b76...816c, stored in slot 2 at block 26,590,000 ([contract](https://etherscan.io/address/0x64f0d4bf30632fb1694a347e27c6f127e596db83#code)).
- setSigner compares CALLER with the owner 0x4b19d403, so that address rotates the signer ([bytecode](https://etherscan.io/address/0x64f0d4bf30632fb1694a347e27c6f127e596db83#code)).
- 0xf05de9ef compares a recovered address with slot 2's signer; isValidSignature compares one with the embedded owner ([bytecode](https://etherscan.io/address/0x64f0d4bf30632fb1694a347e27c6f127e596db83#code)).

## Reviewer notes

### Mechanism

signer() returns slot 2 shifted right by 8 bits. setSigner(address) (0x6c19e783) writes it after comparing CALLER with the owner constant. 0xf05de9ef (INVALID_ORDER_SIZE, INVALID_ORDER_SHAPE, INVALID_JOB) recovers through OpenZeppelin's tryRecover (ecrecover at pc 0x2b5e) and computes recovered == signer (pc 0xfd7); that boolean flows on to pc 0x966, so a mismatch is not shown to revert. isValidSignature(bytes32,bytes) recovers a 65-byte signature and returns the magic value only for the embedded owner 0x4b19d403, not for the signer.

### Checks

- eth_getCode at block 26,590,000: 12,620 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no upgradeTo, upgradeToAndCall or upgrade selector; upgradeable left empty
- owner() at block 26,590,000: 0x4b19d4038c08ca037e99a4920a2b6aeda28fec46, the same address setSigner compares CALLER with
- Sourcify/Blockscout for 0x64f0d4bf30632fb1694a347e27c6f127e596db83: not verified
- value at block 26,590,000: 0.00 ETH + 0 priced tokens = $0
- read the runtime as bytecode: signer() and owner() getters, the setSigner body at 0x1905, the ecrecover call and the 0x1626ba7e selector
- Second reading at block 26,590,000: slot 2 read; the ERC-1271 answer is for the owner, not the signer, as the scaffold said.
- The owner can rotate the signer before it moves to real code; that part of the earlier question is settled.

### History

- 2026-12-10: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-10: second reading (#1506): signer slot and both comparisons read; the mismatch branch of 0xf05de9ef is still open.

### Questions

- Does 0xf05de9ef revert when the recovered address is not the signer, or does it only skip a step (the comparison's result flows to pc 0x966)? Which party submits it, and what does it move?

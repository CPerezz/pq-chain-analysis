---
id: contract-29a0e314-rotate-signer-before-migrating
format: 2
title: A fixed custody key's ECDSA signature stops verifying here if it takes real code
status: candidate
severity:
justification:
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0x29a0e314bac075b0da0622dbd571bef22462b703"
  name:
  project:
  label:
  code: decompiled
  code_url: code/2075f97a6a1e4717d31e7536708a2798f4ad3fbacc6c4d32129d1a2c397f92ae.sol
  proxy_of: "0xae1b7dc35cfec147ac55ecfeb1fc316f8d2c57ac"
  copies: 14
  family: "0x2075f97a6a1e4717d31e7536708a2798f4ad3fbacc6c4d32129d1a2c397f92ae"
  upgradeable: "no"
  admin:
value:
  usd: 9
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact:
action:
evidence_level: bytecode
checks:
- id: clone-impl
  bytecode: "0x29a0e314bac075b0da0622dbd571bef22462b703"
  has: "ae1b7dc35cfec147ac55ecfeb1fc316f8d2c57ac"
  says: the account's code embeds the implementation address and delegates calls to it
  for:
  - proxy_of
  - upgradeable
  - what
- id: client-slot3
  storage: "0x29a0e314bac075b0da0622dbd571bef22462b703"
  slot: "0x0000000000000000000000000000000000000000000000000000000000000003"
  is: "0x000000000000000000000000a10cb4f5a980e34b64c45b83da7b34df4a4e6a00"
  says: storage slot 3 holds a stored address
  for:
  - evidence-1
  - what
- id: client-getter
  call: "0x29a0e314bac075b0da0622dbd571bef22462b703"
  data: "0x109e94cf"
  is: "0x000000000000000000000000a10cb4f5a980e34b64c45b83da7b34df4a4e6a00"
  says: a getter on the implementation returns the same address as storage slot 3
  for:
  - evidence-1
  - justification
  - what
- id: compare-bytecode
  bytecode: "0xae1b7dc35cfec147ac55ecfeb1fc316f8d2c57ac"
  has: "6003546001600160a01b03166104ce858585610ee8565b6001600160a01b031614"
  says: the implementation's code loads storage slot 3, calls a signature-recovery routine, and compares the result with slot 3's value
  for:
  - evidence-1
  - justification
  - what
- id: isvalidsig-fn
  selector: "0xae1b7dc35cfec147ac55ecfeb1fc316f8d2c57ac"
  fn: isValidSignature(bytes32,bytes)
  says: the implementation answers the ERC-1271 isValidSignature selector
  for:
  - what
- id: unrelated-key-fails
  call: "0x29a0e314bac075b0da0622dbd571bef22462b703"
  fn: isValidSignature(bytes32,bytes)(bytes4)
  args:
  - "0x0000000000000000000000000000000000000000000000000000000000000002"
  - "0x1561852a7ae0d1fba8ef6b3d2ba574f342e577af3fa2c033a51497b387b4e2ce1baccbae6913d2a873dad6cd9b4c2e35acc9602e66505f6ee748ab39d2365d751b"
  is: "0xffffffff"
  says: a correctly-formed 65-byte ECDSA signature from an unrelated key is rejected
  for:
  - justification
  - what
- id: bal
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  fn: getEthBalance(address)(uint256)
  args:
  - "0x29a0e314bac075b0da0622dbd571bef22462b703"
  is: "6106199013238239"
  says: the account holds 0.0061 ETH
  for:
  - notes
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - justification
  - what
sources:
- who: "CPerezz:01a257f1"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews: []
related: []
---

## What happens

This clone answers ERC-1271 for signatures over a custody key held in its storage, and accepts a signature only when ECDSA recovers that stored address. If the key's account takes real code, nothing it signs verifies here any more.

## Evidence

- A [getter](code/2075f97a6a1e4717d31e7536708a2798f4ad3fbacc6c4d32129d1a2c397f92ae.sol) on the account returns the address stored in its own slot 3, which the signature check compares against.
- The [runtime code](code/2075f97a6a1e4717d31e7536708a2798f4ad3fbacc6c4d32129d1a2c397f92ae.sol) loads that same slot and calls a recovery routine before comparing the result, with no call to a signer's own code.
- A correctly-formed signature from an unrelated key is rejected by [isValidSignature](https://etherscan.io/address/0x29a0e314bac075b0da0622dbd571bef22462b703#code).

## Reviewer notes

### Mechanism

The address is a minimal clone of an unverified implementation (0xae1b...57ac), decompiled with a disassembler; its storage holds three addresses this family calls client (slot 3), another stored address at slot 0, and a third at slot 1, plus a genesis chain id (slot 2) and a cached EIP-712 domain separator (slot 6). isValidSignature (selector 0x1626ba7e) recovers a signature with the ecrecover precompile; for a single 65-byte signature the runtime code loads slot 3 and compares the recovered address against it before returning the ERC-1271 magic value, confirmed both in the raw bytecode and by a getter that reads the same slot. A 130-byte signature triggers a second recovery and comparison whose exact combination with the first the disassembly does not settle cleanly. No branch asks a signer's own account (no code-length check, no nested isValidSignature call): the comparison is always against the address fixed in storage.

### Checks

- Header facts: this address alone, at block 26,590,000; 14 addresses run this code.
- Ruled out: an ERC-1271/code-first path for the stored key (which would make this not affected): no such branch exists; the only check is ECDSA recovery against the stored value.
- Ruled out: the own-key pattern (PQ-20): the compared value is a separately stored address (readable through a getter), not the address the code runs at.

### Questions

- Does any function let a live key replace the stored address this card calls client? The implementation has several functions that build an EIP-712 digest shaped like a signed rotation, but every one probed reverted under the arguments and callers tried, and the raw bytecode could not be traced to a clear conclusion in the time available. Until this is settled, action, impact and severity are left empty.
- What exactly does the 130-byte signature path require: either of two stored addresses, or both?
- Who controls the stored address, and what protocol does this clone serve (its name and project are not established; the code is unverified)?

### History

- 2026-12-09: scaffolded and judged from a disassembly of the unverified implementation and on-chain calls.

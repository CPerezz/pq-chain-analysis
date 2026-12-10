---
id: contract-09d7c269-signed-shortcut-lost
format: 2
title: Order book account loses relayed orders if its owner migrates
status: candidate
severity: INFORMATIONAL
justification: Breaks only if the owner's account takes real code; place and take stay open to it by direct call.
category: migration-notice
pattern: PQ-19
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0x09d7c269ffb0d5ae0c84b7ee6bffcc7b1ace60bd"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x09d7c269ffb0d5ae0c84b7ee6bffcc7b1ace60bd#code
  proxy_of:
  copies: 1
  family:
  upgradeable:
  admin: "0x66e741b5e4d10ff2835163c1cdf1a9ff1f226885"
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: Place and take orders by direct call once the owner's account takes real code; the relayed signed path stops.
evidence_level: bytecode
checks:
- id: clone
  bytecode: "0x09d7c269ffb0d5ae0c84b7ee6bffcc7b1ace60bd"
  has: "73130127cef7f3c625bf1696e4a8ed971e8a32346f5af43d82803e903d91602b57fd5bf3"
  says: the runtime is an EIP-1167 proxy that delegatecalls 0x130127ce
  for: [what, evidence-1]
- id: owner-code
  bytecode: "0x09d7c269ffb0d5ae0c84b7ee6bffcc7b1ace60bd"
  has: "66e741b5e4d10ff2835163c1cdf1a9ff1f226885"
  says: the owner's address is appended to the proxy code
  for: [what, evidence-1]
- id: owner
  call: "0x09d7c269ffb0d5ae0c84b7ee6bffcc7b1ace60bd"
  fn: owner()(address)
  is: "0x66e741b5e4d10ff2835163c1cdf1a9ff1f226885"
  says: the account reports the address in its code as its owner
  for: [what, evidence-1]
- id: recover
  bytecode: "0x130127cef7f3c625bf1696e4a8ed971e8a32346f"
  has: "610800606282612e71565b51902092036109e5576020810135906040810135881a6fa2a8918ca85bafe22016d0b997e4df60600160ff1b0383118015610a0e575b6109ff5792889260809260209560405193845286840152356040830152606082015282805260015afa156109f45784"
  says: the relayed entry builds the digest and calls ecrecover in one straight-line block, with no code-size test on the way
  for: [what, evidence-1]
- id: ecdsa
  bytecode: "0x130127cef7f3c625bf1696e4a8ed971e8a32346f"
  has: "a2a8918ca85bafe22016d0b997e4df60"
  says: the relayed entry carries OpenZeppelin's ECDSA s bound
  for: [what, evidence-1]
- id: immutable-arg
  bytecode: "0x130127cef7f3c625bf1696e4a8ed971e8a32346f"
  has: "6014602d88303c"
  says: the recovered address is compared with 20 bytes read at offset 45 of the account's own code
  for: [what, evidence-2]
- id: no-1271
  bytecode: "0x130127cef7f3c625bf1696e4a8ed971e8a32346f"
  has: "1626ba7e"
  absent: true
  says: the implementation never asks an account for an ERC-1271 signature
  for: [what]
- id: no-1271-shl
  bytecode: "0x130127cef7f3c625bf1696e4a8ed971e8a32346f"
  has: "630b135d3f60e11b"
  absent: true
  says: nor builds that selector by a shift
  for: [what]
- id: direct-owner
  call: "0x09d7c269ffb0d5ae0c84b7ee6bffcc7b1ace60bd"
  fn: place(uint256,uint256)()
  args: [1, 0]
  from: "0x66e741b5e4d10ff2835163c1cdf1a9ff1f226885"
  reverts_with: "0xc7e13a01"
  says: the owner's direct place passes the caller check and stops later, on the order
  for: [justification, action, evidence-2]
- id: direct-other
  call: "0x09d7c269ffb0d5ae0c84b7ee6bffcc7b1ace60bd"
  fn: place(uint256,uint256)()
  args: [1, 0]
  from: "0x000000000000000000000000000000000000dead"
  reverts_with: "0xea8e4eb5"
  says: another caller is refused NotAuthorized
  for: [justification, action]
- id: owner-code-check
  code: "0x66e741b5e4d10ff2835163c1cdf1a9ff1f226885"
  is: delegation
  target: "0x63c0c19a282a1b52b07dd5a65b58948a07dae32b"
  says: The owner 0x66e741b5 is an EIP-7702 delegation to 0x63c0c19a, which EIP-8151 exempts; nothing breaks for it today.
  for: [notes]
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for: [what]
sources:
- who: "skylenet:T-01a2613d-cf40-70f4-8673-fb563edbe5be (DeepSeek)"
  date: 2026-12-10
  by: ai-assisted
  verdict: reported
reviews: []
related: []
---

## What happens

This order-book account is a clone with its owner's address in its code. The owner places and takes orders by direct call, or by an ECDSA signature a relayer submits; the signer must be the owner or a delegate. If the owner's account takes real code, signed orders stop; direct calls stay open.

## Evidence

- [The account](https://etherscan.io/address/0x09d7c269ffb0d5ae0c84b7ee6bffcc7b1ace60bd#code) is a 65-byte clone of 0x130127ce with its owner's address appended to the code.
- [place](https://etherscan.io/address/0x09d7c269ffb0d5ae0c84b7ee6bffcc7b1ace60bd#writeContract) from the owner passes its caller check; another caller is refused NotAuthorized.

## Reviewer notes

### Mechanism

The account's 45-byte EIP-1167 proxy delegatecalls 0x130127ce and appends the owner's 20-byte address. place (0x12789b5b), take (0x25e898a2) and amend (0x31c480a1) require msg.sender to be that address. The relayed entry 0xe194c32e rebuilds the EIP-712 digest, recovers the signer with ecrecover (pc 0x85f) and compares it with the same address read from its own code (EXTCODECOPY at pc 0x879); a delegate the owner registered is accepted through a per-signer nonce (pc 0x931). No path checks the signer's code size or calls ERC-1271.

### Checks

- Header facts at block 26,590,000; row 450 of the post-snapshot proxy rows (#524), family 0x8e752ba5, one of the accounts that run this code.
- The runtime is 65 bytes: the EIP-1167 proxy plus the owner address appended; owner() returns that address.
- The relayed entry is unnamed; place, take, amend, claim, withdraw, delegateOf and revokeDelegate are named.
- The owner 0x66e741b5 is an EIP-7702 delegation to 0x63c0c19a, which EIP-8151 exempts; nothing breaks for it today.
- eth_getCode at block 26,590,000: 65 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- Sourcify/Blockscout for 0x09d7c269ffb0d5ae0c84b7ee6bffcc7b1ace60bd: not verified
- value at block 26,590,000: 0.00 ETH + 0 priced tokens = $0

### History

- 2026-12-10: judged from the runtime bytecode at block 26,590,000 (task #561).

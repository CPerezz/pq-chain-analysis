---
id: contract-40b68ad4-rotate-signer-before-migrating
format: 2
title: "The gas account's signed sponsorships stop when its signer's account takes code"
status: candidate
severity: "INFORMATIONAL"
justification: "Breaks only if the signer's account takes real code; the owner can set another signer."
category: "migration-notice"
pattern: PQ-17
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0x40b68ad4e74d91d2406351f44005b53957cf45a3"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x40b68ad4e74d91d2406351f44005b53957cf45a3#code
  proxy_of:
  copies: 1
  family: "0x2140e71d55942241fd0b29fdf149a1d87d64f521f3d99e58d3545c4f65a30522"
  upgradeable: "no"
  admin: "0x899c9031d08f8c488468911f0a1c21e9a64b3cc9"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: "liveness"
action: "The owner sets another signer with setSigner before the signer's account takes code."
evidence_level: "bytecode"
checks:
- id: recover
  bytecode: "0x40b68ad4e74d91d2406351f44005b53957cf45a3"
  has: "7fffffffffffffffffffffffffffffff5d576e7357a4501ddfe92f46681b20a0"
  says: the code recovers signatures with the OpenZeppelin ECDSA path (the low-s bound)
  for: [what, evidence-1]
- id: compare
  bytecode: "0x40b68ad4e74d91d2406351f44005b53957cf45a3"
  has: "6004546001600160a01b03838116911614"
  says: the recovered address must equal the address stored in slot 4, which signer() reads
  for: [what, evidence-1]
- id: signer-zero
  call: "0x40b68ad4e74d91d2406351f44005b53957cf45a3"
  fn: signer()(address)
  is: "0x0000000000000000000000000000000000000000"
  says: the signer is unset at the block, so no signature can pass today
  for: [what, justification]
- id: owner
  call: "0x40b68ad4e74d91d2406351f44005b53957cf45a3"
  fn: owner()(address)
  is: "0x000000000000000000000000899c9031d08f8c488468911f0a1c21e9a64b3cc9"
  says: the account has an owner
  for: [action]
- id: set-signer-owner
  call: "0x40b68ad4e74d91d2406351f44005b53957cf45a3"
  data: "0x6c19e783000000000000000000000000000000000000000000000000000000000000beef"
  from: "0x000000000000000000000000000000000000dead"
  reverts_with: "0x118cdaa7"
  says: setSigner is owner-only (OwnableUnauthorizedAccount from an unrelated account)
  for: [justification, action]
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for: [what]
sources:
- who: "skylenet:T-01a25f62-47ed-75c4-8250-1a50dd6b1c07"
  date: 2026-12-10
  by: ai-assisted
  verdict: reported
- who: "CPerezz:01a257fe (post-snapshot scan, #465)"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews: []
related: []
---

## What happens

This unverified gas-sponsorship account (EntryPoint stake, gasDeposit, an EIP-712 domain) checks sponsored actions against a signature from a stored signer, recovered with ecrecover and compared with the stored signer. The signer is unset at the block, so no signed path runs today; once the owner sets one, a signer whose account takes real code stops the signed path until the owner sets another.

## Evidence

- [The account](https://etherscan.io/address/0x40b68ad4e74d91d2406351f44005b53957cf45a3#code) recovers signatures with the OpenZeppelin ECDSA path and requires the recovered address to equal the signer stored at slot 4, read by signer(); setSigner is owner-only.

## Reviewer notes

### Mechanism

The runtime (10,984 bytes, unverified) holds an OpenZeppelin-style ECDSA.recover: the low-s bound against half of the secp256k1 order, the (v, r, s) layout in memory, and a STATICCALL to the ecrecover precompile (pc 0x200e). The caller of that recovery compares the recovered address, masked, with the address at storage slot 4 (the byte pattern 600454…911614), and signer() reads slot 4: both are zero at the block. The dispatcher holds setSigner(address) (0x6c19e783) and transferOwnership(address); a setSigner call from an unrelated account reverts with OwnableUnauthorizedAccount(address), so the owner rotates the signer. The contract also holds EntryPoint integration (depositTo, unlockStake, addStake, gasDeposit, payerOf, an EIP-712 domain). Which external function carries the signed path is not established from bytecode; the unset signer already makes every signature fail at the block, and an EIP-7702 delegation still recovers, so only real code stops the path once a signer is set.

### Checks

- Header facts at block 26,590,000; row 309 of the post-snapshot rows (#465 scan, #527 file, task #535), family `0x2140e71d`, 1 address of the sweep runs this code.

### History

- 2026-12-10: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-10: judged from bytecode (task #535).

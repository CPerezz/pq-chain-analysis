---
id: contract-5ebd115a-fixed-signer
format: 2
title: This CoW vault's orders stop if its fixed order signer takes real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if the fixed signer takes real code; the owner still withdraws the funds by a direct call.
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0x5ebd115aac8ea395f6e05aadd877f093235f0da8"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x5ebd115aac8ea395f6e05aadd877f093235f0da8#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 6839
  whose: operator
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: Keep signer 0x5753...6d80 free of real code while its CoW orders are needed; an EIP-7702 delegation still signs.
evidence_level: bytecode
checks:
- id: sel1271
  selector: "0x5ebd115aac8ea395f6e05aadd877f093235f0da8"
  fn: isValidSignature(bytes32,bytes)
  says: the vault answers ERC-1271 signature checks, as CoW Protocol asks a contract order owner
  for:
  - what
  - evidence-1
- id: ec
  bytecode: "0x5ebd115aac8ea395f6e05aadd877f093235f0da8"
  has: 6020600160805f825afa
  says: it calls the ecrecover precompile with all remaining gas
  for:
  - evidence-1
  - notes
- id: cmp
  bytecode: "0x5ebd115aac8ea395f6e05aadd877f093235f0da8"
  has: 73ffffffffffffffffffffffffffffffffffffffff735753ab452fda8d29adbe0b3bd5462bbaf98e6d80
  says: the recovered signer is compared with the constant 0x5753ab452fda8d29adbe0b3bd5462bbaf98e6d80
  for:
  - what
  - evidence-1
  - justification
  - action
- id: withdraw
  selector: "0x5ebd115aac8ea395f6e05aadd877f093235f0da8"
  fn: withdraw(address,uint256)
  says: the vault has a withdraw function
  for:
  - justification
  - whose
- id: owner-gate
  bytecode: "0x5ebd115aac8ea395f6e05aadd877f093235f0da8"
  has: 73213c268539277c1b5d07abeb187478b0c850e33a33
  says: withdraw, addToken and removeToken compare CALLER with the constant owner 0x213c2685
  for:
  - justification
  - whose
  - evidence-2
- id: signer-code
  code: "0x5753ab452fda8d29adbe0b3bd5462bbaf98e6d80"
  is: empty
  says: the order signer has no code
  for:
  - evidence-2
  - action
- id: signer-nonce
  nonce: "0x5753ab452fda8d29adbe0b3bd5462bbaf98e6d80"
  is: 0
  says: the order signer has never sent a transaction
  for:
  - evidence-2
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - what
  - justification
  - action
sources:
- who: "parithosh:01a257b2-5f1e (Claude)"
  date: 2026-12-10
  by: ai-assisted
  verdict: reported
  rating: INFORMATIONAL
- who: "CPerezz:01a257fe (post-snapshot scan, #465)"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews: []
related: []
---

## What happens

This unverified vault trades through CoW Protocol: the settlement calls it, and it answers ERC-1271 checks for its orders only when the ECDSA signature recovers to one key fixed in its code. If that key's account takes real code, its orders stop; the owner still withdraws by a direct call.

## Evidence

- The [vault's bytecode](https://etherscan.io/address/0x5ebd115aac8ea395f6e05aadd877f093235f0da8#code) recovers the order signature and compares it with the constant 0x5753...6d80.
- The [signer](https://etherscan.io/address/0x5753ab452fda8d29adbe0b3bd5462bbaf98e6d80) has no code and no transactions; the owner 0x213c...e33a alone calls withdraw.

## Reviewer notes

### Mechanism

isValidSignature (0x1626ba7e) checks the order layout, recovers the signer through the precompile with all remaining gas (0x0afc) and compares it with the PUSH20 constant 0x5753ab452fda8d29adbe0b3bd5462bbaf98e6d80; a match returns the magic value. open and swap accept only the CoW settlement 0x9008d19f as caller and refuse tx.origin 0x62cef545; withdraw, addToken and removeToken accept only the constant owner 0x213c268539277c1b5d07abeb187478b0c850e33a, a contract, and withdraw pays the owner. No function replaces the order signer.

### Checks

- Header facts at block 26,590,000: 4,564 bytes, not a proxy, no answer from owner() or admin(), not verified; 0.00 ETH and seven priced tokens worth $6,839.
- Ruled out: an ERC-1271 fallback to the signer's code (the recovered address is compared directly); a fixed gas amount (the recovery forwards GAS).

### History

- 2026-12-10: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-10: judged from the bytecode (task #533, rows 101-200 of the post-snapshot rows of #527).

### Questions

- Whether withdraw covers each of the seven tokens, and what the owner contract 0x213c...e33a is, was not read.

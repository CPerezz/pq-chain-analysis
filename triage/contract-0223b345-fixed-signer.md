---
id: contract-0223b345-fixed-signer
format: 2
title: This vault's CoW orders stop if its fixed order signer takes real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if the fixed signer takes real code; the admin, the same key, keeps its direct calls.
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0x0223b3452bc68ba5d9268c2030d16ac7212ac79e"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x0223b3452bc68ba5d9268c2030d16ac7212ac79e#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 23726
  whose: operator
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: Keep signer 0xa9d6...2392 free of real code while its CoW orders are needed; an EIP-7702 delegation still signs.
evidence_level: bytecode
checks:
- id: sel1271
  selector: "0x0223b3452bc68ba5d9268c2030d16ac7212ac79e"
  fn: isValidSignature(bytes32,bytes)
  says: the contract answers ERC-1271 signature checks, as CoW Protocol asks a contract order owner
  for:
  - what
  - evidence-1
- id: ec
  bytecode: "0x0223b3452bc68ba5d9268c2030d16ac7212ac79e"
  has: 60019060a0016020604051602081039080840390855afa
  says: it calls the ecrecover precompile with all remaining gas
  for:
  - evidence-1
  - notes
- id: cmp
  bytecode: "0x0223b3452bc68ba5d9268c2030d16ac7212ac79e"
  has: 73a9d635ef85bc37eb9ff9d6165481ea230ed323926104ed8783610df6565b73ffffffffffffffffffffffffffffffffffffffff1614
  says: the recovered order signer is compared with the constant 0xa9d635ef85bc37eb9ff9d6165481ea230ed32392
  for:
  - what
  - evidence-1
  - justification
  - action
- id: msg
  bytecode: "0x0223b3452bc68ba5d9268c2030d16ac7212ac79e"
  has: 4f72646572206e6f74207369676e65642062792074686520
  says: the check reverts with "Order not signed by the ..."
  for:
  - evidence-1
- id: admin
  bytecode: "0x0223b3452bc68ba5d9268c2030d16ac7212ac79e"
  has: 3373ffffffffffffffffffffffffffffffffffffffff7f000000000000000000000000a9d635ef85bc37eb9ff9d6165481ea230ed323921614
  says: the admin-only functions require CALLER to be the same address 0xa9d635ef
  for:
  - justification
  - whose
  - evidence-2
- id: lighter
  selector: "0x0223b3452bc68ba5d9268c2030d16ac7212ac79e"
  fn: depositToLighter(uint256)
  says: the admin's direct depositToLighter moves the vault's USDC out without a signature
  for:
  - justification
  - whose
- id: signer-deleg
  code: "0xa9d635ef85bc37eb9ff9d6165481ea230ed32392"
  is: delegation
  target: "0x9b57f5ba43c8b3076838cf9e27150ffbb26ab5d2"
  says: the signer is an account with an EIP-7702 delegation, not real code
  for:
  - evidence-2
  - action
- id: signer-nonce
  nonce: "0xa9d635ef85bc37eb9ff9d6165481ea230ed32392"
  is: 272
  says: the signer has sent 272 transactions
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

This unverified vault lets CoW Protocol settle orders it owns by answering ERC-1271 checks: the order's ECDSA signature must recover to one address fixed in its code. If that key's account takes real code, its order signatures stop counting; the same key, as admin, keeps its direct calls.

## Evidence

- The [vault's bytecode](https://etherscan.io/address/0x0223b3452bc68ba5d9268c2030d16ac7212ac79e#code) recovers the order signature and requires the constant 0xa9d6...2392, else "Order not signed by the order signer".
- That [key](https://etherscan.io/address/0xa9d635ef85bc37eb9ff9d6165481ea230ed32392) is also the vault's admin; it has an EIP-7702 delegation and has sent 272 transactions.

## Reviewer notes

### Mechanism

isValidSignature (0x1626ba7e) decodes a CoW order, checks it against the digest ("Order does not match digest"), proceeds to this vault, zero fee and a bounded validity, then recovers the signer through the precompile with all remaining gas (0x13b3) and compares it with the PUSH20 constant 0xa9d635ef85bc37eb9ff9d6165481ea230ed32392 (0x04cf). The same address is the immutable admin that gates depositToLighter and approveCowVaultRelayer (0x1067); a second immutable, 0xba2ceed10dbb21552d806f222da80d0ad82f9dd6, gates the bridger's collect, which sends ETH to the CoW settlement 0x9008d19f. The order signer has no setter: replacing it needs a new vault.

### Checks

- Header facts at block 26,590,000: 6,485 bytes, not a proxy, no answer from owner() or admin(), not verified; 0.00 ETH and five priced tokens worth $23,726 (563.36 USDC among them).
- Ruled out: an ERC-1271 fallback to the signer's code (the recovered address is compared directly); a fixed gas amount (the recovery forwards GAS).

### History

- 2026-12-10: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-10: judged from the bytecode (task #533, row 101-200 range of the post-snapshot rows of #527).

### Questions

- Which five priced tokens make up the $23,726, and whether depositToLighter covers each of them, was not read.

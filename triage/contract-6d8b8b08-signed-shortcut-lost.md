---
id: contract-6d8b8b08-signed-shortcut-lost
format: 2
title: Signed orders through this CoW inbox stop if the beneficiary key takes code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if the beneficiary account takes real code; pre-signing needs no signature.
category: migration-notice
pattern: PQ-19
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0x6d8b8b08b64ea4da7538fa3b11e4dd2f0a8c94bb"
  name:
  project:
  label:
  code: decompiled
  code_url: code/c18bd59638d5b73fbecb485fb67125168204b0d190b348afbed4737254610096.sol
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
impact: liveness
action: Pre-sign pending orders through the inbox's setPreSignature passthrough before the beneficiary account takes real code.
evidence_level: bytecode
checks:
- id: beneficiary-fixed
  bytecode: "0x6d8b8b08b64ea4da7538fa3b11e4dd2f0a8c94bb"
  has: 7f00000000000000000000000069063ca6e3530a255317e0bd7aedb4bf35fb74b1
  says: the beneficiary 0x69063c is carried in the runtime code, an immediate no function changes
  for: [what, justification, evidence-1]
- id: signed-other-key
  call: "0x6d8b8b08b64ea4da7538fa3b11e4dd2f0a8c94bb"
  data: "0x1626ba7e000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000000410000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000011b0000000000000000000000000000000000000000000000000000000000000000"
  reverts_with: "0xafcbc6a0"
  says: a 65-byte signature by another key is refused; the decompile compares the recovery with the beneficiary constant
  for: [what, evidence-1]
- id: presign-beneficiary
  call: "0x6d8b8b08b64ea4da7538fa3b11e4dd2f0a8c94bb"
  data: "0xec6cb13f0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004deadbeef000000000000000000000000000000000000000000000000"
  from: "0x69063ca6e3530a255317e0bd7aedb4bf35fb74b1"
  reverts_with: "GPv2: invalid uid"
  says: the beneficiary passes the passthrough's guard and reaches the settlement 0xf553d092, so the same act stays open by a direct call
  for: [what, action]
- id: transfer-other
  call: "0x6d8b8b08b64ea4da7538fa3b11e4dd2f0a8c94bb"
  data: "0x686dc359000000000000000000000000dac17f958d2ee523a2206206994597c13d831ec7000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000000"
  from: "0x000000000000000000000000000000000000dead"
  reverts_with: "0x1000902a"
  says: the direct token calls take only the beneficiary and its operator (Unauthorized(address))
  for: [what]
- id: transfer-beneficiary
  call: "0x6d8b8b08b64ea4da7538fa3b11e4dd2f0a8c94bb"
  data: "0x686dc359000000000000000000000000dac17f958d2ee523a2206206994597c13d831ec7000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000000"
  from: "0x69063ca6e3530a255317e0bd7aedb4bf35fb74b1"
  is: "0x"
  says: the beneficiary's direct call passes
  for: [what]
- id: ben-account
  code: "0x69063ca6e3530a255317e0bd7aedb4bf35fb74b1"
  is: delegation
  says: the beneficiary holds a 23-byte EIP-7702 delegation, which still recovers; real code is what stops it
  for: [justification]
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for: [what]
sources:
- who: "skylenet:T-01a25f62-5f1b-756c-ab81-1de2596ade05 (Claude)"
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

This unverified order inbox signs CoW orders for one beneficiary key: its ERC-1271 check recovers ECDSA over
the order digest and compares it with the beneficiary, a code constant. If that account takes real code,
signed orders stop; the beneficiary can still pre-sign through the passthrough.

## Evidence

- [The decompiled code](code/c18bd59638d5b73fbecb485fb67125168204b0d190b348afbed4737254610096.sol) recovers an ECDSA signer in isValidSignature and compares it with
  the constant beneficiary, and forwards setPreSignature to the settlement 0xf553d092 for the beneficiary.
- [The contract](https://etherscan.io/address/0x6d8b8b08b64ea4da7538fa3b11e4dd2f0a8c94bb#code) is unverified; its constants name the settlement,
  the beneficiary and an operator.

## Reviewer notes

### Mechanism

A decompile (heimdall 0.9.2, at the block) shows isValidSignature (0x1626ba7e) rebuilding an EIP-712 Order
digest from the hash argument, recovering with the ecrecover precompile, and comparing the recovered address with
the constant beneficiary 0x69063ca6e3530a255317e0bd7aedb4bf35fb74b1; another key is refused (0xafcbc6a0). The code gates its direct token calls
(callTransfer, callApprove) on the caller being the beneficiary or the operator, and forwards setPreSignature
(0xec6cb13f) to the settlement 0xf553d092 for the beneficiary alone. Under EIP-8151 the beneficiary's ECDSA
signatures stop verifying once its account takes real code; pre-signing needs no signature. The beneficiary holds
a 23-byte EIP-7702 delegation, which still recovers.

### Checks

- Header facts at block 26,590,000; row 216 of the post-snapshot rows (#465, task #534), family
  `c18bd59638` (a variant of the row-204 family; rows 215 and 216 share the beneficiary and settlement, with
  different operators).
- The beneficiary's 23-byte delegation still recovers (EIP-8151 keeps EIP-7702 accounts signing).
- The passthrough probes were read from eth_call at the block; a successful pre-signature would move state, so
  the probe stops at the settlement's uid check.

### History

- 2026-12-10: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-10: judged from the deployed code (task #728), with this address's own checks.

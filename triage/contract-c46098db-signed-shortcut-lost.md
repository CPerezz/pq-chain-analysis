---
id: contract-c46098db-signed-shortcut-lost
format: 2
title: Signed orders through this CoW inbox stop if the beneficiary key takes code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if the beneficiary account takes real code; a delegation still signs, and pre-signing needs none.
category: migration-notice
pattern: PQ-19
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0xc46098db9f3639315d524e1dda5d21f3d3a1913e"
  name:
  project:
  label:
  code: decompiled
  code_url: code/a99d52087bd784ad4b7fa682ba1ef87e8af0358a546dc9f38993340ae9c3b64e.sol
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
- id: recover
  bytecode: "0xc46098db9f3639315d524e1dda5d21f3d3a1913e"
  has: 94855216868401526040830152606082015282805260015afa15
  says: the code's ECDSA helper calls the ecrecover precompile
  for: [what, evidence-1]
- id: beneficiary-fixed
  bytecode: "0xc46098db9f3639315d524e1dda5d21f3d3a1913e"
  has: 7f000000000000000000000000d7f6c92f653afa916fc89523d5870d8e2fa627e4
  says: the beneficiary 0xd7f6...27e4 is carried in the runtime code, an immediate no function changes
  for: [what, justification, evidence-2]
- id: signed-other-key
  call: "0xc46098db9f3639315d524e1dda5d21f3d3a1913e"
  data: "0x1626ba7e000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000041000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000011b00000000000000000000000000000000000000000000000000000000000000"
  reverts_with: "0x263410bc"
  says: a 65-byte signature by another key reverts InvalidSignatureOrderData; the decompile compares the recovered key with the beneficiary constant
  for: [what, evidence-1]
- id: presign-beneficiary
  call: "0xc46098db9f3639315d524e1dda5d21f3d3a1913e"
  data: "0xec6cb13f00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000004deadbeef00000000000000000000000000000000000000000000000000000000"
  from: "0xd7f6c92f653afa916fc89523d5870d8e2fa627e4"
  reverts_with: "GPv2: invalid uid"
  says: the beneficiary passes the passthrough's guard and reaches the settlement, so the same act stays open by a direct call
  for: [what, action]
- id: presign-other
  call: "0xc46098db9f3639315d524e1dda5d21f3d3a1913e"
  data: "0xec6cb13f00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000004deadbeef00000000000000000000000000000000000000000000000000000000"
  from: "0x000000000000000000000000000000000000dead"
  reverts_with: "0x8e4a23d6"
  says: the passthrough takes only the beneficiary (Unauthorized(address) with the caller echoed)
  for: [what]
- id: transfer-other
  call: "0xc46098db9f3639315d524e1dda5d21f3d3a1913e"
  data: "0x686dc359000000000000000000000000dac17f958d2ee523a2206206994597c13d831ec7000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000000"
  from: "0x000000000000000000000000000000000000dead"
  reverts_with: "0x8e4a23d6"
  says: the direct token calls take only the beneficiary and its operator
  for: [what]
- id: transfer-beneficiary
  call: "0xc46098db9f3639315d524e1dda5d21f3d3a1913e"
  data: "0x686dc359000000000000000000000000dac17f958d2ee523a2206206994597c13d831ec7000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000000"
  from: "0xd7f6c92f653afa916fc89523d5870d8e2fa627e4"
  is: "0x"
  says: the beneficiary's direct call passes
  for: [what]
- id: ben-account
  code: "0xd7f6c92f653afa916fc89523d5870d8e2fa627e4"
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

- [The decompiled code](code/a99d52087bd784ad4b7fa682ba1ef87e8af0358a546dc9f38993340ae9c3b64e.sol) recovers an ECDSA signer in isValidSignature and compares it with
  the constant beneficiary, and forwards setPreSignature to the settlement 0x9008d19f for the beneficiary.
- [The contract](https://etherscan.io/address/0xc46098db9f3639315d524e1dda5d21f3d3a1913e#code) is unverified; its constants name the settlement,
  the beneficiary and an operator.

## Reviewer notes

### Mechanism

A decompile (heimdall 0.9.2, at the block) shows isValidSignature (0x1626ba7e) rebuilding an EIP-712 Order digest
from the hash argument with the settlement's domain separators, recovering with the ecrecover precompile
(disassembly 0x0361-0x0433), and comparing the recovered address with the constant beneficiary 0xd7f6c92f (PUSH32 at
0x0433); the probe shows another key refused. The same code gates its direct token calls (callTransfer,
callApprove, callVaultRepay) on the caller being the beneficiary or the operator 0xa18c8784, and forwards
setPreSignature (0xec6cb13f) to the settlement for the beneficiary alone. Under EIP-8151 the beneficiary's ECDSA
signatures stop verifying once its account takes real code; pre-signing needs no signature.

### Checks

- Header facts at block 26,590,000; row 204 of the post-snapshot rows (#465, task #534), family `0xa99d52087b`.
- The beneficiary account holds an EIP-7702 delegation (23 bytes) and the operator 0xa18c8784 is a contract; the
  signed path recovers the beneficiary's key either way, and a delegation still recovers.
- The passthrough probes were read from eth_call at the block; a successful pre-signature would move state, so the
  probe stops at the settlement's uid check.
- Rows 208, 209, 210, 217 and 245 run the same code with other constants; 215 and 216 run a variant without
  callVaultRepay whose settlement constant is 0xf553d092.

### History

- 2026-12-10: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-10: judged from the deployed code (task #728); the handoff's BENEFICIARY question answered from the
  disassembly and probes.

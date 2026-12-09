---
id: contract-33172793-signed-shortcut-lost
format: 2
title: "None permits stop for holders whose accounts take real code"
status: candidate
severity: "INFORMATIONAL"
justification: "Breaks only if a holder's account takes real code; that holder can still approve directly."
category: "migration-notice"
pattern: PQ-19
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0x33172793f3437f37bd2b0a062514efd859f8bab9"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x33172793f3437f37bd2b0a062514efd859f8bab9#code
  proxy_of: "0xd82d1528020c35d4647aac3f555f5c0abf56d131"
  copies: 1
  family: "0x4d9797cbb2324321ea8e08bbb6ba4a1e361099175a56489b0034c908e765627f"
  upgradeable:
  admin: "0x1556bbddde99e77e88a7e547c7f6567a77a7aa78"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: "liveness"
action: "Holders whose accounts take real code approve with a direct call instead of a permit signature."
evidence_level: "bytecode"
checks:
- id: permit-foreign
  call: "0x33172793f3437f37bd2b0a062514efd859f8bab9"
  data: "0xd505accf000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000003e800000000000000000000000000000000000000000000000000000000773593ff000000000000000000000000000000000000000000000000000000000000001b00000000000000000000000000000000000000000000000000000000000000110000000000000000000000000000000000000000000000000000000000000022"
  from: "0x000000000000000000000000000000000000dead"
  reverts_with: "0xddafbaef"
  says: a permit with a foreign signature is refused
  for: [what, justification]
- id: approve
  call: "0x33172793f3437f37bd2b0a062514efd859f8bab9"
  data: "0x095ea7b3000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000000"
  from: "0x000000000000000000000000000000000000dead"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: approve sets the caller's own allowance without a signature
  for: [evidence-2, action]
- id: no-1271
  bytecode: "0xd82d1528020c35d4647aac3f555f5c0abf56d131"
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector, so the holder's account is never asked
  for: [what]
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for: [what]
- id: clone-target
  bytecode: "0x33172793f3437f37bd2b0a062514efd859f8bab9"
  has: 3d3d3d3d363d3d37363d73d82d1528020c35d4647aac3f555f5c0abf56d131
  says: the account's 44-byte code fixes this implementation as its delegate target
  for: [proxy_of, what]
sources:
- who: "skylenet:T-01a25b90-7e03-75cb-81d4-1962b0139171"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
- who: "CPerezz:01a257fe (post-snapshot scan, #524)"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
related: []
---

## What happens

This token's permit lets a holder approve a spender with an ECDSA signature instead of a transaction. A holder whose account takes real code can no longer sign one; it can still approve directly.

## Evidence

- [permit](https://etherscan.io/address/0xd82d1528020c35d4647aac3f555f5c0abf56d131#code) recovers the holder's signature with ecrecover; the code has no ERC-1271 check.
- [The proxy](https://etherscan.io/address/0x33172793f3437f37bd2b0a062514efd859f8bab9#code) at the block: a permit with a foreign signature reverts; approve from any address returns true.

## Reviewer notes

### Mechanism

The address is a proxy of an unverified ERC-20 whose permit recovers the holder's signature with the ecrecover precompile and requires it to be the holder named in the call; approve sets the caller's own allowance directly. Under EIP-8151 a holder whose account takes real code is not recovered, so only its permits stop; transfers take no signature.

### Checks

- Header facts at block 26,590,000; row 255 of the post-snapshot proxy rows (#524, task #559), family `0x4d9797cb`, 1 address of the sweep run this code.


### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-09: judged from the deployed code (task #559).
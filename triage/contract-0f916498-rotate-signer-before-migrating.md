---
id: contract-0f916498-rotate-signer-before-migrating
format: 2
title: The hub's one signed action stops if the admin account takes real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if the admin account takes real code; the admin can rotate the key first.
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0x0f916498844069999cfe093266992b7df34de016"
  name:
  project:
  label:
  code: decompiled
  code_url: code/0c4f132848b668051b0e53c1ee9ce2c1b948225911601a5c558951f37d8fcc1a.sol
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x039a8df29012d218396695830fe2875ee8a09647"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: Have the admin set a fresh admin before its account takes real code.
evidence_level: bytecode
checks:
- id: admin-stored
  call: "0x0f916498844069999cfe093266992b7df34de016"
  fn: admin()(address)
  is: "0x039a8df29012d218396695830fe2875ee8a09647"
  says: the signer whose signatures count is the stored admin
  for: [what, evidence-2]
- id: recover
  bytecode: "0x0f916498844069999cfe093266992b7df34de016"
  has: 5260019060a0016020604051602081039080840390855afa
  says: the code calls the ecrecover precompile on the signed claim's path
  for: [what, evidence-1]
- id: admin-guard
  call: "0x0f916498844069999cfe093266992b7df34de016"
  fn: setAdmin(address)
  args: ["0x000000000000000000000000000000000000dEaD"]
  from: "0x000000000000000000000000000000000000dEaD"
  reverts_with: "0x5c427cd9"
  says: the admin is replaceable, by setAdmin, and only the admin may call it (UnauthorizedCaller)
  for: [what, justification]
- id: admin-account
  code: "0x039a8df29012d218396695830fe2875ee8a09647"
  is: empty
  says: the admin account has no code today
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
- who: "CPerezz:01a257fe (post-snapshot scan, #465)"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews: []
related: []
---

## What happens

This unverified fee hub keeps a claim that must be signed by its stored `admin`, recovered with ECDSA, and
`setAdmin` hands the key to another account. If the admin account takes real code, the signed claim stops until
the admin replaces itself; nothing else changes.

## Evidence

- [The decompiled code](code/0c4f132848b668051b0e53c1ee9ce2c1b948225911601a5c558951f37d8fcc1a.sol) recovers an ECDSA signer in 0x7e96d31d and compares it with the
  stored `admin` (SLOAD at disassembly 0x0187), behind a deadline and a one-time nonce.
- [setAdmin](https://etherscan.io/address/0x0f916498844069999cfe093266992b7df34de016#readContract) writes `admin` and answers only to the admin
  (UnauthorizedCaller otherwise); this copy's hub is 0xb89f42886c76609ac17f103f81ce9eb49985c62f.

## Reviewer notes

### Mechanism

A decompile (heimdall 0.9.2, at the block) shows one signed function (0x7e96d31d) that checks a deadline
and a one-time nonce, requires a 65-byte signature with v 27, recovers with the ecrecover precompile, and compares
the recovered address with the stored `admin` before it continues; the decompile's tail after the comparison is
lost, so what the claim does is not established. setAdmin (0x704b6c02) writes `admin` and is admin-gated
(UnauthorizedCaller); setHub and the fee-claim path are gated on `hub` or `admin` without signatures.

### Checks

- Header facts at block 26,590,000; row 276 of the post-snapshot rows (#465, task #534), family `0x0c4f1328`
  (rows 275-278 run the same code).
- The admin 0x039a8df2 is one account for all four copies, without code and with transactions (nonce 18 at the
  block), so it is presumed live; it is also the signer of the filed hubs 0x955aaeff (row 266) and 0xb89f4288
  (row 641 of #604).
- The decompile's tail after the comparison is lost, so what the signed claim does is not established; the
  signature path and its guards are.

- 2026-12-10: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-10: judged from the deployed code (task #728).

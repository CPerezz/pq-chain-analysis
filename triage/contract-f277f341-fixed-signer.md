---
id: contract-f277f341-fixed-signer
format: 2
title: The depository's signed quotes stop if the quote signer account takes real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if the quote signer's account takes real code; the key is fixed in the code.
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0xf277f3412aec614b2972f90e83bfbbceb9eaf0cc"
  name:
  project:
  label:
  code: decompiled
  code_url: code/db8eaa9f1f92cdb8955437c855f9369f5a0950cda34c5f38082017f3dc1b74ad.sol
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
action: Deploy a replacement naming a fresh quote signer before that account takes real code.
evidence_level: bytecode
checks:
- id: quote-signer-fixed
  bytecode: "0xf277f3412aec614b2972f90e83bfbbceb9eaf0cc"
  has: 7f000000000000000000000000f70da97812cb96acdf810712aa562db8dfa3dbef
  says: the QUOTE_SIGNER 0xf70da9 is written into the runtime code, the comparison target of the recovery
  for: [what, justification, evidence-1]
- id: recover
  bytecode: "0xf277f3412aec614b2972f90e83bfbbceb9eaf0cc"
  has: 1b03166060526020604060805f60015afa50
  says: the code calls the ecrecover precompile on the quote path
  for: [what, evidence-1]
- id: signed-refused
  call: "0xf277f3412aec614b2972f90e83bfbbceb9eaf0cc"
  data: "0xedf3409b0000000000000000000000000000000000000000000000000000000000000000"
  from: "0x000000000000000000000000000000000000dEaD"
  reverts: true
  says: the quote entry is guarded (a dummy call is refused before the signature parses)
  for: [what]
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

This unverified contract answers its signature check only for the key constant written into its code: it
recovers ECDSA and compares the recovered address with that constant. If that account takes real code, the
check stops answering valid; no function changes the constant.

## Evidence

- [The decompiled code](code/db8eaa9f1f92cdb8955437c855f9369f5a0950cda34c5f38082017f3dc1b74ad.sol) recovers the signer and compares it with the constant written
  into the runtime code (the QUOTE_SIGNER 0xf70da978; row 227's decompile renders the comparison explicitly).
- [The contract](https://etherscan.io/address/0xf277f3412aec614b2972f90e83bfbbceb9eaf0cc#code) is unverified; its constants name its protocol's
  contracts.

## Reviewer notes

### Mechanism

A decompile (heimdall 0.9.2, at the block) shows the quote entry (0xedf3409b) with domain-slug and
registry guards, then a recovery whose result is compared with the constant QUOTE_SIGNER (the disassembly follows
the recovery with an XOR against PUSH32 of the signer, jumping to the revert on a mismatch, at 0x07bc-0x07d1).
The probes of the earlier reader stopped at a guard error before the precompile; the comparison itself sits after
it in the code. Nothing writes the constant.

### Checks

- Header facts at block 26,590,000; row 228 of the post-snapshot rows (#465, task #534), family
  `db8eaa9f1f` (rows 228 and 229 run the same design with different QUOTE_SIGNERs).
- The quote signer 0xf70da97812cb96acdf810712aa562db8dfa3dbef is an account the tools did not name; the break is its account taking real code.

### History

- 2026-12-10: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-10: judged from the deployed code (task #728); the handoff's open comparison answered from the
  disassembly: the QUOTE_SIGNER constant.

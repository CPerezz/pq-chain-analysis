---
id: contract-3f4978ee-fixed-signer
format: 2
title: The verifier answers only its ops key, which no function can replace
status: candidate
severity: INFORMATIONAL
justification: Breaks only if the ops key's account takes real code; the key is fixed in the code.
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0x3f4978ee7d08300a70c8ce0be5028f17ba0feb53"
  name:
  project:
  label:
  code: decompiled
  code_url: code/b8ea8bac5061dee17dfa209419b0dacc3e45aa76929c89368282bbd73df554d1.sol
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
action: Deploy a verifier naming a fresh key, and move to it, before the ops account takes real code.
evidence_level: bytecode
checks:
- id: ops-fixed
  bytecode: "0x3f4978ee7d08300a70c8ce0be5028f17ba0feb53"
  has: 7f000000000000000000000000e11da3d05df79e5553f09843c0744115b0b0813a
  says: the ops key 0xe11da3d0 is written into the runtime code, an immutable no function changes
  for: [what, justification, evidence-1]
- id: signed-other-key
  call: "0x3f4978ee7d08300a70c8ce0be5028f17ba0feb53"
  data: "0x1626ba7e000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000041000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000011b00000000000000000000000000000000000000000000000000000000000000"
  is: "0xffffffff00000000000000000000000000000000000000000000000000000000"
  says: a 65-byte signature by another key returns the ERC-1271 invalid value, not the magic
  for: [what, evidence-2]
- id: ops-account
  code: "0xe11da3d05df79e5553f09843c0744115b0b0813a"
  is: empty
  says: the ops key is an account without code today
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

This unverified ERC-1271 verifier answers isValidSignature only for its `ops` key: it recovers ECDSA and
compares the recovered address with `ops`, an address constant in the code. If that account takes real
code, the verifier stops answering valid until a new deployment names another key.

## Evidence

- [The decompiled code](code/b8ea8bac5061dee17dfa209419b0dacc3e45aa76929c89368282bbd73df554d1.sol) recovers the signer and compares it with the constant `ops`
  0xe11da3d0, written into the runtime code.
- [A call](https://etherscan.io/address/0x3f4978ee7d08300a70c8ce0be5028f17ba0feb53#readContract) with a 65-byte signature by another key returns
  the ERC-1271 invalid value, not the magic.

## Reviewer notes

### Mechanism

The code (heimdall 0.9.2 at the block) keeps `ops` as a PUSH32 constant; isValidSignature (0x1626ba7e) requires a
65-byte signature, recovers with the ecrecover precompile, and returns the ERC-1271 magic only when the recovered
address equals `ops`; otherwise it returns 0xffffffff. The comparison in the decompile reads as the recovered
address against the constant; its 2,986-byte sibling (row 214) shows the same comparison explicitly. No function
writes the constant.

### Checks

- Header facts at block 26,590,000; row 212 of the post-snapshot rows (#465, task #534), family `0xb8ea8bac`.
- The ops key 0xe11da3d0 is an account without code that has sent transactions (nonce 24 at the block), so it is
  presumed live; the break needs its account to take real code.
- Row 224 runs the same design from another compiler with the same `ops` constant; row 214 is the larger variant.

### History

- 2026-12-10: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-10: judged from the deployed code (task #728); the handoff's "whose key" question answered from the
  decompile: the constant `ops` 0xe11da3d0.

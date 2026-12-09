---
id: contract-955aaeff-rotate-signer-before-migrating
format: 2
title: Subscription vault's user actions stop if its signer key takes real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if the signer key's account takes real code; the owner can set another signer.
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0x955aaeff225689b877fa69ca873dfdf40d60c6dd"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x955aaeff225689b877fa69ca873dfdf40d60c6dd#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0xa1f92fd81077332721074ad71381ff1d0c3304f8"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: Set a fresh signer with setSigner before the current signer key's account takes real code.
evidence_level: bytecode
checks:
- id: recover
  bytecode: "0x955aaeff225689b877fa69ca873dfdf40d60c6dd"
  has: "60015afa"
  says: the code calls the ecrecover precompile
  for: [what, evidence-1]
- id: signed-other-key
  call: "0x955aaeff225689b877fa69ca873dfdf40d60c6dd"
  data: "0x69ea07de00000000000000000000000000000000000000000000000000000000000000600000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf00000000000000000000000000000000000000000000000000000000713fb30000000000000000000000000000000000000000000000000000000000000000418ed98c3b3bd98f6268d19bfa2bf835873edca4a472803dc557373fdab62960053938b23d0a80281f093aa79b5ea8d5d077111faef0f09bc0c499cfff725f4fc01b00000000000000000000000000000000000000000000000000000000000000"
  from: "0x7e5f4552091a69125d5dfcb7b8c2659029395bdf"
  reverts_with: "0x8baa579f"
  says: a 0x69ea07de call signed by another key is refused
  for: [what, evidence-1]
- id: signer
  call: "0x955aaeff225689b877fa69ca873dfdf40d60c6dd"
  fn: "signer()(address)"
  is: "0x039a8df29012d218396695830fe2875ee8a09647"
  says: the signer is 0x039a...9647
  for: [evidence-2]
- id: signer-code
  code: "0x039a8df29012d218396695830fe2875ee8a09647"
  is: "empty"
  says: the signer is a plain key
  for: [justification]
- id: setter-other
  call: "0x955aaeff225689b877fa69ca873dfdf40d60c6dd"
  data: "0x6c19e783000000000000000000000000000000000000000000000000000000000000dead"
  from: "0x000000000000000000000000000000000000dead"
  reverts_with: "0x82b42900"
  says: setSigner is refused to an outside caller
  for: [evidence-2]
- id: setter-owner
  call: "0x955aaeff225689b877fa69ca873dfdf40d60c6dd"
  data: "0x6c19e783000000000000000000000000000000000000000000000000000000000000dead"
  from: "0xa1f92fd81077332721074ad71381ff1d0c3304f8"
  is: "0x"
  says: and accepted from the owner 0xa1f9...04f8
  for: [justification, action, evidence-2]
- id: no-1271
  bytecode: "0x955aaeff225689b877fa69ca873dfdf40d60c6dd"
  has: "1626ba7e"
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for: [what]
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for: [what]
sources:
- who: "CPerezz:01a257ad (Claude)"
  date: 2026-12-09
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

This unverified subscription vault lets a user act on its own position only with a signature from the contract's
signer key, recovered with ECDSA. If that key's account takes real code, those actions stop until the owner sets
another signer with setSigner.

## Evidence

- [The code](https://etherscan.io/address/0x955aaeff225689b877fa69ca873dfdf40d60c6dd#code) calls the ecrecover precompile and
  refuses a 0x69ea07de call signed by another key (InvalidSignature).
- [The contract](https://etherscan.io/address/0x955aaeff225689b877fa69ca873dfdf40d60c6dd#readContract) names its signer, a plain key, which the owner alone can replace.

## Reviewer notes

### Mechanism

The code is unverified and has the same functions, signer and owner design as the filed
`contract-b89f4288-rotate-signer-before-migrating`, with other constants. 0x69ea07de takes the user's address, which
must be the caller, and a signature; signed by another key it reverts InvalidSignature, so the recovered address is
compared with the stored signer. setSigner is the owner's. Under EIP-8151 a signer whose account has real code is not
recovered.

### Checks

- Header facts at block 26,590,000; row 266 of the post-snapshot rows (#465, task #534), family `0x074090b1`.
- The signer is the plain key `0x039a8df2` (nonce 18), the same signer as `contract-b89f4288`; the owner has an EIP-7702
  delegation. The vault holds nothing.

### Questions

- What do the seven signed functions do for a user, and does any action stay open without the signer?

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-09: judged from the deployed code (task #534).

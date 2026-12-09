---
id: contract-829dae33-rotate-signer-before-migrating
format: 2
title: Price-signed swaps stop if this contract's price signer takes real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if the signer key's account takes real code; the admin Safe can set another signer.
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0x829dae331f263d3d64a31e9f97e34bc4f1dd5445"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x829dae331f263d3d64a31e9f97e34bc4f1dd5445#code
  proxy_of:
  copies: 1
  family:
  upgradeable:
  admin:
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: Have the admin Safe set a fresh price signer before the current signer key's account takes real code.
evidence_level: onchain
checks:
- id: recover
  bytecode: "0x829dae331f263d3d64a31e9f97e34bc4f1dd5445"
  has: "60015afa"
  says: the code calls the ecrecover precompile
  for: [what, evidence-1]
- id: signed-tx
  tx: "0xdc3f234cd0db5c1ab26d600d24dd9db9f90148564a7587cac0055ee284539d0b"
  to: "0x4cffd7bc4bbe8f8ef645bd612d749c6eebb72782"
  ok: true
  says: a real call of 0x14be5146 succeeded; in its trace the precompile returned the signer
  for: [what, evidence-1]
- id: signer
  call: "0x829dae331f263d3d64a31e9f97e34bc4f1dd5445"
  fn: "priceSigner()(address)"
  is: "0xff7e615701a578f48daf956b8c0ccf08a9fc2c48"
  says: the signer is 0xff7e...2c48
  for: [evidence-2]
- id: signer-code
  code: "0xff7e615701a578f48daf956b8c0ccf08a9fc2c48"
  is: "empty"
  says: the signer is a plain key
  for: [justification]
- id: setter-other
  call: "0x829dae331f263d3d64a31e9f97e34bc4f1dd5445"
  data: "0x63323ddd000000000000000000000000000000000000000000000000000000000000dead"
  from: "0x000000000000000000000000000000000000dead"
  reverts_with: "0xe2517d3f000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000000"
  says: setPriceSigner is refused to an outside caller
  for: [evidence-2]
- id: setter-owner
  call: "0x829dae331f263d3d64a31e9f97e34bc4f1dd5445"
  data: "0x63323ddd000000000000000000000000000000000000000000000000000000000000dead"
  from: "0xe6568007db6e9188798ae0b65e5532f14a1abcbb"
  is: "0x"
  says: and accepted from the admin Safe 0xe656...bcbb
  for: [justification, action, evidence-2]
- id: no-1271
  bytecode: "0x829dae331f263d3d64a31e9f97e34bc4f1dd5445"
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

This unverified contract accepts 0x14be5146 calls only with a price signed by its price signer key, recovered with
ECDSA. If that key's account takes real code, those calls stop until the admin Safe sets another signer.

## Evidence

- [A real call](https://etherscan.io/tx/0xdc3f234cd0db5c1ab26d600d24dd9db9f90148564a7587cac0055ee284539d0b) of 0x14be5146
  recovered the price signer with the ecrecover precompile.
- [The contract](https://etherscan.io/address/0x829dae331f263d3d64a31e9f97e34bc4f1dd5445#readContract) names its signer, a plain key, which the admin Safe alone can replace.

## Reviewer notes

### Mechanism

The code is unverified; its named selectors show a Pyth-priced contract with a vault, roles and a price signer. In the
real calls cited (7 since block 26,438,000) the precompile returns the price signer `0xff7e6157`. setPriceSigner needs
the default admin role, held by a 3-of-n Safe. Under EIP-8151 a signer whose account has real code is not recovered.

### Checks

- Header facts at block 26,590,000; row 261 of the post-snapshot rows (#465, task #534), family `0x050010ef`.
- The price signer has nonce 0; the configurer role holds a plain key, the default admin a Safe.

### Questions

- What does 0x14be5146 move (the selector is not public)?

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-09: judged from the deployed code (task #534).

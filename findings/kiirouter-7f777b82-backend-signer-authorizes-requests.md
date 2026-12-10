---
id: kiirouter-7f777b82-backend-signer-authorizes-requests
format: 2
title: KiiRouter requests execute on one stored backend key the owner can replace
status: confirmed
severity: LOW
justification: A forged backend key drives every request; the owner rotates the signer by a call.
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0x7f777b820b5b377ea894e0f3c76803ab09fafdf7"
  name: "KiiRouter"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x7f777b820b5b377ea894e0f3c76803ab09fafdf7#code
  proxy_of: "0x47648fe30ed29471c077b0e45d049dd15835a749"
  copies: 1
  family: "0x1a7ad084a632e61f3533bb447d50842d696904997fa7c96453d362ef2af64f9a"
  upgradeable: "yes"
  admin: "0x740bd5f666bfe14c5487c5f34849ee53d4df091f"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: Keep the owner able to replace the backend signer by a call, and rotate it to post-quantum keys.
evidence_level: source
checks:
- id: execute-src
  source: "0x47648fe30ed29471c077b0e45d049dd15835a749"
  file: contracts/KiiRouter.sol
  lines: [247, 248]
  has: "if (!isBackendSigner[signer]) revert KiiErrors.InvalidSigner();"
  says: execute runs a request's actions only on a backend signature that recovers into the stored signer set
  for: [what, evidence-1, justification]
- id: setter-src
  source: "0x47648fe30ed29471c077b0e45d049dd15835a749"
  file: contracts/KiiRouter.sol
  lines: [301, 306]
  has: "function setBackendSigner("
  says: the owner grants or revokes backend signers by a call
  for: [justification, action, evidence-2]
sources:
- who: "skylenet:T-01a25b90-97ea-7272-b943-a895a55a9cab"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
  pattern: PQ-4
reviews:
- who: "parithosh:01a25b36-9d47, Zhipu (GLM)"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: what holds: execute runs a request's actions only on a backend signature recovering into the stored signer set (execute-src); the owner rotates signers by a call (setter-src)"
  claims: "38b765e10a68977780a492a72248ecc70ef1402cda721ce673a5ddcda71da3d8"
related: []
---

## What happens

This KiiRouter instance executes a user's request actions only when a backend signature recovers into its stored signer set. A forger of that key authorises arbitrary requests against users' allowances; the owner can replace the signer by a call.

## Evidence

- [execute](https://etherscan.io/address/0x47648fe30ed29471c077b0e45d049dd15835a749#code) recovers the backend signature and requires the stored signer set.
- [setBackendSigner](https://etherscan.io/address/0x47648fe30ed29471c077b0e45d049dd15835a749#code) grants and revokes backend signers.

## Reviewer notes

### Mechanism

The address is an EIP-1967 proxy of KiiRouter 0x47648fe30ed29471c077b0e45d049dd15835a749 (UUPS, an owner). execute (src/KiiRouter.sol lines 234-249) requires msg.sender == req.user, binds the request to an EIP-712 digest, recovers the backend signature (line 247) and requires isBackendSigner[signer]; the request's actions then pull the user's tokens within the allowances the user granted. A backend key that signs for everyone is the single authoriser of value here; its holder must also rotate it before migrating (its account taking code stops every request until the owner sets another). The stored set is owner-managed (lines 301-306), so a forged key is answered by re-keying.

### Checks

- Header facts: this address alone, at block 26,590,000; it holds nothing.
- Rating: the signer set is replaceable by one known operator (LOW).

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26590000.

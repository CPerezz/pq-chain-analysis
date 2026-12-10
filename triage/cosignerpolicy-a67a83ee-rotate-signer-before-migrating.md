---
id: cosignerpolicy-a67a83ee-rotate-signer-before-migrating
format: 2
title: "A Safe's co-signer stops signing when its account takes real code"
status: candidate
severity: "INFORMATIONAL"
justification: "Breaks only if a co-signer's account takes real code; configure can store a replacement."
category: "migration-notice"
pattern: PQ-17
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0xa67a83ee20cf4556c8bce5f5b7c5c404e8df424f"
  name: "CoSignerPolicy"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xa67a83ee20cf4556c8bce5f5b7c5c404e8df424f#code
  proxy_of:
  copies: 1
  family: "0x200d7957096882869c07dbeb68d77b3a84d90bb40103515171e7ef3ec1bb3824"
  upgradeable: "no"
  admin:
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: "liveness"
action: "Rotate a co-signer's key before its account takes code, or make the new code answer ERC-1271."
evidence_level: "source"
checks:
- id: cosigner-check
  source: "0xa67a83ee20cf4556c8bce5f5b7c5c404e8df424f"
  file: contracts/policies/CoSignerPolicy.sol
  lines: [80, 88]
  has: "bool validSignature = SignatureChecker.isValidSignatureNow(cosigner, safeTxHash, context);"
  says: the policy hook requires the stored co-signer's signature over the Safe transaction hash
  for: [what, evidence-1]
- id: cosigner-stored
  source: "0xa67a83ee20cf4556c8bce5f5b7c5c404e8df424f"
  file: contracts/policies/CoSignerPolicy.sol
  lines: [95, 99]
  has: "$cosigners[msg.sender][safe][access] = cosigner;"
  says: configure stores a replacement co-signer for the Safe and access selector
  for: [justification, action]
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for: [what]
sources:
- who: "skylenet:T-01a25f62-47ed-75c4-8250-1a50dd6b1c07"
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

This Safe policy guard requires a transaction to carry a co-signature from the co-signer stored for that Safe and access selector. A co-signer whose account takes real code is no longer recovered by ecrecover, so its co-signatures stop unless its new code answers ERC-1271, until configure stores another co-signer.

## Evidence

- [checkTransaction](https://etherscan.io/address/0xa67a83ee20cf4556c8bce5f5b7c5c404e8df424f#code) requires the stored co-signer's signature over the Safe transaction hash; [configure](https://etherscan.io/address/0xa67a83ee20cf4556c8bce5f5b7c5c404e8df424f#code) writes the co-signer.

## Reviewer notes

### Mechanism

The guard's checkTransaction hook computes the Safe transaction hash, reads the co-signer from $cosigners[guard][safe][access], and requires SignatureChecker.isValidSignatureNow(cosigner, safeTxHash, context). That helper asks a code-bearing signer by ERC-1271 only and recovers a plain key with ECDSA.tryRecover. Under EIP-8151 a co-signer whose account has real code is no longer recovered, and the plain 65-byte co-signature fails; the path survives only when the co-signer's new code answers ERC-1271 for the digest. configure writes the co-signer per caller, Safe and access, so the holder can rotate before migrating. An EIP-7702 delegation still recovers, so only real code stops the signed path.

### Checks

- Header facts at block 26,590,000; row 305 of the post-snapshot rows (#465 scan, #527 file, task #535), family `0x200d7957`, 1 address of the sweep runs this code.

### History

- 2026-12-10: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-10: judged from the verified source (task #535).

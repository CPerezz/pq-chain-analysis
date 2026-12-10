---
id: noxtestnetnameresolver-0e451aaa-rotate-signer-before-migrating
format: 2
title: "Nox name resolutions fail when the gateway signer's account takes code"
status: candidate
severity: "INFORMATIONAL"
justification: "Breaks only if the gateway signer's account takes real code; the admin can set another."
category: "migration-notice"
pattern: PQ-17
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0x0e451aaa6c230bf4717bb746ad1cb56f19936613"
  name: "NoxTestnetNameResolver"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x0e451aaa6c230bf4717bb746ad1cb56f19936613#code
  proxy_of:
  copies: 1
  family: "0x49d1518b376c0da34035dddd236ee4bd8918ccc97725a1ecc7c1527b17087b94"
  upgradeable: "no"
  admin: "0x782ec159bc5b5c0f36a66802db68e3661d682cf4"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: "liveness"
action: "The admin sets another gateway signer with setSigner before the signer's account takes code."
evidence_level: "source"
checks:
- id: proof-recover
  source: "0x0e451aaa6c230bf4717bb746ad1cb56f19936613"
  file: src/names/NoxTestnetNameResolver.sol
  lines: [91, 92]
  has: "if (ECDSA.recover(responseDigest(expires, extraData, result), sig) != signer) {"
  says: a CCIP-read proof must carry the stored signer's signature over the response
  for: [what, evidence-1]
- id: signer-set
  source: "0x0e451aaa6c230bf4717bb746ad1cb56f19936613"
  file: src/names/NoxTestnetNameResolver.sol
  lines: [59, 61]
  has: "function setSigner(address signer_) external onlyAdmin {"
  says: the admin rotates the gateway signer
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

This ENS off-chain resolver verifies a name lookup's answer against the gateway's signature: resolveWithProof recovers the response digest and requires the stored signer. A signer whose account takes real code is no longer recovered, so CCIP-read resolutions fail until the admin sets another signer; the off-chain lookup itself keeps working.

## Evidence

- [resolveWithProof](https://etherscan.io/address/0x0e451aaa6c230bf4717bb746ad1cb56f19936613#code) requires the stored signer's signature over the response; [setSigner](https://etherscan.io/address/0x0e451aaa6c230bf4717bb746ad1cb56f19936613#code) is the admin's rotation.

## Reviewer notes

### Mechanism

resolve() reverts with an EIP-3668 offchain lookup; the client fetches the answer from the gateway and calls resolveWithProof, which decodes (result, expires, signature), checks the expiry, and requires ECDSA.recover over the responseDigest (EIP-712 style: 0x1900 prefix, this address, expiry, request and result hashes) to return the stored signer. setSigner (onlyAdmin) rotates the key. Under EIP-8151 a gateway signer whose account has real code is not recovered, and every proof reverts BadSigner until rotation; an EIP-7702 delegation still recovers.

### Checks

- Header facts at block 26,590,000; row 376 of the post-snapshot rows (#465 scan, #527 file, task #535), family `49d1518b`, 1 address of the sweep runs this code.

### History

- 2026-12-10: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-10: judged from the verified source (task #535).

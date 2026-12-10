---
id: yielddistributor-43989f07-rotate-signer-before-migrating
format: 2
title: "YieldDistributor's delegated signatures stop when the signing delegate takes code"
status: candidate
severity: "INFORMATIONAL"
justification: "Breaks only if the delegate's account takes real code; the AccessManager can set another."
category: "migration-notice"
pattern: PQ-17
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0x43989f076493352c599fe1698699c1b78f583bb0"
  name: "YieldDistributor"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x43989f076493352c599fe1698699c1b78f583bb0#code
  proxy_of:
  copies: 1
  family: "0x379178886c1f19bd47cdec5e15e0647d31846a43c9a1816ac4506f515c3a28b6"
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
action: "The AccessManager sets another signing delegate before the delegate's account takes code."
evidence_level: "source"
checks:
- id: erc1271-delegate
  source: "0x43989f076493352c599fe1698699c1b78f583bb0"
  file: src/exts/ERC1271Delegated.sol
  lines: [47, 50]
  has: "if (SignatureChecker.isValidSignatureNowCalldata(signingDelegate, hash, signature)) {"
  says: the contract's ERC-1271 answer delegates to the stored signingDelegate
  for: [what, evidence-1]
- id: delegate-set
  source: "0x43989f076493352c599fe1698699c1b78f583bb0"
  file: src/YieldDistributor.sol
  lines: [97, 102]
  has: "function setSigningDelegate(address newSigningDelegate) external restricted {"
  says: the AccessManager role rotates the signing delegate
  for: [justification, action]
- id: delegate
  call: "0x43989f076493352c599fe1698699c1b78f583bb0"
  fn: signingDelegate()(address)
  is: "0x000000000000000000000000d6bb3f9718d4f30ed2851c713275def7529d1411"
  says: the stored signing delegate at the block
  for: [what]
- id: delegate-plain
  code: "0xd6bb3f9718d4f30ed2851c713275def7529d1411"
  is: empty
  says: the delegate is a plain account today
  for: [justification]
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

This yield distributor answers ERC-1271 isValidSignature by delegating to its stored signing delegate. A plain-account delegate whose account takes real code is no longer recovered by ecrecover; the check then asks the delegate's new code by ERC-1271, and when that does not answer, signatures relying on this contract stop until the AccessManager sets another delegate.

## Evidence

- [isValidSignature](https://etherscan.io/address/0x43989f076493352c599fe1698699c1b78f583bb0#code) forwards to the stored signingDelegate through OpenZeppelin's SignatureChecker; [setSigningDelegate](https://etherscan.io/address/0x43989f076493352c599fe1698699c1b78f583bb0#code) rotates it, restricted to the AccessManager.

## Reviewer notes

### Mechanism

YieldDistributor extends ERC1271Delegated: isValidSignature(hash, signature) calls SignatureChecker.isValidSignatureNowCalldata(signingDelegate, hash, signature), which asks a code-bearing signer by ERC-1271 only and recovers a plain key with ECDSA. The distributor's own funds paths (depositYield, withdraw) are AccessManager-restricted and take no signature; the delegated ERC-1271 answer serves a relying contract's checks (the vesting the distributor feeds). setSigningDelegate is restricted to the manager's role. At the block the delegate is the plain account 0xd6bb3f97…; under EIP-8151, once its account has real code the plain ECDSA path is gone and the signature survives only if the delegate's new code answers ERC-1271, so a plain 7702 delegate that does not implement it loses the path until rotation.

### Checks

- Header facts at block 26,590,000; row 344 of the post-snapshot rows (#465 scan, #527 file, task #535), family `0x37917888`, 1 address of the sweep runs this code.

### History

- 2026-12-10: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-10: judged from the verified source (task #535).

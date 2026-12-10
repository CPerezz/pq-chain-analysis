---
id: obsidianmorphoproxy-328a2ff1-rotate-signer-before-migrating
format: 2
title: "Obsidian loop proxy's fee discounts stop when the fee signer's account takes code"
status: candidate
severity: "INFORMATIONAL"
justification: "Breaks only if the fee signer's account takes real code; the owner can set another."
category: "migration-notice"
pattern: PQ-17
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0x328a2ff14d43d44d4622f530ee256d0710906168"
  name: "ObsidianMorphoProxy"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x328a2ff14d43d44d4622f530ee256d0710906168#code
  proxy_of:
  copies: 1
  family: "0x39e13a8b301f9fb97a5483a42d9918c51c40c7a86644f26ca232c1a3621b1d5c"
  upgradeable: "no"
  admin: "0x3fd228fd760f67dbc00c72e2384ac044ace4ba1a"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: "liveness"
action: "The owner sets another fee signer with setFeeSigner before the signer's account takes code."
evidence_level: "source"
checks:
- id: fee-quote
  source: "0x328a2ff14d43d44d4622f530ee256d0710906168"
  file: contracts/ObsidianProxyBase.sol
  lines: [220, 224]
  has: "if (signer == address(0) || err != ECDSA.RecoverError.NoError || got != signer) revert BadFeeQuote();"
  says: a discounted opening fee requires the stored feeSigner's signature over the quote
  for: [what, evidence-1]
- id: default-fee
  source: "0x328a2ff14d43d44d4622f530ee256d0710906168"
  file: contracts/ObsidianProxyBase.sol
  line: 217
  has: "bps = defaultFeeBps;"
  says: an opening without a quote pays the default fee, so the loop itself keeps working
  for: [what, justification]
- id: signer-set
  source: "0x328a2ff14d43d44d4622f530ee256d0710906168"
  file: contracts/ObsidianProxyBase.sol
  lines: [167, 169]
  has: "function setFeeSigner(address signer) external onlyOwner {"
  says: the owner rotates the fee signer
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

This leveraged-looping proxy charges an opening fee at the default rate, or a lower rate against a quote signed by its stored fee signer. A fee signer whose account takes real code is no longer recovered by ecrecover, so discounted openings stop until the owner sets another signer; openings at the default fee continue.

## Evidence

- [_openFee](https://etherscan.io/address/0x328a2ff14d43d44d4622f530ee256d0710906168#code) requires the stored feeSigner's signature over the quote and only lets it lower the default rate; [setFeeSigner](https://etherscan.io/address/0x328a2ff14d43d44d4622f530ee256d0710906168#code) is the owner's rotation.

## Reviewer notes

### Mechanism

_openFee starts at defaultFeeBps; when the caller passes a FeeQuote with a deadline, it hashes the EIP-712 fee quote over the caller, market, collateral, borrow, rate and deadline and requires ECDSA.tryRecoverCalldata to return the stored feeSigner, then takes the lower of the two rates. setFeeSigner (onlyOwner) rotates the key; a zero signer disables signed quotes entirely. Under EIP-8151 a fee signer whose account has real code is not recovered, so every quote reverts BadFeeQuote until rotation, and users pay the default fee meanwhile; an EIP-7702 delegation still recovers.

### Checks

- Header facts at block 26,590,000; row 347 of the post-snapshot rows (#465 scan, #527 file, task #535), family `0x39e13a8b`, 1 address of the sweep runs this code.

### History

- 2026-12-10: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-10: judged from the verified source (task #535).

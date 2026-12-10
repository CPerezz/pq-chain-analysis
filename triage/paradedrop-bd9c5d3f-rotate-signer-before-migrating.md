---
id: paradedrop-bd9c5d3f-rotate-signer-before-migrating
format: 2
title: Allowlist mints need a stage signer the owner must keep rotating
status: candidate
severity: INFORMATIONAL
justification: "Breaks only if a stage signer's account takes real code; the owner sets the stages and their signers."
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0xbd9c5d3f2bc21af496bcf3db96a11d3d84fee3a9"
  name: "ParadeDrop"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xbd9c5d3f2bc21af496bcf3db96a11d3d84fee3a9#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0xaba5a66de92cd4c5c86e4c0aa8fa65ba83d3cd87"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: "Set each allowlist stage's signer with updateMintSchedule, and rotate it before its account takes real code."
evidence_level: source
checks:
- id: recover
  source: "0xbd9c5d3f2bc21af496bcf3db96a11d3d84fee3a9"
  file: "project/collection-templates/payout-auto/ParadeDrop.sol"
  line: 318
  has: "if (ECDSA.recover(digest, signature) != stage.signer) revert InvalidAllowlistSignature();"
  says: "an allowlist voucher must recover to the stage's signer"
  for: [what, evidence-1]
- id: setter
  source: "0xbd9c5d3f2bc21af496bcf3db96a11d3d84fee3a9"
  file: "project/collection-templates/payout-auto/ParadeDrop.sol"
  lines: [374, 374]
  has: "function updateMintSchedule(MintScheduleConfig calldata config) external onlyOwner {"
  says: "the owner writes the stages and their signers"
  for: [justification, action]
- id: stages
  call: "0xbd9c5d3f2bc21af496bcf3db96a11d3d84fee3a9"
  fn: "allowlistStageCount()(uint256)"
  is: "0"
  says: "no allowlist stage is configured at the block"
  for: [what]
sources:
- who: "skylenet:T-01a261d8-c4b5-75e2-b49c-bb2352083599 (DeepSeek)"
  date: 2026-12-10
  by: ai-assisted
  verdict: reported
reviews: []
related: []
---

## What happens

This drop's allowlist mint takes a signature from the signer of its allowlist stage. No stage is configured at the block; when the owner adds one with updateMintSchedule, that stage's signer must be rotated before its account takes real code.

## Evidence

- [mintSignedAllowlist](https://etherscan.io/address/0xbd9c5d3f2bc21af496bcf3db96a11d3d84fee3a9#code) requires the voucher to recover to the stage's signer.
- [updateMintSchedule](https://etherscan.io/address/0xbd9c5d3f2bc21af496bcf3db96a11d3d84fee3a9#code) is the owner's and writes each stage's signer.

## Reviewer notes

### Mechanism

mintSignedAllowlist (294-330) reads the active stage, builds the EIP-712 digest over the stage epoch and nonce, and requires ECDSA.recover(digest, signature) == stage.signer (318); mintTeamReserved does the same for the team drop (356). updateMintSchedule (374-439) is onlyOwner and writes _allowlistStageDrops[i] with its signer (405). allowlistStageCount() is 0 at the block, so the path is dormant, not closed. Under EIP-8151 a signer whose account has real code is not recovered.

### Checks

- Header facts at block 26,590,000; row 9 of the post-snapshot rows (#465, task #1436).
- No allowlist stage is configured at the block; the contract holds nothing.

### History

- 2026-12-10: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-10: judged from the verified source (task #1436, rows 501-600).

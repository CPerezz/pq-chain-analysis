---
id: lendarystaking-79faea00-rotate-signer-before-migrating
format: 2
title: Staking's KYC-gated stakes stop if its KYC signer takes code
status: candidate
severity: INFORMATIONAL
justification: Nothing breaks unless the KYC signer's account takes real code, and the owner re-keys the signer without a migration.
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0x79faea00d68104799254e1de19bdb3e660086275"
  name: "LendaryStaking"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x79faea00d68104799254e1de19bdb3e660086275#code
  proxy_of: "0x1a0721c6c24dee390b2bf76d2529cdc079fd9e7a"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0x220c18452516a423f15da9c41a66429b4cbb366c"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: Set a new kycSigner with setKycSigner before the signer's account moves to code.
evidence_level: source
checks:
- id: name
  source: "0x1a0721c6c24dee390b2bf76d2529cdc079fd9e7a"
  file: Staking.sol
  line: 37
  has: contract LendaryStaking is
  says: the implementation's verified source names the contract LendaryStaking
  for: [name]
- id: recover
  source: "0x1a0721c6c24dee390b2bf76d2529cdc079fd9e7a"
  file: KycSignatureGate.sol
  lines: [108, 109]
  has: if (recovered != signer) revert InvalidSignature();
  says: the KYC signature must recover with ECDSA to the stored kycSigner
  for: [what, evidence-1]
- id: stake
  source: "0x1a0721c6c24dee390b2bf76d2529cdc079fd9e7a"
  file: Staking.sol
  lines: [459, 471]
  has: _verifyAndConsumeKycSignature(_msgSender(), userId, kycDeadline, kycSig);
  says: every stake verifies and consumes a KYC signature for the caller before anything else
  for: [what, notes]
- id: rekey
  source: "0x1a0721c6c24dee390b2bf76d2529cdc079fd9e7a"
  file: Staking.sol
  line: 336
  has: function setKycSigner(address newSigner) external onlyOwner
  says: only the owner replaces the KYC signer
  for: [action, justification, evidence-1]
- id: signer
  call: "0x79faea00d68104799254e1de19bdb3e660086275"
  fn: kycSigner()(address)
  is: "0x0797d0f3b910dad7e8e05d6f026f667c97a823c1"
  says: the proxy's stored KYC signer at the block
  for: [what, evidence-2]
- id: signer-code
  code: "0x0797d0f3b910dad7e8e05d6f026f667c97a823c1"
  is: empty
  says: the KYC signer is a plain key today, so it still signs
  for: [what, evidence-2, justification]
- id: owner-code
  code: "0x01b5b6a0f02aabf2d5343037f036b13c4986b9f8"
  is: empty
  says: the owner is a plain key that calls setKycSigner directly
  for: [justification, notes]
- id: live
  call: "0x79faea00d68104799254e1de19bdb3e660086275"
  fn: paused()(bool)
  is: false
  says: staking is not paused at the block
  for: [what, notes]
- id: sweep
  ref: https://github.com/ethereum/pq-chain-analysis/blob/c195e945cb142b34eb671c9b87dadddad77c5ff3/review/sweeps/post-snapshot-rows.tsv#L431
  says: the post-snapshot bytecode sweep flagged this code comparing an ecrecover result with a stored address
  for: [notes]
sources:
- who: "casparschwa"
  date: 2026-12-11
  by: ai-assisted
  verdict: reported
reviews: []
related: []
---

## What happens

This tiered staking proxy accepts a stake only with a backend KYC signature that must recover to the stored kycSigner, a plain key; staking is open at the block. If that key's account takes real code, new stakes stop until the owner sets another signer. Existing stakes are untouched.

## Evidence

- The [verified implementation](https://etherscan.io/address/0x1a0721c6c24dee390b2bf76d2529cdc079fd9e7a#code) reverts InvalidSignature unless `ECDSA.recover` equals the stored signer; only the owner's setKycSigner re-keys it.
- `kycSigner()` reads 0x0797d0f3…23c1, a plain key, at block 26,590,000 ([the proxy](https://etherscan.io/address/0x79faea00d68104799254e1de19bdb3e660086275)).

## Reviewer notes

### Mechanism

The address is an EIP-1967 proxy of LendaryStaking 0x1a0721c6, whose own entry was moved here: the implementation itself is uninitialized with its initializers disabled. stake (Staking.sol lines 459-471) needs not paused, then _verifyAndConsumeKycSignature (KycSignatureGate.sol, recover at lines 108-109): deadline, a set signer, a digest over user id, wallet, nonce and deadline, OZ ECDSA recover against `kycSigner`, single-use signature and nonce. setKycSigner (line 336) is owner-only, and ownership cannot be renounced. No owner function stakes for a user, so there is no direct twin. Unstake, withdraw and claim paths check no KYC signature.

### Checks

- Header facts at block 26,590,000 (proxy of 0x1a0721c6, admin 0x220c1845, a contract).
- kycSigner and the owner 0x01b5b6a0 have no code; paused() is false; minStake() is 1e18.
- value at block 26,590,000: $0.

### History

- 2026-12-11: scaffolded by tools/new_finding.py at block 26590000, moved from the implementation entry lendarystaking-1a0721c6 (#1554, #1635; the address in use found by the #1565 search).

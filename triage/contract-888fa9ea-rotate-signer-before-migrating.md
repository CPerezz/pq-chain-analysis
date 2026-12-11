---
id: contract-888fa9ea-rotate-signer-before-migrating
format: 2
title: Betting claims rest on stored keys the owner can replace
status: candidate
severity: INFORMATIONAL
justification: The signed path stops for a signer whose account takes real code; direct paths stay.
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0x888fa9ea1368466254cc10b4b2bd91785dcf4ca6"
  name: GroupExchange
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x9630a066a605b20fd5b0e95f09b88310cc033994#code
  proxy_of: "0x9630a066a605b20fd5b0e95f09b88310cc033994"
  copies: 1
  family: "0x42c76c3dfe8261243fc2c654afb8838f2cf58cfab657ce207c9524db9737ff80"
  upgradeable: "yes"
  admin: "0xd46239da5d7839a309bc05bea1d17df80ed3958a"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: Use the direct path once the signer's account takes code.
evidence_level: bytecode
checks:
- id: eip712
  bytecode: "0x9630a066a605b20fd5b0e95f09b88310cc033994"
  has: "60015afa"
  says: the code staticcalls the ecrecover precompile (PUSH1 0x01, GAS, STATICCALL)
  for: [what, evidence-1]
- id: badsig
  bytecode: "0x9630a066a605b20fd5b0e95f09b88310cc033994"
  has: "635cd5d23360e01b"
  says: the code reverts BadSignature() on a failed recovery
  for: [what, evidence-1, justification]
- id: owner
  call: "0x888fa9ea1368466254cc10b4b2bd91785dcf4ca6"
  fn: owner()(address)
  is: "0xd46239da5d7839a309bc05bea1d17df80ed3958a"
  says: the module's owner, who can re-key the stored signer state by a call
  for: [what, evidence-2]
- id: paused
  call: "0x888fa9ea1368466254cc10b4b2bd91785dcf4ca6"
  fn: paused()(bool)
  is: false
  says: the pause flag is clear at the block, so no read guard holds the claims path back
  for: [what, evidence-2]
- id: cutoff
  call: "0x888fa9ea1368466254cc10b4b2bd91785dcf4ca6"
  fn: BETTING_CUTOFF()(uint256)
  is: 1800
  says: the betting cutoff reads 1800 at the block, a window setting beside the claims path
  for: [what]
sources:
- who: "skylenet:T-01a25b90-97ea-7272-b943-a895a55a9cab"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
  pattern: PQ-17
reviews: []
related: []
---

## What happens

This UUPS betting-pool module settles options and pays claims with a paused state and a domain separator; a signer key whose holder migrates stops counting until the owner re-keys.

## Evidence

- The [implementation](https://etherscan.io/address/0x9630a066a605b20fd5b0e95f09b88310cc033994#code) staticcalls the ecrecover precompile and reverts BadSignature() on a failed recovery.
- The [proxy](https://etherscan.io/address/0x888fa9ea1368466254cc10b4b2bd91785dcf4ca6#code) reads owner 0xD46239DA…, paused false and BETTING_CUTOFF 1800 at the block.

## Reviewer notes

### Mechanism

A UUPS proxy whose implementation 0x9630a066a605b20fd5b0e95f09b88310cc033994 resolves BETTING_CUTOFF, PROFIT_FEE_BPS, balances, an owner and a UUPS slot. The settle and claim entries recover with the ecrecover precompile and revert BadSignature() on a failed recovery; the recovered address is compared with stored signer state, and the compare after recovery in the claim entry is the narrowed open question. Path state at the block: live as far as its read guards go — paused() reads false and BETTING_CUTOFF reads 1800 as a window setting, with no guard read at the block holding the claims path back.

### Checks

- Header facts: the family counts 1 addresses at block 26,590,000; this one is the first row in file order and holds nothing.
- State read at the block through the proxy: owner() reads the address above, paused() reads false, and BETTING_CUTOFF() reads 1800.
- Bytecode: the ecrecover staticcall and the BadSignature() revert in the implementation.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-10: read the owner, pause flag, cutoff and the recovery reverts at the block; the compare after recovery in the claim entry is the narrowed read. parithosh:01a25b36-9d47 (Zhipu (GLM)).

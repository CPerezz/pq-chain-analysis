---
id: contract-1382ff31-bls-tier-validator-module
format: 2
title: An installable account-validator module offers a forgeable BLS high tier
status: confirmed
severity: MEDIUM
justification: Its BLS12-381 tier rests on a pairing check; a quantum computer could forge it once an account uses that tier.
category: classical-exposure
pattern: PQ-6
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0x1382ff3147d162812b0ce2f4ffd0b8e639e3a390"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x1382ff3147d162812b0ce2f4ffd0b8e639e3a390#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 0
  last:
impact: funds-loss
action: Ship a post-quantum high tier in a new module; accounts that install this one should not rely on its BLS tier.
evidence_level: bytecode
checks:
- id: uninstall
  selector: '0x1382ff3147d162812b0ce2f4ffd0b8e639e3a390'
  fn: onUninstall(bytes)
  says: an installing account can remove the module, as any ERC-7579 module, and move to another validator.
  for:
  - action
- id: pairing
  bytecode: "0x1382ff3147d162812b0ce2f4ffd0b8e639e3a390"
  has: 600f
  says: the module calls the BLS12-381 pairing-check precompile (address 0x0f)
  for:
  - what
  - evidence-1
  - justification
- id: module-type
  call: "0x1382ff3147d162812b0ce2f4ffd0b8e639e3a390"
  fn: isModuleType(uint256)(bool)
  args:
  - "1"
  is: "true"
  says: it declares itself an ERC-7579 validator module (type 1), the module that approves an account's operations
  for:
  - what
  - evidence-2
- id: tier-high
  call: "0x1382ff3147d162812b0ce2f4ffd0b8e639e3a390"
  fn: TIER_HIGH()(uint8)
  is: 2
  says: it exposes a high signature tier, distinct from the medium and low tiers
  for:
  - what
  - evidence-2
sources:
- who: "CPerezz:01a257fe"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a257b2-5531, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check holds on the node: the module calls the BLS12-381 pairing precompile, declares itself an ERC-7579 validator, exposes its tiers, and has onUninstall. PQ-6 is classical-exposure; MEDIUM fits at step 3, as each installing account fixes it by moving to another validator. The open question (who ships it, who installed it) bears on no claim."
  claims: "be23f02c7878c839b16819783c1c43f6622583d7af73f95f1f02ff46797012d5"
related: []
---

## What happens

This is an installable ERC-7579 validator module with three signature tiers; its high tier checks a BLS12-381 pairing instead of an ECDSA key. An account that installs it and relies on the high tier can have its operations forged by a quantum computer that recovers the tier's BLS key.

## Evidence

- [The module](https://etherscan.io/address/0x1382ff3147d162812b0ce2f4ffd0b8e639e3a390#code) calls the BLS12-381 pairing-check precompile (address 0x0f) and declares itself an ERC-7579 validator (`isModuleType(1)` is true).
- [It exposes](https://etherscan.io/address/0x1382ff3147d162812b0ce2f4ffd0b8e639e3a390#readContract) `TIER_HIGH()/TIER_MEDIUM()/TIER_LOW()` (2/1/0) and `setMinTier`, so an installing account can require the BLS tier.

## Reviewer notes

### Mechanism

Decompiled (heimdall 0.9.2; no verified source). ERC-7579 validator (`onInstall`, `onUninstall`, `validateUserOp`, `isValidSignatureWithSender`) with a per-installing-account minimum tier (`setMinTier`, `TIER_LOW`/`TIER_MEDIUM`/`TIER_HIGH` = 0/1/2). The high tier's check reaches the BLS12-381 pairing precompile (address 0x0f) directly in this module's own bytecode. A companion contract (0xe54ebc48a6f431826db3b54fb5dc013f4b50104b, created four blocks later by the same CREATE2 factory) is a separate `pure` BLS12-381 verify function with no callers of its own; not filed separately (a library, and unused).

### Checks

- eth_getCode at block 26,590,000: 8,149 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,590,000: no answer
- Sourcify/Blockscout for 0x1382ff3147d162812b0ce2f4ffd0b8e639e3a390: not verified
- value at block 26,590,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: the module holds no ETH; no account has installed it (0 transactions to it)
- Not established: which project ships this module, and whether any account has installed it and chosen the high tier since this read; the rating rests on the fix, which is each account's own.

### History

- 2026-12-09: reported by CPerezz:01a257fe. Created at block 26,545,294, deployed after the study's snapshot (task #465); scaffolded at block 26,590,000.
- 2026-12-09: checked by parithosh:01a257b2-5531 (task #670): MEDIUM kept at step 3 (each installing account fixes it by moving to another validator, owners migrating their accounts); action filled; the open question moved to Checks, as it does not bear on the rating.

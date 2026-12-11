---
id: contract-5445ff3c-rotate-signer-before-migrating
format: 2
title: Payments hub's signed path is paused at the block
status: candidate
severity: INFORMATIONAL
justification: The contract is paused at the block and the admin can reopen it; a migrated signing key would stop recovering.
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0x5445ff3cfff7e794ddec5069422b71429c72c8a7"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x5445ff3cfff7e794ddec5069422b71429c72c8a7#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0xce719eecc3385a5db5e2680a13be3d42118e2417"
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action:
evidence_level: bytecode
checks:
- id: ecrecover
  bytecode: "0x5445ff3cfff7e794ddec5069422b71429c72c8a7"
  has: 60015afa
  says: the code calls the ecrecover precompile, and the recovered value is masked and compared with an expected value
  for: [what, evidence-1]
- id: personal-sign
  bytecode: "0x5445ff3cfff7e794ddec5069422b71429c72c8a7"
  has: 19457468657265756d205369676e6564204d6573736167653a0a333200000000
  says: the signed flow hashes over the personal-sign prefix of a 32-byte digest
  for: [what]
- id: paused
  call: "0x5445ff3cfff7e794ddec5069422b71429c72c8a7"
  fn: paused()(bool)
  is: true
  says: the contract is paused at the block, so the signed path is dormant
  for: [what, evidence-2, justification]
- id: admin
  call: "0x5445ff3cfff7e794ddec5069422b71429c72c8a7"
  fn: admin()(address)
  is: "0xce719eecc3385a5db5e2680a13be3d42118e2417"
  says: the admin that can reopen the signed path with setPaused
  for: [justification]
- id: admin-code
  code: "0xce719eecc3385a5db5e2680a13be3d42118e2417"
  is: empty
  says: the admin's account has no code today, so it can still act
  for: [justification]
- id: sweep
  ref: https://github.com/ethereum/pq-chain-analysis/blob/c195e945cb142b34eb671c9b87dadddad77c5ff3/review/sweeps/post-snapshot-rows.tsv#L6
  says: the post-snapshot bytecode sweep found this account comparing an ecrecover result with a stored address
  for: [what]
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for: [what]
sources:
- who: "skylenet:T-01a25f62-501b-7426-8751-299c03618695 (Claude)"
  date: 2026-12-10
  by: ai-assisted
  verdict: reported
reviews: []
related: []
---

## What happens

This unverified payments hub checks a signature in a signed flow (payments, withdrawal approvals and refunds over
USDC). It is paused at the block; if the signing key's account takes real code, the recovery fails once the admin
reopens the path.

## Evidence

- The [code](https://etherscan.io/address/0x5445ff3cfff7e794ddec5069422b71429c72c8a7#code) recovers with ecrecover and
  masks the result against an expected value, over the personal-sign prefix of a 32-byte digest.
- `paused()` is true at block 26,590,000; the [admin](https://etherscan.io/address/0xce719eecc3385a5db5e2680a13be3d42118e2417)
  can reopen with `setPaused`.

## Reviewer notes

### Mechanism

The dispatch table decodes to `pay(bytes32,bytes32)`, `approveWithdrawal(bytes32)`, `cancelWithdrawal(bytes32)`,
`markDelivered(bytes32,bytes32)`, `collectFees(bytes32,address,uint256)`, `refunds(bytes32)`, `feeOn(uint256)`,
`USDC()`, `setPaused(bool)`, `feeRecipient()`, `proposeRoleChange(uint8,address)`, `acceptRoleChange(uint8,uint256)`,
`cancelRoleChange(uint8,uint256)` and `paused()`, plus ten selectors no signature database names. `setPaused` requires
the caller to equal the address in slot 1 (`admin()`). The signed flow (reverting 0xf42e6ed0 on a mismatch) hashes the personal-sign
prefix over a 32-byte digest, recovers with ecrecover and requires the masked result to equal a masked expected value.
Role changes go through a propose/accept delay. Under EIP-8151 a migrated signing key stops recovering.

### Checks

- eth_getCode at block 26,590,000: 12,910 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- admin() at block 26,590,000: 0xce719eecc3385a5db5e2680a13be3d42118e2417
- Sourcify/Blockscout for 0x5445ff3cfff7e794ddec5069422b71429c72c8a7: not verified
- value at block 26,590,000: 0.00 ETH + 0 priced tokens = $0
- paused() at block 26,590,000: true; admin() = 0xce719eec…, a plain key (no code)
- storage slot 1 is the admin; the signed path is dormant, reopenable by the admin

### History

- 2026-12-10: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-10: judged from bytecode (task #536, rows 401 to 500).
- 2026-12-11: second reading from source and bytecode (task #1637).

### Questions

- The recover routine (pc 0x30c9-0x3103) compares the recovered address with a value its caller passes in and reverts 0xf42e6ed0 otherwise: which caller supplies it (a stored signer, a per-order value or the caller), and what that function moves? The code is unverified.

---
id: contract-537dfc2d-rotate-signer-before-migrating
format: 2
title: Settlement contract's signed admin changes stop if administrator keys take code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if an administrator moves its own account to real code; the contract holds nothing at the block.
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0x537dfc2d44f045db5a5a6d20073467d176a17a4a"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x537dfc2d44f045db5a5a6d20073467d176a17a4a#code
  proxy_of: "0xa73adf342374c8d913ba644d7d082a628773b7bf"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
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
- id: impl-slot
  storage: '0x537dfc2d44f045db5a5a6d20073467d176a17a4a'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000a73adf342374c8d913ba644d7d082a628773b7bf'
  says: the EIP-1967 slot names the logic 0xa73adf34
  for:
  - what
- id: admin-0
  call: '0x537dfc2d44f045db5a5a6d20073467d176a17a4a'
  fn: administrators(uint256)(address)
  args:
  - 0
  is: '0x0ceE7433bB4b9ecc4929328bBB4D955639ba8BB8'
  says: the first stored administrator is 0x0cee7433
  for:
  - what
  - evidence-1
- id: admin-1
  call: '0x537dfc2d44f045db5a5a6d20073467d176a17a4a'
  fn: administrators(uint256)(address)
  args:
  - 1
  is: '0xbe3B0916f6d95A765801961ff87dE312FdEaE149'
  says: the second stored administrator is 0xbe3b0916
  for:
  - what
  - evidence-1
- id: admin-0-code
  code: '0x0cee7433bb4b9ecc4929328bbb4d955639ba8bb8'
  is: empty
  says: the first administrator's account has no code today
  for:
  - justification
- id: admin-1-code
  code: '0xbe3b0916f6d95a765801961ff87de312fdeae149'
  is: empty
  says: the second administrator's account has no code today
  for:
  - justification
- id: threshold
  call: '0x537dfc2d44f045db5a5a6d20073467d176a17a4a'
  fn: committeeThreshold()(uint16)
  is: 2
  says: two administrator signatures are needed
  for:
  - what
  - notes
- id: no-1271
  bytecode: '0xa73adf342374c8d913ba644d7d082a628773b7bf'
  has: 1626ba7e
  absent: true
  says: the logic never names isValidSignature, so the check is ECDSA only
  for:
  - what
  - evidence-1
- id: no-events
  call: '0x537dfc2d44f045db5a5a6d20073467d176a17a4a'
  fn: eventCount()(uint256)
  is: 0
  says: the contract's event counter reads zero at the block
  for:
  - justification
  - evidence-2
- id: sweep
  ref: https://github.com/ethereum/pq-chain-analysis/blob/cb450684de17c6136eb42531c929481fa893d39e/review/sweeps/post-snapshot-proxy-rows.tsv#L6652
  says: the post-snapshot bytecode sweep found this contract comparing an ecrecover result with a stored address
  for:
  - what
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - what
sources:
- who: "skylenet:T-01a25c2a-91a3-73fa-85c0-fa914438ea25 (Claude)"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews: []
related: []
---

## What happens

This settlement contract changes its settlement admin and other governance only on signatures of its stored administrators, two of two, recovered with ECDSA and no ERC-1271 path. If an administrator moves its own account to real code, those signed changes stop. An EIP-7702 delegation keeps working.

## Evidence

- The [logic](https://etherscan.io/address/0xa73adf342374c8d913ba644d7d082a628773b7bf#code) recovers signatures and checks them against administrators 0x0cee7433 and 0xbe3b0916, with no ERC-1271 call.
- The [contract](https://etherscan.io/address/0x537dfc2d44f045db5a5a6d20073467d176a17a4a#code) reads an event count of zero at the block.

## Reviewer notes

### Mechanism

The address is an EIP-1967 proxy for unverified logic 0xa73adf34. Its governance calls (scheduleSettlementAdminChange, executeSettlementAdminChange, the upgrade-delay changes) take a list of signers and their signatures; the logic recovers each with ECDSA and counts those that are administrators against committeeThreshold (2). The settlement admin 0xde2ae72a, an EOA and the security council (threshold 1), runs the admin-only functions directly. Under EIP-8151 an administrator key whose account has real code is not recovered.

### Checks

- eth_getCode at block 26,590,000: 61 bytes
- EIP-1967 implementation slot at block 26,590,000: 0xa73adf342374c8d913ba644d7d082a628773b7bf
- EIP-1967 admin slot empty; the implementation has an upgrade function; owner() at block 26,590,000: no answer
- Sourcify/Blockscout for 0x537dfc2d44f045db5a5a6d20073467d176a17a4a: not verified
- Sourcify/Blockscout for 0xa73adf342374c8d913ba644d7d082a628773b7bf: not verified
- value at block 26,590,000: 0.00 ETH + 0 priced tokens = $0
- Decompiled the logic with heimdall; two ecrecover sites in the disassembly, no isValidSignature selector.
- getGovernanceSnapshot at the block: administrators 0x0cee7433 and 0xbe3b0916 (both nonce 0), operators 0x43195307 and 0xed3e8c32, security council 0xde2ae72a; withdrawalQuorum 2; approved settlers none.
- No signed governance call was found to trace. In the 151,000 blocks before the block, 525 calls by operator 0xed3e8c32 through the credential manager 0x5108fcbd emitted an event here; the latest (0x54924d69) recovers no signature.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-09: judged from bytecode (task #558, row 193).

### Questions

- Is the implementation 0xa73adf342374c8d913ba644d7d082a628773b7bf upgradeable? The tool did not follow its upgrade path (its source is not verified); upgradeable says yes until a person reads it.
- Which signatures does executeBatchSettlements check, and against which signers (administrators, operators, settlers)? The logic is unverified and no settlement has run.
- Can the administrator set be replaced, and by whom? No setter was identified; if only the administrators themselves can, both must act before either migrates.

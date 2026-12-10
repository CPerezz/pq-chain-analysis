---
id: contract-e666ef0e-rotate-signer-before-migrating
format: 2
title: "Tplus settlements and withdrawals stop if committee keys take code"
status: candidate
severity: "INFORMATIONAL"
justification: "Settlement and withdrawal approvals recover against stored committee keys; the committee replaces them."
category: "migration-notice"
pattern: PQ-17
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0xe666ef0e88dd54e845802024a6cadbb17be0d8d7"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0xe666ef0e88dd54e845802024a6cadbb17be0d8d7#code
  proxy_of: "0xa2dc2e9899afd9bc11fd4883bddc2b8767ffeaf7"
  copies: 1
  family: "0xfc9a69579139768627e112b207ad215f3648eb990daee59b9610c3fba6d94a10"
  upgradeable: "yes"
  admin:
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: "funds-locked"
action: "Rotate the settlement keys through the committee's signed operations before their accounts take real code."
evidence_level: "bytecode"
checks:
- id: settlement-admin
  call: "0xe666ef0e88dd54e845802024a6cadbb17be0d8d7"
  fn: settlementAdmin()(address)
  is: "0xa71d501c52ad0dc0bcc02006a8d8dd95c2a73597"
  says: the settlement admin key at the block
  for: [what]
- id: admin-0
  call: "0xe666ef0e88dd54e845802024a6cadbb17be0d8d7"
  fn: administrators(uint256)(address)
  args: [0]
  is: "0x8b63ce6f8acb2cbd8324c47fc9510716f8ccfbc2"
  says: committee member 1
  for: [what]
- id: admin-1
  call: "0xe666ef0e88dd54e845802024a6cadbb17be0d8d7"
  fn: administrators(uint256)(address)
  args: [1]
  is: "0xe87ab952da9d444bcef50b683dc3ac409366bb56"
  says: committee member 2
  for: [what]
- id: threshold
  call: "0xe666ef0e88dd54e845802024a6cadbb17be0d8d7"
  fn: committeeThreshold()(uint256)
  is: "2"
  says: two committee signatures are required
  for: [what]
- id: quorum
  call: "0xe666ef0e88dd54e845802024a6cadbb17be0d8d7"
  fn: withdrawalQuorum()(uint256)
  is: "2"
  says: withdrawals need two signatures
  for: [what]
- id: bytecode
  bytecode: "0xa2dc2e9899afd9bc11fd4883bddc2b8767ffeaf7"
  has: 60015afa
  says: the runtime calls the ecrecover precompile and compares against a storage read
  for: [what, evidence-1]
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for: [what]
sources:
- who: "skylenet:T-01a25b90-7e03-75cb-81d4-1962b0139171"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
- who: "CPerezz:01a257fe (post-snapshot scan, #524)"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
related: []
---

## What happens

This deposit vault settles balances and releases withdrawals only against committee-approved signatures. A committee key whose account takes real code stops verifying; once fewer keys than the thresholds can sign, settlements and withdrawals stop and deposited funds cannot move.

## Evidence

- [The vault](https://etherscan.io/address/0xa2dc2e9899afd9bc11fd4883bddc2b8767ffeaf7#code) recovers settlement approvals and compares them to stored keys; the runtime calls the ecrecover precompile.
- [The committee](https://etherscan.io/address/0xe666ef0e88dd54e845802024a6cadbb17be0d8d7#readContract) has two administrators with threshold 2 and withdrawal quorum 2.

## Reviewer notes

### Mechanism

The address is an EIP-1967 proxy of a Tplus DepositVault, the contract that holds deposited tokens and settles them through approved settlers (the team's docs describe the design). Settlement and withdrawal batches carry approval signatures: the runtime recovers with the precompile and compares the recovered address to a stored administrator key. At the block the contract names a settlement admin and two administrators, with committee threshold 2, security-council threshold 3 and withdrawal quorum 2. The runtime holds the ecrecover precompile at one site (pc 20,754) and 52 dispatcher entries, but which entry replaces the keys was not traced. Under EIP-8151 a committee key whose account has real code stops verifying; once fewer keys than the thresholds can sign, settlements and withdrawals stop and deposited funds cannot move.

### Checks

- The team that has to act, read from its own documentation only (docs.gvnr.xyz for UCD/Diamond Hands, docs.tplus.cx for the deposit vault), is named on the task, not on the card.
- Header facts at block 26,590,000; row 231 of the post-snapshot proxy rows (#524, task #559), family `0xfc9a6957`, 1 address of the sweep run this code.


### Questions

- Which function replaces the committee keys, and which storage slot each settlement entry compares a recovered signer against. The implementation 0xa2dc2e98 is unverified on Sourcify and Blockscout; its 52 dispatcher selectors include neither executeSettlementAdminChange nor executeUpgradeDelayChange under the signature shapes tried, and its single ecrecover site (pc 20,754) is a shared helper whose callers were not traced.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-09: judged from the deployed code (task #559).
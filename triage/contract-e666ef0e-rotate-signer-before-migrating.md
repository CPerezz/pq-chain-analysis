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
- id: security-threshold
  call: "0xe666ef0e88dd54e845802024a6cadbb17be0d8d7"
  fn: securityCouncilThreshold()(uint256)
  is: "3"
  says: security-council operations need three signatures
  for: [what]
- id: credential-manager
  call: "0xe666ef0e88dd54e845802024a6cadbb17be0d8d7"
  fn: credentialManager()(address)
  is: "0x1d5fb20464cb4265f78058bf9559e8d2e7cb0f77"
  says: the credential manager allowed to set the governance snapshot directly
  for: [what]
- id: thresholds-slot
  storage: "0xe666ef0e88dd54e845802024a6cadbb17be0d8d7"
  slot: "0x0000000000000000000000000000000000000000000000000000000000000009"
  is: "0x0000000000000000000000000000000000000002000300020000000000000073"
  says: "slot 9 packs the thresholds as uint16s: committee 2, security council 3, withdrawal 2, and a governance nonce"
  for: [what]
- id: committee-count
  storage: "0xe666ef0e88dd54e845802024a6cadbb17be0d8d7"
  slot: "0x000000000000000000000000000000000000000000000000000000000000000a"
  is: "0x0000000000000000000000000000000000000000000000000000000000000002"
  says: slot 10 counts the two administrator records
  for: [what]
- id: committee-record-0
  storage: "0xe666ef0e88dd54e845802024a6cadbb17be0d8d7"
  slot: "0xc65a7bb8d6351c1cf70c95a316cc6a92839c986682d98bc35f958f4883f9d2a9"
  is: "0x0000000000000000000000008b63ce6f8acb2cbd8324c47fc9510716f8ccfbc2"
  says: administrator 0's key is stored at keccak256(uint256(10))+1, the address slot of the first 2-slot record
  for: [what, evidence-2]
- id: committee-record-1
  storage: "0xe666ef0e88dd54e845802024a6cadbb17be0d8d7"
  slot: "0xc65a7bb8d6351c1cf70c95a316cc6a92839c986682d98bc35f958f4883f9d2ab"
  is: "0x000000000000000000000000e87ab952da9d444bcef50b683dc3ac409366bb56"
  says: administrator 1's key is stored at keccak256(uint256(10))+3
  for: [what, evidence-2]
- id: replacement-selectors
  bytecode: "0xa2dc2e9899afd9bc11fd4883bddc2b8767ffeaf7"
  has: "6334c414ba14"
  says: the dispatcher matches setGovernanceSnapshot((uint64,uint16,uint16,uint16,(address,address)[],address[])) (selector 0x34c414ba)
  for: [what]
- id: admin-change-selectors
  bytecode: "0xa2dc2e9899afd9bc11fd4883bddc2b8767ffeaf7"
  has: "6396587b0414"
  says: the dispatcher matches scheduleSettlementAdminChange(address,uint256,uint256,address[],bytes[]) (selector 0x96587b04)
  for: [what]
- id: admin-execute-selector
  bytecode: "0xa2dc2e9899afd9bc11fd4883bddc2b8767ffeaf7"
  has: "637da53faf14"
  says: the dispatcher matches executeSettlementAdminChange(bytes32,address,address[],bytes[]) (selector 0x7da53faf)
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
reviews:
- who: "parithosh:01a25b36-9d47, Zhipu (GLM)"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: what holds: committee keys sit at keccak256(uint256(10))+2i+1 (both records read at the block), replaced by committee-signed setGovernanceSnapshot; thresholds verified in slot 9"
  claims: "caf3d827d6f77d77243a1dd6738364eefb60dc6cde238ca6f9f2e35c5248bca7"
---

## What happens

This deposit vault settles balances and releases withdrawals only against committee-approved signatures. A committee key whose account takes real code stops verifying; once fewer keys than the thresholds can sign, settlements and withdrawals stop and deposited funds cannot move.

## Evidence

- [The vault](https://etherscan.io/address/0xa2dc2e9899afd9bc11fd4883bddc2b8767ffeaf7#code) recovers settlement approvals and compares them to stored keys; the runtime calls the ecrecover precompile.
- [The committee](https://etherscan.io/address/0xe666ef0e88dd54e845802024a6cadbb17be0d8d7#readContract) has two administrators with threshold 2 and withdrawal quorum 2.

## Reviewer notes

### Mechanism

The address is an EIP-1967 proxy of a Tplus DepositVault, the contract that holds deposited tokens and settles them through approved settlers (the team's docs). The implementation 0xa2dc2e98 is 23,778 bytes of unverified code with 52 dispatcher selectors and one ecrecover site (pc 20,754, a shared helper); storage was read through the proxy at the block.

State: slot 0 is the settlement admin (0xa71d501c); slot 1 is the credential manager (0x1d5fb204), the only caller allowed to set the governance snapshot directly; slot 9 packs the thresholds as uint16s — governance nonce 115, committee threshold 2, security-council threshold 3, withdrawal quorum 2; slot 10 counts 2 administrator records, each two slots at keccak256(uint256(10)) + 2i (aux) and +2i+1 (administrator): 0x8b63ce6f and 0xe87ab952, matching administrators(0) and (1). The membership walker (isAdministrator via a helper at pc 0x49f6) compares the recovered signer against the +2i+1 slot; the single ecrecover helper serves the batch-settlement, withdrawal and security-council paths, which read the slot-9 thresholds.

Key replacement is on-chain and committee-signed: setGovernanceSnapshot((uint64,uint16,uint16,uint16,(address,address)[],address[])) (selector 0x34c414ba, dispatcher entry at pc 0x39d5) takes the new record pairs and writes them through the same keccak layout; its direct path requires the caller to be the slot-1 credential manager, with a signed-alternative branch. The settlement admin rotates through scheduleSettlementAdminChange(address,uint256,uint256,address[],bytes[]) (0x96587b04) and executeSettlementAdminChange(bytes32,address,address[],bytes[]) (0x7da53faf), which read the slot-9 thresholds and slot 0.

Under EIP-8151 a committee key whose account has real code stops verifying; once fewer keys than the thresholds can sign, settlements and withdrawals stop and deposited funds cannot move. Because the replacement operations themselves recover against the current keys, the rotation must happen before the migration.

### Checks

- The team that has to act, read from its own documentation only (docs.gvnr.xyz for UCD/Diamond Hands, docs.tplus.cx for the deposit vault), is named on the task, not on the card.
- Header facts at block 26,590,000; row 231 of the post-snapshot proxy rows (#524, task #559), family `0xfc9a6957`, 1 address of the sweep run this code.
- The second reader disassembled the implementation from the node, decoded all 52 selectors with 4byte, and read the thresholds, credential manager, administrator records and their derived slots through the proxy at the block.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-09: judged from the deployed code (task #559).
- 2026-12-10: second reader answered the question — setGovernanceSnapshot (0x34c414ba) replaces the committee records at keccak256(uint256(10))+2i+1; settlement entries compare against those slots; thresholds verified in slot 9 (task #1043).
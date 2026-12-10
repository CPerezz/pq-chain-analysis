---
id: contract-5108fcbd-committee-signatures
format: 2
title: Vault governance hub accepts upgrades signed by a small ECDSA committee
status: confirmed
severity: MEDIUM
justification: A two-key committee and a one-key council approve its upgrades; changing that needs their own upgrade.
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: '0x5108fcbdd62b56d6b383ed9145b9594c0539d23e'
  name:
  project:
  label:
  code: decompiled
  code_url: code/0xebb117bcf29f23ade13851ae521e37b86693e840dc3231a27995632bfbc27af1.sol
  proxy_of: '0x16621e8c419ef1522c123ab73406b6e0f4e25d11'
  copies: 1
  family:
  upgradeable: 'yes'
  admin:
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: Move committee and council approvals to a post-quantum scheme through an upgrade the committee approves.
evidence_level: bytecode
checks:
- id: impl
  storage: '0x5108fcbdd62b56d6b383ed9145b9594c0539d23e'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x16621e8c419ef1522c123ab73406b6e0f4e25d11'
  says: the EIP-1967 implementation slot points at the decompiled code
  for:
  - what
- id: schedule-upgrade
  selector: '0x16621e8c419ef1522c123ab73406b6e0f4e25d11'
  fn: scheduleUpgrade(address,bytes32,uint256,uint256,address[],bytes[])
  says: an upgrade is scheduled with signers and signatures
  for:
  - what
  - evidence-2
  - justification
- id: execute-upgrade
  selector: '0x16621e8c419ef1522c123ab73406b6e0f4e25d11'
  fn: executeUpgrade(bytes32,address,bytes,address[],bytes[])
  says: and executed with signers and signatures
  for:
  - what
  - evidence-2
  - justification
- id: veto
  selector: '0x16621e8c419ef1522c123ab73406b6e0f4e25d11'
  fn: vetoOperation(bytes32,address[],bytes[])
  says: operations can be vetoed with signatures
  for:
  - what
- id: rotation
  selector: '0x16621e8c419ef1522c123ab73406b6e0f4e25d11'
  fn: executeKeyRotation(bytes32,address,address,address[],bytes[])
  says: operator keys are rotated through the same scheme
  for:
  - what
- id: recover
  bytecode: '0x16621e8c419ef1522c123ab73406b6e0f4e25d11'
  has: a2a8918ca85bafe22016d0b997e4df60
  says: the implementation recovers signers with ECDSA
  for:
  - what
  - evidence-2
- id: snapshot
  logs: '0x5108fcbdd62b56d6b383ed9145b9594c0539d23e'
  topic: '0x8e295e2c633986f833196531e7ff3d0f0345a6c3c3aca33fb8c844e082b17a8e'
  from: 26587175
  to: 26590000
  min: 1
  has: de2ae72a89008acf0f0919d0df40bb080af64b5f
  says: the last snapshot before the block names one council member and two operators
  for:
  - what
  - evidence-1
  - justification
  - notes

- id: vault-admin
  logs: '0x5108fcbdd62b56d6b383ed9145b9594c0539d23e'
  topic: '0x1d03daf25d4c38083de3b03d7de7f5d505ca5b6e301cd2dc814a51f4ae1f60e6'
  from: 26584993
  to: 26590000
  min: 1
  says: the hub queues admin updates for vaults on other chains
  for:
  - what
  - justification
- id: impl-uups
  call: '0x16621e8c419ef1522c123ab73406b6e0f4e25d11'
  fn: proxiableUUID()(bytes32)
  is: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  says: the implementation answers proxiableUUID with the implementation slot, so it carries a UUPS upgrade path itself
  for:
  - justification
  - action
- id: upgrade-guard
  call: '0x5108fcbdd62b56d6b383ed9145b9594c0539d23e'
  data: '0x4f1ef286000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000dead'
  reverts: true
  says: a caller outside the committee cannot install an implementation
  for:
  - justification
  - action
- id: delay-ops
  selector: '0x16621e8c419ef1522c123ab73406b6e0f4e25d11'
  fn: scheduleDelayChange(bytes32,uint64,uint64,uint256,uint256,address[],bytes[])
  says: delay changes are scheduled with signer lists and signatures like upgrades
  for:
  - what
sources:
- who: parithosh:01a25a43-beea
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews:
- who: "qu0b:coord-20261209, DeepSeek"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The snapshot fixes committeeThreshold 2 and a one-key council, the implementation answers proxiableUUID with the slot, and upgradeToAndCall rejects a stranger (UpgradeNotAuthorized)."
  claims: "b4293ffddac260296328bcb8962e6c0d676aa07f7f61b93b86bea301122738a1"
- who: "qu0b:coord-20261209, DeepSeek"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The snapshot fixes committeeThreshold 2 and a one-key council, the implementation answers proxiableUUID with the slot, and upgradeToAndCall rejects a stranger (UpgradeNotAuthorized)."
  claims: "6f07d016d7dd5eb1723ac2c566b40685f41235c5a599df6466cc5a311a6ed2b6"
related: []
---

## What happens

This hub manages vaults on other chains and pushes their admin settings across. Upgrades, delay changes and key rotations take signatures from its operator committee, two keys at the block; a one-key council can veto; all are ECDSA. A quantum computer with those keys could upgrade the hub.

## Evidence

- The [last governance snapshot](https://etherscan.io/address/0x5108fcbdd62b56d6b383ed9145b9594c0539d23e#code) before the block sets a committee threshold of 2 over two operator keys and a council of one.
- The [decompiled code](code/0xebb117bcf29f23ade13851ae521e37b86693e840dc3231a27995632bfbc27af1.sol) takes signer lists and ECDSA signatures in scheduleUpgrade, executeUpgrade and vetoOperation.

## Reviewer notes

### Mechanism

ERC-7760 proxy. Snapshot v472 (block 26,587,175): committeeThreshold 2, securityCouncilThreshold 1, withdrawalQuorum 2, operators 0x43195307 (attested key 0x0cee7433) and 0xed3e8c32 (attested key 0xbe3b0916), council 0xde2ae72a. Operator keys are set by AttestedKeySet after TEE attestation (automataVerifier) and rotate often. The hub sends ArbitrumAdminUpdateQueued and OPStackAdminUpdateQueued messages that set vault admins on other chains, so its keys reach what those vaults hold.

### Checks

- eth_getCode at block 26,590,000: 61 bytes
- EIP-1967 implementation slot at block 26,590,000: 0x16621e8c419ef1522c123ab73406b6e0f4e25d11
- EIP-1967 admin slot empty; the implementation has an upgrade function; owner() at block 26,590,000: no answer
- Sourcify/Blockscout for 0x5108fcbdd62b56d6b383ed9145b9594c0539d23e: not verified
- Sourcify/Blockscout for 0x16621e8c419ef1522c123ab73406b6e0f4e25d11: not verified
- value at block 26,590,000: 0.00 ETH + 0 priced tokens = $0
- Snapshot and roles read from Blockscout logs (decoded GovernanceSnapshotCommitted): committeeThreshold 2 over two operator keys, securityCouncilThreshold 1 over one council key, withdrawalQuorum 2.
- The signed operation kinds in the implementation are scheduleUpgrade, executeUpgrade, scheduleDelayChange, executeDelayChange, executeKeyRotation and vetoOperation, each taking signer lists and signatures.
- What the vaults on other chains hold is not readable from this chain; the hub holds nothing, and the rating follows the fix (an upgrade the committee signs), not the amount.
- Ruled out an ERC-1271 path for committee members: no isValidSignature call found on these paths (two 0x0b135d3f pushes exist; not traced).

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-09: judgment written from decompiled code, disassembly and Blockscout reads for issue #562.
- 2026-12-10: checked again and confirmed for issue #961, every check re-run at block 26,590,000.

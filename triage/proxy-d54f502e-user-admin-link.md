---
id: proxy-d54f502e-user-admin-link
format: 2
title: One user admin's key can link any unlinked Stark key on this frozen exchange
status: candidate
severity: MEDIUM
justification: Forging one user admin's ECDSA key sends unlinked keys' funds to the forger; unfreeze before governance can upgrade.
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-08
block: 26588000
contract:
  address: "0xd54f502e184b6b739d7d27a6410a67dc462d69c8"
  name: "Proxy"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xd54f502e184b6b739d7d27a6410a67dc462d69c8#code
  proxy_of: "0x2c0df87e073755139101b35c0a51e065291cc2d3"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0xa306989ba6bcacdeccf3c0614fff2b8c668e3cae"
value:
  usd: 453175
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: Upgrade registration so no single key can link a Stark key; unfreeze the exchange before upgrading, or act before an admin key leaks.
evidence_level: source
checks:
- id: implementation
  call: '0xd54f502e184b6b739d7d27a6410a67dc462d69c8'
  fn: implementation()(address)
  is: '0x2c0df87e073755139101b35c0a51e065291cc2d3'
  says: the proxy runs the implementation at 0x2c0df87e
  for:
  - proxy_of
  - notes
- id: route
  storage: '0xd54f502e184b6b739d7d27a6410a67dc462d69c8'
  slot: '0x8a1ea6ccfdf9f988bdc16303c81231f9b192785454b34880c28e5c30362354c5'
  is: '0x3fed7bf5bf3e738bc30fbe61b048fdcb82368545'
  says: the dispatcher's subcontract 2, which holds registerUser, is at 0x3fed7bf5
  for:
  - what
  - evidence-1
- id: unlinked-only
  source: '0x3fed7bf5bf3e738bc30fbe61b048fdcb82368545'
  file: Users.sol
  line: 88
  has: 'require(ethKeys[starkKey] == ZERO_ADDRESS, "STARK_KEY_UNAVAILABLE");'
  says: registration takes only a Stark key that no address is linked to yet
  for:
  - what
  - notes
- id: admin-recover
  source: '0x3fed7bf5bf3e738bc30fbe61b048fdcb82368545'
  file: Users.sol
  line: 104
  has: 'address signer = ecrecover(signedData, v, r, s);'
  says: the link is authorised by an ECDSA signature recovered with ecrecover
  for:
  - what
  - evidence-1
- id: admin-only
  source: '0x3fed7bf5bf3e738bc30fbe61b048fdcb82368545'
  file: Users.sol
  line: 105
  has: 'require(signer != ZERO_ADDRESS && isUserAdmin(signer), "INVALID_SIGNATURE");'
  says: the signer must be one user admin; one admin key is enough
  for:
  - what
  - evidence-1
  - justification
- id: no-link-no-pay
  source: '0x3fed7bf5bf3e738bc30fbe61b048fdcb82368545'
  file: KeyGetters.sol
  line: 30
  has: 'require(ethKey != address(0x0), "USER_UNREGISTERED");'
  says: a Stark key with no linked address cannot be paid
  for:
  - what
  - evidence-3
- id: frozen
  call: '0xd54f502e184b6b739d7d27a6410a67dc462d69c8'
  fn: isFrozen()(bool)
  is: true
  says: the exchange is frozen
  for:
  - what
  - evidence-2
- id: governor
  call: '0xd54f502e184b6b739d7d27a6410a67dc462d69c8'
  fn: proxyIsGovernor(address)(bool)
  args:
  - '0xa306989ba6bcacdeccf3c0614fff2b8c668e3cae'
  is: true
  says: 0xa306989b can upgrade this proxy
  for:
  - admin
  - upgradeable
  - justification
  - action
- id: governor-code
  code: '0xa306989ba6bcacdeccf3c0614fff2b8c668e3cae'
  is: contract
  says: the governor is a contract
  for:
  - notes
- id: upgrade-delay
  call: '0xd54f502e184b6b739d7d27a6410a67dc462d69c8'
  fn: getUpgradeActivationDelay()(uint256)
  is: 0
  says: an upgrade takes effect as soon as it is announced
  for:
  - notes
- id: upgrade-notfrozen
  source: '0xd54f502e184b6b739d7d27a6410a67dc462d69c8'
  file: Proxy.sol
  line: 260
  has: notFrozen
  says: upgradeTo carries notFrozen, so a frozen exchange cannot be upgraded until it is unfrozen
  for:
  - justification
  - action
- id: unfreeze-time
  storage: '0xd54f502e184b6b739d7d27a6410a67dc462d69c8'
  slot: 5
  is: 1761833999
  says: the exchange can be unfrozen only from 2025-10-30 (slot 5, unFreezeTime)
  for:
  - notes
sources:
- who: "CPerezz:01a257f1"
  date: 2026-12-08
  by: ai-assisted
  verdict: reported
reviews: []
related:
- proxy-d54f502e-rotate-signer-before-migrating
---

## What happens

This frozen StarkEx exchange pays a Stark key's escaped funds only to the address linked to that key. Linking a key not yet linked needs a user admin's ECDSA signature, recovered with ecrecover; a quantum attacker who forges one admin's key links any such key to itself and takes its funds.

## Evidence

- [registerUser](https://etherscan.io/address/0x3fed7bf5bf3e738bc30fbe61b048fdcb82368545#code) links a key no address holds yet when the signature recovers to any one user admin.
- The [exchange](https://etherscan.io/address/0xd54f502e184b6b739d7d27a6410a67dc462d69c8#readProxyContract) is frozen, so escapes are the way out, and they pay only a linked address.
- [strictGetEthKey](https://etherscan.io/address/0x3fed7bf5bf3e738bc30fbe61b048fdcb82368545#code) refuses a key with no linked address, so its funds leave only to the address linked first.

## Reviewer notes

### Mechanism

The dispatcher's subcontract 2 (storage) is 0x3fed7bf5, which holds registerUser. registerUser takes a Stark key only while no address is linked to it (line 88), recovers the signer of ("UserRegistration:", ethKey, starkKey) with ecrecover (line 104) and accepts it if isUserAdmin(signer) (line 105). The user's own Stark key does not sign. Withdrawals pay strictGetEthKey(ownerKey), which reverts for a key with no link (KeyGetters line 30). The exchange is frozen at the block, so a key not yet linked leaves only through an escape and this link. One user admin's key, once a quantum computer derives it from a signature it made, links every such key to the forger. The governor 0xa306989b (a contract) can upgrade only when the exchange is not frozen (upgradeTo is notFrozen, Proxy.sol:260); it is frozen at the block, so the fix needs an unfreeze (unFreezeTime 2025-10-30, already past) followed by the governor's upgrade.

### Checks

- eth_getCode at block 26,588,000: 5,879 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,588,000: no answer
- Sourcify/Blockscout for 0xd54f502e184b6b739d7d27a6410a67dc462d69c8: verified, name Proxy
- value at block 26,588,000: 0.00 ETH + 1 priced token = $453,175
- Read at the block: the implementation, the subcontract slot, isFrozen, the governor and the upgrade delay (checks); registerEthAddress is not routed (NO_CONTRACT_FOR_FUNCTION), so the Stark-curve path of other StarkEx exchanges does not exist here.

### History

- 2026-12-08: scaffolded by tools/new_finding.py at block 26588000.
- 2026-12-09: judgment written for issue #267.

### Questions

- Who are the user admins at the block (LogUserAdminAdded and LogUserAdminRemoved over the contract's life), and has each signed on chain, which exposes its public key?
- How much is held under keys not yet linked is not established.
- Which team runs it: not established from source or chain.

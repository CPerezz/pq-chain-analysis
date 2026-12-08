---
id: curatedverifier-8c9c8c8c-bls-validator-format
format: 2
title: Curated verifier rejects every validator proof once keys turn post-quantum
status: candidate
severity: LOW
justification: 'Slashing and withdrawal reports stop at the fork; Lido''s Agent can grant the role to a fixed verifier.'
category: breaks-at-activation
pattern: PQ-25
study:
as_of: 2026-12-08
block: 26588000
contract:
  address: "0x8c9c8c8c91d6de09d256264b33e7c54794feb033"
  name: "CuratedVerifier"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x8c9c8c8c91d6de09d256264b33e7c54794feb033#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 0
  whose: mixed
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: Deploy a verifier for the nine-field validator record that matches validators by their new keys, and grant it VERIFIER_ROLE.
evidence_level: source
checks:
- id: eight-leaves
  source: '0x8c9c8c8c91d6de09d256264b33e7c54794feb033'
  file: src/lib/SSZ.sol
  line: 83
  has: bytes32[8] memory nodes = [
  says: the validator record is rebuilt from eight leaves
  for:
  - what
  - evidence-1
- id: bls-key
  source: '0x8c9c8c8c91d6de09d256264b33e7c54794feb033'
  file: src/lib/SSZ.sol
  line: 73
  has: mcopy(0x00, add(offset, 32), 48)
  says: the public key leaf is hashed from a 48-byte BLS key
  for:
  - what
  - evidence-1
- id: stored-key
  source: '0x8c9c8c8c91d6de09d256264b33e7c54794feb033'
  file: src/CuratedVerifier.sol
  line: 159
  has: if (keccak256(pubkey) != keccak256(data.validator.object.pubkey)) revert InvalidPublicKey();
  says: the proven key must equal the signing key the module stored
  for:
  - what
  - evidence-2
- id: module
  call: '0x8c9c8c8c91d6de09d256264b33e7c54794feb033'
  fn: MODULE()(address)
  is: '0xda5f930ce326eb5205085d66c72a4e79d60cb8c1'
  says: the verifier reports to this staking module
  for:
  - notes
- id: role
  call: '0xda5f930ce326eb5205085d66c72a4e79d60cb8c1'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0ce23c3e399818cfee81a7ab0880f714e53d7672b08df0fa62f2843416e1ea09'
  - '0x8c9c8c8c91d6de09d256264b33e7c54794feb033'
  is: true
  says: the module trusts this verifier today
  for:
  - what
  - justification
- id: admin
  call: '0xda5f930ce326eb5205085d66c72a4e79d60cb8c1'
  fn: getRoleMember(bytes32,uint256)(address)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - 0
  is: '0x3e40d73eb977dc6a537af587d48316fee66e9c8c'
  says: 'Lido''s Agent holds the module''s admin role, which grants VERIFIER_ROLE'
  for:
  - justification
  - action
sources:
- who: "parithosh:01a257b2-5f1e"
  date: 2026-12-08
  by: ai-assisted
  verdict: reported
reviews: []
related: []
---

## What happens

This contract proves Curated module validators' slashings, withdrawals and balances against beacon block roots. It rebuilds each validator as eight fields with a 48-byte BLS key and requires the key the module stored. After EIP-8530 each validator has nine fields and a new key, so every proof fails.

## Evidence

- The [verifier](https://etherscan.io/address/0x8c9c8c8c91d6de09d256264b33e7c54794feb033#code) rebuilds a validator from eight leaves, the first hashed from a 48-byte BLS key.
- The [verifier](https://etherscan.io/address/0x8c9c8c8c91d6de09d256264b33e7c54794feb033#code) rejects a proof whose key differs from the signing key the module stored.
- Under [EIP-8530](https://github.com/ethereum/consensus-specs/blob/901d0903e7f59fba1243f9ad3bd8e2d490560360/specs/_features/pq/beacon-chain.md#validator) a validator holds a 32-byte XMSS key and a new second field, and every validator takes a new key at the fork.

## Reviewer notes

### Mechanism

Every process function reads the parent block root from EIP-4788, checks the header, compares the proven key with MODULE.getSigningKeys (line 159), and verifies the validator leaf from SSZ.hashTreeRoot(Validator), which copies a 48-byte key (line 73) and merkleises eight nodes (line 83). The pq feature's Validator container has pubkey: XMSSPubkey (Bytes32) and vrf_root second, nine fields, and fork.md gives every validator its registered XMSS key or a hash of its BLS key. Both the leaf and the key comparison then fail for every validator the module stored. The gindex of validators[0] is a constructor value (PREV/CURR with a pivot slot), which covers a state layout change but not the record format.

### Checks

- eth_getCode at block 26,588,000: 11,473 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,588,000: no answer
- Sourcify/Blockscout for 0x8c9c8c8c91d6de09d256264b33e7c54794feb033: verified, name CuratedVerifier
- value at block 26,588,000: 0.00 ETH + 0 priced tokens = $0
- Read the verified source on Sourcify. The module's VERIFIER_ROLE and admin read at block 26,588,000. Gloas also moves state indices; this entry is only about the record format and keys, which only EIP-8530 changes.
- Found from XATU traces: this address called the EIP-4788 beacon roots contract between blocks 25,900,000 and 26,588,289. Texts: EIP-8530 at ethereum/EIPs 94433ac718cc93de3a0cc1ce674c019ccd4d1d5f; consensus-specs specs/_features/pq at 901d0903e7f59fba1243f9ad3bd8e2d490560360 (pq branch).

### History

- 2026-12-08: scaffolded by tools/new_finding.py at block 26588000.
- 2026-12-08: judgment written for issue #206.

### Questions

- Do node operators' bonds stay locked while withdrawals cannot be reported, or can another path report them?
- How will the module map a stored BLS key to the validator's new XMSS key? The fork keeps no BLS keys in the state.

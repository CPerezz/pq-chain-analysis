---
id: stakefishtransactionfeepoolv4-ffee0878-bls-validator-format
format: 2
title: Stakefish fee pool cannot update validator shares once keys turn post-quantum
status: candidate
severity: LOW
justification: Share updates by proof stop at the fork; the pool is an upgradeable proxy its admin controls.
category: breaks-at-activation
pattern: PQ-24
study:
as_of: 2026-12-08
block: 26588000
contract:
  address: "0xffee087852cb4898e6c3532e776e68bc68b1143b"
  name: "StakefishTransactionFeePoolV4"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xffee087852cb4898e6c3532e776e68bc68b1143b#code
  proxy_of: "0xbf5e08b0af0dabe1c7c1c66fa9e43429182e9ddb"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 1620339
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: Upgrade the pool to prove nine-field validator records and to key validators by their XMSS keys.
evidence_level: source
checks:
- id: eight-fields
  source: '0xbf5e08b0af0dabe1c7c1c66fa9e43429182e9ddb'
  file: contracts/BeaconStateProofs.sol
  line: 13
  has: uint256 internal constant VALIDATOR_FIELDS_LENGTH = 8;
  says: a validator proof must carry exactly eight fields
  for:
  - what
  - evidence-1
- id: bls-hash
  source: '0xbf5e08b0af0dabe1c7c1c66fa9e43429182e9ddb'
  file: contracts/BeaconStateProofs.sol
  line: 115
  has: return sha256(abi.encodePacked(pubkey, bytes16(0)));
  says: validators are keyed by the hash of a 48-byte BLS key
  for:
  - what
  - evidence-2
- id: lookup
  source: '0xbf5e08b0af0dabe1c7c1c66fa9e43429182e9ddb'
  file: contracts/StakefishTransactionFeePoolV4.sol
  line: 661
  has: 'require(depositor != address(0), "Pubkey does not exist");'
  says: a share update looks the proven key up among stored key hashes
  for:
  - what
  - evidence-2
- id: upgrade
  source: '0xbf5e08b0af0dabe1c7c1c66fa9e43429182e9ddb'
  file: contracts/StakefishTransactionFeePoolV4.sol
  line: 78
  has: function _authorizeUpgrade(address) internal override adminOnly {}
  says: 'the pool''s admin can upgrade it'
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

This pool shares execution-layer rewards among Stakefish depositors by stake. Anyone can update a validator's share with a proof of its record, which needs eight fields and a key whose BLS hash the pool stored. EIP-8530 gives every validator nine fields and a new key, so no update verifies.

## Evidence

- The [pool](https://etherscan.io/address/0xbf5e08b0af0dabe1c7c1c66fa9e43429182e9ddb#code) accepts a validator proof only with exactly eight fields.
- The [pool](https://etherscan.io/address/0xbf5e08b0af0dabe1c7c1c66fa9e43429182e9ddb#code) keys validators by sha256 of a 48-byte BLS key and rejects a proven key it did not store.
- Under [EIP-8530](https://github.com/ethereum/consensus-specs/blob/901d0903e7f59fba1243f9ad3bd8e2d490560360/specs/_features/pq/beacon-chain.md#validator) the record has nine fields and every validator takes a new 32-byte XMSS key at the fork.

## Reviewer notes

### Mechanism

updateValidatorShares reads the EIP-4788 root and calls _processValidatorShares, which takes validatorFields[0] as the stored key hash (line 659), requires it to be known (line 661), and verifies the fields with BeaconStateProofs.verifyValidatorProofs, which requires eight fields (line 13, used at line 46). joinPool stores sha256(pubkey ++ bytes16(0)) of a 48-byte key (lines 113-115). After the fork the record's first leaf is the 32-byte XMSS key, so the lookup fails and the record has nine fields. The operator's joinPool and partPool take keys as calldata and keep working.

### Checks

- eth_getCode at block 26,588,000: 696 bytes
- EIP-1967 implementation slot at block 26,588,000: 0xbf5e08b0af0dabe1c7c1c66fa9e43429182e9ddb
- EIP-1967 admin slot empty; the implementation has an upgrade function; owner() at block 26,588,000: no answer
- Sourcify/Blockscout for 0xffee087852cb4898e6c3532e776e68bc68b1143b: verified, name ERC1967ProxyWithReceive
- Sourcify/Blockscout for 0xbf5e08b0af0dabe1c7c1c66fa9e43429182e9ddb: verified, name StakefishTransactionFeePoolV4
- value at block 26,588,000: 1,128.22 ETH + 1 priced token = $1,620,339
- Read the implementation's verified source on Sourcify; proxy and admin facts are the scaffold's, at block 26,588,000. BEACON_STATE_TREE_HEIGHT_PECTRA = 6 also changes at Gloas; this entry is only about the record format and keys.
- Found from XATU traces: this address called the EIP-4788 beacon roots contract between blocks 25,900,000 and 26,588,289. Texts: EIP-8530 at ethereum/EIPs 94433ac718cc93de3a0cc1ce674c019ccd4d1d5f; consensus-specs specs/_features/pq at 901d0903e7f59fba1243f9ad3bd8e2d490560360 (pq branch).

### History

- 2026-12-08: scaffolded by tools/new_finding.py at block 26588000.
- 2026-12-08: judgment written for issue #206.

### Questions

- What do depositors lose while shares cannot be updated: are rewards paid by stale effective balances until the pool is upgraded?

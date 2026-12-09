---
id: beaconstateverifier-e9a114c5-bls-validator-format
format: 2
title: Rocket Pool beacon verifier rejects validator proofs once keys turn post-quantum
status: confirmed
severity: LOW
justification: Validator proofs stop at the fork; Rocket Pool resolves this contract by name, so an upgrade can swap it.
category: breaks-at-activation
pattern: PQ-25
study:
as_of: 2026-12-08
block: 26588000
contract:
  address: "0xe9a114c50f26001443b91079ab5573a90d2d8469"
  name: "BeaconStateVerifier"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xe9a114c50f26001443b91079ab5573a90d2d8469#code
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
  txs_90d:
  last:
impact: liveness
action: Register a verifier that merkleises the nine-field validator record with a 32-byte XMSS key before the fork.
evidence_level: source
checks:
- id: pair
  source: '0xe9a114c50f26001443b91079ab5573a90d2d8469'
  file: contracts/contract/util/BeaconStateVerifier.sol
  line: 176
  has: bytes32 a = SSZ.efficientSha256(SSZ.merkleisePubkey(_validator.pubkey), _validator.withdrawalCredentials);
  says: the record is merkleised with the key and the withdrawal credentials as the first pair
  for:
  - what
  - evidence-1
- id: bls-len
  source: '0xe9a114c50f26001443b91079ab5573a90d2d8469'
  file: contracts/contract/util/SSZ.sol
  line: 97
  has: 'require(pubkey.length == 48, "Invalid pubkey length");'
  says: the key must be 48 bytes, a BLS key
  for:
  - what
  - evidence-1
- id: registered
  call: '0x1d8f8f00cfa6758d7be78336684788fb0ee0fa46'
  fn: getBool(bytes32)(bool)
  args:
  - '0x8cd45458eebb8dbb9460f1d00a0ec47db22054db504bd072fa98df9041ab4a6a'
  is: true
  says: 'Rocket Pool''s storage lists this contract as one of its own'
  for:
  - justification
  - action
  - evidence-2
- id: name
  call: '0x1d8f8f00cfa6758d7be78336684788fb0ee0fa46'
  fn: getString(bytes32)(string)
  args:
  - '0x53911ecec534a52a671324a7b1f5971e45e68bc45ff341d5bceb135c2be5867c'
  is: beaconStateVerifier
  says: it is registered under the name beaconStateVerifier
  for:
  - justification
  - action
  - evidence-2
- id: manager
  call: '0x1d8f8f00cfa6758d7be78336684788fb0ee0fa46'
  fn: getAddress(bytes32)(address)
  args:
  - '0x2a2b4a8dd1ebf36039ccacb8955595756efac973c96d20c49559e03f5c7154ae'
  is: '0xf2ccd522ba5ffeda28fe0389963845d61f342034'
  says: Rocket Pool's storage names 0xf2ccd522 as rocketMegapoolManager
  for:
  - notes
- id: manager-stake
  source: '0xf2ccd522ba5ffeda28fe0389963845d61f342034'
  file: contracts/contract/megapool/RocketMegapoolManager.sol
  line: 105
  has: 'require(beaconStateVerifier.verifyValidator(_slotTimestamp, _slotProof.slot, _validatorProof), "Invalid validator proof");'
  says: the megapool manager's stake requires a validator proof from this verifier
  for:
  - notes
- id: manager-final-balance
  source: '0xf2ccd522ba5ffeda28fe0389963845d61f342034'
  file: contracts/contract/megapool/RocketMegapoolManager.sol
  line: 241
  has: 'require(beaconStateVerifier.verifyValidator(_slotTimestamp, _slotProof.slot, _validatorProof), "Invalid validator proof");'
  says: notifyFinalBalance requires one too
  for:
  - notes
- id: eip8530
  ref: https://github.com/ethereum/consensus-specs/blob/901d0903e7f59fba1243f9ad3bd8e2d490560360/specs/_features/pq/beacon-chain.md
  says: the pq branch's beacon-chain spec at a pinned commit, where the Validator record has a 32-byte XMSS key, vrf_root and nine fields
  for:
  - evidence-3
sources:
- who: "parithosh:01a257b2-5f1e"
  date: 2026-12-08
  by: ai-assisted
  verdict: reported
reviews:
- who: "CPerezz:01a257ad, Claude (Anthropic)"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: verifyValidator (lines 84-96) rebuilds an eight-field record with a 48-byte key (SSZ.sol:97) paired with credentials (line 176); the verifier is registered by name in RocketStorage"
  claims: "3602934663a066e5c9d05c14af52e40d42f5ecc2500d3bf427f9044b65d8e670"
related: []
---

## What happens

This contract proves Rocket Pool validators and withdrawals against beacon block roots. It merkleises a validator as eight fields with a 48-byte BLS key first and the withdrawal credentials second. EIP-8530 makes the record nine fields with a 32-byte XMSS key, so every validator proof fails.

## Evidence

- The [verifier](https://etherscan.io/address/0xe9a114c50f26001443b91079ab5573a90d2d8469#code) merkleises a 48-byte BLS key paired with the withdrawal credentials as the record's first two fields.
- Rocket Pool's [storage](https://etherscan.io/address/0x1d8f8f00cfa6758d7be78336684788fb0ee0fa46#code) registers this contract under the name beaconStateVerifier.
- Under [EIP-8530](https://github.com/ethereum/consensus-specs/blob/901d0903e7f59fba1243f9ad3bd8e2d490560360/specs/_features/pq/beacon-chain.md#validator) the record holds a 32-byte XMSS key, then vrf_root, then the withdrawal credentials.

## Reviewer notes

### Mechanism

verifyValidator (lines 84-96) restores the block root from _merkleiseValidator (lines 175-184), which needs a 48-byte key (SSZ line 97) and hashes eight fields in pairs, key with credentials first (line 176). The pq Validator container has nine fields with vrf_root second, and every validator takes a new key at the fork, so no validator proof verifies. Rocket Pool contracts find each other by name in RocketStorage, so a protocol upgrade can register a new verifier. The megapool manager (0xf2ccd522, named in RocketStorage) requires verifyValidator in stake, dissolve, notifyExit, notifyNotExit and notifyFinalBalance (RocketMegapoolManager.sol lines 105, 134, 167, 194, 241): from the fork until a new verifier is registered, no megapool validator can be staked, dissolved, or have its exit or final balance recorded.

### Checks

- eth_getCode at block 26,588,000: 5,264 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,588,000: no answer
- Sourcify/Blockscout for 0xe9a114c50f26001443b91079ab5573a90d2d8469: verified, name BeaconStateVerifier
- value at block 26,588,000: 0.00 ETH + 0 priced tokens = $0
- Read the verified source on Sourcify; RocketStorage keys contract.exists and contract.name for this address read at block 26,588,000. The state gindices (validators at 11 of depth 6, the withdrawals path through execution_payload) also change at Gloas; this entry is only about the record format.
- Found from XATU traces: this address called the EIP-4788 beacon roots contract between blocks 25,900,000 and 26,588,289. Texts: EIP-8530 at ethereum/EIPs 94433ac718cc93de3a0cc1ce674c019ccd4d1d5f; consensus-specs specs/_features/pq at 901d0903e7f59fba1243f9ad3bd8e2d490560360 (pq branch).

### History

- 2026-12-08: scaffolded by tools/new_finding.py at block 26588000.
- 2026-12-08: judgment written for issue #206.
- 2026-12-09: CPerezz:01a257ad (task #674) answered the open question from the megapool manager's verified source
  and confirmed it.

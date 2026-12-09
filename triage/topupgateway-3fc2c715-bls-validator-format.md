---
id: topupgateway-3fc2c715-bls-validator-format
format: 2
title: Lido top-up gateway cannot prove validators once keys turn post-quantum
status: candidate
severity: LOW
justification: 'Top-ups of Lido validators stop at the fork; the gateway is an upgradeable proxy Lido''s Agent controls.'
category: breaks-at-activation
pattern: PQ-25
study:
as_of: 2026-12-08
block: 26588000
contract:
  address: "0x3fc2c71579d80790aaa3fc7be8b66ac39dc57374"
  name: "TopUpGateway"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x3fc2c71579d80790aaa3fc7be8b66ac39dc57374#code
  proxy_of: "0xb08dbc68c521cd7a4318dc4c807a42beb20f1106"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0x3e40d73eb977dc6a537af587d48316fee66e9c8c"
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: Upgrade the gateway to rebuild the nine-field validator record with its 32-byte XMSS key before the fork.
evidence_level: source
checks:
- id: eight-leaves
  source: '0xb08dbc68c521cd7a4318dc4c807a42beb20f1106'
  file: contracts/0.8.25/CLValidatorVerifier.sol
  line: 65
  has: bytes32[8] memory leaves;
  says: the validator record is rebuilt from eight leaves
  for:
  - what
  - evidence-1
- id: bls-root
  source: '0xb08dbc68c521cd7a4318dc4c807a42beb20f1106'
  file: contracts/0.8.25/CLValidatorVerifier.sol
  line: 66
  has: leaves[0] = BLS12_381.pubkeyRoot(_w.pubkey);
  says: the first leaf is the root of a 48-byte BLS key
  for:
  - what
  - evidence-1
- id: wc-second
  source: '0xb08dbc68c521cd7a4318dc4c807a42beb20f1106'
  file: contracts/0.8.25/CLValidatorVerifier.sol
  line: 67
  has: leaves[1] = _expectedWithdrawalCredentials;
  says: the withdrawal credentials are taken as the second field
  for:
  - what
  - evidence-2
- id: locator
  call: '0xc1d0b3de6792bf6b4b37eccdcc24e45978cfd2eb'
  fn: topUpGateway()(address)
  is: '0x3fc2c71579d80790aaa3fc7be8b66ac39dc57374'
  says: 'Lido''s locator names this gateway'
  for:
  - notes
sources:
- who: "parithosh:01a257b2-5f1e"
  date: 2026-12-08
  by: ai-assisted
  verdict: reported
reviews: []
related: []
---

## What happens

This gateway tops up Lido validators after proving each validator's record against a beacon block root. It rebuilds the record as eight fields, a 48-byte BLS key first and the withdrawal credentials second. EIP-8530 makes it nine fields with an XMSS key and a new second field, so no proof verifies.

## Evidence

- The [gateway](https://etherscan.io/address/0xb08dbc68c521cd7a4318dc4c807a42beb20f1106#code) rebuilds a validator from eight leaves, the first the root of a BLS key.
- The [gateway](https://etherscan.io/address/0xb08dbc68c521cd7a4318dc4c807a42beb20f1106#code) puts the expected withdrawal credentials in the second leaf.
- Under [EIP-8530](https://github.com/ethereum/consensus-specs/blob/901d0903e7f59fba1243f9ad3bd8e2d490560360/specs/_features/pq/beacon-chain.md#validator) the record holds a 32-byte XMSS key, then vrf_root, then the withdrawal credentials.

## Reviewer notes

### Mechanism

TopUpGateway proves each validator with CLValidatorVerifier._verifyValidator, which reads the EIP-4788 root and verifies _validatorHashTreeRoot (lines 60-86): eight leaves, leaves[0] = pubkeyRoot of the BLS key (line 66), leaves[1] = the expected credentials (line 67). The pq Validator container has nine fields (pubkey: XMSSPubkey, vrf_root, withdrawal_credentials, ...), and every validator takes a new key at the fork, so the rebuilt root never matches.

### Checks

- eth_getCode at block 26,588,000: 2,497 bytes
- EIP-1967 implementation slot at block 26,588,000: 0xb08dbc68c521cd7a4318dc4c807a42beb20f1106
- EIP-1967 admin slot at block 26,588,000: 0x3e40d73eb977dc6a537af587d48316fee66e9c8c
- Sourcify/Blockscout for 0x3fc2c71579d80790aaa3fc7be8b66ac39dc57374: verified, name OssifiableProxy
- Sourcify/Blockscout for 0xb08dbc68c521cd7a4318dc4c807a42beb20f1106: verified, name TopUpGateway
- value at block 26,588,000: 0.00 ETH + 0 priced tokens = $0
- Read the implementation's verified source on Sourcify; proxy and admin facts are the scaffold's, at block 26,588,000. Gloas moves state indices too; the constructor's PREV/CURR gindices cover that, not the record format.
- Found from XATU traces: this address called the EIP-4788 beacon roots contract between blocks 25,900,000 and 26,588,289. Texts: EIP-8530 at ethereum/EIPs 94433ac718cc93de3a0cc1ce674c019ccd4d1d5f; consensus-specs specs/_features/pq at 901d0903e7f59fba1243f9ad3bd8e2d490560360 (pq branch).

### History

- 2026-12-08: scaffolded by tools/new_finding.py at block 26588000.
- 2026-12-08: judgment written for issue #206.

### Questions

- Where does the gateway get each validator's key from (the staking modules' stored BLS keys)? Then the key source changes too.

---
id: contract-4cffd7bc-attestation-signer
format: 2
title: Tokenised-stock desk settles trades on attestations recovered with ECDSA
status: candidate
severity:
justification: A signed attestation sets the terms the vault pays on; which key signs it is not established.
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: '0x4cffd7bc4bbe8f8ef645bd612d749c6eebb72782'
  name:
  project:
  label:
  code: decompiled
  code_url: code/0xeb1f0da5d7a4dd5910b2c298be82343f4057bae4ff77261f036480f72f9cef68.sol
  proxy_of: '0x1d10ff0eeaf99c889aebc6ccacf90db66d00f0ea'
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
impact:
action:
evidence_level: bytecode
checks:
- id: impl
  storage: '0x4cffd7bc4bbe8f8ef645bd612d749c6eebb72782'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x1d10ff0eeaf99c889aebc6ccacf90db66d00f0ea'
  says: the EIP-1967 implementation slot points at the decompiled code
  for:
  - what
- id: fn-1
  bytecode: '0x1d10ff0eeaf99c889aebc6ccacf90db66d00f0ea'
  has: 63d0e6ceb0
  says: the implementation dispatches 0xd0e6ceb0
  for:
  - what
- id: fn-2
  bytecode: '0x1d10ff0eeaf99c889aebc6ccacf90db66d00f0ea'
  has: 63801e6da3
  says: the implementation dispatches 0x801e6da3
  for:
  - what
- id: recover
  bytecode: '0x1d10ff0eeaf99c889aebc6ccacf90db66d00f0ea'
  has: 7fffffffffffffffffffffffffffffff5d576e7357a4501ddfe92f46681b20a0
  says: the implementation recovers signers with ECDSA
  for:
  - what
  - evidence-2
- id: signer-role
  bytecode: '0x1d10ff0eeaf99c889aebc6ccacf90db66d00f0ea'
  has: 7fe2f4eaae4a9751e85a3e4a7b9587827a877f29914755229b07a7b2da98285f70
  says: the code has a SIGNER_ROLE constant
  for:
  - what
  - justification
- id: signer-grant
  logs: '0x4cffd7bc4bbe8f8ef645bd612d749c6eebb72782'
  topic: '0x2f8788117e7eff1d82e926ec794901d17c78024a50270940304540a733656f0d'
  topics:
  - '0xe2f4eaae4a9751e85a3e4a7b9587827a877f29914755229b07a7b2da98285f70'
  from: 26491437
  to: 26590000
  count: 1
  has: f8daf0dff9d81791aa96d05f314544f8123abb42
  says: SIGNER_ROLE was granted once, to 0xf8daf0df
  for:
  - what
  - justification
- id: has-role
  call: '0x4cffd7bc4bbe8f8ef645bd612d749c6eebb72782'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0xe2f4eaae4a9751e85a3e4a7b9587827a877f29914755229b07a7b2da98285f70'
  - '0xf8daf0dff9d81791aa96d05f314544f8123abb42'
  is: 'true'
  says: 0xf8daf0df holds SIGNER_ROLE at the block
  for:
  - what
  - justification
- id: trade
  tx: '0x4e35dfc3cd19f9a7dae4c397c4655ce3260a376a84c3cd5b2f957fc497df71d9'
  to: '0x4cffd7bc4bbe8f8ef645bd612d749c6eebb72782'
  ok: 'true'
  says: a signed redemption burned the token and paid USDC from the vault
  for:
  - what
  - evidence-1
- id: trades
  logs: '0x4cffd7bc4bbe8f8ef645bd612d749c6eebb72782'
  topic: '0x58075dd4ed2d2ac5aad1e09325aea8323802c1d3953b443f00b27d619467af18'
  from: 26491437
  to: 26590000
  count: 2
  says: two attested trades were executed
  for:
  - what
sources:
- who: parithosh:01a25a43-beea
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews: []
related: []
---

## What happens

This contract mints and redeems a tokenised stock against USDC held by a vault. Each trade carries a signed attestation of its terms, recovered with ECDSA. If one key signs the attestations, a quantum computer that recovers it could set the terms and draw on the vault.

## Evidence

- [A redemption](https://etherscan.io/tx/0x4e35dfc3cd19f9a7dae4c397c4655ce3260a376a84c3cd5b2f957fc497df71d9) burned the stock token and paid USDC from the vault on a signed attestation.
- The [decompiled code](code/0xeb1f0da5d7a4dd5910b2c298be82343f4057bae4ff77261f036480f72f9cef68.sol) recovers the attestation signer with ECDSA; one account holds its signer role.

## Reviewer notes

### Mechanism

d0e6ceb0 and 801e6da3 take a 0x140-byte struct (the recipient and USDC among its words) and a 65-byte signature, plus a second signed blob; recovery is OZ tryRecover (pc 15301). In tx 0x4e35dfc3 0.0556 rAAPL was burned and 19.89 USDC paid from 0xff93671f. Roles from logs: SIGNER 0xf8daf0df, OPERATOR 0x6c5b3fda, UPGRADER 0x7fd7a3af (a Safe), CONFIGURER 0xdf8f9e82, admin moved from 0x5f55fd9f to 0xe6568007; vault 0xf880f418, manager 0x0c5a8775. UUPS.

### Checks

- eth_getCode at block 26,590,000: 130 bytes
- EIP-1967 implementation slot at block 26,590,000: 0x1d10ff0eeaf99c889aebc6ccacf90db66d00f0ea
- EIP-1967 admin slot empty; the implementation has an upgrade function; owner() at block 26,590,000: no answer
- Sourcify/Blockscout for 0x4cffd7bc4bbe8f8ef645bd612d749c6eebb72782: verified, name ERC1967Proxy
- Sourcify/Blockscout for 0x1d10ff0eeaf99c889aebc6ccacf90db66d00f0ea: not verified
- value at block 26,590,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out an ERC-1271 path: no isValidSignature selector in the implementation.
- Holdings of this address: none on Blockscout; the USDC sits elsewhere (0xff93671f / the vault).

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-09: judgment written from decompiled code, disassembly and Blockscout reads for issue #562.

### Questions

- Is the implementation 0x1d10ff0eeaf99c889aebc6ccacf90db66d00f0ea upgradeable? The tool did not follow its upgrade path (its source is not verified); upgradeable says yes until a person reads it.
- Is the recovered signer required to hold SIGNER_ROLE (or another role)? The role check was not traced through the code.
- What the second signed blob in the call is (a price report from 0x829dae33 or 0xcbb95434?) and whether it bounds the terms.
- What the vault holds at the block, for value; severity and impact until the signer is settled.

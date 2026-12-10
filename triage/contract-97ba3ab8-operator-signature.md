---
id: contract-97ba3ab8-operator-signature
format: 2
title: Vault factory creates vaults on requests signed by a role key with ECDSA
status: candidate
severity:
justification: A role key signs each request with ECDSA; what a forged request could create or move is not established.
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: '0x97ba3ab87898e8a5adaf1fe7fca10fc8f4f67708'
  name:
  project:
  label:
  code: decompiled
  code_url: code/0xdd2c7becdde0ece3e823ff67df98eb429bbdd8d62d8fe526873cfa917a0ca6f4.sol
  proxy_of: '0x87fe629175800465bab2b2ae0c320ac0147b6a3b'
  copies: 1
  family:
  upgradeable: 'yes'
  admin: '0x216612c40d9cf60818cef4def85636786b1fa5f1'
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact:
action:
evidence_level: bytecode
checks:
- id: impl
  storage: '0x97ba3ab87898e8a5adaf1fe7fca10fc8f4f67708'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x87fe629175800465bab2b2ae0c320ac0147b6a3b'
  says: the EIP-1967 implementation slot points at the decompiled code
  for:
  - what
- id: request
  bytecode: '0x87fe629175800465bab2b2ae0c320ac0147b6a3b'
  has: 63bba9b9c4
  says: the factory dispatches 0xbba9b9c4
  for:
  - what
- id: recover
  bytecode: '0x87fe629175800465bab2b2ae0c320ac0147b6a3b'
  has: 7fffffffffffffffffffffffffffffff5d576e7357a4501ddfe92f46681b20a0
  says: the factory recovers signers with ECDSA
  for:
  - what
  - evidence-1
- id: operators
  logs: '0x97ba3ab87898e8a5adaf1fe7fca10fc8f4f67708'
  topic: '0x2f8788117e7eff1d82e926ec794901d17c78024a50270940304540a733656f0d'
  topics:
  - '0x97667070c54ef182b0f5858b034beac1b6f3089aa2d3188bb1e8929f4fa9b929'
  from: 26494525
  to: 26590000
  count: 2
  says: OPERATOR_ROLE was granted twice
  for:
  - what
- id: nonces
  logs: '0x97ba3ab87898e8a5adaf1fe7fca10fc8f4f67708'
  topic: '0x43363c9c190568ae590a153b4a3ed2a627491aebe76dd1d77ab2bf0f9c17824f'
  from: 26494525
  to: 26590000
  count: 4
  says: four signed request nonces were used
  for:
  - what
  - evidence-2
- id: create
  tx: '0xc575ae1abac31efb14b85cf9c65cd5cc296d5270ac5111f66dac8f7ec56fcdad'
  to: '0x97ba3ab87898e8a5adaf1fe7fca10fc8f4f67708'
  ok: 'true'
  says: a signed request created a vault
  for:
  - what
  - evidence-2
- id: admin-slot
  storage: '0x97ba3ab87898e8a5adaf1fe7fca10fc8f4f67708'
  slot: '0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103'
  is: '0x216612c40d9cf60818cef4def85636786b1fa5f1'
  says: the proxy's admin slot holds the account that can replace the implementation
  for:
  - notes
- id: admin-upgrade
  selector: '0x216612c40d9cf60818cef4def85636786b1fa5f1'
  fn: upgradeAndCall(address,address,bytes)
  says: the admin can install a new implementation
  for:
  - notes
- id: admin-owner
  call: '0x216612c40d9cf60818cef4def85636786b1fa5f1'
  fn: owner()(address)
  is: '0x00000e6b0c133c0cd0d78f9741c94911d3054773'
  says: the admin's own owner
  for:
  - notes
- id: admin-owner-live
  nonce: '0x00000e6b0c133c0cd0d78f9741c94911d3054773'
  min: 1
  says: the admin's owner keeps sending transactions, so it can act
  for:
  - notes
- id: operator-role
  call: '0x97ba3ab87898e8a5adaf1fe7fca10fc8f4f67708'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x97667070c54ef182b0f5858b034beac1b6f3089aa2d3188bb1e8929f4fa9b929'
  - '0x00000e6b0c133c0cd0d78f9741c94911d3054773'
  is: true
  says: the deployer key still holds OPERATOR_ROLE at the block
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

This factory deploys vaults for whitelisted users. A request carries a signature, recovered with ECDSA, from a key that must hold a role, and a one-time nonce. A quantum computer that recovers such a key could sign requests; what a forged request could create or move is not established.

## Evidence

- The [decompiled code](code/0xdd2c7becdde0ece3e823ff67df98eb429bbdd8d62d8fe526873cfa917a0ca6f4.sol) recovers the request signer, requires a role for it and marks the nonce used.
- [A signed request](https://etherscan.io/tx/0xc575ae1abac31efb14b85cf9c65cd5cc296d5270ac5111f66dac8f7ec56fcdad) deployed a vault for its caller.

## Reviewer notes

### Mechanism

The signed path checks a deadline, a used-id mapping, recovers the signer (OZ ECDSA) and calls _checkRole with a role constant copied from code (0x5a58), then sets the id used and emits NonceConsumed. bba9b9c4 deployed vaults 0xae5b6cff and 0xbe498594. OPERATOR_ROLE holders: 0x00000e6b (deployer) and 0x59a5f6c5. Transparent proxy, admin 0x216612c4. Holds nothing.

### Checks

- eth_getCode at block 26,590,000: 1,059 bytes
- EIP-1967 implementation slot at block 26,590,000: 0x87fe629175800465bab2b2ae0c320ac0147b6a3b
- EIP-1967 admin slot at block 26,590,000: 0x216612c40d9cf60818cef4def85636786b1fa5f1
- Sourcify/Blockscout for 0x97ba3ab87898e8a5adaf1fe7fca10fc8f4f67708: verified, name TransparentUpgradeableProxy
- Sourcify/Blockscout for 0x87fe629175800465bab2b2ae0c320ac0147b6a3b: not verified
- value at block 26,590,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out an ERC-1271 path: no isValidSignature selector in the implementation.
- The role the signed path checks is OPERATOR_ROLE, which the deployer key 0x00000e6b still holds at the block (and one further key, 0x59a5f6c5).
- The fix path is the proxy admin 0x216612c4's upgradeAndCall, owned by 0x00000e6b, an account with 307 transactions.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-09: judgment written from decompiled code, disassembly and Blockscout reads for issue #562.
### Questions

- What a vault created by a signed request can draw on: the signed request deploys a vault of this factory, the factory itself holds nothing, and the contracts that could fund such a vault are not named here. Until that is read, whether a forged operator key can take anyone's funds, or only create a vault of its own, is open.

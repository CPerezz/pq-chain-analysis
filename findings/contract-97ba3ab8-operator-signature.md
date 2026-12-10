---
id: contract-97ba3ab8-operator-signature
format: 2
title: Vault factory mints tokens on requests an operator key signs with ECDSA
status: confirmed
severity: MEDIUM
justification: A forged operator key mints any amount of the vault token; only an upgrade by the proxy admin's owner fixes it.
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
  whose: mixed
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: Upgrade the factory so a mint request is authorised by a post-quantum signature or by the operator's own call.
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
  - justification
  - action
- id: admin-upgrade
  selector: '0x216612c40d9cf60818cef4def85636786b1fa5f1'
  fn: upgradeAndCall(address,address,bytes)
  says: the admin can install a new implementation
  for:
  - notes
  - justification
  - action
- id: admin-owner
  call: '0x216612c40d9cf60818cef4def85636786b1fa5f1'
  fn: owner()(address)
  is: '0x00000e6b0c133c0cd0d78f9741c94911d3054773'
  says: the admin's own owner
  for:
  - notes
  - justification
  - action
- id: admin-owner-live
  nonce: '0x00000e6b0c133c0cd0d78f9741c94911d3054773'
  min: 1
  says: the admin's owner keeps sending transactions, so it can act
  for:
  - notes
  - justification
  - action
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
- id: request-mints
  logs: '0x6d70a7a1a2182317f13ea05bcb39b847e809eede'
  topic: '0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef'
  topics:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x000000000000000000000000451dbb6f38b50c00447bb01d1e31e32ce5f17027'
  from: 26510692
  to: 26510692
  count: 1
  has: 0827741f95f2048000
  says: the signed request's vault minted token 0x6d70a7a1 to the request's caller, in the amount the request names
  for: [what, notes]
- id: minted-token
  call: '0x6d70a7a1a2182317f13ea05bcb39b847e809eede'
  fn: name()(string)
  is: test1
  says: the minted token is named test1
  for: [notes]
- id: minted-supply
  call: '0x6d70a7a1a2182317f13ea05bcb39b847e809eede'
  fn: totalSupply()(uint256)
  is: 300163046041650003968
  says: about 300 units of it exist at the block
  for: [notes]
- id: staking-asset
  call: '0xb4823b9aaf5e9d8caae83dceb6a6b69de95493b4'
  fn: asset()(address)
  is: '0x6d70a7a1a2182317f13ea05bcb39b847e809eede'
  says: the vault's staking vault takes the minted token itself as its asset
  for: [what, notes]
- id: staking-empty
  call: '0xb4823b9aaf5e9d8caae83dceb6a6b69de95493b4'
  fn: totalAssets()(uint256)
  is: 0
  says: the staking vault holds none of it at the block
  for: [notes]
- id: vault-liability
  call: '0xae5b6cffb5c7322396df93144c10c549b57b94ac'
  fn: getTotalLiability()(uint256)
  is: 0
  says: the vault records no liability at the block
  for: [notes]
- id: holder-deployer
  call: '0x6d70a7a1a2182317f13ea05bcb39b847e809eede'
  fn: balanceOf(address)(uint256)
  args: ['0x00000e6b0c133c0cd0d78f9741c94911d3054773']
  is: 149746161458324996096
  says: the deployer, which also holds the operator role, holds about half the token
  for: [what, whose, notes]
- id: holder-user
  call: '0x6d70a7a1a2182317f13ea05bcb39b847e809eede'
  fn: balanceOf(address)(uint256)
  args: ['0x451dbb6f38b50c00447bb01d1e31e32ce5f17027']
  is: 150416884583325007872
  says: the whitelisted account the signed request paid holds the other half
  for: [what, whose, notes]
sources:
- who: parithosh:01a25a43-beea
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a25f8a-6f27-738c-83f9-a5be1abcf876, Z.ai GLM"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, cmd:python3 -I /home/user/glm-reader glm-5.3-flash-uncensored {prompt} {folder}: Signed-mint claim settled: trace of tx 0xc575ae1a shows ecrecover to operator 0x59a5f6c5, then vault 0xae5b6cff minted 150.08e18 to the caller; no ERC-1271 or signature-free mint path in code."
  claims: "328d3ecf722295eaa91e4ce9febd480eb65b770e5d4137ed79537c19d568d18f"
related: []
---

## What happens

This factory runs vaults for whitelisted users. A request carries an operator's ECDSA signature and names an amount, which the vault mints of its token to the caller. A quantum computer that recovers an operator key could mint any amount of that token and dilute its holders.

## Evidence

- The [decompiled code](code/0xdd2c7becdde0ece3e823ff67df98eb429bbdd8d62d8fe526873cfa917a0ca6f4.sol) recovers the request signer, requires the operator role for it and marks the nonce used.
- [A signed request](https://etherscan.io/tx/0xc575ae1abac31efb14b85cf9c65cd5cc296d5270ac5111f66dac8f7ec56fcdad) made its vault mint 150.08 tokens to the caller, the amount the request names.

## Reviewer notes

### Mechanism

The signed path checks a deadline, a used-id mapping, recovers the signer (OZ ECDSA) and calls _checkRole with OPERATOR_ROLE, then sets the id used and emits NonceConsumed. The request names the vault, the caller and an amount; the vault (a beacon proxy) mints that amount of token 0x6d70a7a1 to the caller. Both vaults, 0xae5b6cff and 0xbe498594, mint the same token, and the staking vault 0xb4823b9a takes it as its asset. Transparent proxy, admin 0x216612c4, owned by the deployer 0x00000e6b.

### Checks

- eth_getCode at block 26,590,000: 1,059 bytes
- EIP-1967 implementation slot at block 26,590,000: 0x87fe629175800465bab2b2ae0c320ac0147b6a3b
- EIP-1967 admin slot at block 26,590,000: 0x216612c40d9cf60818cef4def85636786b1fa5f1
- Sourcify/Blockscout for 0x97ba3ab87898e8a5adaf1fe7fca10fc8f4f67708: verified, name TransparentUpgradeableProxy
- Sourcify/Blockscout for 0x87fe629175800465bab2b2ae0c320ac0147b6a3b: not verified
- value at block 26,590,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out an ERC-1271 path: no isValidSignature selector in the implementation.
- OPERATOR_ROLE holders: 0x00000e6b (deployer) and 0x59a5f6c5, both accounts that send transactions.
- No token and no ETH moved into the factory, the vaults or the staking vault up to the block (Blockscout transfers and transaction values); the deposit request calls (0xe29f50ce) carried none. The token is minted only on the operator's word, so what backs it is held off chain if anywhere.
- The fix path is the proxy admin 0x216612c4's upgradeAndCall, owned by 0x00000e6b, an account with 307 transactions.

### History

- 2026-12-10: answered for #1122 by skylenet: the signed request's payload names completeDepositRequest; the token it mints is the only asset of the system on chain, its holders are the deployer and one whitelisted account, and nothing entered the contracts to back it. Rated MEDIUM, funds-loss, like the Circle Gateway attestation mint: one ECDSA key mints, and only an upgrade by the admin's owner changes the check.
- 2026-12-10: read for #1040 by skylenet: in tx 0xc575ae1a the signed request 0xbba9b9c4 recovered the operator and initialised vault 0xae5b6cff (0xe05ba208), which minted 150.08 units of token 0x6d70a7a1 (test1) to the caller 0x451dbb6f, the amount being a field of the signed request, and registered product 0xb4823b9a (sUSX ... BTC ... btcTailRisk). Narrowed to what backs that token.
- 2026-12-09: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-09: judgment written from decompiled code, disassembly and Blockscout reads for issue #562.

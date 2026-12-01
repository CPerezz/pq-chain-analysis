---
id: contract-f3c2d0d8-lightec-zkbtc-plonk
format: 2
title: Lightec zkBTC redeem verifier accepts PLONK proofs a quantum attacker can forge
status: candidate
severity: LOW
justification: One live deployer key can repoint the bridge to a new transaction verifier with a single call.
category: quantum-exposure
pattern: PQ-7
study: top-callers-classification
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xf3c2d0d821ec7343160adeddd5559b745bb12be2'
  code: bytecode
  code_url: https://etherscan.io/address/0xf3c2d0d821ec7343160adeddd5559b745bb12be2#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: funds-loss
action: Deploy a BtcTxVerifier with a hash-based proof system and have the deployer key call updateBtcTxVerifier
  on the bridge.
evidence_level: bytecode
checks:
- id: tv-red
  call: '0x1f0f891fb88287091dfc6225038336207374ec79'
  fn: redeemVerifier()(address)
  is: '0xf3c2d0d821ec7343160adeddd5559b745bb12be2'
  says: the bridge's BtcTxVerifier uses this contract for redemptions
  for:
  - evidence-2
  - what
- id: br3-tv
  call: '0xf90966fd006a5b18cb0e3a0568226010ced426fd'
  fn: txVerifier()(address)
  is: '0x1f0f891fb88287091dfc6225038336207374ec79'
  says: bridge 0xf90966fd uses BtcTxVerifier 0x1f0f891f
  for:
  - evidence-2
  - what
- id: r2-member
  call: '0xf90966fd006a5b18cb0e3a0568226010ced426fd'
  fn: getRoleMember(bytes32,uint256)(address)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000002'
  - 0
  is: '0x23761b22d3677d374713069340b30aa9e3861c32'
  says: role 2 holder
  for:
  - action
  - justification
- id: r2-n
  call: '0xf90966fd006a5b18cb0e3a0568226010ced426fd'
  fn: getRoleMemberCount(bytes32)(uint256)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000002'
  is: 1
  says: the only one
  for:
  - justification
- id: upd-dep
  call: '0xf90966fd006a5b18cb0e3a0568226010ced426fd'
  from: '0x23761b22d3677d374713069340b30aa9e3861c32'
  is: 0x
  says: the role-2 holder can repoint the bridge
  data: '0x2d2b65320000000000000000000000001111111111111111111111111111111111111111'
  for:
  - action
  - justification
- id: upd-a52
  call: '0xf90966fd006a5b18cb0e3a0568226010ced426fd'
  fn: updateBtcTxVerifier(address)
  args:
  - '0x1111111111111111111111111111111111111111'
  from: '0x52d6e268e4a6ea3cc76da23b2a32bf0e96c3be77'
  reverts_with: '0xe2517d3f00000000000000000000000052d6e268e4a6ea3cc76da23b2a32bf0e96c3be770000000000000000000000000000000000000000000000000000000000000002'
  says: the admin needs role 2 first
  for:
  - notes
- id: dep-code
  code: '0x23761b22d3677d374713069340b30aa9e3861c32'
  is: empty
  says: role-2 holder is an EOA
  for:
  - justification
- id: dep-nonce
  nonce: '0x23761b22d3677d374713069340b30aa9e3861c32'
  is: 112
  says: the key has sent transactions
  for:
  - action
  - justification
- id: tv3-admin-n
  call: '0x1f0f891fb88287091dfc6225038336207374ec79'
  fn: getRoleMemberCount(bytes32)(uint256)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  is: 0
  says: BtcTxVerifier 0x1f0f891f has no admin
  for:
  - notes
- id: supply
  call: '0x199cc8f0ac008bdc8cf0b1ccd5187f84e168c4d2'
  fn: totalSupply()(uint256)
  is: 1231898
  says: 0.01231898 zkBTC
  for:
  - what
  - whose
- id: decimals
  call: '0x199cc8f0ac008bdc8cf0b1ccd5187f84e168c4d2'
  fn: decimals()(uint8)
  is: 8
  says: 8 decimals
  for:
  - what
  - whose
- id: code
  code: '0xf3c2d0d821ec7343160adeddd5559b745bb12be2'
  is: contract
  bytes: 7045
  says: the address holds 7,045 bytes of code
  for:
  - evidence-1
- id: sel
  selector: '0xf3c2d0d821ec7343160adeddd5559b745bb12be2'
  fn: Verify(bytes,uint256[])
  says: the code exposes the gnark PLONK Verify entry point
  for:
  - evidence-1
  - what
- id: b4
  bytecode: '0xf3c2d0d821ec7343160adeddd5559b745bb12be2'
  has: 60055afa
  says: the code calls the modexp precompile while checking a proof
  for:
  - evidence-1
  - what
- id: br-upd
  selector: '0xf90966fd006a5b18cb0e3a0568226010ced426fd'
  fn: updateRedeem((bytes32,uint32,uint32,bytes32,uint32,address,uint256,uint32),bytes32,uint256,bytes)
  says: the bridge exposes updateRedeem
  for:
  - what
- id: tv-vr
  selector: '0x1f0f891fb88287091dfc6225038336207374ec79'
  fn: verifyRedeemTx((bytes32,uint32,uint32,bytes32,uint32,address,uint256,uint32),bytes32,uint64,uint256,bytes,bool)
  says: BtcTxVerifier exposes verifyRedeemTx
  for:
  - what
- id: upd-open
  call: '0xf90966fd006a5b18cb0e3a0568226010ced426fd'
  fn: updateRedeem((bytes32,uint32,uint32,bytes32,uint32,address,uint256,uint32),bytes32,uint256,bytes)
  args:
  - - '0x0000000000000000000000000000000000000000000000000000000000000001'
    - 0
    - 0
    - '0x0000000000000000000000000000000000000000000000000000000000000000'
    - 0
    - '0x1111111111111111111111111111111111111111'
    - 0
    - 0
  - '0x0000000000000000000000000000000000000000000000000000000000000002'
  - 0
  - 0x
  from: '0x1111111111111111111111111111111111111111'
  reverts_with: unknown checkpoint value
  says: 'a plain account reaches updateRedeem''s Bitcoin checkpoint check: no role gate comes first'
  for:
  - what
sources:
- study: top-callers-classification
  who: hand classification (Claude Opus agents reading verified source and bytecode)
  date: 2026-11-04
  by: ai-assisted
  verdict: reported
  rating: ''
- study: top-callers-classification
  who: Review10 (bytecode, consumer source and on-chain review)
  date: 2026-11-17
  by: ai-assisted
  verdict: confirmed
  rating: LOW
reviews: []
related: []
---

## What happens

This contract checks the PLONK proof of a Bitcoin redemption for the zkBTC bridge's updateRedeem, which any account can call. With the setup trapdoor a quantum computer recovers, an attacker proves a redemption that never happened on Bitcoin; zkBTC supply is 0.01231898.

## Evidence

- [Verify](https://etherscan.io/address/0xf3c2d0d821ec7343160adeddd5559b745bb12be2#code) is the gnark PLONK proof check; the code calls the modexp precompile.
- [The bridge](https://etherscan.io/address/0xf90966fd006a5b18cb0e3a0568226010ced426fd#code) uses BtcTxVerifier 0x1f0f891f, whose redeemVerifier is this contract.

## Reviewer notes

### Mechanism

zkBTCBridge 0xf90966fd uses txVerifier 0x1f0f891f, whose redeemVerifier() is this contract; BtcTxVerifier exposes verifyRedeemTx and the bridge exposes updateRedeem. A plain account calling updateRedeem reaches the Bitcoin checkpoint check (revert 'unknown checkpoint value'), so the gates before the proof are public Bitcoin data, not a role. Redeem proofs go to Verify(bytes,uint256[]) here (gnark PLONK over BN254; the code calls modexp). With the recovered setup trapdoor a false redemption proof passes. This verifier has no admin, and BtcTxVerifier 0x1f0f891f has no DEFAULT_ADMIN member. The bridge's updateBtcTxVerifier is callable by the single holder of role 2, the deployer EOA 0x23761b22 (nonce 112); the bridge's DEFAULT_ADMIN EOA is refused without role 2. That deployer's own ECDSA key is forgeable too: whoever recovers it could repoint the bridge after a fix.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: Unverified bridge code: what updateRedeem changes after the proof passes is not read here (see questions).
- Ruled out: The deposit verifier 0x42d75517 of the same BtcTxVerifier has its own card.
- Ruled out: Existing candidate card contract-f3c2d0d8-zkbtc-plonk covers this address.

### Questions

- What does the bridge's updateRedeem change once the redeem proof passes (a redemption's status, the bridge's change UTXO, a release of zkBTC or fees)? The bridge's code is unverified; a decompilation of 0xf90966fd006a5b18cb0e3a0568226010ced426fd at updateRedeem (selector 0x40dbb323) would settle what a forged redemption reaches.

### History

- 2026-11-04: reported by study top-callers-classification.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.

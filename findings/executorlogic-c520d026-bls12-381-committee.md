---
id: executorlogic-c520d026-bls12-381-committee
format: 2
title: Highway bridge pays out on relayer signatures a quantum attacker could forge
status: confirmed
severity: MEDIUM
justification: Forged relayer BLS keys and one relayer's operational key would release the escrow; its admin Safe can upgrade.
category: classical-exposure
pattern: PQ-6
study:
as_of: 2026-12-08
block: 26588000
contract:
  address: "0xc520d0260bb276ef3407979fdc54b0e85ca0cbcc"
  name: "ExecutorLogic"
  project: highway
  label:
  code: verified
  code_url: https://etherscan.io/address/0xc520d0260bb276ef3407979fdc54b0e85ca0cbcc#code
  proxy_of: "0xd74e8d172337815a04a86ec2edc574fc26ced313"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0x1b7cf4bdc7e95b39fb925a91066e33ccab6c1dde"
value:
  usd: 73816
  whose: users
  basis: escrow
activity:
  txs_90d:
  last: 2026-12-08
impact: funds-loss
action: Upgrade the executor to verify relayer attestations with a post-quantum signature scheme.
evidence_level: source
checks:
- id: bls-aggregate
  source: "0xd74e8d172337815a04a86ec2edc574fc26ced313"
  file: logic/ExecutorLogic.sol
  line: 601
  has: bool valid = BLS12381.verifyAggregateSignature(proof.blsSignature, message, aggregatedPubkey);
  says: every inbound message needs an aggregate BLS signature of the relayer committee
  for: [what, evidence-1, justification]
- id: committee-keys
  source: "0xd74e8d172337815a04a86ec2edc574fc26ced313"
  file: logic/ExecutorLogic.sol
  line: 582
  has: if (keccak256(pubkey) != storedHash) {
  says: each signer's BLS public key must match the one the relayer registry stores
  for: [what]
- id: threshold
  source: "0xd74e8d172337815a04a86ec2edc574fc26ced313"
  file: libraries/BLS12381.sol
  line: 32
  has: uint256 internal constant COMMITTEE_THRESHOLD = 86;
  says: 86 signers of a 128-seat committee are enough
  for: [notes]
- id: bls12-381-pairing
  source: "0xd74e8d172337815a04a86ec2edc574fc26ced313"
  file: libraries/BLS12381.sol
  line: 249
  has: 0x0f, // PAIRING precompile
  says: the check uses the BLS12-381 pairing precompile (EIP-2537)
  for: [what, evidence-1]
- id: release
  source: "0xd74e8d172337815a04a86ec2edc574fc26ced313"
  file: logic/ExecutorLogic.sol
  line: 365
  has: _handleRelease(tokenInfo.localAddress, chainConfig.bridge.escrow, tokenTargetAddress, amount, messageId);
  says: a verified message releases tokens from the escrow to the address it names
  for: [what, evidence-2, justification]
- id: relayer-caller
  source: "0xd74e8d172337815a04a86ec2edc574fc26ced313"
  file: logic/ExecutorLogic.sol
  line: 467
  has: uint32 senderRelayerId = registry.getRelayerIdByOperationalKey(msg.sender);
  says: the caller must be a registered relayer's operational account
  for: [notes, what]
- id: registry-slot
  storage: "0xc520d0260bb276ef3407979fdc54b0e85ca0cbcc"
  slot: 3
  is: "0x000000000000000000000000efd426a93a1e9fff9474de27b876789bdb2fded8"
  says: the executor reads relayers from the registry at 0xefd426a9
  for: [evidence-3]
- id: operational-caller
  call: "0xefd426a93a1e9fff9474de27b876789bdb2fded8"
  fn: getRelayerIdByOperationalKey(address)(uint32)
  args: ["0x4d6109079715c8a32dd60c57df71d0287a977e04"]
  is: 3031
  says: 0x4d61…7e04 is relayer 3031's registered operational account
  for: [what, evidence-3, justification]
- id: operational-call
  tx: "0x25bea9f9b042dc5f8cccc425a973eff6f778d2d96ee40775f317cd5833f2980b"
  to: "0xc520d0260bb276ef3407979fdc54b0e85ca0cbcc"
  ok: true
  says: that account executed a token message on the executor in block 26,358,459
  for: [evidence-3]
- id: escrow-slot
  storage: "0xc520d0260bb276ef3407979fdc54b0e85ca0cbcc"
  slot: 2
  is: "0x8e2bfee1718e40d332916735cd107144859069a8"
  says: the executor's escrow is 0x8e2b…69a8
  for: [evidence-2, notes]
- id: escrow-usdc
  call: "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
  fn: balanceOf(address)(uint256)
  args: ["0x8e2bfee1718e40d332916735cd107144859069a8"]
  is: 73826116939
  says: the escrow holds 73,826 USDC
  for: [evidence-2, notes]
- id: executed
  logs: "0xc520d0260bb276ef3407979fdc54b0e85ca0cbcc"
  topic: "0x4be2d008c2e10ee1a0138561f2f133469cb7030a5e34c325ae6b4f7ceb5e7ee3"
  from: 26586576
  to: 26586576
  min: 1
  says: the executor ran an inbound message on 2026-12-08
  for: [notes]
- id: released
  logs: "0x8e2bfee1718e40d332916735cd107144859069a8"
  topic: "0x9a4b0d650a47f1337e29f66183a8fcfa6dbec165dedcc68b64794ac916165c1a"
  from: 26586576
  to: 26586576
  min: 1
  says: the escrow released funds in the same block
  for: [evidence-2, notes]
- id: admin-safe
  call: "0x1b7cf4bdc7e95b39fb925a91066e33ccab6c1dde"
  fn: owner()(address)
  is: "0xd4090073472f02d860e65f71f8b96d3ac236d3ce"
  says: the proxy admin is owned by a Safe, which can upgrade the executor
  for: [justification, action]
- id: safe-threshold
  call: "0xd4090073472f02d860e65f71f8b96d3ac236d3ce"
  fn: getThreshold()(uint256)
  is: 3
  says: the admin Safe needs three signatures
  for: [notes]
- id: team
  source: '0xc520d0260bb276ef3407979fdc54b0e85ca0cbcc'
  file: src/libraries/BridgeTypes.sol
  line: 6
  has: Shared type definitions for the Highway Bridge Protocol
  says: the source names the Highway Bridge Protocol
  for:
  - notes
  - project
sources:
- who: "CPerezz:01a257fe"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a25a43-beea, Anthropic (Claude)"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: verifySignature (ExecutorLogic.sol:404-608) needs 86 of 128 committee BLS keys, pairing 0x0f; a verified message releases from escrow (line 365); proxy admin owned by a Safe"
  claims: "26047303c5e5472d01cb42cd65a4e234888440b7a622404ddda09d7b699c5a8c"
- who: "parithosh:01a25a43-beea, Anthropic (Claude)"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: verifySignature (ExecutorLogic.sol:404-608) needs 86 of 128 committee BLS keys, pairing 0x0f; a verified message releases from escrow (line 365); proxy admin owned by a Safe"
  claims: "890fb74ae732b2885763b88a1120d6538c7e7ba968a338576988d2b74d91e80e"
- who: "parithosh:01a25a43-beea, Anthropic (Claude)"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: verifySignature (ExecutorLogic.sol:404-608) needs 86 of 128 BLS12-381 signers plus a registered operational caller (467; relayer 3031's 0x4d61 read on the registry); release at 365"
  claims: "e7ca46102412cb871e854234fb5de1570c2c20bba4749f25b3ca7f675de702d9"
- who: "casparschwa:T-01a25b63-273c-7793-9e05-22f0d9d9bfee, claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: every source check runs ok and the node checks are left to CI; the team line holds: Team: line 6 of src/libraries/BridgeTypes.sol in the verified source reads \"Shared type definitions for the Highway"
  claims: "4e4e3b1fe9b69524c4c942b0747d63bdb7c33abc4d6b559962cd642e5b98fc05"
- who: "qu0b:coord-20261209, DeepSeek"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The team line holds: the bridge's own library header names the Highway Bridge Protocol (line 6); the executor, escrow, committee and Safe checks re-run at the block."
  claims: "02bcaeead7ddc8fad5039793f3d2934a4d36c49037d5050f2858a62300622b1a"
related: []
---

## What happens

This executor runs Highway bridge messages. It accepts one when 86 of 128 committee relayers sign it with a combined BLS12-381 signature and a relayer's registered operational account submits it, then releases tokens from the escrow. Recovering enough relayer keys and one operational key empties it.

## Evidence

- [verifySignature](https://etherscan.io/address/0xd74e8d172337815a04a86ec2edc574fc26ced313#code) accepts a message on an aggregate BLS signature checked with the BLS12-381 pairing precompile.
- A verified message [releases tokens](https://etherscan.io/address/0xd74e8d172337815a04a86ec2edc574fc26ced313#code) from the [escrow](https://etherscan.io/address/0x8e2bfee1718e40d332916735cd107144859069a8), which holds about 73,800 USDC.
- The sender must be a relayer's registered operational account, such as [0x4d61…7e04](https://etherscan.io/address/0x4d6109079715c8a32dd60c57df71d0287a977e04) (relayer 3031), which executed a message.

## Reviewer notes

### Mechanism

`executeMessage`, `executeMessageToken` and `executeMessagePayload` call `verifyMessage` (ExecutorLogic.sol line 378), which checks replay and TTL, then `verifySignature` (line 404): the caller must be the relayer named in the proof (line 467) and in the epoch's active set; the committee is drawn from the epoch's randomness; each signer's key must hash to the registry's stored hash (line 582); at least 86 of 128 seats must sign (BLS12381.sol line 32); the keys are aggregated and the signature is checked with hash-to-G2 and the pairing precompile 0x0f (line 249). `_processInboundTokenLeg` then mints or releases from `chainConfig.bridge.escrow` (line 365). A quantum attacker recovers BLS secret keys from the registered public keys, and the secp256k1 key of one relayer's operational account (such as relayer 3031's, 0x4d61…7e04), and can then release the escrow, message by message within each message's maxAmount (line 756).

### Checks

- Block 26,588,000: transparent proxy over 0xd74e…d313; its ProxyAdmin 0x1b7c…1dde is owned by Safe 0xd409…D3CE (threshold 3), which can upgrade. The escrow (slot 2) holds 73,826 USDC, $73,816 by the tool's prices; `value.usd` is the escrow's, the proxy holds nothing.
- Activity: the executor ran messages through the block (delegatecalls listed by Blockscout up to block 26,586,576, where the escrow paid 967 USDC); the 90-day count was not measured.
- Not checked: whether other escrows or mintable tokens hang off other chain configs; the registry's rules for adding relayers.
- Team: line 6 of src/libraries/BridgeTypes.sol in the verified source reads "Shared type definitions for the Highway Bridge Protocol".

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26588000; filed as a candidate, MEDIUM (exposure rubric: the fix is an upgrade).
- 2026-12-09: team name checked for #582.

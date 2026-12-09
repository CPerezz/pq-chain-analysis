---
id: stakemanagerproxy-65218a41-checkpoint-validator-keys
format: 2
title: Forged validator keys could pass false Shibarium checkpoints and drain bridges
status: candidate
severity: MEDIUM
justification: "Forged checkpoint signatures prove false exits from the bridge; the fix is an upgrade by the proxies' owner."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-08
block: 26588000
contract:
  address: "0x65218a41fb92637254b4f8c97448d3df343a3064"
  name: "StakeManagerProxy"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x65218a41fb92637254b4f8c97448d3df343a3064#code
  proxy_of: "0x269c0ebb7a39995db531ccd61d015e431530b87a"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0xbab4f3e701f6d2e009af3c7f1ef2e7dd68225e96"
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 1935
  last: 2026-12-08
impact: funds-loss
action: Upgrade checkpoint checks to a post-quantum signature or proof, with a Shibarium change; new ECDSA keys do not help.
evidence_level: bytecode
checks:
- id: impl
  call: "0x65218a41fb92637254b4f8c97448d3df343a3064"
  fn: implementation()(address)
  is: "0x269c0ebb7a39995db531ccd61d015e431530b87a"
  says: the proxy runs the unverified implementation 0x269c...b87a
  for: [proxy_of, notes]
- id: upgrade-owner
  call: "0x65218a41fb92637254b4f8c97448d3df343a3064"
  fn: updateImplementation(address)()
  args: ["0x269c0ebb7a39995db531ccd61d015e431530b87a"]
  from: "0xbab4f3e701f6d2e009af3c7f1ef2e7dd68225e96"
  is: ""
  says: the proxy's owner can replace the implementation
  for: [upgradeable, admin, action, justification]
- id: upgrade-other
  call: "0x65218a41fb92637254b4f8c97448d3df343a3064"
  fn: updateImplementation(address)()
  args: ["0x269c0ebb7a39995db531ccd61d015e431530b87a"]
  from: "0x0000000000000000000000000000000000000001"
  reverts_with: NOT_OWNER
  says: anyone else is refused
  for: [upgradeable, admin]
- id: owner-eoa
  code: "0xbab4f3e701f6d2e009af3c7f1ef2e7dd68225e96"
  is: empty
  says: the owner is an account without code, one key
  for: [notes]
- id: sigsel
  selector: "0x269c0ebb7a39995db531ccd61d015e431530b87a"
  fn: checkSignatures(uint256,bytes32,bytes32,address,uint256[3][])
  says: the code has checkSignatures, which counts checkpoint votes
  for: [what, evidence-1]
- id: registry
  call: "0xf486e3b6a432bdd6edaae85a565cd7682a7862bb"
  fn: getStakeManagerAddress()(address)
  is: "0x65218a41fb92637254b4f8c97448d3df343a3064"
  says: Shibarium's registry names this proxy as the stake manager that checks checkpoints
  for: [what, notes]
- id: rootchain-registry
  storage: "0xd46042f503b8ec0a166af8c0bfbb0a3c562353f9"
  slot: 6
  is: "0xf486e3b6a432bdd6edaae85a565cd7682a7862bb"
  says: the RootChain that stores checkpoints reads that registry
  for: [what, notes]
- id: checkpoint-tx
  tx: "0xa530c5f97cc67c51f329cecad9e0effbbe7332b808a9c849bd5c98fe7e483272"
  to: "0xd46042f503b8ec0a166af8c0bfbb0a3c562353f9"
  ok: true
  says: a checkpoint with its validators' signatures was submitted to RootChain on the block's day
  for: [evidence-1, what]
- id: vote-recovers
  call: "0x0000000000000000000000000000000000000001"
  data: "0xfa0e4c44ee5cab8bee84e083033eed62c50681a135c120bf569547491f047129000000000000000000000000000000000000000000000000000000000000001c809bd05e16db2f01e21aa766c61ab4a8aad7ed18e3d3a1ffad6804c6ea2b8f1549c2222173e60ce1ccf9e99796ca54d84cad59773cd7edb229e8a532eba236a7"
  is: "0x00000000000000000000000013580634d99d5cebf570ad9fbbf5d41da017b268"
  says: the first signature in that checkpoint, over keccak256(0x01 || data), recovers by ECDSA to 0x1358...b268
  for: [what, evidence-1]
- id: signer-validator
  call: "0x65218a41fb92637254b4f8c97448d3df343a3064"
  fn: signerToValidator(address)(uint256)
  args: ["0x13580634d99d5cebf570ad9fbbf5d41da017b268"]
  is: 2
  says: 0x1358...b268 is validator 2's signer, so checkpoint votes are ECDSA signatures of validator keys
  for: [what, evidence-1]
- id: setsize
  call: "0x65218a41fb92637254b4f8c97448d3df343a3064"
  fn: currentValidatorSetSize()(uint256)
  is: 11
  says: 11 validators at the block
  for: [what]
- id: rcm-checkpoints
  call: "0x08c4b60fda8aa6239b7de7d165bcf6f1686cad82"
  fn: checkpointManagerAddress()(address)
  is: "0xd46042f503b8ec0a166af8c0bfbb0a3c562353f9"
  says: the bridge's RootChainManager proves exits against RootChain's checkpoints
  for: [what, evidence-2]
- id: erc20-predicate
  call: "0x08c4b60fda8aa6239b7de7d165bcf6f1686cad82"
  fn: typeToPredicate(bytes32)(address)
  args: ["0x8ae85d849167ff996c04040c44924fd364217285e4cad818292c7ac37c0a345b"]
  is: "0x6aca26bfce7675ff71c734bf26c8c0ac4039a4fa"
  says: the predicate that holds bridged ERC-20 tokens
  for: [evidence-2]
- id: pred-shib
  call: "0x95ad61b0a150d79219dcf64e1e6cc01f0b64c4ce"
  fn: balanceOf(address)(uint256)
  args: ["0x6aca26bfce7675ff71c734bf26c8c0ac4039a4fa"]
  is: 90946554613286259280182819
  says: the ERC-20 predicate holds 90,946,554 SHIB
  for: [evidence-2, whose]
- id: dm-bone
  call: "0x9813037ee2218799597d83d4a5b6f3b6778218d9"
  fn: balanceOf(address)(uint256)
  args: ["0x885fce983b6a01633f764325b8c3c5d31032c995"]
  is: 12449800756279449377570614
  says: the DepositManager holds 12,449,800 BONE bridged to Shibarium
  for: [evidence-2, whose]
- id: dm-checkpoints
  call: "0xd46042f503b8ec0a166af8c0bfbb0a3c562353f9"
  fn: currentHeaderBlock()(uint256)
  is: 377010000
  says: RootChain has stored checkpoints up to header block 377,010,000
  for: [notes]
sources:
- who: "parithosh:01a257ba-645f"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews: []
related: []
---

## What happens

Shibarium's bridge pays exits proven against checkpoints its 11 validators sign with ECDSA keys, checked here. A quantum computer that recovers enough of those keys signs a false checkpoint and proves exits that
take what the bridge holds: 12.4 million BONE and 91 million SHIB.

## Evidence

- A [checkpoint](https://etherscan.io/tx/0xa530c5f97cc67c51f329cecad9e0effbbe7332b808a9c849bd5c98fe7e483272) carries validator signatures; the first recovers by ECDSA to validator 2's signer, and the [code](https://etherscan.io/address/0x269c0ebb7a39995db531ccd61d015e431530b87a#code) has checkSignatures.
- The bridge's [RootChainManager](https://etherscan.io/address/0x08c4b60fda8aa6239b7de7d165bcf6f1686cad82) proves exits against those checkpoints; its [ERC-20 predicate](https://etherscan.io/address/0x6aca26bfce7675ff71c734bf26c8c0ac4039a4fa) holds 91 million SHIB, the [DepositManager](https://etherscan.io/address/0x885fce983b6a01633f764325b8c3c5d31032c995) 12.4 million BONE.

## Reviewer notes

### Mechanism

Shibarium is a fork of Polygon PoS. Validators submit checkpoints to RootChain 0xd460...53f9 with submitCheckpoint;
RootChain reads Registry 0xf486...62bb (slot 6), whose stake manager is this proxy, and calls checkSignatures (seen in
XATU traces: 1,720 calls in the 90 days to the block). The implementation 0x269c...b87a is unverified: read from
selectors, calls and one recovered vote. Each vote is an ECDSA signature over keccak256(0x01 || checkpoint data); the
first vote of tx 0xa530...3272 recovers to 0x1358...b268, validator 2's signer, so validators' public keys are on chain.
Exits go through RootChainManager 0x08c4...ad82 (checkpointManagerAddress is RootChain) to the predicates, and BONE
through the plasma WithdrawManager 0x5f68...8fb0, which reads RootChain's headerBlocks. With forged keys an attacker
submits a checkpoint whose root includes invented burns and exits them. The fix is an upgrade: the owner 0xbab4...5e96
(no code, one key) can replace the implementation, together with a Shibarium change so validators sign with a
post-quantum scheme. Rated MEDIUM as the Polygon card is.

### Checks

- At block 26,588,000: implementation, owner upgrade simulated (succeeds; reverts NOT_OWNER for others), registry
  and RootChain wiring, RootChainManager's checkpoint manager and ERC-20 predicate, balances, validator set size.
- Value: the header is this proxy's own priced holdings ($0). BONE and SHIB in the predicates are named, not priced.
- Not read from code: the vote threshold (two thirds of stake plus one in Polygon's source); this implementation is
  unverified.

### Questions

- What share of stake does this implementation require, and do RootChain and the predicates share the same owner?

### History

- 2026-12-09: found on issue 324 (foreign validator signatures checked on Ethereum) and filed at block 26,588,000.

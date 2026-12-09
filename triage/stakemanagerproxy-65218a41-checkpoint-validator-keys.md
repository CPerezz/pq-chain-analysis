---
id: stakemanagerproxy-65218a41-checkpoint-validator-keys
format: 2
title: Shibarium checkpoint votes rely on quantum-exposed validator keys
status: candidate
severity: MEDIUM
justification: "Validator signatures can be forged after key recovery; replacing the checkpoint check requires an upgrade."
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
impact:
action: Upgrade checkpoint checks to a post-quantum signature or proof, with a Shibarium change; new ECDSA keys do not help.
evidence_level: source
checks:
- id: source-recovery
  source: '0x269c0ebb7a39995db531ccd61d015e431530b87a'
  file: contracts/staking/stakeManager/StakeManager.sol
  lines: [513, 553]
  has: 'address signer = ECVerify.ecrecovery(voteHash, sigs[i]);'
  says: checkSignatures recovers ECDSA signers and counts active validators' stake
  for: [what, evidence-2, notes]
- id: source-threshold
  source: '0x269c0ebb7a39995db531ccd61d015e431530b87a'
  file: contracts/staking/stakeManager/StakeManager.sol
  line: 748
  has: 'require(signedStakePower >= currentTotalStake.mul(2).div(3).add(1), "2/3+1 non-majority!");'
  says: consensus requires two thirds of current stake plus one
  for: [what, evidence-2, notes]
- id: shib-manager
  call: '0x6aca26bfce7675ff71c734bf26c8c0ac4039a4fa'
  fn: getRoleMember(bytes32,uint256)(address)
  args: ['0x241ecf16d79d0f8dbfb92cbc07fe17840425976cf0667f022fe9877caa831b08', 0]
  is: '0x80cc222ea02f4334f67e9e55e7412fed62599004'
  says: the SHIB predicate's manager role is held by a different address
  for: [notes]
- id: shib-manager-count
  call: '0x6aca26bfce7675ff71c734bf26c8c0ac4039a4fa'
  fn: getRoleMemberCount(bytes32)(uint256)
  args: ['0x241ecf16d79d0f8dbfb92cbc07fe17840425976cf0667f022fe9877caa831b08']
  is: 1
  says: the SHIB predicate has one manager
  for: [notes]
- id: shib-rcm-denied
  call: '0x6aca26bfce7675ff71c734bf26c8c0ac4039a4fa'
  fn: hasRole(bytes32,address)(bool)
  args: ['0x241ecf16d79d0f8dbfb92cbc07fe17840425976cf0667f022fe9877caa831b08', '0x08c4b60fda8aa6239b7de7d165bcf6f1686cad82']
  is: false
  says: RootChainManager does not hold the SHIB predicate's manager role
  for: [notes]
- id: impl
  call: "0x65218a41fb92637254b4f8c97448d3df343a3064"
  fn: implementation()(address)
  is: "0x269c0ebb7a39995db531ccd61d015e431530b87a"
  says: the proxy runs implementation 0x269c...b87a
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
  says: RootChainManager names RootChain as its checkpoint manager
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
reviews:
- who: "skylenet:T-01a25bf2-fcf0-7683-b6fd-bf216e7c50ec, Z.ai GLM"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, cmd:python3 -I /home/user/glm-reader glm-5.3-flash-uncensored {prompt} {folder}: checkSignatures recovers ECDSA votes and requires 2/3+1 stake (StakeManager.sol:513,748); checkpoint tx, registry wiring and upgrade path all check out; PQ-17 card is a different issue"
  claims: "d5e02100af23b73dc7f6af594b18913472be1e41cd3d8f6f09466389a7d50684"
related: []
---

## What happens

Shibarium's stake manager counts ECDSA checkpoint votes by validator stake. A quantum computer that recovers a quorum's keys can forge those votes. A checkpoint exposes a current validator's key; the complete path from forged votes to withdrawal losses remains unestablished.

## Evidence

- A [checkpoint](https://etherscan.io/tx/0xa530c5f97cc67c51f329cecad9e0effbbe7332b808a9c849bd5c98fe7e483272) carries validator signatures; the first recovers by ECDSA to validator 2's signer, and the [code](https://etherscan.io/address/0x269c0ebb7a39995db531ccd61d015e431530b87a#code) has checkSignatures.
- [checkSignatures](https://etherscan.io/address/0x269c0ebb7a39995db531ccd61d015e431530b87a#code) counts active validators' signed stake and requires two thirds of total stake plus one.

## Reviewer notes

### Mechanism

RootChain reads Registry 0xf486...62bb (slot 6), which names this proxy. The now-available verified implementation's checkSignatures (513-583) recovers ECDSA signers and counts active stake; _increaseRewardAndAssertConsensus requires two thirds plus one (748). The first vote of tx 0xa530...3272 recovers validator 2's signer. Forging a quorum's keys defeats this signature check. The owner can replace the implementation, so the proposed fix requires an upgrade. Withdrawal consequences remain open. The earlier SHIB drain claim is withdrawn: RootChainManager lacks the sole MANAGER_ROLE of the SHIB predicate. BONE's proposed plasma exit path needs a complete check of its deployed guards before funds-loss can be asserted.

### Checks

- At block 26,588,000: implementation, owner upgrade simulated (succeeds; reverts NOT_OWNER for others), registry
  and RootChain wiring, RootChainManager's checkpoint manager and ERC-20 predicate, balances, validator set size.
- Value: the header is this proxy's own priced holdings ($0). BONE and SHIB in the predicates are named, not priced.
- Verified implementation source now establishes the stake threshold. The complete exposed quorum and BONE exit path are not established by the single recovered vote and balance getters.

### Questions

- Which exposed current validator keys form the required stake quorum, and do RootChain and the predicates share the same owner?
- Does a forged checkpoint suffice to pass every deployed BONE withdrawal guard? The finder supplied a release transaction, but a full proof-to-release check remains open.

### History

- 2026-12-09: found on issue 324 (foreign validator signatures checked on Ethereum) and filed at block 26,588,000.
- 2026-12-09: withdrew SHIB drain claim after manager-role reads contradicted it; left impact empty pending the BONE exit path and quorum.

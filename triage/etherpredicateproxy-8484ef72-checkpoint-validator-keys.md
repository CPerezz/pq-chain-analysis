---
id: etherpredicateproxy-8484ef72-checkpoint-validator-keys
format: 2
title: 'Polygon''s ether bridge pays exits signed by keys a quantum computer could forge'
status: candidate
severity: MEDIUM
justification: Forged checkpoint signatures prove fake exits that drain the locked ether; the fix is an upgrade by the Timelock.
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-10
block: 26598000
contract:
  address: "0x8484ef722627bf18ca5ae6bcf031c23e6e922b30"
  name: "EtherPredicateProxy"
  project: polygon
  label:
  code: verified
  code_url: https://etherscan.io/address/0x8484ef722627bf18ca5ae6bcf031c23e6e922b30#code
  proxy_of: '0xeb185ed8f664d105903ef434e5becd214a8ac874'
  copies: 1
  family:
  upgradeable: 'yes'
  admin: '0xcaf0aa768a3ae1297df20072419db8bb8b5c8cef'
value:
  usd: 123453875
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: Move checkpoint signatures to a post-quantum scheme through a Timelock upgrade, with validators registering new keys.
evidence_level: source
checks:
- id: impl
  call: '0x8484ef722627bf18ca5ae6bcf031c23e6e922b30'
  fn: implementation()(address)
  is: '0xeb185ed8f664d105903ef434e5becd214a8ac874'
  says: the proxy runs the predicate at 0xeb18
  for:
  - proxy_of
- id: owner
  call: '0x8484ef722627bf18ca5ae6bcf031c23e6e922b30'
  fn: proxyOwner()(address)
  is: '0xcaf0aa768a3ae1297df20072419db8bb8b5c8cef'
  says: the proxy's owner is Polygon's Timelock
  for:
  - upgradeable
  - admin
  - action
  - justification
  - evidence-3
- id: upgrade
  source: '0x8484ef722627bf18ca5ae6bcf031c23e6e922b30'
  file: EtherPredicateProxy.sol
  line: 122
  has: function updateImplementation(address _newProxyTo) public onlyProxyOwner {
  says: the proxy owner can replace the implementation
  for:
  - upgradeable
  - action
  - justification
- id: sm-ecdsa
  source: '0x1d9ee26f794676acf56bac9a479f766403d0f5cc'
  file: contracts/staking/stakeManager/StakeManager.sol
  line: 546
  has: address signer = ECVerify.ecrecovery(voteHash, sigs[i]);
  says: each checkpoint signature is recovered with ECDSA
  for:
  - what
  - evidence-1
  - justification
- id: sm-quorum
  source: '0x1d9ee26f794676acf56bac9a479f766403d0f5cc'
  file: contracts/staking/stakeManager/StakeManager.sol
  line: 766
  has: require(signedStakePower >= currentTotalStake.mul(2).div(3).add(1), "2/3+1 non-majority!");
  says: the signers must hold two thirds of the stake plus one
  for:
  - what
  - evidence-1
- id: rc-call
  source: '0x536c55cfe4892e581806e10b38dfe8083551bd03'
  file: RootChain.sol
  lines:
  - 869
  - 870
  has: uint256 _reward = stakeManager.checkSignatures(
  says: RootChain stores a checkpoint only after the stake manager checks its signatures
  for:
  - what
  - evidence-1
- id: rotate
  source: '0x1d9ee26f794676acf56bac9a479f766403d0f5cc'
  file: contracts/staking/stakeManager/StakeManager.sol
  line: 501
  has: function updateSigner(uint256 validatorId, bytes memory signerPubkey) public onlyStaker(validatorId) {
  says: validators rotate only to another secp256k1 public key
  for:
  - action
  - notes
- id: polygon
  ref: https://github.com/maticnetwork/static/blob/0a240ed4b4bc642f7c6ef18a35d8a7153c0d9cac/network/mainnet/v1/index.json
  says: Polygon's own deployment file lists this address and the checkpoint contracts
  for:
  - project

- id: manager
  call: '0x8484ef722627bf18ca5ae6bcf031c23e6e922b30'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x241ecf16d79d0f8dbfb92cbc07fe17840425976cf0667f022fe9877caa831b08'
  - '0xa0c68c638235ee32657e8f720a23cec1bfc77c77'
  is: 'true'
  says: the RootChainManager proxy holds the role that may call exitTokens
  for:
  - what
  - evidence-2
- id: managers
  call: '0x8484ef722627bf18ca5ae6bcf031c23e6e922b30'
  fn: getRoleMemberCount(bytes32)(uint256)
  args:
  - '0x241ecf16d79d0f8dbfb92cbc07fe17840425976cf0667f022fe9877caa831b08'
  is: '1'
  says: no other address holds that role
  for:
  - what
- id: pay
  source: '0xeb185ed8f664d105903ef434e5becd214a8ac874'
  file: EtherPredicate.sol
  line: 97
  has: '(bool success, /* bytes memory data */) = withdrawer.call{value: logRLPList[2].toUint()}("");'
  says: exitTokens sends the ether amount in the proven burn log to the withdrawer
  for:
  - what
  - evidence-2
  - whose
- id: exit
  source: '0xf0235dca8fb0d3999685724dcbb9dd00c5d62dfa'
  file: RootChainManager.sol
  line: 418
  has: _checkBlockMembershipInCheckpoint(
  says: RootChainManager.exit proves the burn's block into a checkpoint before it calls the predicate
  for:
  - what
  - evidence-2
- id: headers
  source: '0xf0235dca8fb0d3999685724dcbb9dd00c5d62dfa'
  file: RootChainManager.sol
  line: 507
  has: ') = _checkpointManager.headerBlocks(headerNumber);'
  says: the checkpoint roots come from the checkpoint manager
  for:
  - what
- id: cpm
  call: '0xa0c68c638235ee32657e8f720a23cec1bfc77c77'
  fn: checkpointManagerAddress()(address)
  is: '0x86e4dc95c7fbdbf52e33d563bbdb00823894c287'
  says: that checkpoint manager is Polygon's RootChain proxy
  for:
  - what
  - evidence-1
sources:
- who: "parithosh:01a257ba-645f"
  date: 2026-12-10
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a257ba-645f, Claude"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: exit, headers, cpm, manager and pay show exits proven into checkpoints that sm-ecdsa and sm-quorum accept pay out ether; owner and upgrade back the fix"
  claims: "b7f9ed95f11729540089bb89d7edd0abd998fcd8089279ccb5a84eff5b9cbafa"
related:
- stakemanagerproxy-5e3ef299-checkpoint-validator-keys
- erc20predicateproxy-40ec5b33-checkpoint-validator-keys
---

## What happens

This predicate holds the ether users bridge to Polygon PoS and pays it back on an exit proven against a checkpoint. Checkpoints pass when validators holding two thirds of the stake sign with ECDSA, so a quantum attacker who derives those keys can prove fake exits and take what it holds.

## Evidence

- [RootChain](https://etherscan.io/address/0x536c55cfe4892e581806e10b38dfe8083551bd03#code) stores a checkpoint once the [stake manager](https://etherscan.io/address/0x5e3ef299fddf15eaa0432e6e66473ace8c13d908#code) has recovered two thirds of the stake's signatures with ECDSA.
- [RootChainManager](https://etherscan.io/address/0xf0235dca8fb0d3999685724dcbb9dd00c5d62dfa#code) proves an exit into a checkpoint, then this [predicate](https://etherscan.io/address/0xeb185ed8f664d105903ef434e5becd214a8ac874#code) pays the amount to the withdrawer.
- The [proxy](https://etherscan.io/address/0x8484ef722627bf18ca5ae6bcf031c23e6e922b30#code) is owned by Polygon's [Timelock](https://etherscan.io/address/0xcaf0aa768a3ae1297df20072419db8bb8b5c8cef), which can replace its code.

## Reviewer notes

### Mechanism

RootChainManager.exit (proxy 0xa0c6…7c77) decodes the exit payload, checks the receipt proof against the block's receiptRoot, proves the block (number, time, txRoot, receiptRoot) into the header root RootChain stored for that checkpoint (_checkBlockMembershipInCheckpoint, headerBlocks), marks the exit processed, and calls exitTokens on the token's predicate with the burn log. EtherPredicate.exitTokens is only(MANAGER_ROLE), held by the RootChainManager proxy alone, and sends the logged amount of ether to the withdrawer. RootChain.submitCheckpoint is open to anyone and stores a header root after StakeManager.checkSignatures recovers each signature with ecrecover and finds two thirds of the stake plus one. Validators rotate only to another secp256k1 key (updateSigner). The predicate proxy, RootChainManager, RootChain and StakeManager proxies are all owned by the Timelock 0xcaf0…8cef, so a post-quantum checkpoint scheme is an upgrade plus new keys for every validator.

### Checks

- eth_getCode at block 26,598,000: 2,949 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,598,000: no answer
- Sourcify/Blockscout for 0x8484ef722627bf18ca5ae6bcf031c23e6e922b30: verified, name EtherPredicateProxy
- value at block 26,598,000: 83,162.93 ETH + 2 priced tokens = $123,453,875
- Value: the header's $123,453,875 is what this predicate holds at the block, nearly all of it ether; unpriced tokens are not counted.
- Not counted in activity: the predicate is called internally; the RootChainManager proxy had 17,403 successful transactions in the 90 days to the block (XATU).
- The checkpoint check itself is the stake manager's card (same pattern, MEDIUM); this card covers the ether it guards here. No card or review row on this address before.
- Rated MEDIUM as the stake manager: the fix is a Timelock upgrade plus validators registering new keys.

### History

- 2026-12-10: scaffolded by tools/new_finding.py at block 26598000.

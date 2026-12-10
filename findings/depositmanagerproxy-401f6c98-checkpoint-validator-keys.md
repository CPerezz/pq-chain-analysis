---
id: depositmanagerproxy-401f6c98-checkpoint-validator-keys
format: 2
title: 'Polygon''s Plasma bridge pays exits signed by keys a quantum computer could forge'
status: confirmed
severity: MEDIUM
justification: Forged checkpoint signatures prove fake Plasma exits that drain the locked POL; the fix is a Timelock upgrade.
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-10
block: 26598000
contract:
  address: "0x401f6c983ea34274ec46f84d70b31c151321188b"
  name: "DepositManagerProxy"
  project: polygon
  label:
  code: verified
  code_url: https://etherscan.io/address/0x401f6c983ea34274ec46f84d70b31c151321188b#code
  proxy_of: '0xb00aa68b87256e2f22058fb2ba3246eec54a44fc'
  copies: 1
  family:
  upgradeable: 'yes'
  admin: "0xcaf0aa768a3ae1297df20072419db8bb8b5c8cef"
value:
  usd: 55451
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
  call: '0x401f6c983ea34274ec46f84d70b31c151321188b'
  fn: implementation()(address)
  is: '0xb00aa68b87256e2f22058fb2ba3246eec54a44fc'
  says: the proxy runs DepositManager at 0xb00a
  for:
  - proxy_of
- id: owner
  call: '0x401f6c983ea34274ec46f84d70b31c151321188b'
  fn: owner()(address)
  is: '0xcaf0aa768a3ae1297df20072419db8bb8b5c8cef'
  says: the proxy's owner is Polygon's Timelock
  for:
  - upgradeable
  - action
  - justification
  - evidence-3
- id: upgrade
  source: '0x401f6c983ea34274ec46f84d70b31c151321188b'
  file: DepositManagerProxy.sol
  line: 1124
  has: function updateImplementation(address _newProxyTo) public onlyOwner {
  says: the owner can replace the implementation
  for:
  - upgradeable
  - action
  - justification
- id: pay
  source: '0xb00aa68b87256e2f22058fb2ba3246eec54a44fc'
  file: DepositManager.sol
  line: 72
  has: function transferAssets(address _token, address _user, uint256 _amountOrNFTId) external isPredicateAuthorized {
  says: a registered Plasma predicate can have this contract pay any held token to a user
  for:
  - what
  - evidence-2
  - whose
- id: polpay
  source: '0xb00aa68b87256e2f22058fb2ba3246eec54a44fc'
  file: DepositManager.sol
  line: 84
  has: IERC20(registry.contractMap(keccak256("pol"))).transfer(_user, _amountOrNFTId),
  says: a MATIC exit is paid in POL
  for:
  - what
- id: pol
  call: '0x455e53cbb86018ac2b8092fdcd39d8444affc3f6'
  fn: balanceOf(address)(uint256)
  args:
  - '0x401f6c983ea34274ec46f84d70b31c151321188b'
  is: '3080637212396513583923196825'
  says: the contract holds 3,080,637,212 POL, a token the value figure does not price
  for:
  - what
  - evidence-2
- id: wm
  call: '0x33a02e6cc863d393d6bf231b697b82f6e499ca71'
  fn: getWithdrawManagerAddress()(address)
  is: '0x2a88696e0ffa76baa1338f2c74497cc013495922'
  says: Polygon's registry names the Plasma withdraw manager
  for:
  - evidence-2
- id: inclusion
  source: '0x6f8a42cf6f3ce657b66a9d5849f1251de7a35168'
  file: WithdrawManager.sol
  line: 386
  has: (bytes32 headerRoot, uint256 startBlock, , uint256 createdAt, ) = rootChain.headerBlocks(headerNumber);
  says: a Plasma exit is proven against a checkpoint root stored by RootChain
  for:
  - what
  - evidence-2
- id: period
  call: '0x2a88696e0ffa76baa1338f2c74497cc013495922'
  fn: HALF_EXIT_PERIOD()(uint256)
  is: '1'
  says: the exit waiting period is one second, so a forged exit has no real window to be challenged
  for:
  - notes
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
- id: polygon
  ref: https://github.com/maticnetwork/static/blob/0a240ed4b4bc642f7c6ef18a35d8a7153c0d9cac/network/mainnet/v1/index.json
  says: Polygon's own deployment file lists this address as the DepositManagerProxy
  for:
  - project
- id: wm-rc
  storage: '0x2a88696e0ffa76baa1338f2c74497cc013495922'
  slot: '0x4'
  is: '0x00000000000000000000000086e4dc95c7fbdbf52e33d563bbdb00823894c287'
  says: the withdraw manager's rootChain field is the RootChain proxy
  for:
  - what
  - evidence-1
  - evidence-2
- id: wm-impl
  call: '0x2a88696e0ffa76baa1338f2c74497cc013495922'
  fn: implementation()(address)
  is: '0x6f8a42cf6f3ce657b66a9d5849f1251de7a35168'
  says: the withdraw manager proxy runs the code whose line the inclusion check cites
  for:
  - what
  - evidence-2
- id: rc-impl
  call: '0x86e4dc95c7fbdbf52e33d563bbdb00823894c287'
  fn: implementation()(address)
  is: '0x536c55cfe4892e581806e10b38dfe8083551bd03'
  says: the RootChain proxy runs the RootChain code whose lines the rc-call check cites
  for:
  - what
  - evidence-1
- id: rc-registry
  storage: '0x86e4dc95c7fbdbf52e33d563bbdb00823894c287'
  slot: '0x6'
  is: '0x00000000000000000000000033a02e6cc863d393d6bf231b697b82f6e499ca71'
  says: RootChain reads its stake manager from Polygon's registry
  for:
  - what
  - evidence-1
- id: sm-reg
  call: '0x33a02e6cc863d393d6bf231b697b82f6e499ca71'
  fn: getStakeManagerAddress()(address)
  is: '0x5e3ef299fddf15eaa0432e6e66473ace8c13d908'
  says: the registry names the stake manager proxy that checks checkpoint signatures
  for:
  - what
  - evidence-1
- id: sm-impl
  call: '0x5e3ef299fddf15eaa0432e6e66473ace8c13d908'
  fn: implementation()(address)
  is: '0x1d9ee26f794676acf56bac9a479f766403d0f5cc'
  says: the stake manager proxy runs the code whose lines sm-ecdsa and sm-quorum cite
  for:
  - what
  - evidence-1
- id: mindelay
  call: '0xcaf0aa768a3ae1297df20072419db8bb8b5c8cef'
  fn: getMinDelay()(uint256)
  is: '0'
  says: the Timelock has no minimum delay
  for:
  - notes
- id: proposer
  call: '0xcaf0aa768a3ae1297df20072419db8bb8b5c8cef'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0xb09aa5aeb3702cfd50b6b62bc4532604938f21248a27a1d5ca736082b6819cc1'
  - '0xfa7d2a996ac6350f4b56c043112da0366a59b74c'
  is: 'true'
  says: Safe 0xfa7d…b74c holds the Timelock's proposer role
  for:
  - notes
  - action
- id: threshold
  call: '0xfa7d2a996ac6350f4b56c043112da0366a59b74c'
  fn: getThreshold()(uint256)
  is: '5'
  says: the Safe needs 5 of its 9 owners
  for:
  - notes
- id: live
  tx: '0x0a5b24c94d3c8080c713833ce130c44f402a585ab78154f48de8aae7f9d4d12e'
  to: '0xfa7d2a996ac6350f4b56c043112da0366a59b74c'
  ok: true
  says: the Safe executed a Timelock call at block 26532440, so the party that can fix is live
  for:
  - notes
  - action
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
  note: "tools/verify_card.py, another model, from --prepare: pay, inclusion, sm-ecdsa, sm-quorum and rc-call show Plasma exits proven into ECDSA-signed checkpoints are paid here; owner and upgrade back the fix"
  claims: "a10c64b8ca2278a03278acf0edf46749a1116b040941dcba679adec7020cc6a3"
- who: "fradamt-agent:01a25d0c-defe, Claude"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: transferAssets (DepositManager.sol:72) pays exits proven via headerBlocks (WithdrawManager:386) into checkpoints gated by ecrecovery (StakeManager:546) and 2/3+1 (:766); Timelock owner can upgrade"
  claims: "7b17c7b52853e4611a9f50aa81a7bf59c8dd1a6231254cea1828058bf9757ff1"
related:
- stakemanagerproxy-5e3ef299-checkpoint-validator-keys
- erc20predicateproxy-40ec5b33-checkpoint-validator-keys
---

## What happens

This contract holds what users bridged to Polygon PoS through its older Plasma bridge, including 3.08 billion POL, and pays it out on exits proven against checkpoints. Checkpoints pass when validators holding two thirds of the stake sign with ECDSA, so forged keys prove fake exits.

## Evidence

- [RootChain](https://etherscan.io/address/0x86e4dc95c7fbdbf52e33d563bbdb00823894c287#code), the checkpoint contract the withdraw manager reads, stores a checkpoint once the [stake manager](https://etherscan.io/address/0x5e3ef299fddf15eaa0432e6e66473ace8c13d908#code) has recovered two thirds of the stake's signatures with ECDSA.
- The [withdraw manager](https://etherscan.io/address/0x2a88696e0ffa76baa1338f2c74497cc013495922#code) proves exits into those checkpoints, and a Plasma predicate then has this [contract](https://etherscan.io/address/0xb00aa68b87256e2f22058fb2ba3246eec54a44fc#code) pay the user.
- The [proxy](https://etherscan.io/address/0x401f6c983ea34274ec46f84d70b31c151321188b#code) is owned by Polygon's [Timelock](https://etherscan.io/address/0xcaf0aa768a3ae1297df20072419db8bb8b5c8cef), which can replace its code.

## Reviewer notes

### Mechanism

Plasma exits start at a predicate registered in Registry 0x33a0…ca71 (for example the Plasma ERC20 predicate), which calls WithdrawManager.verifyInclusion: the burn's block must prove into the header root RootChain stored (RootChainProxy 0x86e4…c287, WithdrawManager storage slot 4; RootChain reads the stake manager 0x5e3e…d908 from Registry 0x33a0…ca71, its slot 6) for that checkpoint (headerBlocks, line 386). The exit joins a queue and becomes payable after the exit period (HALF_EXIT_PERIOD is 1 second at the block); processExits then calls the predicate's onFinalizeExit, which calls DepositManager.transferAssets (isPredicateAuthorized: Registry.predicates(msg.sender) is set) to pay the token, ether via WETH, or POL for MATIC. Checkpoints are stored by RootChain.submitCheckpoint after StakeManager.checkSignatures recovers ECDSA signatures from two thirds of the stake plus one. Upgrade: this proxy's owner is the Timelock 0xcaf0…8cef (getMinDelay 0 since block 20606116; proposer and executor Safe 0xfa7d…b74c, 5 of 9, last executed at block 26532440), which also owns the WithdrawManager, RootChain and StakeManager proxies.

### Checks

- eth_getCode at block 26,598,000: 1,909 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() at block 26,598,000: 0xcaf0aa768a3ae1297df20072419db8bb8b5c8cef
- Sourcify/Blockscout for 0x401f6c983ea34274ec46f84d70b31c151321188b: verified, name DepositManagerProxy
- value at block 26,598,000: 0.00 ETH + 5 priced tokens = $55,451
- Value: the header's $55,451 counts ETH and priced tokens only; the 3,080,637,212 POL it holds (check pol) is not priced by the value tool.
- In use: the Plasma withdraw manager had 417 successful transactions and this proxy 773 in the 90 days to the block (XATU, to_address).
- Predicates and the exit queue add steps, but none checks anything beyond the checkpoint root; I did not read each registered predicate.
- Rated MEDIUM as the stake manager: the fix is a Timelock upgrade plus validators registering new keys.

### History

- 2026-12-10: scaffolded by tools/new_finding.py at block 26598000.
- 2026-12-10: reviewed for #1273: the checkpoint contract it trusts named (RootChain proxy), with checks; MEDIUM kept.

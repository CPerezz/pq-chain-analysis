---
id: etherflipraffletoken-a5d89423-fixed-gas-recovery
format: 2
title: EtherFlipRaffleToken's fixed 3,000-gas recovery stops every raffle draw for good
status: candidate
severity: CRITICAL
justification: The 3,000 gas is fixed in code, with no proxy, and every draw sets the Ledger proof and checks it
  in the callback.
category: breaks-at-activation
pattern: PQ-14
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa5d894237a8af64812953b1aee9e34f70800ce94'
  name: EtherFlipRaffleToken
  code: verified
  code_url: https://etherscan.io/address/0xa5d894237a8af64812953b1aee9e34f70800ce94#code
  copies: 4
  family: 93941d18ad05cecc9065126740fec48e
  upgradeable: 'no'
  admin: '0x165c74e3954817d007a2038bac8eaaed87c982fa'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
evidence_level: source
checks:
- id: gas
  source: '0xa5d894237a8af64812953b1aee9e34f70800ce94'
  file: EtherFlipRaffleToken.sol
  line: 1166
  has: ret := call(3000, 1, 0, size, 128, size, 32)
  says: the precompile gets a fixed 3,000 gas
  for:
  - evidence-1
  - justification
  - what
- id: ver
  source: '0xa5d894237a8af64812953b1aee9e34f70800ce94'
  file: EtherFlipRaffleToken.sol
  line: 1005
  has: if (address(keccak256(pubkey)) == signer) return true;
  says: a proof signature counts only when the recovery returns the expected key
  for:
  - what
- id: cb
  source: '0xa5d894237a8af64812953b1aee9e34f70800ce94'
  file: EtherFlipRaffleToken.sol
  line: 1298
  has: function __callback(bytes32 _queryId, string _result, bytes _proof) oraclizeAction {
  says: the oracle callback settles each draw
  for:
  - what
- id: skip
  source: '0xa5d894237a8af64812953b1aee9e34f70800ce94'
  file: EtherFlipRaffleToken.sol
  lines:
  - 1299
  - 1300
  has: ProofFailed(true);
  says: a failed Ledger proof only logs ProofFailed
  for:
  - evidence-2
  - justification
  - what
- id: pay
  source: '0xa5d894237a8af64812953b1aee9e34f70800ce94'
  file: EtherFlipRaffleToken.sol
  line: 1304
  has: raffleTokenReward.transfer(raffleAddress[winningNumber], raffleRewardAmount);
  says: only a passed proof pays the winner
  for:
  - evidence-2
  - what
- id: setproof
  source: '0xa5d894237a8af64812953b1aee9e34f70800ce94'
  file: EtherFlipRaffleToken.sol
  line: 1310
  has: oraclize_setProof(proofType_Ledger);
  says: every draw asks for a Ledger proof
  for:
  - justification
- id: fallback
  source: '0xa5d894237a8af64812953b1aee9e34f70800ce94'
  file: EtherFlipRaffleToken.sol
  line: 1271
  has: if (msg.sender != owner) { revert(); }
  says: only the owner can send ETH in
  for:
  - notes
- id: cbfail
  call: '0xa5d894237a8af64812953b1aee9e34f70800ce94'
  fn: __callback(bytes32,string,bytes)()
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  - x
  - '0x00'
  from: '0x0000000000000000000000000000000000000000'
  is: ''
  says: a callback with a failing proof returns without reverting
  for:
  - notes
- id: owner
  call: '0xa5d894237a8af64812953b1aee9e34f70800ce94'
  fn: owner()(address)
  is: '0x165c74e3954817d007a2038bac8eaaed87c982fa'
  says: the owner
  for:
  - notes
- id: ownercode
  code: '0x165c74e3954817d007a2038bac8eaaed87c982fa'
  is: empty
  says: the owner is an account with no code
  for:
  - notes
- id: ownernonce
  nonce: '0x165c74e3954817d007a2038bac8eaaed87c982fa'
  is: 228
  says: the owner has sent transactions
  for:
  - notes
- id: mrx
  call: '0xa5d894237a8af64812953b1aee9e34f70800ce94'
  fn: manualRaffle()()
  from: '0x0000000000000000000000000000000000000001'
  reverts: true
  says: anyone else is refused
  for:
  - notes
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xa5d894237a8af64812953b1aee9e34f70800ce94'
  is: '0'
  says: ETH held at the block
  for:
  - notes
- id: rt
  call: '0xa5d894237a8af64812953b1aee9e34f70800ce94'
  fn: refundTransfer(address,uint256)()
  args:
  - '0x165c74e3954817d007a2038bac8eaaed87c982fa'
  - '0'
  from: '0x165c74e3954817d007a2038bac8eaaed87c982fa'
  is: ''
  says: the owner can send the whole balance out (simulated)
  for:
  - notes
- id: rtx
  call: '0xa5d894237a8af64812953b1aee9e34f70800ce94'
  fn: refundTransfer(address,uint256)()
  args:
  - '0x165c74e3954817d007a2038bac8eaaed87c982fa'
  - '0'
  from: '0x0000000000000000000000000000000000000001'
  reverts: true
  says: anyone else is refused
  for:
  - notes
- id: prize
  call: '0xc997d07b0bc607b6d1bcb6fb9d4a5579c466c3e5'
  fn: balanceOf(address)(uint256)
  args:
  - '0xa5d894237a8af64812953b1aee9e34f70800ce94'
  is: 0
  says: the contract holds none of the prize token
  for:
  - notes
- id: setef
  call: '0xa5d894237a8af64812953b1aee9e34f70800ce94'
  fn: setEFContract(address,address,uint256)()
  args:
  - '0xe5a04d98538231b0fab9aba60cd73ce4ff3039df'
  - '0xc997d07b0bc607b6d1bcb6fb9d4a5579c466c3e5'
  - '0'
  from: '0x165c74e3954817d007a2038bac8eaaed87c982fa'
  is: ''
  says: the owner can change the prize token and amount (simulated)
  for:
  - notes
- id: no-proxy
  storage: '0xa5d894237a8af64812953b1aee9e34f70800ce94'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty
  for:
  - justification
- id: resolver
  call: '0x1d3b2638a7cc9f2cb3d298a3da7a90b67e5506ed'
  fn: getAddress()(address)
  is: '0x3dbdc81a6edc94c720b0b88fb65dbd7e395fdcf6'
  says: the mainnet Provable resolver names connector 0x3dbd...fcf6
  for:
  - what
- id: unreg
  call: '0x3dbdc81a6edc94c720b0b88fb65dbd7e395fdcf6'
  fn: cbAddress()(address)
  from: '0x26588a9301b0428d95e6fc3a5024fce8bec12d51'
  is: '0x0000000000000000000000000000000000000000'
  says: Provable's historical callback sender, which answered this contract, is not a registered callback address
    at the block
  for:
  - what
- id: s2unreg
  call: '0x3dbdc81a6edc94c720b0b88fb65dbd7e395fdcf6'
  fn: cbAddress()(address)
  from: '0x000042425e06b0b1e8e20a811c91d6864608324b'
  is: '0x0000000000000000000000000000000000000000'
  says: the second known sender is not registered either
  for:
  - what
- id: connadmin
  storage: '0x3dbdc81a6edc94c720b0b88fb65dbd7e395fdcf6'
  slot: '0x3'
  is: '0x000000000000000000000000a35fe1bcfde297a328dd4ef0bc902fb1ca7661cb'
  says: the connector's admin is 0xa35f...61cb
  for:
  - what
- id: admincode
  code: '0xa35fe1bcfde297a328dd4ef0bc902fb1ca7661cb'
  is: empty
  says: the admin is an account with no code, which can still register a callback sender
  for:
  - what
- id: addcb
  selector: '0x3dbdc81a6edc94c720b0b88fb65dbd7e395fdcf6'
  fn: addCbAddress(address,bytes1)
  says: the connector has addCbAddress, the admin's way to register a callback sender
  for:
  - what
- id: snonce
  nonce: '0x26588a9301b0428d95e6fc3a5024fce8bec12d51'
  is: 584553
  says: the first known sender's transaction count at the block
  for:
  - what
- id: snonce12m
  nonce: '0x26588a9301b0428d95e6fc3a5024fce8bec12d51'
  is: 584553
  at: 12000000
  says: the same count at block 12,000,000
  for:
  - what
- id: s2nonce
  nonce: '0x000042425e06b0b1e8e20a811c91d6864608324b'
  is: 63426
  says: the second known sender's transaction count at the block
  for:
  - what
- id: s2nonce13m
  nonce: '0x000042425e06b0b1e8e20a811c91d6864608324b'
  is: 63418
  at: 13000000
  says: the second sender's count at block 13,000,000 (2021-08-10)
  for:
  - what
- id: s2nonce14m
  nonce: '0x000042425e06b0b1e8e20a811c91d6864608324b'
  is: 63426
  at: 14000000
  says: 'unchanged since block 14,000,000 (2022-01-13): silent since early 2022'
  for:
  - what
- id: entries
  call: '0xa5d894237a8af64812953b1aee9e34f70800ce94'
  fn: numberInRaffle()(uint256)
  is: '0'
  says: no raffle entry waits for a draw
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: HIGH
reviews: []
related:
- etherflipraffletoken-2948002e-fixed-gas-recovery
---

## What happens

Raffle draws settle in a Provable callback whose proof check gives ecrecover a fixed 3,000 gas; under EIP-8151 every draw fails. No entry waits here. Provable's two known callback senders, silent since early 2022, are not registered today; its admin can register one.

## Evidence

- [safer_ecrecover](https://etherscan.io/address/0xa5d894237a8af64812953b1aee9e34f70800ce94#code) calls the precompile with a fixed 3,000 gas.
- [__callback](https://etherscan.io/address/0xa5d894237a8af64812953b1aee9e34f70800ce94#code) only logs ProofFailed when the Ledger proof fails; only a passed proof picks and pays a winner.

## Reviewer notes

### Mechanism

The same runtime code as 0x2948002e609e5b5e286b91f1d47bb924c4274b69 (code hash 0x3fa6e1ba03b68b947b7756c7e0476191aa6d38c052be05bd51f359a883dda02a), whose card (etherflipraffletoken-2948002e-fixed-gas-recovery) gives the path through the code. 30 of that card's 31 checks are kept here.

### Checks

- Header facts: this address alone, at block 26,438,999; 4 addresses run this code.
- Asked here: every check of the reviewed card, with this address in place of that card's, and its own owner and balance where the card reads them. Kept: the checks that give the reviewed card's answer here.
- Calls to it (transactions with a call, static call or call code to this address): 0 in the 90 days to the block (blocks 25,791,000 to 26,438,999); none since block 18,664,000 (2023-11-27), where the traces read begin.
- Written by script from the reviewed card of the same code: the reasoning is that card's; a sentence, a bullet, the action or whose money it is was dropped wherever a check it rests on answers differently here. No author or refuter read this address.

### Questions

- Not carried over from the card of 0x2948002e609e5b5e286b91f1d47bb924c4274b69, because this address answers differently: the reviewed address's own state in What happens, the action, whose money it is. What holds here in their place?
- There: 237 raffle entries wait for a draw. Here the same read gives 0.
- There: the owner can still start a draw (simulated). Here the same read gives reverted (eth_call: {'code': 3, 'message': 'execution reverted', 'data': '0x'}).
- There: ETH held at the block. Here the same read gives 0.

### History

- 2026-11-19: reported by study eip-8151-impact, as one of the 4 addresses that run this code.
- 2026-12-07: written by script from the card of 0x2948002e609e5b5e286b91f1d47bb924c4274b69.

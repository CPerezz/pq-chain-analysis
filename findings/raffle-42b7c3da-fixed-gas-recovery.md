---
id: raffle-42b7c3da-fixed-gas-recovery
format: 2
title: Raffle's fixed 3,000-gas recovery stops every winner draw for good
status: candidate
severity: CRITICAL
justification: The 3,000 gas is a literal in code, with no proxy, and the Ledger proof type is set only in the constructor.
category: breaks-at-activation
pattern: PQ-14
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x42b7c3dae45084fe3983725a70ec01ff4c05efed'
  name: Raffle
  code: verified
  code_url: https://etherscan.io/address/0x42b7c3dae45084fe3983725a70ec01ff4c05efed#code
  copies: 2
  family: 88ea0504a7301a2bfd5e1fdafb4d51ed
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
evidence_level: source
checks:
- id: gas
  source: '0x42b7c3dae45084fe3983725a70ec01ff4c05efed'
  file: Raffle.sol
  line: 998
  has: ret := call(3000, 1, 0, size, 128, size, 32)
  says: the precompile gets a fixed 3,000 gas
  for:
  - evidence-1
  - justification
  - what
- id: ver
  source: '0x42b7c3dae45084fe3983725a70ec01ff4c05efed'
  file: Raffle.sol
  line: 837
  has: if (address(keccak256(pubkey)) == signer) return true;
  says: a proof signature counts only when the recovery returns the expected key
  for:
  - what
- id: key
  source: '0x42b7c3dae45084fe3983725a70ec01ff4c05efed'
  file: Raffle.sol
  line: 874
  has: sigok = verifySig(sha256(tosign3), sig3, LEDGERKEY);
  says: the fixed Ledger key is checked through the same recovery call
  for:
  - notes
- id: setproof
  source: '0x42b7c3dae45084fe3983725a70ec01ff4c05efed'
  file: Raffle.sol
  line: 1126
  has: oraclize_setProof(proofType_Ledger);
  says: the Ledger proof type is set once, in the constructor
  for:
  - justification
- id: cbsender
  source: '0x42b7c3dae45084fe3983725a70ec01ff4c05efed'
  file: Raffle.sol
  line: 1508
  has: require(msg.sender == oraclize_cbAddress());
  says: only Provable's callback sender can answer
  for:
  - what
- id: pass
  source: '0x42b7c3dae45084fe3983725a70ec01ff4c05efed'
  file: Raffle.sol
  line: 1516
  has: else if (oraclize_randomDS_proofVerify__returnCode(_queryId, _result, _proof) == 0)
  says: a winner is picked only when the Ledger proof passes
  for:
  - evidence-2
  - what
- id: pick
  source: '0x42b7c3dae45084fe3983725a70ec01ff4c05efed'
  file: Raffle.sol
  line: 1518
  has: _selectWinner(uint(keccak256(_result)));
  says: the passed proof's result picks the winner
  for:
  - what
- id: retry
  source: '0x42b7c3dae45084fe3983725a70ec01ff4c05efed'
  file: Raffle.sol
  line: 1522
  has: _oraclizeQueueWinner(true);
  says: a failed proof sends a new random query
  for:
  - evidence-2
- id: retrymax
  source: '0x42b7c3dae45084fe3983725a70ec01ff4c05efed'
  file: Raffle.sol
  line: 1520
  has: else if (currentRandomizerAttempt < RANDOMIZER_RETRY_COUNT) // verification failed, attempt to restart
  says: at most three retries
  for:
  - evidence-2
- id: stop
  source: '0x42b7c3dae45084fe3983725a70ec01ff4c05efed'
  file: Raffle.sol
  line: 1526
  has: running = false;
  says: after the retries the raffle stops
  for:
  - evidence-2
- id: destroy
  source: '0x42b7c3dae45084fe3983725a70ec01ff4c05efed'
  file: Raffle.sol
  line: 1133
  has: _abortAllRounds();
  says: destroyContract first refunds every entry
  for:
  - notes
- id: refund
  source: '0x42b7c3dae45084fe3983725a70ec01ff4c05efed'
  file: Raffle.sol
  line: 1333
  has: playerAddress.transfer(amount);
  says: the abort sends each entry back to its player
  for:
  - notes
- id: selfd
  source: '0x42b7c3dae45084fe3983725a70ec01ff4c05efed'
  file: Raffle.sol
  line: 1134
  has: selfdestruct(owner);
  says: then sends the rest of the balance to the owner
  for:
  - notes
- id: running
  call: '0x42b7c3dae45084fe3983725a70ec01ff4c05efed'
  fn: isRunning()(bool)
  is: false
  says: the raffle is stopped at the block
  for:
  - what
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x42b7c3dae45084fe3983725a70ec01ff4c05efed'
  is: '1260247347200'
  says: ETH held at the block
  for:
  - notes
- id: owner
  storage: '0x42b7c3dae45084fe3983725a70ec01ff4c05efed'
  slot: '0x5'
  is: '0x0000000000000000000000002debcc06a6914a0dc75afa5925ef7a1cd7a984ce'
  says: the owner (slot 5, set in the constructor)
  for:
  - notes
- id: ownercode
  code: '0x2debcc06a6914a0dc75afa5925ef7a1cd7a984ce'
  is: empty
  says: the owner is an account with no code
  for:
  - notes
- id: ownernonce
  nonce: '0x2debcc06a6914a0dc75afa5925ef7a1cd7a984ce'
  is: 134
  says: the owner has sent transactions
  for:
  - notes
- id: destroyok
  call: '0x42b7c3dae45084fe3983725a70ec01ff4c05efed'
  fn: destroyContract()()
  from: '0x2debcc06a6914a0dc75afa5925ef7a1cd7a984ce'
  is: ''
  says: a simulated destroyContract from the owner succeeds
  for:
  - notes
- id: destroyx
  call: '0x42b7c3dae45084fe3983725a70ec01ff4c05efed'
  fn: destroyContract()()
  from: '0x0000000000000000000000000000000000000001'
  reverts: true
  says: anyone else is refused
  for:
  - notes
- id: no-proxy
  storage: '0x42b7c3dae45084fe3983725a70ec01ff4c05efed'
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
  says: Provable's historical callback sender is not a registered callback address at the block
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
- id: total
  call: '0x42b7c3dae45084fe3983725a70ec01ff4c05efed'
  fn: getCurrentRoundTotal()(uint256)
  is: '0'
  says: nothing is entered in the current round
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
- raffle-436f46e5-fixed-gas-recovery
---

## What happens

Raffle picks winners in a Provable callback whose proof check gives ecrecover a fixed 3,000 gas; under EIP-8151 no draw passes. It is stopped, and its current round is empty. Provable's two known callback senders, silent since early 2022, are not registered today; its admin can register one.

## Evidence

- [safer_ecrecover](https://etherscan.io/address/0x42b7c3dae45084fe3983725a70ec01ff4c05efed#code) calls the precompile with a fixed 3,000 gas.
- [__callback](https://etherscan.io/address/0x42b7c3dae45084fe3983725a70ec01ff4c05efed#code) picks a winner only when the Ledger proof passes; a failed proof queries again, at most three times, then stops the raffle.

## Reviewer notes

### Mechanism

The same runtime code as 0x436f46e5704121bfb0f98e01b30e84eb5969720b (code hash 0x8e72e8e6ecc7d04f18837107e9ec4178736e4eaaf4627b6aed74a72dc63ea434), whose card (raffle-436f46e5-fixed-gas-recovery) gives the path through the code. 33 of that card's 37 checks are kept here.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Asked here: every check of the reviewed card, with this address in place of that card's, and its own owner and balance where the card reads them. Kept: the checks that give the reviewed card's answer here.
- Calls to it (transactions with a call, static call or call code to this address): 0 in the 90 days to the block (blocks 25,791,000 to 26,438,999); none since block 18,664,000 (2023-11-27), where the traces read begin.
- Written by script from the reviewed card of the same code: the reasoning is that card's; a sentence, a bullet, the action or whose money it is was dropped wherever a check it rests on answers differently here. No author or refuter read this address.

### Questions

- Not carried over from the card of 0x436f46e5704121bfb0f98e01b30e84eb5969720b, because this address answers differently: the reviewed address's own state in What happens, the action, whose money it is. What holds here in their place?
- There: the current round waits for its winner draw. Here the same read gives False.
- There: 0.001 ETH is entered in the current round. Here the same read gives 0.
- There: the entry is player 0x802e...8dd3's. Here the same read gives 0.
- There: the owner's booked funds for oracle fees. Here the same read gives 1460000000000000.
- There: a past Provable callback to this raffle. Here the same read gives block 5,297,015, to 0x436f46e5704121bfb0f98e01b30e84eb5969720b, succeeded.

### History

- 2026-11-19: reported by study eip-8151-impact, as one of the 2 addresses that run this code.
- 2026-12-07: written by script from the card of 0x436f46e5704121bfb0f98e01b30e84eb5969720b.

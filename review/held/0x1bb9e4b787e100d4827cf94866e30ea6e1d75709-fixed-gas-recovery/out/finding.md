---
id: ethlottery-1bb9e4b7-fixed-gas-recovery
format: 2
title: EthLottery's fixed 3,000-gas recovery stops every draw for good
status: confirmed
severity: CRITICAL
justification: The 3,000 gas given to the signature check is fixed in code, with no proxy or upgrade path.
category: breaks-at-activation
pattern: PQ-14
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1bb9e4b787e100d4827cf94866e30ea6e1d75709'
  name: EthLottery
  code: verified
  code_url: https://etherscan.io/address/0x1bb9e4b787e100d4827cf94866e30ea6e1d75709#code
  copies: 1
  upgradeable: 'no'
  admin: '0x15535be9d9f7dfe419630794b0fc62eb6a1d452d'
value:
  usd: 42
  whose: operator
  basis: held
activity:
  txs_90d: 1
impact: funds-locked
evidence_level: source
checks:
- id: gas
  source: '0x1bb9e4b787e100d4827cf94866e30ea6e1d75709'
  file: EthLottery.sol
  line: 983
  has: ret := call(3000, 1, 0, size, 128, size, 32)
  says: the precompile gets a fixed 3,000 gas
  for:
  - evidence-1
  - justification
  - what
- id: ver
  source: '0x1bb9e4b787e100d4827cf94866e30ea6e1d75709'
  file: EthLottery.sol
  line: 814
  has: if (address(sha3(pubkey)) == signer) return true;
  says: a proof signature counts only when the recovery returns the expected key
  for:
  - what
- id: cb
  source: '0x1bb9e4b787e100d4827cf94866e30ea6e1d75709'
  file: EthLottery.sol
  line: 1190
  has: function __callback(bytes32 queryId, string result, bytes proof) public {
  says: the oracle callback runs the draw
  for:
  - what
- id: revert
  source: '0x1bb9e4b787e100d4827cf94866e30ea6e1d75709'
  file: EthLottery.sol
  line: 1193
  has: require(oraclize_randomDS_proofVerify__returnCode(queryId, result, proof) == 0);
  says: a failed proof reverts the whole callback
  for:
  - evidence-2
  - what
- id: prize
  source: '0x1bb9e4b787e100d4827cf94866e30ea6e1d75709'
  file: EthLottery.sol
  line: 1211
  has: pendingWithdrawals[winner] +=
  says: the prize is credited only in the callback
  for:
  - what
- id: withdraw
  source: '0x1bb9e4b787e100d4827cf94866e30ea6e1d75709'
  file: EthLottery.sol
  line: 1056
  has: uint amount = pendingWithdrawals[msg.sender];
  says: withdraw pays only credited amounts
  for:
  - evidence-2
- id: lottery
  call: '0x1bb9e4b787e100d4827cf94866e30ea6e1d75709'
  fn: getLotteryDetails(uint16)(uint8,uint256,uint16,uint16,address,address,uint16[],address[])
  args:
  - 1
  is:
  - 8
  - '5000000000000000'
  - 100
  - 0
  - '0x0000000000000000000000000000000000000000'
  - '0x0000000000000000000000000000000000000000'
  - - 16
    - 41
    - 99
    - 95
    - 47
  - - '0x8ddc6dc29f7283abe6cf7dd7825de49b30914b25'
    - '0x8ddc6dc29f7283abe6cf7dd7825de49b30914b25'
    - '0x8ddc6dc29f7283abe6cf7dd7825de49b30914b25'
    - '0x8ddc6dc29f7283abe6cf7dd7825de49b30914b25'
    - '0x8ddc6dc29f7283abe6cf7dd7825de49b30914b25'
  says: 'lottery 1: 5 of 100 tickets sold at 0.005 ETH, all to 0x8ddc...4b25, no winner'
  for:
  - what
  - whose
- id: oldowner
  call: '0x1bb9e4b787e100d4827cf94866e30ea6e1d75709'
  fn: owner()(address)
  is: '0x8ddc6dc29f7283abe6cf7dd7825de49b30914b25'
  at: 25869459
  says: the ticket buyer was the contract's owner until block 25,869,460
  for:
  - whose
- id: handover
  tx: '0xe6bc9776b7909d6e615f90b3a80ea58ca5442664ddb053da4ecb8987b9dc7ad8'
  to: '0x8ddc6dc29f7283abe6cf7dd7825de49b30914b25'
  ok: true
  says: the old owner's account called changeOwner to hand the contract to 0x1553...452d
  for:
  - whose
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x1bb9e4b787e100d4827cf94866e30ea6e1d75709'
  is: '23000000000000000'
  says: the contract holds 0.023 ETH
  for:
  - what
  - whose
- id: no-proxy
  storage: '0x1bb9e4b787e100d4827cf94866e30ea6e1d75709'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty
  for:
  - justification
- id: o1a
  nonce: '0x26588a9301b0428d95e6fc3a5024fce8bec12d51'
  is: 584553
  at: 12000000
  says: Oraclize sender nonce in 2021
  for:
  - what
- id: o1b
  nonce: '0x26588a9301b0428d95e6fc3a5024fce8bec12d51'
  is: 584553
  says: unchanged at the block
  for:
  - what
- id: o2a
  nonce: '0x000042425e06b0b1e8e20a811c91d6864608324b'
  is: 63418
  at: 13000000
  says: second sender in August 2021
  for:
  - what
- id: o2b
  nonce: '0x000042425e06b0b1e8e20a811c91d6864608324b'
  is: 63426
  at: 14000000
  says: second sender in January 2022
  for:
  - what
- id: o2c
  nonce: '0x000042425e06b0b1e8e20a811c91d6864608324b'
  is: 63426
  says: unchanged since January 2022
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
related: []
---

## What happens

EthLottery credits the prize only from an Oraclize callback whose proof is checked by signature recovery. That recovery gets a fixed 3,000 gas, so under EIP-8151 every proof fails and lottery 1's 0.023 ETH stays locked. The oracle's known senders have sent nothing since January 2022.

## Evidence

- [safer_ecrecover](https://etherscan.io/address/0x1bb9e4b787e100d4827cf94866e30ea6e1d75709#code) calls the precompile with a fixed 3,000 gas.
- [__callback](https://etherscan.io/address/0x1bb9e4b787e100d4827cf94866e30ea6e1d75709#code) reverts on a failed proof; withdraw pays only credited amounts.

## Reviewer notes

### Mechanism

purchaseTicket takes the ticket price (line 1140) and credits the owner's cut to pendingWithdrawals (line 1159). finalizeLottery, open to anyone once every ticket is sold (line 1170), asks Oraclize for a random number. __callback (line 1190) requires the Oraclize sender and requires oraclize_randomDS_proofVerify__returnCode to return 0 (line 1193); only then does it set the winner and credit the prize to pendingWithdrawals (line 1211). The proof check recovers the Ledger proof's signatures through verifySig (line 814 compares the recovered address with the key), which calls safer_ecrecover: call(3000, 1, ...) at line 983, a constant 3,000 gas. Under EIP-8151 a recovery costs up to 6,100 gas, so every __callback reverts. withdraw (line 1056) pays only pendingWithdrawals. At block 26,438,999 lottery 1 has 5 of 100 tickets sold at 0.005 ETH and no winner; the contract holds 0.023 ETH, the owner's 8% cut already withdrawn. All five tickets belong to 0x8ddc...4b25, which was the contract's owner until it handed ownership to 0x1553...452d at block 25,869,460, so the money held is the operator's own.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an owner path out: changeOwner only moves ownership, initLottery needs a winner for the current lottery (line 1102), and withdraw pays pendingWithdrawals, where the owner's is 0.
- Ruled out: an update path for the gas: the contract is no proxy, and the gas is a literal in safer_ecrecover.
- Ruled out: the fixed Ledger key: it is checked through the same fixed-gas call (line 851), so it adds nothing beside this card.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.

---
id: hexlotto-b9b2c647-fixed-gas-recovery
format: 2
title: HexLotto's fixed 3,000-gas recovery stops every prize draw for good
status: confirmed
severity: CRITICAL
justification: The 3,000 gas to the precompile is fixed in code, with no proxy or upgrade path.
category: breaks-at-activation
pattern: PQ-14
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb9b2c64757fdc01a66f528dfa8e4b31a15a0ae24'
  name: HexLotto
  code: verified
  code_url: https://etherscan.io/address/0xb9b2c64757fdc01a66f528dfa8e4b31a15a0ae24#code
  copies: 1
  upgradeable: 'no'
  admin: '0x285ee70ca0caa154f1fb3c2002e9876e2057b98d'
value:
  usd: 13
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: funds-locked
action: Trigger finishYearly, and after lowering the minimum pot, finishThreeYearly, before EIP-8151 activates.
evidence_level: source
checks:
- id: gas
  source: '0xb9b2c64757fdc01a66f528dfa8e4b31a15a0ae24'
  file: HexLotto.sol
  line: 1274
  has: ret := call(3000, 1, 0, size, 128, size, 32)
  says: the precompile gets a fixed 3,000 gas
  for:
  - evidence-1
  - justification
  - what
- id: ver
  source: '0xb9b2c64757fdc01a66f528dfa8e4b31a15a0ae24'
  file: HexLotto.sol
  lines:
  - 1139
  - 1144
  has: (address(uint160(uint256(keccak256(_pubkey)))) == signer)
  says: a proof signature counts only when the recovery returns the expected key
  for:
  - what
- id: cb
  source: '0xb9b2c64757fdc01a66f528dfa8e4b31a15a0ae24'
  file: HexLotto.sol
  line: 2120
  has: require(msg.sender == provable_cbAddress());
  says: the draw is completed only by the oracle's callback
  for:
  - what
- id: revert
  source: '0xb9b2c64757fdc01a66f528dfa8e4b31a15a0ae24'
  file: HexLotto.sol
  line: 2129
  has: revert("Proof verification failed.");
  says: a failed proof reverts the whole callback
  for:
  - evidence-2
  - what
- id: pay-y
  source: '0xb9b2c64757fdc01a66f528dfa8e4b31a15a0ae24'
  file: HexLotto.sol
  line: 2069
  has: require(ERC20(token).transfer(yearlyWinner, prizeAmount), "Transfer failed");
  says: the yearly pot is paid to a winner
  for:
  - evidence-2
  - what
- id: pay-3
  source: '0xb9b2c64757fdc01a66f528dfa8e4b31a15a0ae24'
  file: HexLotto.sol
  line: 2101
  has: require(ERC20(token).transfer(threeYearlyWinner, threeYearlyPot), "Transfer failed");
  says: the three-yearly pot is paid to a winner
  for:
  - evidence-2
  - what
- id: entry
  source: '0xb9b2c64757fdc01a66f528dfa8e4b31a15a0ae24'
  file: HexLotto.sol
  lines:
  - 1805
  - 1806
  has: threeYearlyPot += quantities[5];
  says: the pots are filled from players' ticket purchases
  for:
  - whose
- id: pots-y
  source: '0xb9b2c64757fdc01a66f528dfa8e4b31a15a0ae24'
  file: HexLotto.sol
  line: 1826
  has: require(ERC20(token).transferFrom(msg.sender, address(this), quantity), "Transfer failed.");
  says: a ticket buyer pays HEX into the contract
  for:
  - whose
- id: pots-3
  source: '0xb9b2c64757fdc01a66f528dfa8e4b31a15a0ae24'
  file: HexLotto.sol
  line: 1805
  has: yearlyPot += quantities[4];
  says: the yearly pot takes a share of each purchase
  for:
  - whose
- id: yp
  call: '0xb9b2c64757fdc01a66f528dfa8e4b31a15a0ae24'
  fn: yearlyPot()(uint256)
  is: '3780000000000'
  says: 'yearly pot: 37,800 HEX'
  for:
  - action
  - what
  - whose
- id: tp
  call: '0xb9b2c64757fdc01a66f528dfa8e4b31a15a0ae24'
  fn: threeYearlyPot()(uint256)
  is: '945000000000'
  says: 'three-yearly pot: 9,450 HEX'
  for:
  - action
  - what
  - whose
- id: h2
  call: '0xb9b2c64757fdc01a66f528dfa8e4b31a15a0ae24'
  fn: hex2amount()(uint256)
  is: '945000000000'
  says: 'HEX2 share: 9,450 HEX'
  for:
  - whose
- id: hexbal
  call: '0x2b591e99afe9f32eaa6214f7b7629768c40eeb39'
  fn: balanceOf(address)(uint256)
  args:
  - '0xb9b2c64757fdc01a66f528dfa8e4b31a15a0ae24'
  is: '5670000000000'
  says: the contract holds 56,700 HEX, the pots plus the HEX2 share
  for:
  - whose
- id: fy
  source: '0xb9b2c64757fdc01a66f528dfa8e4b31a15a0ae24'
  file: HexLotto.sol
  lines:
  - 2052
  - 2058
  has: provableRandomNumber(4);
  says: anyone can start the yearly draw once its conditions hold
  for:
  - action
- id: f3
  source: '0xb9b2c64757fdc01a66f528dfa8e4b31a15a0ae24'
  file: HexLotto.sol
  lines:
  - 2085
  - 2090
  has: require(threeYearlyPot >  minimumPotAmount, "3 yearly pot needs to be higher before game can finish");
  says: the three-yearly draw needs its pot above the minimum
  for:
  - action
- id: setmin
  source: '0xb9b2c64757fdc01a66f528dfa8e4b31a15a0ae24'
  file: HexLotto.sol
  lines:
  - 1738
  - 1740
  has: minimumPotAmount = amount;
  says: the owner sets the minimum pot
  for:
  - action
- id: minpot
  call: '0xb9b2c64757fdc01a66f528dfa8e4b31a15a0ae24'
  fn: minimumPotAmount()(uint256)
  is: '2550000000000'
  says: 'minimum pot: 25,500 HEX'
  for:
  - action
- id: owner
  call: '0xb9b2c64757fdc01a66f528dfa8e4b31a15a0ae24'
  fn: owner()(address)
  is: '0x285ee70ca0caa154f1fb3c2002e9876e2057b98d'
  says: the owner
  for:
  - action
- id: owner-eoa
  code: '0x285ee70ca0caa154f1fb3c2002e9876e2057b98d'
  is: empty
  says: the owner is a key without code
  for:
  - action
- id: owner-nonce
  nonce: '0x285ee70ca0caa154f1fb3c2002e9876e2057b98d'
  is: 133
  says: the owner key has sent transactions
  for:
  - action
- id: no-proxy
  storage: '0xb9b2c64757fdc01a66f528dfa8e4b31a15a0ae24'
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

HexLotto pays its players' HEX pots only in an oracle callback that checks a proof by signature recovery. The recovery gets a fixed 3,000 gas, so under EIP-8151 the proof fails and the pots stay locked. The oracle's known senders have sent nothing since January 2022.

## Evidence

- [safer_ecrecover](https://etherscan.io/address/0xb9b2c64757fdc01a66f528dfa8e4b31a15a0ae24#code) calls the precompile with a fixed 3,000 gas.
- [__callback](https://etherscan.io/address/0xb9b2c64757fdc01a66f528dfa8e4b31a15a0ae24#code) reverts on a failed proof; only its success branch pays a pot to a winner.

## Reviewer notes

### Mechanism

__callback (line 2113) requires the oracle's callback sender (line 2120) and reverts with 'Proof verification failed.' when provable_randomDS_proofVerify__returnCode is not 0 (lines 2122-2129). That check reaches verifySig, which compares the address returned by safer_ecrecover with the address of the expected key (lines 1139-1144); safer_ecrecover calls the precompile with call(3000, 1, ...) at line 1274. Under EIP-8151 a recovery costs at least 3,200 gas, so the call fails, verifySig returns false and every callback reverts. The pots are paid only in the success branch (pickYearlyWinner line 2069, pickThreeYearlyWinner line 2101, and the other tiers). At block 26,438,999 the contract holds 56,700 HEX: yearlyPot 37,800, threeYearlyPot 9,450 and hex2amount 9,450, all funded from players' ticket purchases (entry, lines 1826 and 1801-1806). The yearly draw is open (pot above the minimum, 70 entries, last draw in 2020), the three-yearly pot is below the minimum the owner can lower. The owner 0x285ee70c... has no code and nonce 133.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: another path that pays the pots: outside the callback HEX leaves only in entry (owner's and dev wallet's shares of the new tickets, lines 1791 and 1799) and through distributeToHex2 (line 1921), which hands hex2amount to the HEX2 contract; neither reads the prize pots.
- Ruled out: an update path: the EIP-1967 slot is empty and the tool reads the contract as not upgradeable; setGasAmounts changes only the callback's gas limit, not the 3,000 given to the precompile.
- Ruled out: the contract's 0.0073 ETH: it pays oracle fees when a draw starts and is not the players' money.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.

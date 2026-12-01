---
id: mzt1-0bc14638-fixed-gas-recovery
format: 2
title: Mizhen Game One's fixed 3,000-gas recovery keeps its pot shut for good
status: confirmed
severity: CRITICAL
justification: The 3,000 gas given to the signature check is fixed in code, with no proxy or upgrade path.
category: breaks-at-activation
pattern: PQ-14
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0bc146385d4a1b64bf214279d7b84784f1ade72b'
  name: MZT1
  code: verified
  code_url: https://etherscan.io/address/0x0bc146385d4a1b64bf214279d7b84784f1ade72b#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 81
  whose: mixed
  basis: held
activity:
  txs_90d: 0
impact: funds-locked
evidence_level: source
checks:
- id: gas
  source: '0x0bc146385d4a1b64bf214279d7b84784f1ade72b'
  file: MZT1.sol
  line: 1186
  has: ret := call(3000, 1, 0, size, 128, size, 32)
  says: the precompile gets a fixed 3,000 gas
  for:
  - evidence-1
  - justification
  - what
- id: ver
  source: '0x0bc146385d4a1b64bf214279d7b84784f1ade72b'
  file: MZT1.sol
  line: 1025
  has: if (address(keccak256(pubkey)) == signer) return true;
  says: a proof signature counts only when the recovery returns the expected key
  for:
  - what
- id: cb
  source: '0x0bc146385d4a1b64bf214279d7b84784f1ade72b'
  file: MZT1.sol
  line: 1530
  has: function __callback(bytes32 queryId, string result, bytes proof)
  says: the oracle callback runs the draw
  for:
  - what
- id: skip
  source: '0x0bc146385d4a1b64bf214279d7b84784f1ade72b'
  file: MZT1.sol
  line: 1546
  has: if (oraclize_randomDS_proofVerify__returnCode(queryId, result, proof) != 0) {
  says: a failed proof takes the empty branch
  for:
  - evidence-2
  - what
- id: open
  source: '0x0bc146385d4a1b64bf214279d7b84784f1ade72b'
  file: MZT1.sol
  line: 1561
  has: winnerCheck(now);
  says: only the passed-proof branch calls winnerCheck
  for:
  - evidence-2
  - what
- id: potopen
  source: '0x0bc146385d4a1b64bf214279d7b84784f1ade72b'
  file: MZT1.sol
  line: 2081
  has: potOpen(_profitToDistributeTotal);
  says: winnerCheck opens the pot
  for:
  - what
- id: share
  source: '0x0bc146385d4a1b64bf214279d7b84784f1ade72b'
  file: MZT1.sol
  line: 2429
  has: winningPerShare_[i] = SafeMath.add(winningPerShare_[i], winningPerShareNew_[i]);
  says: the winners' dividends grow only in the pot opening
  for:
  - what
- id: guessline
  source: '0x0bc146385d4a1b64bf214279d7b84784f1ade72b'
  file: MZT1.sol
  line: 2021
  has: _totalProfitPot = SafeMath.add(_totalProfitPot, _taxedEthereum);
  says: players' color bets fill the pot
  for:
  - whose
- id: pot
  call: '0x0bc146385d4a1b64bf214279d7b84784f1ade72b'
  fn: _totalProfitPot()(uint256)
  is: '40500000000000000'
  says: pot of 0.0405 ETH
  for:
  - what
  - whose
- id: boss
  call: '0x0bc146385d4a1b64bf214279d7b84784f1ade72b'
  fn: payoutsTo(address)(int256)
  args:
  - '0x16d29707a5f507f9252ae5b7fc5e86399725c663'
  is: '2250000000000000'
  says: fees owed to the MZBoss address
  for:
  - whose
- id: community
  call: '0x0bc146385d4a1b64bf214279d7b84784f1ade72b'
  fn: payoutsTo(address)(int256)
  args:
  - '0x43e8587acce957629c9fd2185dd700dcdde1dd1e'
  is: '2250000000000000'
  says: fees owed to the community address
  for:
  - whose
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x0bc146385d4a1b64bf214279d7b84784f1ade72b'
  is: '45000000000000000'
  says: the contract holds 0.045 ETH
  for:
  - notes
- id: idle
  call: '0x0bc146385d4a1b64bf214279d7b84784f1ade72b'
  fn: sendRandomRequest()(bool)
  is: true
  says: no oracle query is pending; the next guess sends one
  for:
  - notes
- id: no-proxy
  storage: '0x0bc146385d4a1b64bf214279d7b84784f1ade72b'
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

Mizhen Game One opens its 0.0405 ETH pot only from an Oraclize callback whose proof is checked by signature recovery. That recovery gets a fixed 3,000 gas, so under EIP-8151 every proof fails and the pot stays locked. The oracle's known senders have sent nothing since January 2022.

## Evidence

- [safer_ecrecover](https://etherscan.io/address/0x0bc146385d4a1b64bf214279d7b84784f1ade72b#code) calls the precompile with a fixed 3,000 gas.
- [__callback](https://etherscan.io/address/0x0bc146385d4a1b64bf214279d7b84784f1ade72b#code) does nothing on a failed proof; only a passed proof reaches winnerCheck, which opens the pot.

## Reviewer notes

### Mechanism

guessColor adds each bet, after a 10% fee, to _totalProfitPot (line 2021) and books the fees to the MZBoss and community addresses in payoutsTo_. __callback (line 1530) checks the Oraclize sender, then runs oraclize_randomDS_proofVerify__returnCode (line 1546); a failed proof leaves the empty branch and changes nothing. That proof check recovers the Ledger proof's signatures through verifySig (line 1025 compares the recovered address with the key), which calls safer_ecrecover: call(3000, 1, ...) at line 1186, a constant 3,000 gas. Under EIP-8151 a recovery costs up to 6,100 gas, so no proof verifies. Only a passed proof can call winnerCheck (line 1561), whose potOpen (line 2081) pays the fees out (lines 2099-2100) and raises winningPerShare_ (line 2429), the only source of the dividends that withdraw pays. At block 26,438,999 the contract holds 0.045 ETH: a pot of 0.0405 ETH from players and 0.00225 ETH owed to each of the MZBoss and community addresses. No query is pending (sendRandomRequest true); the next guessColor asks the oracle again, so the game is dormant, not closed.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an administrator path out: administrators set names, times, gas fees and extension addresses; no administrator function moves ETH, and extendFunctionUpdate writes only block data.
- Ruled out: other payouts: setColor and buyBlock credit block owners from the new payment, not from the existing pot; withdraw pays only dividendsOf, which grows from winningPerShare_ after a pot opening or from those block payments, and no block is painted (paintedBlockNumber 0).
- Ruled out: an update path for the gas: the contract is no proxy and the gas is a literal in safer_ecrecover; setGasFee sets only the oracle's callback gas and price.
- Ruled out: the fixed Ledger key (row fixed-signer on this address): it is checked through the same fixed-gas call, so it is covered by this card.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.

---
id: xethflip-e3c2b0d5-fixed-gas-recovery
format: 2
title: Coin-flip game can never pay a winning bet once EIP-8151 is live
status: confirmed
severity: CRITICAL
justification: Every randomness proof fails at the new price, so winners go unpaid, and the code cannot be changed.
category: breaks-at-activation
pattern: PQ-14
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xe3c2b0d598e699a0201ad2e83048352d3362ae6c'
  name: xETHFlip
  code: verified
  code_url: https://etherscan.io/address/0xe3c2b0d598e699a0201ad2e83048352d3362ae6c#code
  copies: 1
  upgradeable: 'no'
  admin: '0x55baf506ef0486078ae31c5d0960cc46cf7e2e42'
value:
  usd: 0
  whose: mixed
  basis: held
activity:
  txs_90d: 0
impact: funds-loss
action: Retire this game and do not fund its bank again; once EIP-8151 is live no bet it takes can be paid out.
evidence_level: source
checks:
- id: gas-src
  source: '0xe3c2b0d598e699a0201ad2e83048352d3362ae6c'
  file: provableAPI_0.6.sol
  line: 1268
  has: ret := call(3000, 1, 0, size, 128, size, 32)
  says: safer_ecrecover gives the ecrecover precompile a constant 3,000 gas
  for:
  - evidence-1
  - justification
  - what
- id: gas-bc
  bytecode: '0xe3c2b0d598e699a0201ad2e83048352d3362ae6c'
  has: 610bb8f1
  says: the runtime code pushes 3,000 gas right before a CALL
  for:
  - evidence-1
  - justification
  - what
- id: verify-cmp
  source: '0xe3c2b0d598e699a0201ad2e83048352d3362ae6c'
  file: provableAPI_0.6.sol
  lines:
  - 1133
  - 1138
  has: if (address(uint160(uint256(keccak256(_pubkey)))) == signer) {
  says: verifySig ignores the success flag and accepts only when the recovered address matches the key
  for:
  - justification
  - what
- id: step5
  source: '0xe3c2b0d598e699a0201ad2e83048352d3362ae6c'
  file: provableAPI_0.6.sol
  lines:
  - 1220
  - 1222
  has: if (!verifySig(sha256(tosign1), sig1, sessionPubkey)) {
  says: every proof check verifies the session key's signature
  for:
  - justification
  - what
- id: cb-verify
  source: '0xe3c2b0d598e699a0201ad2e83048352d3362ae6c'
  file: flip.sol
  lines:
  - 157
  - 165
  has: provable_randomDS_proofVerify__returnCode(
  says: __callback runs the proof check and does nothing when it fails
  for:
  - evidence-1
  - justification
  - what
- id: cb-pay
  source: '0xe3c2b0d598e699a0201ad2e83048352d3362ae6c'
  file: flip.sol
  lines:
  - 167
  - 172
  has: _account.transfer(_amount);
  says: a winning bet is paid only in the branch where the proof passed
  for:
  - evidence-1
  - justification
  - what
- id: bet-in
  source: '0xe3c2b0d598e699a0201ad2e83048352d3362ae6c'
  file: flip.sol
  lines:
  - 98
  - 99
  has: bets[_queryId].amount = _eth;
  says: bettors' ETH is taken as stakes
  for:
  - whose
- id: bank-in
  source: '0xe3c2b0d598e699a0201ad2e83048352d3362ae6c'
  file: flip.sol
  line: 128
  has: function receiveBank() public payable {
  says: anyone can fund the bank
  for:
  - action
  - whose
- id: bank-out
  source: '0xe3c2b0d598e699a0201ad2e83048352d3362ae6c'
  file: flip.sol
  lines:
  - 130
  - 132
  has: function withdrawBank(uint256 amount) public onlyOwner() {
  says: the owner withdraws the bank to itself
  for:
  - whose
- id: owner
  call: '0xe3c2b0d598e699a0201ad2e83048352d3362ae6c'
  fn: owner()(address)
  is: '0x55baf506ef0486078ae31c5d0960cc46cf7e2e42'
  says: the owner is set
  for:
  - action
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xe3c2b0d598e699a0201ad2e83048352d3362ae6c'
  is: '0'
  says: the contract holds no ETH
  for:
  - action
  - evidence-2
  - what
- id: no-proxy
  storage: '0xe3c2b0d598e699a0201ad2e83048352d3362ae6c'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0'
  says: the EIP-1967 implementation slot is empty
  for:
  - action
  - evidence-2
  - justification
- id: no-upgrade
  selector: '0xe3c2b0d598e699a0201ad2e83048352d3362ae6c'
  fn: upgradeTo(address)
  absent: true
  says: the code has no upgrade function
  for:
  - action
  - evidence-2
  - justification
- id: orc1-old
  nonce: '0x26588a9301b0428d95e6fc3a5024fce8bec12d51'
  is: 584553
  at: 12000000
  says: the first known oracle sender's count at block 12,000,000
  for:
  - what
- id: orc1-now
  nonce: '0x26588a9301b0428d95e6fc3a5024fce8bec12d51'
  is: 584553
  says: unchanged at the block
  for:
  - what
- id: orc2-2021
  nonce: '0x000042425e06b0b1e8e20a811c91d6864608324b'
  is: 63418
  at: 13000000
  says: the second known oracle sender's count in August 2021
  for:
  - what
- id: orc2-2022
  nonce: '0x000042425e06b0b1e8e20a811c91d6864608324b'
  is: 63426
  at: 14000000
  says: its count in January 2022
  for:
  - what
- id: orc2-now
  nonce: '0x000042425e06b0b1e8e20a811c91d6864608324b'
  is: 63426
  says: unchanged at the block
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
  pattern: PQ-14
reviews:
- who: r-e3c2b0d5, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-21, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: CRITICAL
  note: 're-rated: xETHFlip (verified): its Provable proof check gives the recovery precompile a constant 3,000
    gas (line 1268, also in the deployed code), so under EIP-8151 no winning bet is paid; no proxy or upgrade function.
    PQ-14 CRITICAL, re-rated from MEDIUM. Dormant: holds 0 ETH so bets are refused today, anyone can refill the
    bank; the connector accepts no callback sender since early 2022 but its admin can add one. whose mixed (stakes
    and the owner''s bank share one balance). Refuter agreed; no corrections.'
- who: "reader-21"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, cmd:python3 -I /home/user/glm-reader glm-5.3-flash-uncensored {prompt} {folder}: source line 1268 gives ecrecover a fixed call(3000,...) (bytecode 610bb8f1); payout only in __callback's proof-passed branch; no proxy, upgrade or setter touches the check"
  claims: "0c8eac85f77f2c5213ff99d59cdf090a0006138d17a5ff8e41f23b3c82f14565"
related: []
---

## What happens

This coin-flip game pays a winner only after checking the oracle's randomness proof, which recovers signatures with a fixed 3,000 gas. Under EIP-8151 every check fails and wins go unpaid. Its bank is empty and the oracle's known senders have sent nothing since January 2022.

## Evidence

- In the [verified source](https://etherscan.io/address/0xe3c2b0d598e699a0201ad2e83048352d3362ae6c#code), safer_ecrecover calls the precompile with 3,000 gas, and __callback pays nothing when the proof fails.
- The [contract](https://etherscan.io/address/0xe3c2b0d598e699a0201ad2e83048352d3362ae6c) is not a proxy, has no upgrade function, and holds no ETH.

## Reviewer notes

### Mechanism

receive() takes a bet (capped at a tenth of the contract's balance, line 106) and asks Provable for random bytes with a Ledger proof. __callback (flip.sol 147-180) requires the connector's callback address, then calls provable_randomDS_proofVerify__returnCode; on a non-zero code it does nothing, otherwise it pays twice the stake when the result is below odds. The proof check (provableAPI_0.6.sol 1192-1228) always runs step 5, verifySig on sig1 with the session key, and on a new session key also steps 6-7. verifySig (1118-1140) calls safer_ecrecover, which gives the ecrecover precompile a constant 3,000 gas (line 1268, PUSH2 0x0bb8 CALL in the runtime code) and ignores the success flag, comparing the address read from the reused input buffer with the key hash. Under EIP-8151 recovery costs more than 3,000 gas, the call fails, the buffer still holds the hash, the comparison fails, the proof returns code 2 and every bet is silently left unpaid; the stake stays in the bank, which only the owner can withdraw (withdrawBank, to itself). No setter touches the verification, and the address is not a proxy and has no upgrade function, so nothing can fix it.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an update path: the EIP-1967 slot is empty, upgradeTo is absent, and the owner's setters (token, ratios, bet limits, odds, oracle gas) do not touch the proof check.
- Ruled out: a handled failure: verifySig ignores the precompile's success flag and compares the recovered address; a failed call cannot match.
- Ruled out: a closed path: the bank is empty at the block so every bet reverts today, but receiveBank is public and payable, so anyone can refill it, and the owner is an EOA with nonce 66.
- Ruled out: the callback sender: the connector's cbAddress() called from the two known oracle senders returns the zero address at the block; without logs I cannot tell whether another sender is registered, so the card does not claim callbacks can or cannot arrive.
- Ruled out: an ERC-1271 or second path: the signer is a fixed Ledger key or a session key from the proof, never asked another way.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.

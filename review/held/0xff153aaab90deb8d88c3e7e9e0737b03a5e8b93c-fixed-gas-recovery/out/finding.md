---
id: contract-ff153aaa-fixed-gas-recovery
format: 2
title: A trading bot's fixed 3,000-gas recovery stops it and locks its dust
status: candidate
severity: CRITICAL
justification: The 3,000 gas and signer are constants; the bot is no proxy and writes only a lock flag.
category: breaks-at-activation
pattern: PQ-14
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xff153aaab90deb8d88c3e7e9e0737b03a5e8b93c'
  code: decompiled
  code_url: code/0x77faec9ecdf109b9d865bee1399ee9e6f426b56f3f7ce58b5bc9665fca2d0340.sol
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: funds-locked
action: Run the bot from a new contract that gives ecrecover all its gas; this one cannot be fixed.
evidence_level: bytecode
checks:
- id: gascall
  bytecode: '0xff153aaab90deb8d88c3e7e9e0737b03a5e8b93c'
  has: 6000608060006001610bb8fa6101da57
  says: the code STATICCALLs the ecrecover precompile with a constant 3,000 gas and jumps on success only
  for:
  - action
  - evidence-1
  - justification
  - what
- id: signer
  bytecode: '0xff153aaab90deb8d88c3e7e9e0737b03a5e8b93c'
  has: 7f000000000000000000000000403c92fa3623a5ffbba3054a4a24a55ceec73b13
  says: the signer 0x403c...3b13 is a constant in the code
  for:
  - evidence-1
  - justification
  - what
  - whose
- id: sigfail
  call: '0xff153aaab90deb8d88c3e7e9e0737b03a5e8b93c'
  data: '0x00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  reverts_with: '0x898477d60000000000000000000000000000000000000000000000000000000000000321'
  says: a call without the key's signature reverts with the bot's custom error
  for:
  - what
- id: cbfail
  call: '0xff153aaab90deb8d88c3e7e9e0737b03a5e8b93c'
  data: '0x000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000000'
  reverts_with: '0x898477d60000000000000000000000000000000000000000000000000000000000895c11'
  says: a 132-byte callback with the deadline word set to 0x60 reverts while slot 0 holds the lock
  for:
  - what
- id: lock
  storage: '0xff153aaab90deb8d88c3e7e9e0737b03a5e8b93c'
  slot: '0x0'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: slot 0, the only slot the code writes, holds the callback lock flag
  for:
  - justification
  - what
- id: no-proxy
  storage: '0xff153aaab90deb8d88c3e7e9e0737b03a5e8b93c'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the EIP-1967 implementation slot is empty
  for:
  - justification
- id: keynonce
  nonce: '0x403c92fa3623a5ffbba3054a4a24a55ceec73b13'
  is: 0
  says: the signing key has never sent a transaction
  for:
  - notes
- id: keycode
  code: '0x403c92fa3623a5ffbba3054a4a24a55ceec73b13'
  is: empty
  says: the signing key has no code
  for:
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xff153aaab90deb8d88c3e7e9e0737b03a5e8b93c'
  is: '70000000000000'
  says: the bot holds 0.00007 ETH
  for:
  - what
  - whose
- id: weth
  call: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  fn: balanceOf(address)(uint256)
  args:
  - '0xff153aaab90deb8d88c3e7e9e0737b03a5e8b93c'
  is: '22'
  says: the bot holds 22 wei of WETH
  for:
  - what
- id: wbtc
  call: '0x2260fac5e5542a773aa44fbcfedf7c193bc2c599'
  fn: balanceOf(address)(uint256)
  args:
  - '0xff153aaab90deb8d88c3e7e9e0737b03a5e8b93c'
  is: '6'
  says: the bot holds 6 satoshi of WBTC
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

This bot runs a trade only when the call carries a signature by its fixed key 0x403c...3b13, checked with a 3,000-gas ecrecover. EIP-8151 raises the cost above 3,000, so calls revert and the bot stops for good. Its 0.00007 ETH and WETH/WBTC dust then stay locked in the unsigned callback.

## Evidence

- The [runtime code](https://etherscan.io/address/0xff153aaab90deb8d88c3e7e9e0737b03a5e8b93c#code) calls address 1 with a constant 3,000 gas and compares the result with a constant key.

## Reviewer notes

### Mechanism

Unverified code, a near copy of the bot at 0x0773edc0 (same signer constant). When calldata word 0x44 is not 0x60, the fallback hashes the calldata with the caller, STATICCALLs address 1 with a literal 3,000 gas (bytes 6000608060006001610bb8fa at 0x1c0-0x1cc), and on failure jumps to the custom-error revert 0x898477d6; on success it compares the returned address with the constant 0x403c92fa3623a5ffbba3054a4a24a55ceec73b13 pushed at offset 0x06, then runs the encoded trade, which stores a calldata word in slot 0 to open the swap callback. When word 0x44 is 0x60 (a swap callback of 0x84 or 0xa4 bytes), the code requires slot 0 to differ from 1, sets it to 1 and pays the caller; slot 0 is 1 at the block, so the callback reverts (0x895c11). Under EIP-8151 a successful recovery costs at least 3,200 gas, so the STATICCALL runs out of gas and every signed call reverts; nothing can reset slot 0, so no path moves the bot's ETH, WETH or WBTC. The key has never sent a transaction and has no code.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An update path: no proxy slot, no owner and no setter; the gas and the signer are PUSH constants, and the only storage writes go to slot 0.
- Ruled out: A direct path for the key holder: the signed branch never compares the caller with the key, and the key 0x403c...3b13 has never sent a transaction.
- Ruled out: An unsigned exit: the callback branch reverts while slot 0 is 1, its value at the block.
- Ruled out: Copy 0x0773edc0438b2ef18fc535b21d0ac77912c308c0 runs nearly the same code with the same key; it has its own card.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.

---
id: contract-ef3bba27-gonka-bridge-bls12-381-group-key
format: 2
title: Idle earlier Gonka bridge trusts a BLS group key; anyone can switch it off
status: candidate
severity: LOW
justification: 'Its timeout has passed: anyone''s checkAndHandleTimeout call stops withdraw and mint until the owner
  restores them.'
category: classical-exposure
pattern: PQ-6
study: top-callers-classification
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xef3bba27779c4b08b3b3534407113747d6601180'
  code: decompiled
  code_url: code/0x4dec0b4edc0766b1eb7c8b6c1f3da9394516c303ba97fb2cd5d9c9c4c82bc40d.sol
  copies: 1
  upgradeable: 'no'
  admin: '0xce8cad52e9787b13ba41c92ad7e8dcc5921866b4'
value:
  usd: 3
  basis: held
activity:
  txs_90d: 0
impact: funds-loss
action: Call checkAndHandleTimeout() to stop withdraw and mint here, and leave resetToNormalOperation unused.
evidence_level: bytecode
checks:
- id: selw
  selector: '0xef3bba27779c4b08b3b3534407113747d6601180'
  fn: withdraw((uint64,bytes32,address,address,uint256,bytes))
  says: withdraw is in the code
  for:
  - evidence-1
  - what
- id: selm
  selector: '0xef3bba27779c4b08b3b3534407113747d6601180'
  fn: mintWithSignature((uint64,bytes32,address,uint256,bytes))
  says: mintWithSignature is in the code
  for:
  - evidence-1
  - what
- id: selsub
  selector: '0xef3bba27779c4b08b3b3534407113747d6601180'
  fn: submitGroupKey(uint64,bytes,bytes)
  says: submitGroupKey is in the code
  for:
  - notes
- id: pair
  bytecode: '0xef3bba27779c4b08b3b3534407113747d6601180'
  has: 600f6001600160a0
  says: the code calls the EIP-2537 BLS12-381 pairing precompile 0x0f
  for:
  - evidence-1
  - what
- id: map
  bytecode: '0xef3bba27779c4b08b3b3534407113747d6601180'
  has: 60106001600160a0
  says: the code calls the EIP-2537 map-to-G1 precompile 0x10
  for:
  - evidence-1
  - what
- id: state
  call: '0xef3bba27779c4b08b3b3534407113747d6601180'
  fn: getCurrentState()(uint8)
  is: '1'
  says: the bridge is in normal operation (state 1) at the block
  for:
  - evidence-2
  - justification
  - what
- id: timeout
  call: '0xef3bba27779c4b08b3b3534407113747d6601180'
  fn: isTimeoutReached()(bool)
  is: 'true'
  says: the 30-day timeout has passed
  for:
  - action
  - evidence-2
  - justification
- id: tocall
  call: '0xef3bba27779c4b08b3b3534407113747d6601180'
  from: '0x000000000000000000000000000000000000dead'
  is: 0x
  says: anyone can call checkAndHandleTimeout at the block without a revert
  data: '0xbafe519e'
  for:
  - action
  - justification
- id: selreset
  selector: '0xef3bba27779c4b08b3b3534407113747d6601180'
  fn: resetToNormalOperation()
  says: the owner's resetToNormalOperation is in the code
  for:
  - action
  - justification
- id: owner
  call: '0xef3bba27779c4b08b3b3534407113747d6601180'
  fn: owner()(address)
  is: '0xce8cad52e9787b13ba41c92ad7e8dcc5921866b4'
  says: the owner at the block
  for:
  - justification
- id: ownercode
  code: '0xce8cad52e9787b13ba41c92ad7e8dcc5921866b4'
  is: empty
  says: the owner is an account without code
  for:
  - notes
- id: ownernonce
  nonce: '0xce8cad52e9787b13ba41c92ad7e8dcc5921866b4'
  min: 38
  says: the owner has sent transactions
  for:
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xef3bba27779c4b08b3b3534407113747d6601180'
  is: '0'
  says: the bridge holds no ETH
  for:
  - what
- id: usdt
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0xef3bba27779c4b08b3b3534407113747d6601180'
  is: '2610000'
  says: the bridge holds 2.61 USDT
  for:
  - what
- id: other
  code: '0x27261349a8a623b9c798f2ff9388eba22e5b0525'
  is: contract
  says: the earlier Gonka bridge 0x27261349 is a separate contract
  for:
  - notes
sources:
- study: top-callers-classification
  who: hand classification (Claude Opus agents reading verified source and bytecode)
  date: 2026-11-04
  by: ai-assisted
  verdict: reported
  rating: ''
reviews:
- who: r-ef3bba27, the row's refuter
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  rating: LOW
  note: 're-rated: Quantum exposure (PQ-6): a third Gonka bridge (2.61 USDT, no ETH), same case as 0x27261349 and
    0xb964f6fe: its timeout has passed, so anyone can call checkAndHandleTimeout() to halt withdraw and mint: LOW.
    Re-rated MEDIUM to LOW. Refuter agreed.'
related: []
---

## What happens

This earlier Gonka bridge releases tokens and mints WGNK on a BLS12-381 signature from a stored epoch group key. It holds 2.61 USDT and nobody called it in 90 days, yet it is still in normal operation. A quantum attacker who recovers that key could withdraw and mint.

## Evidence

- [Bytecode](https://etherscan.io/address/0xef3bba27779c4b08b3b3534407113747d6601180#code) calls the BLS12-381 pairing and map-to-G1 precompiles from withdraw and mintWithSignature.
- [getCurrentState and isTimeoutReached](https://etherscan.io/address/0xef3bba27779c4b08b3b3534407113747d6601180#readContract) return normal operation and a passed timeout at the block.

## Reviewer notes

### Mechanism

Unverified code; read from the decompiler and the disassembly. withdraw (0x70a1f3e9) and mintWithSignature (0xb7c9e84a) require the state byte to be 1 (normal operation), load the stored epoch group key and check a BLS12-381 signature through the EIP-2537 map-to-G1 (0x10) and pairing (0x0f) precompiles. submitGroupKey stores the next epoch's key when the current epoch's key signs it. checkAndHandleTimeout (0xbafe519e) has no caller check; once 30 days have passed since the last epoch (isTimeoutReached is true at the block) it moves the state to admin control, after which withdraw and mint revert. Only the owner, an EOA, can call resetToNormalOperation.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: being a copy of the earlier bridges 0x27261349a8a623b9c798f2ff9388eba22e5b0525 and 0xb964f6fed8e5f6a9b85c95241a1c268fae04de9b: standalone contracts with different code hashes; each has its own card.
- Ruled out: the current bridge 0x972a7a92d92796a98801a8818bcf91f1648f2f68: separate code and its own card.
- Ruled out: rating MEDIUM: a single public call switches the forgeable path off today, so the fix is a setting, not a new deployment.

### Questions

- Who deposited the tokens this bridge holds, and does Gonka still honour burns of this contract's WGNK? Needs this address's Transfer and WGNKBurned logs.

### History

- 2026-11-04: reported by study top-callers-classification.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.

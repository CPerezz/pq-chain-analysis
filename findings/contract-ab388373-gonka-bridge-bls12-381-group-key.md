---
id: contract-ab388373-gonka-bridge-bls12-381-group-key
format: 2
title: Idle earlier Gonka bridge trusts a BLS group key; anyone can switch it off
status: candidate
severity: LOW
justification: Anyone can halt it now and its one known owner can renounce; whether a BLS-signed key submission
  reopens it is open.
category: classical-exposure
pattern: PQ-6
study: top-callers-classification
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xab3883735707d751291833ebfa7932c4f60a5821'
  code: decompiled
  code_url: code/0x70930f7854171099a3ee5dd315957356c7b897bb6546d4ce9e6fa32cb5f71d0a.sol
  copies: 1
  upgradeable: 'no'
  admin: '0x5e462df25607418dfdf2f2b54ff3b34f1410fc25'
value:
  usd: 1
  basis: held
activity:
  txs_90d: 0
impact: funds-loss
action: Call checkAndHandleTimeout() to stop withdraw and mint, then renounceOwnership() or move ownership to a
  post-quantum account.
evidence_level: bytecode
checks:
- id: selw
  selector: '0xab3883735707d751291833ebfa7932c4f60a5821'
  fn: withdraw((uint64,bytes32,address,address,uint256,bytes))
  says: withdraw is in the code
  for:
  - evidence-1
  - what
- id: selm
  selector: '0xab3883735707d751291833ebfa7932c4f60a5821'
  fn: mintWithSignature((uint64,bytes32,address,uint256,bytes))
  says: mintWithSignature is in the code
  for:
  - evidence-1
  - what
- id: selsub
  selector: '0xab3883735707d751291833ebfa7932c4f60a5821'
  fn: submitGroupKey(uint64,bytes,bytes)
  says: submitGroupKey is in the code
  for:
  - notes
- id: pair
  bytecode: '0xab3883735707d751291833ebfa7932c4f60a5821'
  has: 600f6001600160a0
  says: the code calls the EIP-2537 BLS12-381 pairing precompile 0x0f
  for:
  - evidence-1
  - what
- id: map
  bytecode: '0xab3883735707d751291833ebfa7932c4f60a5821'
  has: 60106001600160a0
  says: the code calls the EIP-2537 map-to-G1 precompile 0x10
  for:
  - evidence-1
  - what
- id: state
  call: '0xab3883735707d751291833ebfa7932c4f60a5821'
  fn: getCurrentState()(uint8)
  is: '1'
  says: the bridge is in normal operation (state 1) at the block
  for:
  - evidence-2
  - justification
  - what
- id: timeout
  call: '0xab3883735707d751291833ebfa7932c4f60a5821'
  fn: isTimeoutReached()(bool)
  is: 'true'
  says: the 30-day timeout has passed
  for:
  - action
  - evidence-2
  - justification
- id: tocall
  call: '0xab3883735707d751291833ebfa7932c4f60a5821'
  from: '0x000000000000000000000000000000000000dead'
  is: 0x
  says: anyone can call checkAndHandleTimeout at the block without a revert
  data: '0xbafe519e'
  for:
  - action
  - justification
- id: selreset
  selector: '0xab3883735707d751291833ebfa7932c4f60a5821'
  fn: resetToNormalOperation()
  says: the owner's resetToNormalOperation is in the code
  for:
  - justification
- id: owner
  call: '0xab3883735707d751291833ebfa7932c4f60a5821'
  fn: owner()(address)
  is: '0x5e462df25607418dfdf2f2b54ff3b34f1410fc25'
  says: the owner at the block
  for:
  - justification
- id: ownercode
  code: '0x5e462df25607418dfdf2f2b54ff3b34f1410fc25'
  is: empty
  says: the owner is an account without code
  for:
  - notes
- id: ownernonce
  nonce: '0x5e462df25607418dfdf2f2b54ff3b34f1410fc25'
  min: 55
  says: the owner has sent transactions
  for:
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xab3883735707d751291833ebfa7932c4f60a5821'
  is: '0'
  says: the bridge holds no ETH
  for:
  - what
- id: usdt
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0xab3883735707d751291833ebfa7932c4f60a5821'
  says: the bridge holds 1.28 USDT
  is: '1280001'
  for:
  - what
- id: other
  code: '0x27261349a8a623b9c798f2ff9388eba22e5b0525'
  is: contract
  says: the earlier Gonka bridge 0x27261349 is a separate contract
  for:
  - notes
- id: g-setk1
  call: '0xab3883735707d751291833ebfa7932c4f60a5821'
  from: '0x5e462df25607418dfdf2f2b54ff3b34f1410fc25'
  data: '0x0d239595000000000000000000000000000000000000000000000000000000000000012b0000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000010011111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111'
  reverts_with: '0x9d2a9928'
  says: the owner's key setter 0x0d239595 works only in admin control
  for:
  - action
  - what
- id: g-setkdead
  call: '0xab3883735707d751291833ebfa7932c4f60a5821'
  from: '0x000000000000000000000000000000000000dead'
  data: '0x0d239595000000000000000000000000000000000000000000000000000000000000012b0000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000010011111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111'
  reverts_with: 'Ownable: caller is not the owner'
  says: the key setter is owner-only
  for:
  - what
- id: g-renounce
  selector: '0xab3883735707d751291833ebfa7932c4f60a5821'
  fn: renounceOwnership()
  says: the owner can renounce ownership
  for:
  - action
  - justification
- id: g-ownernonce
  nonce: '0x5e462df25607418dfdf2f2b54ff3b34f1410fc25'
  min: 55
  says: the owner EOA has sent transactions, so its public key is known
  for:
  - what
sources:
- study: top-callers-classification
  who: hand classification (Claude Opus agents reading verified source and bytecode)
  date: 2026-11-04
  by: ai-assisted
  verdict: reported
  rating: ''
reviews:
- who: r-ab388373-2, the row's refuter
  date: 2026-12-01
  by: ai-assisted
  verdict: refuted
  note: 'disagree: justification: ''neither key reopens it'' is unchecked: anyone can call submitGroupKey in admin
    control with a BLS transition signature and whether that restores normal operation is not established; make
    it a question and the LOW rating conditional on it (the card was edited after this answer)'
- who: reader-1, the reader who settled the row (also its author)
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  rating: LOW
  note: 're-rated: Quantum exposure (PQ-6): a fourth Gonka bridge (1.28 USDT, different code): its timeout has passed,
    so anyone can halt withdraw and mint with checkAndHandleTimeout(); after a halt the owner''s ECDSA key can reopen
    it with any group key (0x0d239595, resetToNormalOperation), so the action adds renounceOwnership or a post-quantum
    owner. Whether a BLS-signed submitGroupKey reopens it stays a question (candidate). LOW. Re-rated MEDIUM to
    LOW. Two refuter rounds'' objections applied (the second''s by the reader: the justification no longer claims
    neither key reopens it).'
related: []
---

## What happens

This idle earlier Gonka bridge releases tokens and mints WGNK on a BLS signature from a stored group key. It holds 1.28 USDT and is still open. A quantum attacker who recovers that key, or the owner's ECDSA key (which can install any group key after a halt and reopen), could withdraw and mint.

## Evidence

- [Bytecode](https://etherscan.io/address/0xab3883735707d751291833ebfa7932c4f60a5821#code) calls the BLS12-381 pairing and map-to-G1 precompiles from withdraw and mintWithSignature.
- [getCurrentState and isTimeoutReached](https://etherscan.io/address/0xab3883735707d751291833ebfa7932c4f60a5821#readContract) return normal operation and a passed timeout at the block.

## Reviewer notes

### Mechanism

Unverified code; read from the decompiler and the disassembly. withdraw (0x70a1f3e9) and mintWithSignature (0xb7c9e84a) require state byte == 1 (normal operation), load epochGroupKeys[epochId] and check a BLS12-381 signature: the code builds an input and STATICCALLs precompile 0x10 (map to G1) and 0x0f (pairing). submitGroupKey stores epoch n+1's key when signed by epoch n's. checkAndHandleTimeout (public, no caller check) sets the state byte to 0 (admin control) when state is 1 and more than 30 days (0x278d00) have passed since the last epoch; isTimeoutReached is true at the block, so any caller can do it now, after which withdraw and mint revert. Only the owner (an EOA) can call resetToNormalOperation and the key setter 0x0d239595 (no BLS check), both only in admin control; with both, the owner key reopens the bridge under a key of its choosing. No proxy, no upgrade.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: being a copy of the earlier bridges 0x27261349a8a623b9c798f2ff9388eba22e5b0525, 0xb964f6fed8e5f6a9b85c95241a1c268fae04de9b and 0xef3bba27779c4b08b3b3534407113747d6601180: different code hashes; each has its own card.
- Ruled out: the current bridge 0x972a7a92d92796a98801a8818bcf91f1648f2f68: separate code and its own card.
- Ruled out: rating MEDIUM: the forgeable path can be switched off by a single public call today, so the fix is a setting, not a new deployment.

### Questions

- Who deposited the tokens this bridge holds, and does Gonka still honour burns of this contract's WGNK? Needs this address's Transfer and WGNKBurned logs.
- Does a BLS-signed submitGroupKey (0x969731f6, callable by anyone) restore normal operation after a halt? The decompiler does not show it; if it does, the halt does not stop a forger of the epoch-298 key.

### History

- 2026-11-04: reported by study top-callers-classification.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.

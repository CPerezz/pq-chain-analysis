---
id: game-59d2dcd7-fixed-gas-recovery
format: 2
title: A dice and lottery game's fixed 3,000-gas recovery stops every draw for good
status: confirmed
severity: CRITICAL
justification: The gas is a literal in code, with no proxy and no setter; no live path restores the proof check
  itself.
category: breaks-at-activation
pattern: PQ-14
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x59d2dcd705da352f49798738d83035c12948f835'
  name: Game
  code: verified
  code_url: https://etherscan.io/address/0x59d2dcd705da352f49798738d83035c12948f835#code
  copies: 1
  upgradeable: 'no'
  admin: '0x81c83721d1e95b10adfd373ab241d995871f4eed'
value:
  usd: 4
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Call getFund to refund the 0.002 ETH; deploy new games on code that gives the signature check all gas.
evidence_level: source
checks:
- id: gascall
  source: '0x59d2dcd705da352f49798738d83035c12948f835'
  file: Game.sol
  line: 1230
  has: ret := call(3000, 1, 0, size, 128, size, 32)
  says: safer_ecrecover forwards a constant 3,000 gas to the ecrecover precompile
  for:
  - evidence-1
  - justification
  - what
- id: callback
  source: '0x59d2dcd705da352f49798738d83035c12948f835'
  file: Game.sol
  lines:
  - 1932
  - 1939
  has: function __callback(bytes32 myId, string result, bytes proof) public {
  says: the Provable callback checks the randomDS proof before settling a bet
  for:
  - what
- id: getfund
  source: '0x59d2dcd705da352f49798738d83035c12948f835'
  file: Game.sol
  lines:
  - 1921
  - 1923
  has: function getFund(uint weiAmount) external onlyOwner {
  says: the owner can transfer any amount of ETH out directly, with no proof check
  for:
  - action
  - evidence-2
  - what
- id: owner
  call: '0x59d2dcd705da352f49798738d83035c12948f835'
  fn: owner()(address)
  is: '0x81c83721d1e95b10adfd373ab241d995871f4eed'
  says: the owner at the block
  for:
  - whose
- id: ownercode
  code: '0x81c83721d1e95b10adfd373ab241d995871f4eed'
  is: empty
  says: the owner is a live account with no code
  for:
  - evidence-2
  - justification
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x59d2dcd705da352f49798738d83035c12948f835'
  is: '2000000000000000'
  says: the contract holds 0.002 ETH
  for:
  - action
  - whose
- id: answered
  tx: '0xfc328be4a3ea4f30c0da85d44971d75f0add726665d8ed124803c50cf6712b3d'
  to: '0x59d2dcd705da352f49798738d83035c12948f835'
  ok: true
  says: this game's recorded Provable callback was sent by 0x00004242712d0fa9e44533f7c836b2024bcb69ab
  for:
  - what
- id: unreg3
  call: '0x3dbdc81a6edc94c720b0b88fb65dbd7e395fdcf6'
  fn: cbAddress()(address)
  from: '0x00004242712d0fa9e44533f7c836b2024bcb69ab'
  is: '0x0000000000000000000000000000000000000000'
  says: the sender that answered this game's callbacks is not a registered callback address at the block
  for:
  - what
- id: nonce3a
  nonce: '0x00004242712d0fa9e44533f7c836b2024bcb69ab'
  is: 22237
  at: 13000000
  says: that sender's transaction count at block 13,000,000
  for:
  - what
- id: nonce3b
  nonce: '0x00004242712d0fa9e44533f7c836b2024bcb69ab'
  is: 22237
  says: 'unchanged at the block: silent since block 13,000,000'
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
  says: the admin is a live account with no code, which can still register a callback sender
  for:
  - what
- id: addcb
  selector: '0x3dbdc81a6edc94c720b0b88fb65dbd7e395fdcf6'
  fn: addCbAddress(address,bytes1)
  says: the connector has addCbAddress, the admin's way to register a callback sender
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

A bet or lottery round here settles only once a 3,000-gas ecrecover checks Provable's randomDS proof; EIP-8151 breaks that, though the owner can still pull the ETH out. Provable's senders are unregistered, silent since 2022; a third answered here, also unregistered; the admin can re-register one.

## Evidence

- [safer_ecrecover](https://etherscan.io/address/0x59d2dcd705da352f49798738d83035c12948f835#code#L1230) calls address 1 with a constant 3,000 gas.
- [getFund](https://etherscan.io/address/0x59d2dcd705da352f49798738d83035c12948f835#code#L1921) lets the owner transfer any amount out, no proof involved.

## Reviewer notes

### Mechanism

Game.sol: __callback (line 1932) requires the caller be oraclize_cbAddress(), reads the proof through oraclize_randomDS_proofVerify__returnCode, which calls safer_ecrecover (line 1210), which forwards a constant 3,000 gas to address 1 (line 1230, assembly call(3000, 1, ...)). Under EIP-8151 that call fails for every proof; the callback then falls into the `else` branch (line 1941) and treats the failed proof as a random draw instead of settling fairly, so bets and the lottery stop resolving as intended for good: the 3,000 is a literal in inline assembly, the contract is not a proxy, and no setter changes it. getFund (line 1921, onlyOwner) lets the owner transfer any ETH balance out with a plain call, independent of the proof path, so the 0.002 ETH held is not locked, but that does not restore the proof check itself. The contract also uses the shared mainnet Provable resolver (0x1d3b...06ed, slot 0) and connector (0x3dbd...fcf6, slot 1) covered by the Oraclize sweep: its two long-known callback senders are unregistered and silent since early 2022, and this game's own recorded callbacks (e.g. tx 0xfc328b...12b3d) were answered by a third sender, 0x0000...69ab, also unregistered and silent since block 13,000,000; the connector's admin can register a sender again.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An update path for the gas: no proxy, the 3,000 is a literal in inline assembly, and no setter changes it or the proof type.
- Ruled out: Locked funds: getFund lets the owner move the 0.002 ETH out with no signature (checked against the ABI), so the impact is liveness, not a lock; this does not raise the severity off CRITICAL.
- Ruled out: Not-affected (path closed for good): the connector's admin is a live, uncoded account that can still call addCbAddress, so the oracle path is dormant, not closed.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.

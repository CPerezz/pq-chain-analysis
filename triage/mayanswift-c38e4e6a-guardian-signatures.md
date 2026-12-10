---
id: mayanswift-c38e4e6a-guardian-signatures
format: 2
title: MayanSwift releases locked swap orders on forgeable Wormhole guardian keys
status: candidate
severity: MEDIUM
justification: Forged guardian signatures unlock every open order to any recipient; the fix needs Wormhole's guardians to move.
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-10
block: 26600000
contract:
  address: "0xc38e4e6a15593f908255214653d3d947ca1c2338"
  name: "MayanSwift"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xc38e4e6a15593f908255214653d3d947ca1c2338#code
  proxy_of:
  copies: 1
  family:
  upgradeable: 'no'
  admin:
value:
  usd: 36365
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: Move Wormhole's guardians to post-quantum signatures and upgrade the core bridge, which MayanSwift trusts for good.
evidence_level: source
checks:
- id: core
  call: '0xc38e4e6a15593f908255214653d3d947ca1c2338'
  fn: wormhole()(address)
  is: '0x98f3c9e6e3face36baad05fe09d375ef1464288b'
  says: MayanSwift verifies messages with Wormhole's core bridge
  for:
  - what
  - evidence-1
- id: immutable
  source: '0xc38e4e6a15593f908255214653d3d947ca1c2338'
  file: MayanSwift.sol
  line: 28
  has: IWormhole public immutable wormhole;
  says: the core bridge address is fixed in the code
  for:
  - upgradeable
  - notes
- id: verify
  source: '0xc38e4e6a15593f908255214653d3d947ca1c2338'
  file: MayanSwift.sol
  lines:
  - 630
  - 633
  has: function unlockSingle(bytes memory encodedVm) nonReentrant public { (IWormhole.VM memory vm, bool valid, string memory
    reason) = wormhole.parseAndVerifyVM(encodedVm); require(valid, reason);
  says: an unlock runs only on a message the core bridge verifies, with no pause check
  for:
  - what
  - evidence-1
  - notes
- id: unlock
  source: '0xc38e4e6a15593f908255214653d3d947ca1c2338'
  file: MayanSwift.sol
  line: 525
  has: IERC20(tokenIn).safeTransfer(recipient, amountIn);
  says: an unlock pays a created order's locked amount to the recipient in the message
  for:
  - what
  - evidence-1
  - justification
- id: unlock-eth
  source: '0xc38e4e6a15593f908255214653d3d947ca1c2338'
  file: MayanSwift.sol
  line: 523
  has: payViaCall(recipient, amountIn);
  says: ETH orders are paid the same way
  for:
  - what
- id: paused
  call: '0xc38e4e6a15593f908255214653d3d947ca1c2338'
  fn: paused()(bool)
  is: false
  says: MayanSwift is not paused
  for:
  - what
- id: guardian
  call: '0xc38e4e6a15593f908255214653d3d947ca1c2338'
  fn: guardian()(address)
  is: '0x95d50ebee133c14e2355c7a72b254b3b6eeed6bc'
  says: its guardian can pause it, set fees and hand over the role
  for:
  - notes
- id: pause
  source: '0xc38e4e6a15593f908255214653d3d947ca1c2338'
  file: MayanSwift.sol
  line: 1010
  has: function setPause(bool _pause) public {
  says: the guardian can pause new activity
  for:
  - notes
- id: core-impl
  storage: '0x98f3c9e6e3face36baad05fe09d375ef1464288b'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000003c3d457f1522d3540ab3325aa5f1864e34cba9d0'
  says: the core bridge runs implementation 0x3c3d457f
  for:
  - evidence-2
- id: ecdsa
  source: '0x3c3d457f1522d3540ab3325aa5f1864e34cba9d0'
  file: Messages.sol
  line: 93
  has: if(ecrecover(hash, sig.v, sig.r, sig.s) != guardianSet.keys[sig.guardianIndex]){
  says: the core bridge recovers each guardian signature with ecrecover
  for:
  - what
  - evidence-2
  - justification
- id: quorum
  call: '0x98f3c9e6e3face36baad05fe09d375ef1464288b'
  fn: quorum(uint256)(uint256)
  args:
  - '19'
  is: 13
  says: a message needs 13 of the 19 guardians
  for:
  - what
  - evidence-2
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xc38e4e6a15593f908255214653d3d947ca1c2338'
  is: 5764724133928903243
  says: MayanSwift holds about 5.76 ETH locked in orders
  for:
  - evidence-3
  - whose
sources:
- who: "skylenet:T-01a26074-f07d-72b8-b09c-487647808bac"
  date: 2026-12-10
  by: ai-assisted
  verdict: reported
reviews: []
related:
- wormhole-98f3c9e6-guardian-signatures
---

## What happens

MayanSwift holds what users lock in cross-chain swap orders and releases an order to the recipient named in an unlock message. It trusts Wormhole, which accepts a message 13 of its 19 guardians sign with ECDSA, so a quantum attacker who derives 13 keys can unlock every open order to themselves.

## Evidence

- [MayanSwift](https://etherscan.io/address/0xc38e4e6a15593f908255214653d3d947ca1c2338#code) unlocks an open order to the recipient of a message the Wormhole core bridge verifies, and its core bridge address is fixed in the code.
- The [core bridge](https://etherscan.io/address/0x3c3d457f1522d3540ab3325aa5f1864e34cba9d0#code) recovers each guardian signature with ecrecover and needs 13 of 19.
- It holds about 5.76 [ETH](https://etherscan.io/address/0xc38e4e6a15593f908255214653d3d947ca1c2338) and tokens locked in open orders.

## Reviewer notes

### Mechanism

unlockSingle and unlockBatch call wormhole.parseAndVerifyVM, require the emitter chain to be the order's destination and the emitter to be the Solana emitter or this contract's address on that chain, then unlockOrder: for an order still CREATED it marks it UNLOCKED and pays order.amountIn of tokenIn to the recipient in the message, by payViaCall for ETH or safeTransfer for a token. A forger with 13 guardian keys signs an unlock as that emitter for any open order. The contract is not a proxy and wormhole is immutable; its guardian 0x95d50ebe can only pause, set the fee manager, set the consistency level and hand over the role; unlockSingle carries no pause check, so a pause does not stop unlocks. The core bridge is upgraded by guardian messages (see its card), which is the fix.

### Checks

- eth_getCode at block 26,600,000: 23,669 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,600,000: no answer
- Sourcify/Blockscout for 0xc38e4e6a15593f908255214653d3d947ca1c2338: verified, name MayanSwift
- value at block 26,600,000: 5.76 ETH + 5 priced tokens = $36,365
- Found as an emitter of Wormhole messages in six 1,000-block windows of the core bridge's logs between blocks 26,149,001 and 26,600,000. The Mayan contracts beside it (SwiftDest 0xd78d199f, MayanCircle 0x875d6d37) were not read.
- The verifier itself is carded (wormhole-98f3c9e6); rated MEDIUM like Wormhole's token bridge entry.

### History

- 2026-12-10: scaffolded by tools/new_finding.py at block 26600000.

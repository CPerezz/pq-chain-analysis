---
id: swiftsource-40ffe85a-guardian-signatures
format: 2
title: Mayan Swift releases deposits on forgeable Wormhole guardian signatures
status: candidate
severity: MEDIUM
justification: A forged guardian quorum releases every open order's deposit; Wormhole's guardians must move to post-quantum keys.
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0x40ffe85a28dc9993541449464d7529a922142960"
  name: "SwiftSource"
  project: mayan
  label:
  code: verified
  code_url: https://etherscan.io/address/0x40ffe85a28dc9993541449464d7529a922142960#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 19404
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: Have Wormhole's guardians move to post-quantum keys before a quantum computer can forge their signatures.
evidence_level: source
checks:
- id: unlock
  source: "0x40ffe85a28dc9993541449464d7529a922142960"
  file: src/swift/SwiftSource.sol
  line: 339
  has: "function unlockSingle(bytes memory encodedVm) nonReentrant public {"
  says: a solver unlocks an order's deposit with a Wormhole VAA
  for: [what, evidence-1]
- id: vaa
  source: "0x40ffe85a28dc9993541449464d7529a922142960"
  file: src/swift/SwiftSource.sol
  line: 340
  has: "(IWormhole.VM memory vm, bool valid, string memory reason) = wormhole.parseAndVerifyVM(encodedVm);"
  says: the source contract has Wormhole verify the VAA's signatures
  for: [what, evidence-1, justification]
- id: pay
  source: "0x40ffe85a28dc9993541449464d7529a922142960"
  file: src/swift/SwiftSource.sol
  line: 247
  has: "IERC20(tokenIn).safeTransfer(receiver, deNormalizeAmount(netAmount, decimals));"
  says: unlockOrder pays the deposit to the receiver named in the VAA
  for: [what, evidence-1, justification, whose]
- id: emitter
  source: "0x40ffe85a28dc9993541449464d7529a922142960"
  file: src/swift/SwiftSource.sol
  line: 353
  has: "if (vm.emitterAddress != emitters[order.destChainId]) {"
  says: the VAA must come from the destination chain's Swift contract
  for: [what]
- id: wormhole
  call: "0x40ffe85a28dc9993541449464d7529a922142960"
  fn: wormhole()(address)
  is: "0x98f3c9e6e3face36baad05fe09d375ef1464288b"
  says: the source contract's verifier is Wormhole
  for: [what, evidence-2]
- id: quorum
  source: "0x3c3d457f1522d3540ab3325aa5f1864e34cba9d0"
  file: contracts/Messages.sol
  line: 54
  has: "if (vm.signatures.length < quorum(guardianSet.keys.length)){"
  says: Wormhole requires a quorum of guardian signatures
  for: [what, evidence-2, justification]
- id: ecdsa
  source: "0x3c3d457f1522d3540ab3325aa5f1864e34cba9d0"
  file: contracts/Messages.sol
  line: 93
  has: "if(ecrecover(hash, sig.v, sig.r, sig.s) != guardianSet.keys[sig.guardianIndex]){"
  says: each guardian signature is recovered with ECDSA
  for: [what, evidence-2, justification]
- id: gset
  call: "0x98f3c9e6e3face36baad05fe09d375ef1464288b"
  fn: getCurrentGuardianSetIndex()(uint32)
  is: 7
  says: the current guardian set is 7
  for: [what]
- id: project
  source: "0x40ffe85a28dc9993541449464d7529a922142960"
  file: src/swift/SwiftSource.sol
  line: 67
  has: 'keccak256("Mayan Swift"),'
  says: the contract's EIP-712 domain names Mayan Swift
  for: [project]
sources:
- who: "skylenet:T-01a264d9-1e30-73d0-84a1-31f282f0f959"
  date: 2026-12-11
  by: ai-assisted
  verdict: reported
reviews: []
related: []
---

## What happens

SwiftSource holds users' deposits for cross-chain orders. A solver is paid when a Wormhole VAA says the order was filled on the destination chain, and Wormhole accepts the VAA on a quorum of guardian signatures. A quantum computer that forges that quorum releases every open order's deposit.

## Evidence

- [SwiftSource](https://etherscan.io/address/0x40ffe85a28dc9993541449464d7529a922142960#code) pays an order's deposit to the receiver named in a Wormhole VAA in `unlockSingle`.
- [Wormhole](https://etherscan.io/address/0x98f3c9e6e3face36baad05fe09d375ef1464288b#code) accepts the VAA on a quorum of guardian signatures, each recovered with ECDSA.
- The [source contract](https://etherscan.io/address/0x40ffe85a28dc9993541449464d7529a922142960#code) has no admin and no upgrade path; its verifier is the immutable Wormhole address.

## Reviewer notes

### Mechanism

`unlockSingle` (line 339) calls `wormhole.parseAndVerifyVM` (line 340), checks the VAA comes from the order's destination chain and emitter (lines 350-355), then `unlockOrder` marks the order unlocked and transfers the deposit to `unlockMsg.unlockReceiver` (line 247). Wormhole's `parseAndVerifyVM` requires a guardian quorum (Messages.sol line 54) and recovers each signature with `ecrecover` (line 93). A forged quorum therefore unlocks any open order to a chosen receiver. The source contract is not upgradeable and has no admin, so its verifier cannot change; the fix is Wormhole's guardian set.

### Checks

- Read at block 26,590,000: 22,153 bytes, not a proxy, no admin, value 0 ETH + 3 priced tokens ($19,404); Wormhole is the proxy at 0x98f3…, impl 0x3c3d…, guardian set 7.
- The Wormhole card `wormhole-98f3c9e6-guardian-signatures` covers the verifier; this card covers the deposits it releases.
- Value counts only ETH and priced tokens; deposits in other tokens the contract holds are not counted.

### History

- 2026-12-11: filed from the discover task #1883.

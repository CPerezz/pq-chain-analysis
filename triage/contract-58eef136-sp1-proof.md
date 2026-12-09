---
id: contract-58eef136-sp1-proof
format: 2
title: "An unverified contract trusts SP1 proofs classical computing can forge"
status: candidate
severity:
justification:
category: classical-exposure
pattern: PQ-7
study:
as_of: 2026-12-08
block: 26588000
contract:
  address: "0x58eef136f00c12aa2dbb80ba2673bd754b09b3cc"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x58eef136f00c12aa2dbb80ba2673bd754b09b3cc#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x4b7ccecc46a7466fcf20bebff9e396b294afd7d6"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact:
action:
evidence_level: bytecode
checks:
- id: gateway-in-code
  bytecode: '0x58eef136f00c12aa2dbb80ba2673bd754b09b3cc'
  has: 397a5f7f3dbd538f23de225b51f532c34448da9b
  says: the code holds the address of Succinct's SP1 verifier gateway as a constant
  for: [what, evidence-1]
- id: sp1-verifier
  call: '0x58eef136f00c12aa2dbb80ba2673bd754b09b3cc'
  fn: "sp1Verifier()(address)"
  is: "0x397a5f7f3dbd538f23de225b51f532c34448da9b"
  says: its getter names the gateway, so the verifier the contract uses is that constant
  for: [what, evidence-1]
- id: verify-selector
  bytecode: '0x58eef136f00c12aa2dbb80ba2673bd754b09b3cc'
  has: 020a49e360e51b
  says: the code builds SP1's verifyProof selector 0x41493c60 (0x020a49e3 shifted into the top word)
  for: [what, evidence-1]
- id: route
  call: '0x397a5f7f3dbd538f23de225b51f532c34448da9b'
  fn: routes(bytes4)(address,bool)
  args: ['0x4388a21c']
  is: ['0xb69f2584cbcff99a58c4e7002e8b89af54a6f4e2', false]
  says: the gateway routes v6.1.0 proofs to the v6.1.0 Groth16 verifier, unfrozen
  for: [what, evidence-2]
- id: bn254
  bytecode: '0xb69f2584cbcff99a58c4e7002e8b89af54a6f4e2'
  has: 30644e72e131a029b85045b68181585d97816a916871ca8d3c208c16d87cfd47
  says: the v6.1.0 verifier's code embeds BN254's base field modulus
  for: [what, evidence-2]
- id: no-proxy
  storage: "0x58eef136f00c12aa2dbb80ba2673bd754b09b3cc"
  slot: "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"
  is: 0
  says: the EIP-1967 implementation slot is empty
  for: [evidence-2, notes]
- id: no-proxy-admin
  storage: "0x58eef136f00c12aa2dbb80ba2673bd754b09b3cc"
  slot: "0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103"
  is: 0
  says: the EIP-1967 admin slot is empty
  for: [evidence-2, notes]
- id: no-beacon
  storage: "0x58eef136f00c12aa2dbb80ba2673bd754b09b3cc"
  slot: "0xa3f0ad74e5423aebfd80d3ef4346578335a9a72aeaee59ff6cb3582b35133d50"
  is: 0
  says: the beacon slot is empty
  for: [evidence-2, notes]
- id: no-eip1822
  storage: "0x58eef136f00c12aa2dbb80ba2673bd754b09b3cc"
  slot: "0xc5f16f0fcc639fa48a6947836d9850f504798523bf8c9a3a87d5876cf622bcf7"
  is: 0
  says: the EIP-1822 proxiable slot is empty
  for: [evidence-2, notes]
- id: no-zos
  storage: "0x58eef136f00c12aa2dbb80ba2673bd754b09b3cc"
  slot: "0x7050c9e0f4ca769c69bd3a8ef740bc37934f8e2c036e5a723fd8ee048ed3f8c3"
  is: 0
  says: the ZeppelinOS implementation slot is empty
  for: [evidence-2, notes]
- id: no-zos-admin
  storage: "0x58eef136f00c12aa2dbb80ba2673bd754b09b3cc"
  slot: "0x10d6a54a4754c8869d6886b5f5d7fbfa5b4522237ea5c60d11bc4e7a1ff9390b"
  is: 0
  says: the ZeppelinOS admin slot is empty
  for: [evidence-2, notes]
- id: no-upgrade
  selector: "0x58eef136f00c12aa2dbb80ba2673bd754b09b3cc"
  fn: upgradeTo(address)
  absent: true
  says: the contract has no upgrade function of its own
  for: [evidence-2, notes]
sources:
- who: "parithosh:01a257b2-46d3"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews: []
related: []
---

## What happens

Contract 0x58eef136 checks an SP1 proof with the verifier gateway named in its code; the gateway's v6.1.0 route runs Groth16 over BN254, so an attacker with that classical computing forges a proof. Its owner can change price feeds, not the verifier; what a passing proof releases is not established.

## Evidence

- [Contract 0x58eef136](https://etherscan.io/address/0x58eef136f00c12aa2dbb80ba2673bd754b09b3cc#code) holds the SP1 gateway address as a constant, returns it from sp1Verifier(), and builds SP1's verifyProof selector to call it; its source is not verified.
- Its verifier is the [SP1 gateway](https://etherscan.io/address/0x397a5f7f3dbd538f23de225b51f532c34448da9b#code), whose v6.1.0 route goes to a Groth16 verifier over BN254.

## Reviewer notes

### Mechanism

The runtime code carries the SP1 verifier gateway 0x397a5f7f as a constant, exposes it through sp1Verifier(), and, in one path, loads that constant and staticcalls it with calldata built from SP1's verifyProof selector (0x41493c60, stored as 0x020a49e3 shifted left by 0xe1). The gateway's route for selector 0x4388a21c is SP1's v6.1.0 Groth16 verifier 0xb69f2584, whose runtime carries BN254's base field modulus; the route is unfrozen. The owner can set the two price feeds (setFeeds is the only setter in the dispatch list) but cannot change the verifier: it is a constant in code, returned by the getter, and the contract has no proxy or upgrade function. What a passing proof records or releases could not be read from the code: the contract holds no ETH and exposes no token, and its functions include consumed(bytes32)/isConsumed(bytes32) and quoteWei(uint256) over the feeds, so the money path, if any, is off-chain or in a caller. That is the open question, and why the card has no rating.

### Checks

- code at block 26,588,000: 3,299 bytes, not verified on Sourcify or Blockscout; reads are bytecode.
- sp1Verifier() = 0x397a5f7f at the block; the same address is a constant in the code (two occurrences: the getter and the staticcall path).
- routes(0x4388a21c) = (0xb69f2584, false) at the block; the v6.1.0 verifier's runtime embeds BN254's modulus.
- the EIP-1967 implementation and admin slots, the beacon slot, the EIP-1822 slot and both ZeppelinOS slots are empty at the block; no upgradeTo selector.
- owner() = 0x4b7ccecc at the block; the dispatch list has setFeeds(address,address,uint256,uint256) as its only owner setter, and no setter for the verifier under the usual names.
- value at the block: 0 wei and 0 priced tokens, $0.

### Questions

- What does a passing proof record, release or consume? The ABI has consumed(bytes32)/isConsumed(bytes32) and quoteWei(uint256), an SP1 proof call and price feeds, but no token or payable path in the code, so the impact and the affected party cannot be read.
- With the verifier fixed and the impact unknown, no rating can be proposed: a reviewer needs the calling contract or front end that relies on this proof check.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26588000.
- 2026-12-09: judgment written for issue #388 from #350's list; left a candidate with its questions.
- 2026-12-09: verifier link checked at block 26,588,000 (sp1Verifier, gateway route, BN254, verifyProof selector in code); wording moved to classical computing; the impact question remains open.

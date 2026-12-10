---
id: contract-9657b97c-fixed-signer
format: 2
title: This CoW-Euler inbox's orders stop if its owner's key takes real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if the beneficiary key takes real code; it keeps its direct calls such as callTransfer.
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0x9657b97c79da8086fee3fc98515134146ac30ab1"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x9657b97c79da8086fee3fc98515134146ac30ab1#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: Keep beneficiary 0xdd2c...d032 free of real code while this inbox signs CoW orders; an EIP-7702 delegation still signs.
evidence_level: bytecode
checks:
- id: ben
  call: "0x9657b97c79da8086fee3fc98515134146ac30ab1"
  fn: BENEFICIARY()(address)
  is: "0xdd2c1f29c6a47bdf6bef939c9358c11c4524d032"
  says: BENEFICIARY() is 0xdd2c1f29c6a47bdf6bef939c9358c11c4524d032
  for:
  - what
  - whose
  - evidence-1
- id: op
  call: "0x9657b97c79da8086fee3fc98515134146ac30ab1"
  fn: OPERATOR()(address)
  is: "0xa18c87849ef90190117ff1e1e8b4ace6dac7a54b"
  says: OPERATOR() is 0xa18c...a54b
  for:
  - what
- id: wrapper
  source: "0xa18c87849ef90190117ff1e1e8b4ace6dac7a54b"
  file: CowEvcClosePositionWrapper.sol
  line: 30
  has: contract CowEvcClosePositionWrapper is CowEvcBaseWrapper, InboxFactory {
  says: the operator is CoW Protocol's verified Euler close-position wrapper, an inbox factory
  for:
  - what
- id: settle
  call: "0x9657b97c79da8086fee3fc98515134146ac30ab1"
  fn: SETTLEMENT()(address)
  is: "0x9008d19f58aabd9ed0d60971565aa8510560ab41"
  says: SETTLEMENT() is the CoW Protocol settlement contract
  for:
  - what
- id: sel1271
  selector: "0x9657b97c79da8086fee3fc98515134146ac30ab1"
  fn: isValidSignature(bytes32,bytes)
  says: the inbox answers ERC-1271 signature checks
  for:
  - what
  - evidence-1
- id: prec
  bytecode: "0x9657b97c79da8086fee3fc98515134146ac30ab1"
  has: 6040830152606082015282805260015afa
  says: it calls the ecrecover precompile with all remaining gas
  for:
  - evidence-1
  - notes
- id: cmp
  bytecode: "0x9657b97c79da8086fee3fc98515134146ac30ab1"
  has: 7f000000000000000000000000dd2c1f29c6a47bdf6bef939c9358c11c4524d03290911614
  says: the recovered address is compared with the immutable beneficiary
  for:
  - what
  - evidence-1
  - justification
  - action
- id: direct-ok
  call: "0x9657b97c79da8086fee3fc98515134146ac30ab1"
  data: "0x686dc359000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb48000000000000000000000000dd2c1f29c6a47bdf6bef939c9358c11c4524d0320000000000000000000000000000000000000000000000000000000000000000"
  from: "0xdd2c1f29c6a47bdf6bef939c9358c11c4524d032"
  is: "0x"
  says: callTransfer runs for the beneficiary (a zero USDC transfer to itself)
  for:
  - justification
  - whose
  - evidence-2
- id: direct-no
  call: "0x9657b97c79da8086fee3fc98515134146ac30ab1"
  data: "0x686dc359000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb48000000000000000000000000dd2c1f29c6a47bdf6bef939c9358c11c4524d0320000000000000000000000000000000000000000000000000000000000000000"
  from: "0x000000000000000000000000000000000000bEEF"
  reverts_with: "0x8e4a23d6"
  says: callTransfer reverts with Unauthorized for another caller
  for:
  - justification
- id: ben-code
  code: "0xdd2c1f29c6a47bdf6bef939c9358c11c4524d032"
  is: delegation
  target: "0x80296ff8d1ed46f8e3c7992664d13b833504c2bb"
  says: the beneficiary is an account with an EIP-7702 delegation, not real code
  for:
  - evidence-2
  - action
- id: ben-nonce
  nonce: "0xdd2c1f29c6a47bdf6bef939c9358c11c4524d032"
  is: 466
  says: the beneficiary has sent 466 transactions
  for:
  - evidence-2
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - what
  - justification
  - action
sources:
- who: "parithosh:01a257b2-5f1e (Claude)"
  date: 2026-12-10
  by: ai-assisted
  verdict: reported
  rating: INFORMATIONAL
- who: "CPerezz:01a257fe (post-snapshot scan, #465)"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews: []
related: []
---

## What happens

This inbox, run by CoW Protocol's Euler close-position wrapper for one user, answers ERC-1271 checks for CoW orders: the signature must recover to its beneficiary, an ECDSA key fixed in its code. If that key's account takes real code, its orders stop counting; it keeps its direct calls.

## Evidence

- The [inbox's bytecode](https://etherscan.io/address/0x9657b97c79da8086fee3fc98515134146ac30ab1#code) compares the ecrecover result of an order signature with its fixed beneficiary 0xdd2c...d032.
- That [key](https://etherscan.io/address/0xdd2c1f29c6a47bdf6bef939c9358c11c4524d032) has sent 466 transactions and is not real code; callTransfer runs for it and reverts for others.

## Reviewer notes

### Mechanism

An unverified 3,079-byte inbox with immutables OPERATOR (the verified CowEvcClosePositionWrapper 0xa18c...a54b, an inbox factory), BENEFICIARY and SETTLEMENT (CoW 0x9008...ab41), plus the inbox and settlement domain separators. isValidSignature (0x1626ba7e) checks the order against the digest, recovers the signer through the precompile with all remaining gas and compares it with BENEFICIARY (PUSH32, SWAP1, SWAP2, AND, EQ). callTransfer and the other call functions (callApprove, callVaultRepay, setPreSignature) are gated by CALLER; callTransfer runs for BENEFICIARY and reverts Unauthorized (0x8e4a23d6) for others, so the beneficiary moves the inbox's tokens without a signature. The beneficiary has no setter: replacing it needs a new inbox.

### Checks

- eth_getCode at block 26,590,000: 3,079 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,590,000: no answer
- Sourcify/Blockscout for 0x9657b97c79da8086fee3fc98515134146ac30ab1: not verified
- value at block 26,590,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: an ERC-1271 path to the beneficiary's code (the recovered address is compared directly); a fixed gas amount (the recovery forwards GAS).

### History

- 2026-12-10: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-10: judged from the bytecode (task #533, rows 101-200 of the post-snapshot rows of #527).

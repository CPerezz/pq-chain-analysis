---
id: robotliability-367b3f1a-fixed-signer
format: 2
title: 'Robonomics liability: promisor must finalize before taking real code'
status: candidate
severity: INFORMATIONAL
justification: Breaks only if the promisor moves its own account to real code; it can already withhold its result
  signature.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x367b3f1a56970628fe9318c721506bb6ca3475ea'
  name: RobotLiability
  project: robonomics
  code: bytecode
  code_url: https://etherscan.io/address/0x02b133a8daa10f1ce6e3a75dc93959c0cfbc7bc2#code
  proxy_of: '0x02b133a8daa10f1ce6e3a75dc93959c0cfbc7bc2'
  copies: 135
  family: 9e04da3166ca3afd031b75e71bee60e8
value:
  usd: 541
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: funds-locked
action: Sign the result and have the lighthouse finalize this liability before moving the promisor account to real
  code.
evidence_level: bytecode
checks:
- id: slot
  storage: '0x367b3f1a56970628fe9318c721506bb6ca3475ea'
  slot: '0xe'
  is: '0x00000000000000000000000002b133a8daa10f1ce6e3a75dc93959c0cfbc7bc2'
  says: the library this liability delegates to
  for:
  - evidence-1
  - proxy_of
- id: fwd
  source: '0x367b3f1a56970628fe9318c721506bb6ca3475ea'
  file: RobotLiability.sol
  lines:
  - 545
  - 547
  has: require(lib.delegatecall(msg.data));
  says: every call runs the library's code
  for:
  - evidence-1
  - proxy_of
- id: finsel
  selector: '0x02b133a8daa10f1ce6e3a75dc93959c0cfbc7bc2'
  fn: finalize(bytes,bool,bytes,bool)
  says: the library has finalize
  for:
  - action
  - evidence-1
  - justification
  - what
- id: promisor
  call: '0x367b3f1a56970628fe9318c721506bb6ca3475ea'
  fn: promisor()(address)
  is: '0xf73724fe11598f413dbe1f33e5816bbd26ced028'
  says: the stored promisor
  for:
  - action
  - justification
  - what
- id: pcode
  code: '0xf73724fe11598f413dbe1f33e5816bbd26ced028'
  is: empty
  says: the promisor has no code today
  for:
  - what
- id: promisee
  call: '0x367b3f1a56970628fe9318c721506bb6ca3475ea'
  fn: promisee()(address)
  is: '0x6efba8fb2ac5b6730729a972ec224426a287c3ad'
  says: the promisee who paid the cost
  for:
  - whose
- id: lighthouse
  call: '0x367b3f1a56970628fe9318c721506bb6ca3475ea'
  fn: lighthouse()(address)
  is: '0xd06eda15582ce766000f0e88ef94e34217bf8fb7'
  says: the lighthouse that submits the result
  for:
  - action
- id: unfinal
  call: '0x367b3f1a56970628fe9318c721506bb6ca3475ea'
  fn: isFinalized()(bool)
  is: 'false'
  says: not finalized at the block
  for:
  - justification
  - what
- id: cost
  call: '0x367b3f1a56970628fe9318c721506bb6ca3475ea'
  fn: cost()(uint256)
  is: '300000000000000000'
  says: the cost is 0.3 WETH
  for:
  - what
- id: weth
  call: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  fn: balanceOf(address)(uint256)
  args:
  - '0x367b3f1a56970628fe9318c721506bb6ca3475ea'
  is: '300000000000000000'
  says: the liability holds 0.3 WETH
  for:
  - what
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: CRITICAL
reviews:
- who: reader-1, the reader who settled the row
  date: 2026-11-30
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Robonomics liability (proxy to the unverified library 0x02b133a8): the promisee''s 0.3 WETH is held
    until finalize, which needs the stored promisor''s new ECDSA signature on the result; the promisor can already
    refuse to sign without migrating, so not PQ-15. Moved to fixed-signer, INFORMATIONAL (the promisor is fixed
    per liability; no validator, no ERC-1271). Judged from decompiled code: a candidate, with one question (where
    finalize sends the WETH). Refuter: every part holds; could not check breaks-by-itself (a fixed gas forward in
    the library). Reader disassembled the library (5,158 bytes): all five CALLs forward GAS, no constant gas operand,
    so nothing breaks by itself. The other 134 copies are not covered by this card.'
- who: "parithosh:01a257ba-645f, Claude"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: every fact and check re-read at the block holds; code now names the backed proxy_of '0x02b133a, not verified on Sourcify or Blockscout (#1114)"
  claims: "3ce12148f25974e02cc5eae0dd90f8ebeb5bf1446383faa5a9aba7061219be42"
related: []
---

## What happens

This liability holds 0.3 WETH and has not been finalized since 2018. Finalizing needs the stored promisor's ECDSA signature on the result; if that account takes real code, the liability can no longer be finalized.

## Evidence

- [The liability](https://etherscan.io/address/0x367b3f1a56970628fe9318c721506bb6ca3475ea#code) forwards every call to unverified code at 0x02b133a8, whose finalize recovers the result signer.

## Reviewer notes

### Mechanism

RobotLiability is a light contract: its fallback delegatecalls the library address stored in slot 0xe (source lines 545-547), 0x02b133a8 at the block. The library is unverified. Decompiled, finalize(bytes,bool,bytes,bool) (selector 0xc5213e31) requires isFinalized false, recovers the signer of the result signature with ecrecover and requires it to equal promisor() (selector 0xc2d8de54); with no validator set, the caller must be the lighthouse. No function sets promisor after creation. At the block: promisor 0xf737...d028 has no code and nonce 0, promisee 0x6efb...c3ad, validator unset, isFinalized false, 0.3 WETH held.

### Checks

- Header facts: this address alone, at block 26,438,999; 135 addresses run this code.
- Ruled out: signature-rechecked: the signature finalize checks is a new result signature, not one the promisee or lighthouse already holds and acted on (none can be shown); the promisor can already withhold it without migrating.
- Ruled out: an ERC-1271 path for a promisor with code: none seen in the decompiled finalize.
- Ruled out: 134 other addresses run this library through slot 0xe; each has its own state and is not described here.

### Questions

- Where finalize sends the cost on success and on failure: the decompiled payout path is unclear.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-30: reviewed again and rewritten from checks that were re-run.
- 2026-12-10: code names the implementation the backed proxy_of runs, #1114.

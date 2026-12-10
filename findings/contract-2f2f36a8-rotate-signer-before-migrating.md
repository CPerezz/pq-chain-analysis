---
id: contract-2f2f36a8-rotate-signer-before-migrating
format: 2
title: Bridge validators must be replaced before their accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if validators move their accounts to real code unreplaced; two validators can replace
  a key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x2f2f36a88dd5ff8d53ba2505b2dbc0c153d910ab'
  label: 'deployed by Vortex Bridged KOIN: Deployer'
  code: bytecode
  code_url: https://etherscan.io/address/0x2f2f36a88dd5ff8d53ba2505b2dbc0c153d910ab#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 7688
  whose: users
  basis: held
activity:
  txs_90d: 354
impact: funds-locked
action: Replace a validator's key with addValidator and removeValidator before that validator's account moves to
  real code.
evidence_level: executed
checks:
- id: quorum-bc
  bytecode: '0x2f2f36a88dd5ff8d53ba2505b2dbc0c153d910ab'
  has: 60045460099061248b90600561324c565b61249690600a61328f565b6124a09190613632565b82511015
  says: the signature count must be at least (validators.length x 5 + 10) / 9 (slot 4 is the validator list)
  for:
  - evidence-1
  - what
- id: approve-bc
  bytecode: '0x2f2f36a88dd5ff8d53ba2505b2dbc0c153d910ab'
  has: 60a01b0381165f9081526005602052604090205490915060ff16801561259d57506001600160a01b0381165f9081526006602052604090205460ff16155b15
  says: each recovered address must be a validator not yet counted, else the approval flag is cleared
  for:
  - evidence-1
  - what
- id: ecrecover-bc
  bytecode: '0x2f2f36a88dd5ff8d53ba2505b2dbc0c153d910ab'
  has: 60019060a0016020604051602081039080840390855afa
  says: the signature is recovered by a STATICCALL to precompile 0x01 with all remaining gas
  for:
  - what
- id: vlen
  call: '0x2f2f36a88dd5ff8d53ba2505b2dbc0c153d910ab'
  fn: getValidatorsLength()(uint256)
  is: 3
  says: three validators at the block
  for:
  - evidence-1
  - what
- id: add-one
  call: '0x2f2f36a88dd5ff8d53ba2505b2dbc0c153d910ab'
  fn: addValidator(bytes[],address,uint256)()
  args:
  - - '0x11111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111b'
  - '0x000000000000000000000000000000000000dEaD'
  - '100000000000000000000'
  reverts_with: quorum not met
  says: one signature is below the quorum
  for:
  - action
  - evidence-1
  - evidence-3
  - justification
  - what
- id: add-two
  call: '0x2f2f36a88dd5ff8d53ba2505b2dbc0c153d910ab'
  fn: addValidator(bytes[],address,uint256)()
  args:
  - - '0x11111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111b'
    - '0x11111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111b'
  - '0x000000000000000000000000000000000000dEaD'
  - '100000000000000000000'
  reverts_with: invalid signatures
  says: two signatures meet the quorum; signers that are not validators are rejected
  for:
  - action
  - evidence-1
  - evidence-3
  - justification
  - what
- id: remove-two
  call: '0x2f2f36a88dd5ff8d53ba2505b2dbc0c153d910ab'
  fn: removeValidator(bytes[],address,uint256)()
  args:
  - - '0x11111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111b'
    - '0x11111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111b'
  - '0x69270b2d2a2cd2d2dc272b5c723b82e9f698ee7e'
  - '100000000000000000000'
  reverts_with: invalid signatures
  says: removing a validator is gated by the same validator signatures
  for:
  - action
  - evidence-3
- id: sel-add
  selector: '0x2f2f36a88dd5ff8d53ba2505b2dbc0c153d910ab'
  fn: addValidator(bytes[],address,uint256)
  says: addValidator is in the code
  for:
  - action
  - evidence-3
  - justification
- id: sel-remove
  selector: '0x2f2f36a88dd5ff8d53ba2505b2dbc0c153d910ab'
  fn: removeValidator(bytes[],address,uint256)
  says: removeValidator is in the code
  for:
  - action
  - evidence-3
  - justification
- id: tx
  tx: '0x79da0bc325af7e17269d77cbdd41df09925a17f6ed484595a542c8b8404efe7f'
  to: '0x2f2f36a88dd5ff8d53ba2505b2dbc0c153d910ab'
  ok: true
  says: a real completeTransfer with three validator signatures that paid out to its recipient
  for:
  - evidence-2
  - whose
- id: r-today
  replay: '0x79da0bc325af7e17269d77cbdd41df09925a17f6ed484595a542c8b8404efe7f'
  run: eip8151
  ok: true
  says: under EIP-8151 with nobody migrating the transfer still succeeds
  for:
  - evidence-2
  - justification
- id: r-code
  replay: '0x79da0bc325af7e17269d77cbdd41df09925a17f6ed484595a542c8b8404efe7f'
  run: eip8151_signer_code
  ok: false
  says: with real code at signer 0x69270b2d the transfer reverts
  for:
  - evidence-2
  - justification
  - what
- id: r-delegated
  replay: '0x79da0bc325af7e17269d77cbdd41df09925a17f6ed484595a542c8b8404efe7f'
  run: eip8151_signer_delegated
  ok: true
  says: with an EIP-7702 delegation at that signer the transfer succeeds
  for:
  - evidence-2
  - what
- id: usdt
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0x2f2f36a88dd5ff8d53ba2505b2dbc0c153d910ab'
  is: 6371869812
  says: the bridge holds 6,371.87 USDT locked for transfers
  for:
  - whose
- id: usdc
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0x2f2f36a88dd5ff8d53ba2505b2dbc0c153d910ab'
  is: 374634872
  says: the bridge holds 374.63 USDC locked for transfers
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-2f2f36a8, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-28, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Kept as a migration notice (INFORMATIONAL, PQ-17), impact funds-locked. The unverified Vortex KOIN
    bridge releases only with ECDSA signatures from 2 of its 3 validators and has no owner or upgrade path, so if
    two validators take real code before being replaced, releases stop for good; the replay shows a transfer failing
    with a validator on code and passing with a delegation. Project empty (only the explorer label names the team).
    The refuter agreed, with no objections.'
- who: "reader-28"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: bytecode quorum (validators*5+10)/9 and validator-mapping checks, 3 validators, quorum/invalid-signature reverts and add/removeValidator selectors settle it; validators are codeless, nonce 0"
  claims: "e3217fc5e5e7b564720b4355d2d698e130ac5128312d5a2f1356be9b8ee686bf"
related: []
---

## What happens

Transfers out of this bridge need ECDSA signatures from two of its three validators. A transfer that includes a signature of a validator whose account has real code reverts; an EIP-7702 delegation keeps working. If two validators move unreplaced, releases stop.

## Evidence

- The [contract code](https://etherscan.io/address/0x2f2f36a88dd5ff8d53ba2505b2dbc0c153d910ab#code) needs (validators x 5 + 10) / 9 signatures, two of three, and rejects any signer that is not a validator.
- [A real transfer](https://etherscan.io/tx/0x79da0bc325af7e17269d77cbdd41df09925a17f6ed484595a542c8b8404efe7f) reverts when one of its three signers has real code, and succeeds when that signer has an EIP-7702 delegation.
- [addValidator and removeValidator](https://etherscan.io/address/0x2f2f36a88dd5ff8d53ba2505b2dbc0c153d910ab#code) change the validator set when enough validators sign.

## Reviewer notes

### Mechanism

The code is not verified; this reading is from the bytecode and from calls at the block. completeTransfer (0x8392e88b), addValidator, removeValidator, the token settings, fee claims, pause and unpause take a bytes[] of signatures. The shared check requires signatures.length >= (validators.length * 5 + 10) / 9, which is 2 with the 3 validators at the block (a call with one signature reverts 'quorum not met', one with two invalid signatures reverts 'invalid signatures'). Each signature is recovered with ecrecover (precompile 0x01, all gas forwarded); the recovered address must be marked in the validator mapping (slot 5) and not already counted (slot 6), else the whole call reverts 'invalid signatures'. So a signature from a validator whose account has real code recovers nothing and makes the call revert; relays must leave it out. With one such validator the other two still meet the quorum and can remove or replace it. With two, no call reaches the quorum: releases, validator changes and unpause all stop. The bytecode has no owner, ownership or upgrade selector, so nothing else can move the tokens it holds. The three validators have no code and nonce 0 at the block. The bridge is not paused.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for validators with code: the ERC-1271 selector 0x1626ba7e is absent from the bytecode.
- Ruled out: a break with nobody migrating: the replay under EIP-8151 alone succeeds, and the recovery forwards all gas (GAS before STATICCALL), so no fixed gas amount applies.
- Ruled out: an owner or upgrade path that could replace validators without their signatures: no owner(), transferOwnership or upgradeTo selector in the bytecode, and the address is not a proxy.
- Ruled out: the replayed transaction's revert coming from another contract: it is a direct call from an account with no other signed step; the only other contract it touches is the wrapped token minted by this bridge.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.

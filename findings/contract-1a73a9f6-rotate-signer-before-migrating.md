---
id: contract-1a73a9f6-rotate-signer-before-migrating
format: 2
title: Account owner key must be rotated before that key's account takes real code
status: candidate
severity: INFORMATIONAL
justification: The owner can replace the stored key itself before its account takes real code.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1a73a9f690bf7f37171b45c6e36a72a6484442bf'
  code: bytecode
  code_url: https://etherscan.io/address/0x1a73a9f690bf7f37171b45c6e36a72a6484442bf#code
  copies: 1
  upgradeable: 'no'
  admin: '0x825144fbac616a710d91ddc1d5a6aadde984eb09'
value:
  usd: 1
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the owner key with transferOwnership before moving that key's account to real code; an EIP-7702
  delegation keeps working.
evidence_level: bytecode
checks:
- id: owner
  call: '0x1a73a9f690bf7f37171b45c6e36a72a6484442bf'
  fn: owner()(address)
  is: '0x825144fbac616a710d91ddc1d5a6aadde984eb09'
  says: the stored owner key is 0x8251...eb09
  for:
  - justification
  - what
- id: owner-eoa
  code: '0x825144fbac616a710d91ddc1d5a6aadde984eb09'
  is: empty
  says: the owner's account has no code at the block
  for:
  - action
  - what
- id: validate
  selector: '0x1a73a9f690bf7f37171b45c6e36a72a6484442bf'
  fn: validateUserOp((address,uint256,bytes,bytes,bytes32,uint256,bytes32,bytes,bytes),bytes32,uint256)
  says: the code has the ERC-4337 v0.7 validateUserOp function
  for:
  - what
- id: entrypoint
  call: '0x1a73a9f690bf7f37171b45c6e36a72a6484442bf'
  data: '0x94430fa5'
  is: '0x0000000000000000000000000000000071727de22e5e9d8baf0edac6f37da032'
  says: the account names EntryPoint v0.7 as its entry point
  for:
  - what
- id: recover
  bytecode: '0x1a73a9f690bf7f37171b45c6e36a72a6484442bf'
  has: 60015afa
  says: one call to the ecrecover precompile, address 1, with all gas (PUSH1 1, GAS, STATICCALL)
  for:
  - evidence-1
  - what
- id: owner-compare
  bytecode: '0x1a73a9f690bf7f37171b45c6e36a72a6484442bf'
  has: 5b6004546001600160a01b03166001600160a01b03909116036104aa575f905b8061049257
  says: the recovered address is compared with slot 4 (the owner); equal gives 0, different gives 1
  for:
  - evidence-1
  - what
- id: no1271
  bytecode: '0x1a73a9f690bf7f37171b45c6e36a72a6484442bf'
  has: 1626ba7e
  absent: true
  says: the code has no ERC-1271 isValidSignature selector
  for:
  - what
- id: rotate
  selector: '0x1a73a9f690bf7f37171b45c6e36a72a6484442bf'
  fn: transferOwnership(address)
  says: the code has transferOwnership(address)
  for:
  - action
  - evidence-2
  - justification
- id: rotate-guard
  bytecode: '0x1a73a9f690bf7f37171b45c6e36a72a6484442bf'
  has: 5b60045490336001600160a01b038316148015610ce457
  says: transferOwnership compares CALLER with slot 4 (the owner) before writing it; the fallback branch accepts
    the EntryPoint
  for:
  - action
  - evidence-2
  - justification
- id: withdraw
  bytecode: '0x1a73a9f690bf7f37171b45c6e36a72a6484442bf'
  has: 5b346102ad575f3660031901126102ad575f80808060018060a01b03600454168033148015610639575b6105ee90610dfc56
  says: withdraw() sends the contract's balance to the owner (slot 4), callable by the owner or the EntryPoint
  for:
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x1a73a9f690bf7f37171b45c6e36a72a6484442bf'
  is: 460467274226813
  says: the account holds 0.000460467274226813 ETH
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-1a73a9f6, the row's refuter
  date: 2026-12-06
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-3, the reader who settled the row (also its author)
  date: 2026-12-06
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Account owner key must be rotated before that key''s account takes real code. This ERC-4337 account
    accepts a user operation when an ECDSA signature recovers its stored owner key. That owner is an ordinary account
    today. Once it takes real code its signature stops matching; an EIP-7702 delegation keeps working. The account
    holds 0.00046 ETH. Replace the owner key with transferOwnership before moving that key''s account to real code;
    an EIP-7702 INFORMATIONAL PQ-17 (candidate), kept from the old entry. Refuter agree. Reader (overnight rule):
    whose set to null (no check shows whose money it is).'
related: []
---

## What happens

This ERC-4337 account accepts a user operation when an ECDSA signature recovers its stored owner key. That owner is an ordinary account today. Once it takes real code its signature stops matching; an EIP-7702 delegation keeps working. The account holds 0.00046 ETH.

## Evidence

- The [bytecode](https://etherscan.io/address/0x1a73a9f690bf7f37171b45c6e36a72a6484442bf#code) recovers one ECDSA signature with the ecrecover precompile and compares the result with the stored owner.
- The [bytecode](https://etherscan.io/address/0x1a73a9f690bf7f37171b45c6e36a72a6484442bf#code) has transferOwnership(address), which the stored owner can call to set a new owner.

## Reviewer notes

### Mechanism

Unverified code; read from the runtime bytecode at the block (a decompiler was only a lead). validateUserOp (0x19822f7c) requires CALLER == EntryPoint v0.7, recovers a 65-byte signature through the code's single STATICCALL, to address 1 with all gas, and returns 0 only when the recovered address equals slot 4 (the owner); otherwise 1. No ERC-1271 branch: the selector 0x1626ba7e is absent. transferOwnership(address) (0xf2fde38b) needs CALLER == owner or EntryPoint and a non-zero new owner, then writes slot 4. The owner is 0x8251...eb09, an account with no code at the block.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271 for an owner with code: the selector 0x1626ba7e is not in the code, and the one recovery is the only signature check on the validation path.
- Ruled out: A fixed gas amount for the recovery (PQ-14): the call is PUSH1 1, GAS, STATICCALL (all gas), so no gas finding.
- Ruled out: A key that nobody can replace: the owner calls transferOwnership directly from its own account, no signature needed; slot 4 holds a live account, not zero.
- Ruled out: Dossier lead: no call to this address in the 90 days to the block and no recoveries in the traced window (scan.window empty); the account is dormant, with a live owner that could restart it. No check re-runs that lead, so it is not on the card.
- Ruled out: Copies: the dossier lists none; the family has this one address.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-06: reviewed again and rewritten from checks that were re-run.

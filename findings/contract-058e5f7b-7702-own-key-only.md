---
id: contract-058e5f7b-7702-own-key-only
format: 2
title: EIP-7702 account's own-key batches stop if it takes this logic as real code
status: candidate
severity: INFORMATIONAL
justification: Works while the account stays delegated; breaks only if it takes this logic as real code with no
  validator.
category: migration-notice
pattern: PQ-20
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x058e5f7b00621b549d7dc2b4d7600b616b41634c'
  code: verified
  code_url: https://etherscan.io/address/0x5af42746a8af42d8a4708df238c53f1f71abf0e0#code
  copies: 68
  family: 320de000f5780982fc093942017f06d8
value:
  usd: 1
  whose: users
  basis: held
activity:
  txs_90d: 0
action: Enable a validator module with addValidator before giving this account the logic as real code, or keep the
  EIP-7702 delegation.
evidence_level: source
checks:
- id: deleg
  code: '0x058e5f7b00621b549d7dc2b4d7600b616b41634c'
  is: delegation
  target: '0x5af42746a8af42d8a4708df238c53f1f71abf0e0'
  says: the account holds an EIP-7702 delegation to the Delegation logic
  for:
  - justification
  - what
  - whose
- id: selfcheck
  source: '0x5af42746a8af42d8a4708df238c53f1f71abf0e0'
  file: src/Delegation.sol
  lines:
  - 391
  - 397
  has: return signer == address(this);
  says: the recovered address must be the account itself
  for:
  - evidence-1
  - justification
  - what
- id: opdata
  source: '0x5af42746a8af42d8a4708df238c53f1f71abf0e0'
  file: src/Delegation.sol
  lines:
  - 264
  - 269
  has: if (!_verifySignature(digest, signature) && !mockSignature) {
  says: a 65-byte signature runs the batch when it verifies
  for:
  - what
- id: validator
  source: '0x5af42746a8af42d8a4708df238c53f1f71abf0e0'
  file: src/Delegation.sol
  lines:
  - 271
  - 283
  has: if (!_getStorage().validatorEnabled[validator]) {
  says: other signatures go to an enabled validator module
  for:
  - action
  - justification
  - what
- id: addval
  source: '0x5af42746a8af42d8a4708df238c53f1f71abf0e0'
  file: src/Delegation.sol
  lines:
  - 194
  - 196
  has: function addValidator(IValidator validator) external onlyThis {
  says: only the account itself enables a validator
  for:
  - action
- id: addvalsel
  selector: '0x5af42746a8af42d8a4708df238c53f1f71abf0e0'
  fn: addValidator(address)
  says: addValidator is in the deployed logic
  for:
  - action
- id: usdt
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0x058e5f7b00621b549d7dc2b4d7600b616b41634c'
  is: '1000000'
  says: the account holds 1 USDT
  for:
  - what
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: reader-31, the reader who settled the row (also its author)
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: EIP-7702 account delegating to the verified Delegation contract 0x5af4…f0e0. A signed batch with
    a 65-byte signature runs only if ecrecover returns the account itself (lines 379-398); any other signature names
    a validator module that must be enabled (lines 270-283). Without op data, execute needs msg.sender == address(this).
    Re-rated LOW -> INFORMATIONAL PQ-20. Holds 1 USDT and dust ETH. Candidate: whether a validator is already enabled
    (a relayed batch under another nonce key could have added one; only logs past the gateway''s range can tell),
    so impact is left empty. Reader correction from the refuter (unsure): the title no longer says a validator must
    be enabled.'
- who: "reader-31"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: own-key check holds: _verifySignature returns signer == address(this) (src/Delegation.sol:391-397), delegation to 0x5af4\u2026f0e0 and 1 USDT confirmed on node; no other card"
  claims: "784039ea6ba4fcc29cf904fceb3f0f79ddf1e71b3318236279a0342424488494"
related: []
---

## What happens

This account delegates to logic that runs signed batches when a 65-byte signature recovers to the account itself. As real code that signature stops counting; an EIP-7702 delegation keeps working. A validator enabled beforehand still authorises batches; the account holds 1 USDT.

## Evidence

- [_verifySignature](https://etherscan.io/address/0x5af42746a8af42d8a4708df238c53f1f71abf0e0#code) accepts an ECDSA signature only when it recovers to the account's own address.

## Reviewer notes

### Mechanism

The account 0x058e…634c holds an EIP-7702 designator to 0x5af4…f0e0 (Delegation). execute(bytes32,bytes) with op data takes a signature: a 65-byte one goes to _verifySignature (lines 379-398), which recovers with ecrecover and requires signer == address(this); any other signature names a validator module that must be enabled (lines 270-283). isValidSignature and validateUserOp follow the same split. Without op data, execute needs msg.sender == address(this). addValidator is onlyThis (lines 194-196), so after the account takes real code a validator can only be enabled by a batch the account already authorises. Under EIP-8151 a delegated account still recovers, so nothing changes while the delegation stays. Reader correction from the refuter: the title no longer says a validator must be enabled, and impact is left empty, because whether a validator is already enabled is not established (see Questions).

### Checks

- Header facts: this address alone, at block 26,438,999; 68 addresses run this code.
- Ruled out: a path that works while delegated: the address is a delegation (0xef0100…), which EIP-8151 exempts, so today's signatures keep working.
- Ruled out: the validator path as a full disproof: it works only for a validator enabled before migration; which validators this account enabled is known only from logs.

### Questions

- Is a validator module already enabled on this account? Its own two transactions emitted no ValidatorAdded, but a relayed batch under a nonce key other than 0 could have enabled one; only the delegate's logs from block 24,174,559 on can tell, beyond the gateway's log range.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.

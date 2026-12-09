---
id: contract-e33da1d4-fixed-signer
format: 2
title: BABYCOIN withdrawals stop if the fixed signer's account takes real code
status: candidate
severity: INFORMATIONAL
justification: Withdrawals need a signature from one signer fixed in the code; it breaks only if that key moves
  to real code.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xe33da1d4d71140f61189d28d4ce847dfc9b7f1f1'
  code: bytecode
  code_url: https://etherscan.io/address/0xe33da1d4d71140f61189d28d4ce847dfc9b7f1f1#code
  copies: 1
  upgradeable: 'no'
  admin: '0x0a0af0f7f86fb9f8b5ad0a0a5f0c2723f2959213'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: funds-locked
action: 'Keep the signer''s account free of real code, or sign out the remaining tokens first: the signer cannot
  be replaced.'
evidence_level: bytecode
checks:
- id: signer-const
  bytecode: '0xe33da1d4d71140f61189d28d4ce847dfc9b7f1f1'
  has: 7f0000000000000000000000007768b3500fa7f9174aa3579c5a3c35e2f4c3026a73ffffffffffffffffffffffffffffffffffffffff16
  says: the signer is a constant pushed from the code and masked to an address for the comparison
  for:
  - action
  - evidence-1
  - justification
  - what
- id: signer-call
  call: '0xe33da1d4d71140f61189d28d4ce847dfc9b7f1f1'
  fn: signer()(address)
  is: '0x7768b3500fa7f9174aa3579C5a3C35e2f4C3026A'
  says: the signer the contract checks
  for:
  - action
  - evidence-1
  - justification
- id: recover
  bytecode: '0xe33da1d4d71140f61189d28d4ce847dfc9b7f1f1'
  has: '600060018787878760405160008152'
  says: the signature is recovered through the ecrecover precompile at address 1
  for:
  - justification
  - what
- id: withdraw
  selector: '0xe33da1d4d71140f61189d28d4ce847dfc9b7f1f1'
  fn: withdraw(uint256,uint256,bytes)
  says: the signed withdraw function exists
  for:
  - action
  - what
- id: no1271
  selector: '0xe33da1d4d71140f61189d28d4ce847dfc9b7f1f1'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: no ERC-1271 path
  for:
  - notes
- id: token
  call: '0xe33da1d4d71140f61189d28d4ce847dfc9b7f1f1'
  fn: token()(address)
  is: '0xD2cb4366D8111d65eBFf6c29852feF7a1628AE80'
  says: the token it pays out
  for:
  - what
- id: balance
  call: '0xd2cb4366d8111d65ebff6c29852fef7a1628ae80'
  fn: balanceOf(address)(uint256)
  args:
  - '0xe33da1d4d71140f61189d28d4ce847dfc9b7f1f1'
  is: '99750000000000000000000'
  says: it holds 99,750 BABYCOIN
  for:
  - what
- id: signer-code
  code: '0x7768b3500fa7f9174aa3579c5a3c35e2f4c3026a'
  is: empty
  says: the signer has no code at the block
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
  pattern: PQ-17
reviews:
- who: r-e33da1d4, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-24, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified contract: withdraw pays BABYCOIN only on a signature from a signer constant in the
    code (0x7768...026a, plain, nonce 0), recovered with all gas, no setter, no ERC-1271 path, no owner function
    that moves the tokens without a signature. Re-rated from MEDIUM to INFORMATIONAL PQ-17; holds 99,750 unpriced
    BABYCOIN. Stays a candidate (bytecode only, whose open). The refuter agreed.'
- who: "reader-24"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: withdraw (0x744fb6ca) compares the ecrecover result with the constant signer 0x7768b350\u2026026a pushed from the code; balance, token, signer code and owner/paused check out at the block"
  claims: "61569eef42f86919be284031e8f8c460617b78f1cf6614a3c489fc71735f15a2"
related: []
---

## What happens

This contract pays out BABYCOIN through withdraw, which accepts only a signature that recovers to one signer address fixed in its code. If that signer's account takes real code, every withdrawal fails; an EIP-7702 delegation keeps working. It holds 99,750 BABYCOIN at the block.

## Evidence

- The [bytecode](https://etherscan.io/address/0xe33da1d4d71140f61189d28d4ce847dfc9b7f1f1#code) compares the recovered address with the constant signer 0x7768b350…026a.

## Reviewer notes

### Mechanism

withdraw(uint256,uint256,bytes) (selector 0x744fb6ca) hashes its arguments, recovers the signer with an OpenZeppelin-style tryRecover (STATICCALL to precompile 0x01 with all remaining gas), and compares it (EQ at 0x50c) with the immutable 0x7768b3500fa7f9174aa3579c5a3c35e2f4c3026a pushed as a constant. It then transfers the token (0xD2cb43..., BABYCOIN) with transfer. The signer has nonce 0 and no code at the block; it is presumed live. The contract is not paused; owner 0x0a0af0... (nonce 13) can pause and unpause.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: fixed gas: the recovery forwards GAS to the precompile (DUP6 GAS STATICCALL), so it does not break with nobody migrating.
- Ruled out: a setter: the dispatcher has 11 selectors (pause, unpause, paused, owner, transferOwnership, renounceOwnership, token, signer, nonce, CLAIM_CALL_HASH_TYPE, withdraw); none replaces the signer, which is a code constant, and none moves tokens without a signature.
- Ruled out: ERC-1271: no isValidSignature selector (0x1626ba7e) in the code.
- Ruled out: unused-implementation: not a proxy target in the dossier; it holds tokens and has its own owner.

### Questions

- Who holds the signer key and whose tokens the 99,750 BABYCOIN are (the claimants' or the operator's) is not established; no transactions in the last 90 days are recorded.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.

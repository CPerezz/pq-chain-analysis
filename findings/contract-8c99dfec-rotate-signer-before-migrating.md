---
id: contract-8c99dfec-rotate-signer-before-migrating
format: 2
title: Pass-signing key must be replaced before its account moves to real code
status: candidate
severity: INFORMATIONAL
justification: Signatures of the pass key stop counting once its account takes real code; the admin can replace
  the key.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x8c99dfec3011732bbcb33c79d1b36cf0b50d9e72'
  code: bytecode
  code_url: https://etherscan.io/address/0x8c99dfec3011732bbcb33c79d1b36cf0b50d9e72#code
  copies: 1
  upgradeable: 'no'
  admin: '0x6c4c78f2c3bdf4c4318fe305fb1c8bc1694d19b5'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
evidence_level: bytecode
checks:
- id: ecrecover
  bytecode: '0x8c99dfec3011732bbcb33c79d1b36cf0b50d9e72'
  has: 60015afa
  says: the code calls the ecrecover precompile (address 1) with all remaining gas
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x8c99dfec3011732bbcb33c79d1b36cf0b50d9e72'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x8c99dfec3011732bbcb33c79d1b36cf0b50d9e72'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: typehash
  bytecode: '0x8c99dfec3011732bbcb33c79d1b36cf0b50d9e72'
  has: 46e2a44b1df89fe703509e99edcc6f810bb9d7c5d31a87f6fd7cc7db1659b810
  says: the code builds a signed-message digest from a fixed typehash
  for:
  - what
- id: slot
  storage: '0x8c99dfec3011732bbcb33c79d1b36cf0b50d9e72'
  slot: '0xa'
  is: '0x000000000000000000000000e1979a8c4a80fd2b3e90c704ccd9c8882e264ba8'
  says: storage slot 10 holds the pass signer key
  for:
  - evidence-2
  - justification
  - what
- id: getter
  call: '0x8c99dfec3011732bbcb33c79d1b36cf0b50d9e72'
  fn: passSigner()(address)
  is: '0xe1979A8c4A80FD2b3e90c704CCd9C8882E264ba8'
  says: passSigner() returns that key
  for:
  - what
- id: setter-fn
  selector: '0x8c99dfec3011732bbcb33c79d1b36cf0b50d9e72'
  fn: setPassSigner(address)
  says: the code has setPassSigner(address)
  for:
  - what
- id: setter
  bytecode: '0x8c99dfec3011732bbcb33c79d1b36cf0b50d9e72'
  has: 736c4c78f2c3bdf4c4318fe305fb1c8bc1694d19b533
  says: the code holds the admin's address as a constant, compared with the caller
  for:
  - justification
  - what
- id: admin-live
  nonce: '0x6c4c78f2c3bdf4c4318fe305fb1c8bc1694d19b5'
  min: 157
  says: 'the admin account has sent at least 157 transactions: it is in use'
  for:
  - justification
  - what
- id: signer-empty
  code: '0xe1979a8c4a80fd2b3e90c704ccd9c8882e264ba8'
  is: empty
  says: the pass key's account holds no code
  for:
  - what
- id: admin-tx
  tx: '0xa99b6e1469f84e52d7427c269c8dabd150c952392406366e9423a380d58e053d'
  to: '0x8c99dfec3011732bbcb33c79d1b36cf0b50d9e72'
  ok: true
  says: the admin called this contract (setPassSigner) successfully
  for:
  - evidence-2
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-8c99dfec, the row's refuter
  date: 2026-12-07
  by: ai-assisted
  verdict: refuted
  note: 'disagree: action: left empty although the fix is clear (owner calls setPassSigner with a new key before
    the key''s account moves to code); direct-path could not be checked: code is unverified; dormancy: 1 call in
    90 days (the setter); the card shows the count but does not say the contract looks unused'
- who: reader-3, the reader who settled the row
  date: 2026-12-07
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Pass-signing key must be replaced before its account moves to real code. The contract recovers a
    signature with ECDSA and compares it with one stored key, the pass signer. If that key''s account moves to real
    code, its signatures stop counting; an EIP-7702 delegation keeps working. The admin can replace the key with
    setPassSigner. The key''s account holds no code today. INFORMATIONAL PQ-17 (candidate), kept from the old entry.
    Refuter disagree, objections kept as the reader''s notes, none a failing part: action: left empty although the
    fix is clear (owner calls setPassSigner with a new key before the key''s account moves to code); direct-path
    could not be checked: code is unverified; dormancy: 1 call in 90 days (the setter); the card shows the count
    but does not say the contract looks unused.'
related: []
---

## What happens

The contract recovers a signature with ECDSA and compares it with one stored key, the pass signer. If that key's account moves to real code, its signatures stop counting; an EIP-7702 delegation keeps working. The admin can replace the key with setPassSigner. The key's account holds no code today.

## Evidence

- [Contract code](https://etherscan.io/address/0x8c99dfec3011732bbcb33c79d1b36cf0b50d9e72#code) (unverified) recovers with ECDSA, forwarding all gas, and has no ERC-1271 selector.
- [The admin's call](https://etherscan.io/tx/0xa99b6e1469f84e52d7427c269c8dabd150c952392406366e9423a380d58e053d) to setPassSigner set the key now stored.

## Reviewer notes

### Mechanism

Unverified code, read from disassembly. Selector 0x957b638d returns storage slot 10; selector 0x8a66e7e8 (setPassSigner(address)) writes slot 10 and requires CALLER to equal the constant 0x6c4c78f2...19b5. A signature check builds an EIP-712 digest (typehash 0x46e2a44b...) over an address, a deadline and a third value, recovers with the ecrecover precompile (PUSH1 1, GAS, STATICCALL), and compares the result with slot 10; a mismatch jumps to a revert. The only other STATICCALLs are balanceOf. No isValidSignature selector is present. Which public functions take the pass, and what the pass buys, was not read.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: neither 0x1626ba7e nor 0x20c13b0b is in the code, and the only STATICCALLs are the precompile and balanceOf.
- Ruled out: a fixed-gas recovery: the call passes GAS, all remaining gas.
- Ruled out: an upgrade path: the facts show no proxy; the code has no DELEGATECALL, CALLCODE or SELFDESTRUCT.
- Ruled out: dormancy: in the 90 days to the block the only call was the admin's setPassSigner; the contract holds no ETH or priced tokens, so nothing at stake is shown.

### Questions

- The code is unverified and was read from disassembly: which functions take a signed pass, what it buys, and who holds the pass key (the admin or another party) are not established.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-07: reviewed again and rewritten from checks that were re-run.

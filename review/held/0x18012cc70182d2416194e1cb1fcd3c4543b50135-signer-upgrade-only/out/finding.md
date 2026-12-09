---
id: contract-18012cc7-signed-shortcut-lost
format: 2
title: Trading contract's signatures stop if its key's account takes real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if the one key moves to real code; that key can still act by calling the contract directly.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x18012cc70182d2416194e1cb1fcd3c4543b50135'
  code: bytecode
  code_url: https://etherscan.io/address/0x18012cc70182d2416194e1cb1fcd3c4543b50135#code
  copies: 1
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Act through direct calls from the key instead of signatures before moving the key's account to real code.
evidence_level: bytecode
checks:
- id: recover
  bytecode: '0x18012cc70182d2416194e1cb1fcd3c4543b50135'
  has: 60015afa5073ad7149152a65e6ec97add7b1b1f917dcafcf9b2186511415
  says: a STATICCALL to the ecrecover precompile with all gas, its result compared with the constant signer
  for:
  - evidence-1
  - justification
  - what
- id: rec2
  selector: '0x18012cc70182d2416194e1cb1fcd3c4543b50135'
  fn: isValidSignature(bytes32,bytes)
  says: the contract exposes ERC-1271 isValidSignature
  for:
  - evidence-1
  - what
- id: magic
  bytecode: '0x18012cc70182d2416194e1cb1fcd3c4543b50135'
  has: 630b135d3f60e11b
  says: on a match it returns the ERC-1271 magic value 0x1626ba7e
  for:
  - evidence-1
  - what
- id: gate
  bytecode: '0x18012cc70182d2416194e1cb1fcd3c4543b50135'
  has: 3373ad7149152a65e6ec97add7b1b1f917dcafcf9b21146107
  says: the operator entry point requires the caller to be the same constant address
  for:
  - what
- id: signer7702
  code: '0xad7149152a65e6ec97add7b1b1f917dcafcf9b21'
  is: delegation
  says: the signer account holds an EIP-7702 delegation at the block, not real code
  for:
  - what
- id: gate-dc
  bytecode: '0x18012cc70182d2416194e1cb1fcd3c4543b50135'
  has: 3373ad7149152a65e6ec97add7b1b1f917dcafcf9b2114610719565b60171936018060188537838482868660401c6001600160a01b03165af4
  says: the 0xc89e4361 entry requires CALLER == the signer, then DELEGATECALLs a target taken from calldata
  for:
  - action
  - justification
  - what
- id: sel-c89
  bytecode: '0x18012cc70182d2416194e1cb1fcd3c4543b50135'
  has: 63c89e436181146103425763
  says: the dispatcher routes selector 0xc89e4361 to that entry (0x0342)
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
reviews: []
related: []
---

## What happens

This trading contract answers signature checks by recovering the signer with ECDSA and accepting only one address written into its code. That address also runs the contract by direct calls. If its account takes real code, its signatures stop counting and the direct calls still work.

## Evidence

- [Bytecode](https://etherscan.io/address/0x18012cc70182d2416194e1cb1fcd3c4543b50135#code): isValidSignature recovers with ECDSA and compares the result with the constant 0xad7149152a65e6ec97add7b1b1f917dcafcf9b21.

## Reviewer notes

### Mechanism

Unverified 5,590-byte contract, not a proxy. isValidSignature(bytes32,bytes) (selector 0x1626ba7e, dispatch at 0x4b) handles 65- and 64-byte (compact) signatures: it rejects high-s values, STATICCALLs precompile 0x01 with all remaining gas (offsets 0x644 and 0x6d6), and returns 0x1626ba7e only when the recovered address equals PUSH20 0xad7149152a65e6ec97add7b1b1f917dcafcf9b21. The signer is a code constant, not storage, so no setter replaces it. Function 0xc89e4361 requires CALLER == the same constant and DELEGATECALLs an address taken from calldata; that call cannot change the code constant. At block 26,438,999 the signer account holds an EIP-7702 delegation (0xef0100…) and has nonce 16,957, so it is a live key.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a stored or replaceable signer: the comparison is against a PUSH20 constant, and there is no upgrade slot (the scaffold found every proxy slot empty).
- Ruled out: fixed gas to the recovery: both STATICCALLs to 0x01 pass GAS.
- Ruled out: an ERC-1271 path for a signer with code: none; only ecrecover is compared.

### Questions

- Which protocols ask this contract for isValidSignature (for example a settlement or Permit2), and thus who relies on it? It holds nothing at the block and had no calls in 90 days.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.

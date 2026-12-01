---
id: amlokprojectwallet-f4565a4e-fixed-signer
format: 2
title: Amlok project wallet locks its USDC if the platform signer moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the platform signer's account takes real code; the wallet has no way to replace that
  signer.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xf4565a4e080d348e91a632419c3d72d93e6b9715'
  name: AmlokProjectWallet
  code: verified
  code_url: https://etherscan.io/address/0x152e97bd9c8d5091db049aea84ec0d8bf416ce6c#code
  proxy_of: '0x152e97bd9c8d5091db049aea84ec0d8bf416ce6c'
  copies: 24
  family: 0d40925510b7f31240a9edb9fed1b3eb
  upgradeable: 'no'
  admin: '0x7985e0cbaacbd5f47ba630744935ab575a70c1c9'
value:
  usd: 535
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: funds-locked
action: Have the project owner withdraw with a platform signature before the platform signer key moves its account
  to real code.
evidence_level: source
checks:
- id: recover
  source: '0x152e97bd9c8d5091db049aea84ec0d8bf416ce6c'
  file: contracts/Amlok2/AmlokProjectWallet.sol
  lines:
  - 56
  - 57
  has: require(signer == _signer
  says: withdrawal recovers the signature and requires the stored signer
  for:
  - action
  - evidence-1
  - justification
  - what
- id: set-once
  source: '0x152e97bd9c8d5091db049aea84ec0d8bf416ce6c'
  file: contracts/Amlok2/AmlokProjectWallet.sol
  line: 46
  has: _signer = signer;
  says: _signer is set in initialize
  for:
  - justification
  - what
- id: signer
  call: '0xf4565a4e080d348e91a632419c3d72d93e6b9715'
  fn: _signer()(address)
  is: '0x76e9c5a7e91a4da13be2695de2fb3ee4a54c73e1'
  says: the stored signer
  for:
  - action
  - what
- id: signer-eoa
  code: '0x76e9c5a7e91a4da13be2695de2fb3ee4a54c73e1'
  is: empty
  says: the signer has no code today
  for:
  - notes
- id: owner
  call: '0xf4565a4e080d348e91a632419c3d72d93e6b9715'
  fn: owner()(address)
  is: '0x7985e0cbaacbd5f47ba630744935ab575a70c1c9'
  says: the owner who calls withdrawal
  for:
  - action
  - what
  - whose
- id: unlocked
  call: '0xf4565a4e080d348e91a632419c3d72d93e6b9715'
  fn: getIsLocked()(bool)
  is: false
  says: the wallet is unlocked at the block
  for:
  - what
- id: usdc
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0xf4565a4e080d348e91a632419c3d72d93e6b9715'
  is: '535000100'
  says: the wallet holds 535 USDC
  for:
  - what
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: HIGH
reviews:
- who: r-f4565a4e, the row's refuter
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: AmlokProjectWallet (535 USDC, the project''s raised funds): withdrawals need the platform signer''s
    signature, set once at setup with no setter; it locks if that signer''s account takes real code. Re-rated HIGH
    to INFORMATIONAL, PQ-17. Refuter agreed (whose = users holds: the owner is a separate project creator).'
related: []
---

## What happens

This Amlok project wallet holds 535 USDC that leave only through withdrawal, called by its owner with a signature from the platform signer. The signer is set once at setup; if its account takes real code the wallet's USDC is locked. An EIP-7702 delegation keeps working.

## Evidence

- [withdrawal](https://etherscan.io/address/0x152e97bd9c8d5091db049aea84ec0d8bf416ce6c#code) recovers the signature and requires it to equal _signer.

## Reviewer notes

### Mechanism

withdrawal (lines 49-67) is onlyOwner, needs the wallet unlocked, recovers an ECDSA signature over (wallet, nonce, fee) and requires it to equal _signer, then sends the whole USDC balance minus fees to the owner. _signer is written only in initialize (line 46); the contract has no other function that moves tokens. At the block the wallet is unlocked, holds 535 USDC, its owner and signer are accounts without code.

### Checks

- Header facts: this address alone, at block 26,438,999; 24 addresses run this code.
- Ruled out: an ERC-1271 path: withdrawal uses ECDSA.recover only (line 56).
- Ruled out: another exit for the USDC: the contract's only token transfers are in withdrawal (lines 63-64).
- Ruled out: copies: 23 other wallets run this code; this card is this address's own state.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.

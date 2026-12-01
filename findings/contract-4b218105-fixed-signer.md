---
id: contract-4b218105-fixed-signer
format: 2
title: 'Single-key wallet: its fixed key must move the ETH out before taking real code'
status: candidate
severity: INFORMATIONAL
justification: Breaks only if the key's own account takes real code; the key can move the ETH out first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x4b218105035fac7d81de9f0f78e7bd3ae1cc1a0a'
  code: decompiled
  code_url: code/0x637a92fd500150baf961ebf4de916ceaf3aaf010423e9262db5fa003f3706808.sol
  copies: 24
  family: daf5ec1bb3a7eb03f4e1c605ffeb3671
  upgradeable: 'no'
value:
  usd: 45
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: funds-locked
action: Before the holder of key 0x557f…02c7 moves that account to real code, sign a transfer of this wallet's ETH
  to another address.
evidence_level: bytecode
checks:
- id: keysel
  says: the paying function exists
  bytecode: '0x4b218105035fac7d81de9f0f78e7bd3ae1cc1a0a'
  has: 636de725a3
  for:
  - justification
  - what
- id: keyconst
  bytecode: '0x4b218105035fac7d81de9f0f78e7bd3ae1cc1a0a'
  has: 73557fa19371f9786704e9767f25839047da1602c7
  says: the key is a constant pushed by the code
  for:
  - action
  - evidence-1
  - justification
  - what
  - whose
- id: recover
  bytecode: '0x4b218105035fac7d81de9f0f78e7bd3ae1cc1a0a'
  has: 5afa
  says: the recovery is a static call forwarding all gas
  for:
  - evidence-1
  - justification
  - what
- id: pay
  bytecode: '0x4b218105035fac7d81de9f0f78e7bd3ae1cc1a0a'
  has: 6187965a03f1
  says: the payout CALL forwards all gas minus 34,710
  for:
  - action
  - evidence-1
  - justification
- id: keyeoa
  code: '0x557fa19371f9786704e9767f25839047da1602c7'
  is: empty
  says: the key's account has no code at the block
  for:
  - action
  - what
- id: keynonce
  nonce: '0x557fa19371f9786704e9767f25839047da1602c7'
  is: 1030
  says: the key's account is live (1,030 transactions)
  for:
  - action
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x4b218105035fac7d81de9f0f78e7bd3ae1cc1a0a'
  is: 25000000000000000
  says: the wallet holds 0.025 ETH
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
- who: r-4b218105, the row's refuter
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified single-key wallet (0.025 ETH; 24 copies, the card is this address): pays out only
    on a signature from the constant key 0x557f...02c7, which has no code. Re-rated HIGH to INFORMATIONAL, PQ-17:
    the key holder moves the ETH out before taking real code. Refuter agreed with no objection.'
related: []
---

## What happens

This wallet pays out ETH only when a signature recovers to one key written into its code; no function replaces that key. If that key's account takes real code, nothing gets the 0.025 ETH out; an EIP-7702 delegation keeps working.

## Evidence

- The [runtime code](https://etherscan.io/address/0x4b218105035fac7d81de9f0f78e7bd3ae1cc1a0a#code) holds the key 0x557f…02c7 as a constant next to its recovery and value transfer.

## Reviewer notes

### Mechanism

Selector 0x6de725a3 (decompiled) hashes the call data, recovers the signer with ecrecover (STATICCALL forwarding all gas), compares it with the constant 0x557fa19371f9786704e9767f25839047da1602c7 and, on a match, sends the chosen amount to the chosen address with a CALL forwarding gas minus 34,710, then counts the execution in slot 0. The other three selectors are views. No SSTORE writes a key, and there is no DELEGATECALL or SELFDESTRUCT. Under EIP-8151 the recovery returns nothing once the key's account has real code, so this path dies.

### Checks

- Header facts: this address alone, at block 26,438,999; 24 addresses run this code.
- Ruled out: a fixed gas amount: the recovery forwards all gas (GAS then STATICCALL).
- Ruled out: a 2,300-gas exit: the payout forwards all gas minus 34,710, so the key holder can send to any address.
- Ruled out: a direct-call path: no function checks msg.sender.

### Questions

- This row covers 24 copies of this code; each copy's own key and balance are not checked here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.

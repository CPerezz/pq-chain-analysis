---
id: contract-bc972023-7702-own-key-only
format: 2
title: Account's ETH locks if it takes its delegate's logic as real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if this account takes this logic as real code; keeping its EIP-7702 delegation avoids
  it.
category: migration-notice
pattern: PQ-20
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xbc97202312c9fdba229d0d797b216591cb9311d6'
  code: bytecode
  code_url: https://etherscan.io/address/0xbc97202312c9fdba229d0d797b216591cb9311d6#code
  copies: 1
  admin: '0xbc97202312c9fdba229d0d797b216591cb9311d6'
value:
  usd: 343
  whose: operator
  basis: held
activity: {}
impact: funds-locked
action: Keep the EIP-7702 delegation, or move the ETH out, before this account takes real code.
evidence_level: onchain
checks:
- id: deleg
  code: '0xbc97202312c9fdba229d0d797b216591cb9311d6'
  is: delegation
  target: '0x152fe875b96dcb7e0972b820c70846884c0529c4'
  says: the account's code is an EIP-7702 delegation to 0x152fe875
  for:
  - action
  - evidence-2
  - justification
  - what
- id: nonce
  nonce: '0xbc97202312c9fdba229d0d797b216591cb9311d6'
  is: 1826
  says: the account has sent 1,826 transactions
  for:
  - evidence-3
- id: lasttx
  tx: '0x374451d60ec2176a63d780352b74bedae3b2b0442ddd8d88188f9005091c0f68'
  ok: true
  says: the account's key sent a successful transaction at block 26,438,947
  for:
  - evidence-3
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xbc97202312c9fdba229d0d797b216591cb9311d6'
  is: '189855287453627584'
  says: the account holds 0.19 ETH
  for:
  - action
  - evidence-3
  - what
- id: own1271
  call: '0xbc97202312c9fdba229d0d797b216591cb9311d6'
  data: '0x1626ba7e77fb82a2caff4af302b2b476c2b54f100c8e3db20aa9d860c6cd131f5718b72f000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000411d2c63ffc2bf76be55b1da87db6be6ef9349a2c18a29ab638fefa4abeaa1fe195f46f4b7f3695bd65bd52ccf6781a817641df24269aa1d35dd053cf68fb2a22b1c00000000000000000000000000000000000000000000000000000000000000'
  is: '0x1626ba7e00000000000000000000000000000000000000000000000000000000'
  says: isValidSignature accepts the account's own key's signature (that of its EIP-7702 authorization)
  for:
  - evidence-1
  - what
- id: other1271
  call: '0xbc97202312c9fdba229d0d797b216591cb9311d6'
  data: '0x1626ba7e77fb82a2caff4af302b2b476c2b54f100c8e3db20aa9d860c6cd131f5718b72f00000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000041111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111b00000000000000000000000000000000000000000000000000000000000000'
  is: '0xffffffff00000000000000000000000000000000000000000000000000000000'
  says: the same hash with a signature that does not recover to the account is refused
  for:
  - evidence-1
  - what
- id: authtx
  tx: '0xe294916af3c2c545512ca57c8abab06e923e0a4ecd0d04beadd017921d867d8b'
  ok: true
  says: the transaction that carried the account's authorization to 0x152fe875
  for:
  - evidence-1
- id: ec
  bytecode: '0x152fe875b96dcb7e0972b820c70846884c0529c4'
  has: 60015afa15610614575f516001600160a01b03163014
  says: the delegate calls the ecrecover precompile with all remaining gas and compares the result with ADDRESS
  for:
  - evidence-2
  - what
- id: owner
  call: '0xbc97202312c9fdba229d0d797b216591cb9311d6'
  fn: owner()(address)
  is: '0xbc97202312c9fdba229d0d797b216591cb9311d6'
  says: the account's owner is the account itself
  for:
  - whose
- id: sweepgate
  call: '0xbc97202312c9fdba229d0d797b216591cb9311d6'
  data: '0x5487e943'
  from: '0x14de87c4d19f293134e49f9a119909493f362992'
  reverts_with: E100
  says: sweepToVault refuses any caller but the account, even its vault
  for:
  - evidence-3
  - what
  - whose
- id: setvaultgate
  call: '0xbc97202312c9fdba229d0d797b216591cb9311d6'
  data: '0x6817031b00000000000000000000000014de87c4d19f293134e49f9a119909493f362992'
  from: '0x14de87c4d19f293134e49f9a119909493f362992'
  reverts_with: E100
  says: setVault refuses any caller but the account
  for:
  - what
  - whose
- id: arb1gate
  call: '0xbc97202312c9fdba229d0d797b216591cb9311d6'
  data: '0x77ae681800000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  from: '0x14de87c4d19f293134e49f9a119909493f362992'
  reverts_with: E100
  says: the trade entry point 0x77ae6818 refuses any caller but the account
  for:
  - what
- id: arb2gate
  call: '0xbc97202312c9fdba229d0d797b216591cb9311d6'
  data: '0x8dfe55e70000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  from: '0x14de87c4d19f293134e49f9a119909493f362992'
  reverts_with: E100
  says: the trade entry point 0x8dfe55e7 refuses any caller but the account
  for:
  - what
- id: cbgate
  call: '0xbc97202312c9fdba229d0d797b216591cb9311d6'
  data: '0x5f90664d00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  from: '0x14de87c4d19f293134e49f9a119909493f362992'
  reverts_with: E401
  says: the callback that can send value runs only during the account's own trade call
  for:
  - what
- id: initgate
  call: '0xbc97202312c9fdba229d0d797b216591cb9311d6'
  data: '0xc4d66de800000000000000000000000014de87c4d19f293134e49f9a119909493f362992'
  from: '0x14de87c4d19f293134e49f9a119909493f362992'
  reverts_with: Owner already set
  says: the initializer cannot be run again
  for:
  - whose
- id: vault
  call: '0xbc97202312c9fdba229d0d797b216591cb9311d6'
  fn: vault()(address)
  is: '0x14de87c4d19f293134e49f9a119909493f362992'
  says: the sweep's destination is 0x14de87c4
  for:
  - whose
- id: vaultcode
  code: '0x14de87c4d19f293134e49f9a119909493f362992'
  is: empty
  says: the vault is an account without code
  for:
  - whose
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - action
  - justification
  - what
- id: eip3607
  ref: https://github.com/ethereum/EIPs/blob/3e56771ce1ee7ebfcbe1dac119a6b71da89c46b6/EIPS/eip-3607.md
  says: an account with real code cannot send transactions
  for:
  - action
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-bc972023, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-36, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: EIP-7702 delegate whose ERC-1271 accepts only the account''s own key and whose fund-moving functions
    run only in the account''s own calls; as real code its ETH would be locked: INFORMATIONAL under PQ-20 (was LOW).
    Refuter agreed; no reader corrections.'
- who: "reader-36"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: deleg shows a 7702 delegation; own1271/other1271 and ec show recovery compared with ADDRESS; sweep, setVault, trade and callbacks revert E100/E401 for other callers"
  claims: "9fd3008c7d022646768c4456cc95fdba643fddc85a76433d7426cb268ce8d8ef"
related: []
---

## What happens

This account runs unverified code through an EIP-7702 delegation, which keeps working. Its ERC-1271 check accepts only its own key, and its functions that move funds run only in calls the account itself starts. As real code it could not sign or send transactions, and its ETH would be locked.

## Evidence

- The [account](https://etherscan.io/address/0xbc97202312c9fdba229d0d797b216591cb9311d6) accepts the signature of its own [EIP-7702 authorization](https://etherscan.io/tx/0xe294916af3c2c545512ca57c8abab06e923e0a4ecd0d04beadd017921d867d8b) and refuses one that does not recover to it.
- Its [delegate](https://etherscan.io/address/0x152fe875b96dcb7e0972b820c70846884c0529c4#code) is unverified bytecode that recovers the signer and compares it with the account's own address.
- The [account](https://etherscan.io/address/0xbc97202312c9fdba229d0d797b216591cb9311d6) holds 0.19 ETH, has sent 1,826 transactions, and its sweep refuses any other caller.

## Reviewer notes

### Mechanism

The address is an EOA delegating to unverified 0x152fe875 (10,358 bytes, no DELEGATECALL). Its dispatcher has 11 selectors and accepts plain ETH. isValidSignature (0x1626ba7e) requires a 65-byte signature, calls the ecrecover precompile with all remaining gas and returns the magic value only when the result equals ADDRESS; with an empty signature it returns the magic value only while transient slots set during the account's own trade call are live. sweepToVault (0x5487e943), setVault (0x6817031b) and the two trade entry points (0x77ae6818, 0x8dfe55e7) revert with E100 unless CALLER equals ADDRESS. The callbacks 0x5f90664d and 0xb92d5c83 answer only a caller recorded in transient storage by those trade calls (E401 otherwise). initialize reverts: owner already set. owner() returns the account itself; vault() returns EOA 0x14de87c4, which only receives the sweep (all gas CALL, keeps 0.1 ETH). As a delegation the account keeps recovering under EIP-8151. If it took this logic as real code, its own key would recover nothing, EIP-3607 would stop its transactions, and no function lets another caller move its ETH.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: erc1271 or a stored key: the only key is the account's own; owner() is the account itself and no function replaces it (owner, ec).
- Ruled out: direct-path: sweepToVault, setVault and both trade entry points revert E100 for another caller, the callback reverts E401, initialize reverts 'Owner already set' (sweepgate, setvaultgate, arb1gate, arb2gate, cbgate).
- Ruled out: breaks-by-itself: the precompile call passes all remaining gas (GAS before STATICCALL), and an EIP-7702 delegation still recovers under EIP-8151.
- Ruled out: a fault usable today through the empty-signature branch: it answers only while the account's own trade call has set transient storage; an outside call with an empty signature reverts 'Invalid sig length'.
- Ruled out: key-state: the key is live, nonce 1,826 and a successful transaction at block 26,438,947 (lasttx).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.

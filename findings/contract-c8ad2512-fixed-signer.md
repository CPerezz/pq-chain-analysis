---
id: contract-c8ad2512-fixed-signer
format: 2
title: Minimal relayer wallet locks its funds once its one fixed key gets real code
status: candidate
severity: INFORMATIONAL
justification: Works until the key moves to real code; the key cannot be replaced and every payout still needs its
  ECDSA signature.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc8ad251244575bfbe7dad9475014d0e20d40cff1'
  label: 'deployed by Ethane.app: Relayer 1'
  code: decompiled
  code_url: code/0x71790ba2157000c44aaa95e9ec7807c409d6a0766daacec656bacad2f8703668.sol
  copies: 239
  family: 6a7335e92478c3538cb2a81d5984a749
value:
  usd: 111
  basis: held
activity:
  txs_90d: 0
impact: funds-locked
action: 'Holder of key 0xadc9…5bb5: sweep this clone''s funds while the key is still a plain EOA.'
evidence_level: bytecode
checks:
- id: delegatecall
  bytecode: '0xc8ad251244575bfbe7dad9475014d0e20d40cff1'
  has: 60405180910390f35b5f73938097d831678e93f3a1
  says: the clone's execute selector delegatecalls the fixed implementation address
  for:
  - evidence-1
  - justification
  - what
- id: dispatch
  bytecode: '0x938097d831678e93f3a1608b74d08b5a434e5d83'
  has: 405260043610610028575f3560e01c806329
  says: the implementation answers only two selectors (0x29451959, 0x96fc3511); no setter
  for:
  - notes
- id: keyslot
  storage: '0xc8ad251244575bfbe7dad9475014d0e20d40cff1'
  slot: '0xad3228b676f7d3cd4284a5443f17f1962b36e491b30a40b2405849e597ba5fb5'
  is: '0x000000000000000000000000adc961647d940c4c49ac25c8aae3b026fa055bb5000000000000000000000002'
  says: the packed slot holds key 0xadc9…5bb5 and nonce 2
  for:
  - action
  - evidence-2
  - justification
  - what
- id: keycode
  code: '0xadc961647d940c4c49ac25c8aae3b026fa055bb5'
  is: empty
  says: the key has no code at the block
  for:
  - action
  - evidence-2
- id: keynonce
  nonce: '0xadc961647d940c4c49ac25c8aae3b026fa055bb5'
  is: 2
  says: the key has sent 2 transactions
  for:
  - evidence-2
- id: callerskip
  bytecode: '0x938097d831678e93f3a1608b74d08b5a434e5d83'
  has: 33606082901c1461061757834211
  says: CALLER is compared with the packed key's top 160 bits and, if equal, jumps past the deadline check that
    otherwise follows
  for:
  - what
- id: ecrec
  bytecode: '0x938097d831678e93f3a1608b74d08b5a434e5d83'
  has: 2081039080840390855afa15
  says: the recovery is a STATICCALL forwarding all remaining gas, reached regardless of which branch was taken
  for:
  - evidence-1
  - justification
  - what
- id: nosetter
  selector: '0x938097d831678e93f3a1608b74d08b5a434e5d83'
  fn: setSigner(address)
  absent: true
  says: no function in the two-selector dispatcher replaces the key
  for:
  - justification
  - what
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xc8ad251244575bfbe7dad9475014d0e20d40cff1'
  is: '14000000000000000'
  says: the clone holds 0.014 ETH
  for:
  - evidence-2
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: HIGH
reviews:
- who: r-c8ad2512, the row's refuter
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified single-key relayer-wallet clone: the caller-equals-key branch skips only the deadline
    check; the ECDSA match against the stored key always runs. Re-rated HIGH to INFORMATIONAL, PQ-17. Refuter traced
    the branch itself and agreed.'
related: []
---

## What happens

This clone delegatecalls a shared implementation that checks an ECDSA signature against one key packed in its own storage, then calls out with value. A direct call from the key still needs that signature, only skipping the deadline; with real code no signature recovers, so no one can pay out.

## Evidence

- [The clone](https://etherscan.io/address/0xc8ad251244575bfbe7dad9475014d0e20d40cff1#code) delegatecalls 0x938097d8…5d83, whose only STATICCALL is the ecrecover precompile forwarding all gas.
- [The key](https://etherscan.io/address/0xadc961647d940c4c49ac25c8aae3b026fa055bb5) is packed with nonce 2 in storage, holds no code, and has sent 2 transactions.

## Reviewer notes

### Mechanism

Unverified code, read from the disassembly with the decompiler as a lead. The 614-byte clone's own dispatcher answers two selectors: 0x96fc3511 reads its own storage mapping directly, and 0x29451959 re-wraps the call and DELEGATECALLs the fixed implementation at 0x938097d831678e93f3a1608b74d08b5a434e5d83, forwarding all gas. Inside the implementation (running in the clone's storage), slot 0xad3228b676f7d3cd4284a5443f17f1962b36e491b30a40b2405849e597ba5fb5 packs the signer's address in its top 160 bits and a nonce in the low 96 bits (currently key 0xadc961647d940c4c49ac25c8aae3b026fa055bb5, nonce 2). The function compares CALLER against that packed key (a plain shift-and-EQ) and, only if they match, jumps past the message's deadline check; either way execution reaches the same ECDSA recovery (a STATICCALL to the precompile forwarding all remaining gas, with no second skip of the match found for the direct-call path) before the funds-moving CALL. So a direct call from the key's own address still needs a signature that recovers to that same key; it only waives the deadline. No function writes the key slot, and the dispatcher has no ERC-1271 selector (0x1626ba7e, 0x20c13b0b are absent). Once the key's account has real code, EIP-8151 makes every recovery of that signature return no address (an EIP-7702 delegation at the key still works), so neither a relayed nor a direct call can match it any more and the clone's funds are stuck.

### Checks

- Header facts: this address alone, at block 26,438,999; 239 addresses run this code.
- Ruled out: fixed gas to the precompile: the STATICCALL forwards GAS; no reduction found.
- Ruled out: a full direct-call bypass: CALLER equal to the stored key skips only the deadline check (JUMPI to a JUMPDEST before the deadline compare); the same ecrecover-and-match code runs afterward for both paths, so a valid signature is still required either way.
- Ruled out: an ERC-1271 path for the key with code: no 0x1626ba7e or 0x20c13b0b selector in the implementation's dispatcher.
- Ruled out: a key setter or upgrade: the packed slot is written only by the nonce-increment SSTORE; no other function touches it, and the clone has no proxy-admin slot.
- Ruled out: the real transaction the dossier's recovery table lists for this key: it calls a different contract (selector 0x2450b446) with the key as an argument, not this clone (selector 0x29451959), so it is not cited as evidence here.
- Ruled out: a fault that someone can use today: not examined here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.

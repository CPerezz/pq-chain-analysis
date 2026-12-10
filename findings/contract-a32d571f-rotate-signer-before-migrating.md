---
id: contract-a32d571f-rotate-signer-before-migrating
format: 2
title: Bridge validators must leave the set before their accounts take real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if validators migrate; with two of the four equal-power keys gone, no batch or new set
  passes.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa32d571fa4dc0011539a0c2fbc8fdfba1dd9a76f'
  code: bytecode
  code_url: https://etherscan.io/address/0xa32d571fa4dc0011539a0c2fbc8fdfba1dd9a76f#code
  copies: 1
  upgradeable: 'no'
  admin: '0x3904f3da4399f6a03531c7abd8bc86bb8fa3bf0c'
value:
  usd: 23922
  basis: held
activity:
  txs_90d: 38
impact: funds-locked
action: Rotate each validator key out of the set with a signed set update before that validator's account takes
  real code.
evidence_level: executed
checks:
- id: threshold
  bytecode: '0xa32d571fa4dc0011539a0c2fbc8fdfba1dd9a76f'
  has: 63aaaaaaaa
  says: the code uses the power threshold 0xaaaaaaaa, two thirds of a 2^32 total
  for:
  - evidence-1
  - justification
  - what
- id: set-update
  bytecode: '0xa32d571fa4dc0011539a0c2fbc8fdfba1dd9a76f'
  has: '8060038190555084604001356005819055'
  says: after the signature check the code stores a new set checkpoint in slot 3 and the set nonce in slot 5
  for:
  - action
  - evidence-1
  - justification
  - what
- id: update-entry
  bytecode: '0xa32d571fa4dc0011539a0c2fbc8fdfba1dd9a76f'
  has: 63027ecf18
  says: the code dispatches selector 0x027ecf18, the signed set update
  for:
  - action
- id: set-nonce
  storage: '0xa32d571fa4dc0011539a0c2fbc8fdfba1dd9a76f'
  slot: '0x5'
  is: 0
  says: the validator set has never been replaced
  for:
  - notes
- id: batch-tx
  tx: '0xe9299a8ab83cd45c1f3de7e72bd3d39f6db77003459f36a9ef50ee170d60cb54'
  to: '0xa32d571fa4dc0011539a0c2fbc8fdfba1dd9a76f'
  ok: true
  says: a batch signed by three validators went through
  for:
  - evidence-2
  - what
- id: replay-code
  replay: '0xe9299a8ab83cd45c1f3de7e72bd3d39f6db77003459f36a9ef50ee170d60cb54'
  run: eip8151_signer_code
  ok: false
  says: with real code at a signing validator the same batch reverts
  for:
  - evidence-2
  - what
- id: usdc
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0xa32d571fa4dc0011539a0c2fbc8fdfba1dd9a76f'
  is: 23928294922
  says: the bridge holds about 23,928 USDC
  for:
  - what
- id: checkpoint-4x
  storage: '0xa32d571fa4dc0011539a0c2fbc8fdfba1dd9a76f'
  slot: '0x3'
  is: '0x7516339915171118da38ba021b400d3016c2076cbf9407d3ac0946baf6466a65'
  says: the stored checkpoint is that of four validators of equal power (2^30 each), set nonce 0
  for:
  - justification
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-a32d571f, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: refuted
  note: 'disagree: impact: should be funds-locked, not liveness: four validators of equal power, three must sign;
    if two migrate unprepared no batch or set update passes and the held USDC has no other exit (no owner withdrawal,
    not upgradeable) (the card was edited after this answer)'
- who: reader-26, the reader who settled the row (also its author)
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: An unverified bridge (decompiled): USDC batches and validator-set updates pass only when validators
    holding over two thirds of the power sign with ECDSA; the stored checkpoint (slot 3) is of four validators of
    equal power (2^30 each), the set has never been replaced (nonce 0), and all four have no code. A validator that
    takes real code stops counting: a migration notice (PQ-17), re-rated from the old LOW to INFORMATIONAL, a candidate
    on bytecode evidence. In use: a batch went through at block 26,382,034. The refuter objected to impact liveness:
    if two of the four migrate unprepared nothing passes, and no unsigned path moves the 23,928 USDC held (owner
    functions only set the guardian, pause, windows and limits); the reader agreed, set impact funds-locked, rewrote
    the justification with the refuter''s checkpoint check, and updated the open question with the refuter''s reading.
    The replay''s sender gas failure is this address''s filed sender-gas-limits card.'
- who: "reader-26"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: bytecode has selector 0x027ecf18 (set-update) gated only on the 0xaaaaaaaa/2^32 threshold over slot 3's stored validator set; slot 5 (nonce) is 0, so rotation is still open"
  claims: "e0b825092e30594b52662532cf4732d1c61ec21e7e1aebd2a7d2d5c239e2474c"
related: []
---

## What happens

This bridge sends out USDC batches that validators holding over two thirds of the voting power sign with ECDSA, and a new validator set needs the same signatures. A validator whose account takes real code stops counting; an EIP-7702 delegation keeps working.

## Evidence

- The [contract's code](https://etherscan.io/address/0xa32d571fa4dc0011539a0c2fbc8fdfba1dd9a76f#code) checks validator signatures against a stored set with a two-thirds power threshold.
- A [batch signed by three validators](https://etherscan.io/tx/0xe9299a8ab83cd45c1f3de7e72bd3d39f6db77003459f36a9ef50ee170d60cb54) fails when one of them has real code.

## Reviewer notes

### Mechanism

Unverified code, read from bytecode and a decompiler. Selector 0x2ba5ab69 takes the current validator set (addresses, powers), signatures and a batch; it hashes the set against the checkpoint in slot 3, recovers each signature with ecrecover (all gas forwarded) and requires summed power above 0xaaaaaaaa of a 2^32 total. The batch then waits a dispute window and is executed by 0x035c6886 without signatures. Selector 0x027ecf18 (new set, current set, signatures) is guarded only by the pause check, verifies the current set the same way with the 0xaaaaaaaa threshold, then stores the new checkpoint in slot 3 and the new set nonce in slot 5. Slot 5 is 0 at the block, so the set was never replaced. The traced batch passed four validators of equal power with three signatures. The owner (an account without code) can pause, set the guardian, the dispute window and rate limits; no owner path replaces the set. Slot 6, the event counter, is 11 and batches ran in the last two weeks before the block.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for validators with code: neither 0x1626ba7e nor 0x20c13b0b is in the bytecode.
- Ruled out: a fixed gas amount: every STATICCALL in the code forwards GAS.
- Ruled out: beside this notice, the replay under EIP-8151 alone runs out of gas at the sender's limit of 159,104 (it used 153,393 today): a sender-gas-limits issue for the reader to file as its own card.

### Questions

- Selectors 0x621b2fa5 and 0xb53f5227 (two uint256 arguments, names unknown): a refuter's disassembly found the only outbound USDC transfers in executeBatch and its retry, so neither should move the held USDC without validator signatures; a reading of the decompiled functions would confirm it.
- Who holds the four validator keys is not shown on chain.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.

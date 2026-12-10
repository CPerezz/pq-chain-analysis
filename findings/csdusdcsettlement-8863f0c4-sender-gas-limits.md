---
id: csdusdcsettlement-8863f0c4-sender-gas-limits
format: 2
title: Trade locks sent with tight gas limits run out of gas under EIP-8151
status: candidate
severity: LOW
justification: A lock sent with today's tight limit fails; the sender fixes it with a higher limit, so it is LOW.
category: breaks-at-activation
pattern: PQ-18
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x8863f0c477a30bb5a2077c813f42250d7fbefcb9'
  name: CsdUsdcSettlement
  code: verified
  code_url: https://etherscan.io/address/0x8863f0c477a30bb5a2077c813f42250d7fbefcb9#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 143
impact: liveness
action: Re-estimate the gas limit of lock transactions under EIP-8151 instead of reusing today's tight estimates.
evidence_level: executed
checks:
- id: cap
  source: '0x8863f0c477a30bb5a2077c813f42250d7fbefcb9'
  file: contracts/CsdUsdcSettlement.sol
  line: 109
  has: uint256 public constant MAX_USDC_PER_TRADE  = 30_000_000;
  says: a trade locks at most 30 USDC
  for:
  - what
- id: lock-buyer
  source: '0x8863f0c477a30bb5a2077c813f42250d7fbefcb9'
  file: contracts/CsdUsdcSettlement.sol
  line: 319
  has: if (_recover(authHash, authSig) != auth.buyer) revert BadSignature();
  says: the lock recovers the buyer's signature and requires it to match
  for:
  - evidence-2
  - what
- id: lock-csd
  source: '0x8863f0c477a30bb5a2077c813f42250d7fbefcb9'
  file: contracts/CsdUsdcSettlement.sol
  line: 361
  has: if (_recover(csdOwnershipDigest(authHash), p.sig) != keyAddress) revert CsdAddressProofInvalid();
  says: the lock recovers a second signature, from the CSD address key
  for:
  - evidence-2
  - what
- id: ecrecover
  source: '0x8863f0c477a30bb5a2077c813f42250d7fbefcb9'
  file: contracts/CsdUsdcSettlement.sol
  line: 790
  has: address signer = ecrecover(digest, v, r, s);
  says: the recovery is the ecrecover precompile
  for:
  - evidence-2
  - what
- id: escrow
  source: '0x8863f0c477a30bb5a2077c813f42250d7fbefcb9'
  file: contracts/CsdUsdcSettlement.sol
  line: 345
  has: if (!IERC20(auth.usdc).transferFrom(auth.buyer, address(this), lockAmount))
  says: what the contract escrows is the buyers' USDC
  for:
  - whose
- id: all-gas
  bytecode: '0x8863f0c477a30bb5a2077c813f42250d7fbefcb9'
  has: 60405180830381855afa158015
  says: the precompile calls pass all remaining gas (GAS before STATICCALL)
  for:
  - action
  - justification
- id: tx
  tx: '0xebe1ecc76d515c0256c07aeb547b6e9040eba3c6291c19e0aa641e60685c9efe'
  to: '0x8863f0c477a30bb5a2077c813f42250d7fbefcb9'
  ok: true
  says: the lock transaction calls this contract and succeeded
  for:
  - evidence-1
- id: replay-today
  replay: '0xebe1ecc76d515c0256c07aeb547b6e9040eba3c6291c19e0aa641e60685c9efe'
  run: today
  ok: true
  says: replayed with today's rules, the lock succeeds as it did
  for:
  - evidence-1
  - justification
  - what
- id: replay-8151
  replay: '0xebe1ecc76d515c0256c07aeb547b6e9040eba3c6291c19e0aa641e60685c9efe'
  run: eip8151
  ok: false
  says: replayed under EIP-8151 with its sender's gas limit, the lock runs out of gas
  for:
  - action
  - evidence-1
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-8863f0c4, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-65, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: LOW
  note: 'kept: CsdUsdcSettlement: a lock checks two ECDSA signatures; real lock 0xebe1 used 199,582 of a 202,333
    limit and runs out of gas under EIP-8151 in the study''s replay; the sender sets the limit, so LOW PQ-18, candidate
    until a more-gas replay is recorded. Refuter agreed; check accepted.'
- who: "reader-65"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the lock recovers two signatures with ecrecover (CsdUsdcSettlement.sol 319, 361, 790) passing all gas; tx 0xebe1 used 199,582 of 202,333; the study's replay runs out under EIP-8151"
  claims: "6c47a0553906db0cda6d746fe6ea36ac81173a8c93ec161b2c8b536058b2ecdd"
related: []
---

## What happens

Buyers lock up to 30 USDC here for a trade, and each lock checks two ECDSA signatures: the buyer's and that of its CSD address key. A real lock sent with a tight gas limit runs out of gas once EIP-8151 makes each check cost more.

## Evidence

- This [lock transaction](https://etherscan.io/tx/0xebe1ecc76d515c0256c07aeb547b6e9040eba3c6291c19e0aa641e60685c9efe) succeeds today and runs out of gas at its own limit when replayed under EIP-8151.
- The [lock function](https://etherscan.io/address/0x8863f0c477a30bb5a2077c813f42250d7fbefcb9#code) recovers the buyer's and the CSD key's signatures with ecrecover.

## Reviewer notes

### Mechanism

lockCsdUsdcAuthorization (selector 0x7ca6ec92) calls _lock, which recovers the buyer's EIP-712 signature (line 319) and the CSD address key's signature over the ownership digest (line 361), both through _recover (line 790, ecrecover). Every STATICCALL in the runtime code takes GAS as its gas argument, and no PUSH2 0x0bb8 is present, so no fixed gas amount is given to the precompile. Transaction 0xebe1...9efe (block 26,355,696, sender 0x71cd...bd0, gas limit 202,333) used 199,582 gas today; under EIP-8151 the replay used all 202,333 and ran out of gas. It calls lockCsdUsdcAuthorization without a permit, so no other contract checks a signature in it; USDC transferFrom checks none. At the block the contract holds no USDC and totalLocked is 0; a lock that is never settled is refunded by refundExpiredLock without a signature.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: A fixed gas amount (fixed-gas-recovery): every STATICCALL forwards GAS and the code has no PUSH2 0x0bb8.
- Ruled out: Replay 0xcb5a8fb437aa165ebbae3219e9d56061c6d7d939d47b6b9c07ba3a9bc2b6bc25 fails only when the buyer's account has real code (run eip8151_signer_code) and passes under EIP-8151 alone and with a delegation: a separate migration notice for buyers, not folded in here.
- Ruled out: Locked funds: refundExpiredLock returns an expired lock to the buyer without any signature (line 367), and the contract holds no USDC and totalLocked is 0 at the block.

### Questions

- The dossier has no eip8151_more_gas run for 0xebe1ecc76d515c0256c07aeb547b6e9040eba3c6291c19e0aa641e60685c9efe: does the same lock succeed under EIP-8151 with a higher gas limit, and how much more gas does it use? The claim that more gas fixes it rests on the code forwarding all gas to each recovery.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.

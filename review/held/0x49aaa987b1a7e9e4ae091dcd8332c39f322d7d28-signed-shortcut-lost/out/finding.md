---
id: transitstation-49aaa987-rotate-signer-before-migrating
format: 2
title: Transit orders stop if the quote signer's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the quote signer moves to real code; an authorised caller can replace that key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x49aaa987b1a7e9e4ae091dcd8332c39f322d7d28'
  name: TransitStation
  code: verified
  code_url: https://etherscan.io/address/0x49aaa987b1a7e9e4ae091dcd8332c39f322d7d28#code
  copies: 1
  upgradeable: 'no'
  admin: '0x0000000000417626ef34d62c4dc189b021603f2f'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 3690
impact: liveness
action: Replace the quote signer with setQuoteSigner before moving that key's account to real code.
evidence_level: executed
checks:
- id: recover
  source: '0x49aaa987b1a7e9e4ae091dcd8332c39f322d7d28'
  file: src/transit/TransitStation.sol
  lines:
  - 594
  - 596
  has: if (signer != quoteSigner) revert InvalidSigner(signer);
  says: the quote's digest is recovered with ECDSA and must equal the stored quoteSigner
  for:
  - evidence-1
  - justification
  - what
- id: stored
  source: '0x49aaa987b1a7e9e4ae091dcd8332c39f322d7d28'
  file: src/transit/TransitStation.sol
  lines:
  - 110
  - 111
  has: address public quoteSigner;
  says: the quote signer is a stored backend key
  for:
  - evidence-1
  - what
- id: setter
  source: '0x49aaa987b1a7e9e4ae091dcd8332c39f322d7d28'
  file: src/transit/TransitStation.sol
  lines:
  - 423
  - 426
  has: function setQuoteSigner(address signer) external requiresAuth {
  says: setQuoteSigner replaces the key, callable by the owner or an allowed role
  for:
  - action
  - justification
  - what
- id: owner
  call: '0x49aaa987b1a7e9e4ae091dcd8332c39f322d7d28'
  fn: owner()(address)
  is: '0x0000000000417626Ef34D62C4DC189b021603f2F'
  says: the owner that can call setQuoteSigner is set (a Safe)
  for:
  - action
  - justification
- id: signer
  call: '0x49aaa987b1a7e9e4ae091dcd8332c39f322d7d28'
  fn: quoteSigner()(address)
  is: '0xE4a40e9E04eb7F33368D998FD423073b778Ce420'
  says: the quote signer at the block
  for:
  - action
  - what
- id: signer-code
  code: '0xe4a40e9e04eb7f33368d998fd423073b778ce420'
  is: empty
  says: the quote signer has no code at the block, so it signs today
  for:
  - notes
- id: collect
  source: '0x49aaa987b1a7e9e4ae091dcd8332c39f322d7d28'
  file: src/transit/TransitStation.sol
  lines:
  - 604
  - 608
  has: offer.safeTransferFrom(msg.sender, offerReceiver, net);
  says: the money moved is the submitting user's own offer
  for:
  - whose
- id: tx
  tx: '0x983a61635aa5fbf8128b38277c563b6998d4182679d18bfe745b904ac1bbe4fc'
  to: '0x49aaa987b1a7e9e4ae091dcd8332c39f322d7d28'
  ok: true
  says: a real order sent straight to this station succeeded
  for:
  - evidence-2
- id: replay-code
  replay: '0x983a61635aa5fbf8128b38277c563b6998d4182679d18bfe745b904ac1bbe4fc'
  run: eip8151_signer_code
  ok: false
  says: with real code at the quote signer the order reverts
  for:
  - evidence-2
  - what
- id: replay-7702
  replay: '0x983a61635aa5fbf8128b38277c563b6998d4182679d18bfe745b904ac1bbe4fc'
  run: eip8151_signer_delegated
  ok: true
  says: with an EIP-7702 delegation at the quote signer the order succeeds
  for:
  - evidence-2
  - what
- id: paused
  call: '0x49aaa987b1a7e9e4ae091dcd8332c39f322d7d28'
  fn: paused()(bool)
  is: 'false'
  says: the station is not paused at the block
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews: []
related: []
---

## What happens

Every order submitted to this Transit station needs a quote signed with ECDSA by one stored backend key. If that key's account takes real code, new orders here are refused until an authorised caller sets a new key; an EIP-7702 delegation keeps working.

## Evidence

- [_verifyAndCollect](https://etherscan.io/address/0x49aaa987b1a7e9e4ae091dcd8332c39f322d7d28#code) recovers the quote's signer and reverts unless it equals the stored quoteSigner.
- A real [order](https://etherscan.io/tx/0x983a61635aa5fbf8128b38277c563b6998d4182679d18bfe745b904ac1bbe4fc) reverts when replayed with real code at the quote signer, and succeeds with a delegation.

## Reviewer notes

### Mechanism

submitOrder and submitOrderWithPermit both call _verifyAndCollect, which builds the EIP-712 digest of the quote, recovers it with OpenZeppelin ECDSA.recover (the plain precompile, no ERC-1271 branch) and reverts with InvalidSigner unless the result equals the stored quoteSigner (lines 594-596). setQuoteSigner (lines 423-427) is guarded by requiresAuth: the owner, or a caller the RolesAuthority allows (Auth.sol line 35). At the block the owner is a Safe 1.3.0 with 3 of 5 owners, and the authority's owner is the same Safe. quoteSigner is 0xe4a4...e420, an account with no code and nonce 0, the only address recovered in 75 calls of the two-week window. The contract is not paused at the block.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: the row's permit claim: submitOrderWithPermit calls the offer token's own permit, a recovery in the token, not here; on failure it falls back to an existing allowance (lines 280-285), so a holder with real code can approve and call submitOrder. That is the token's card.
- Ruled out: an ERC-1271 or second path for the quote: _verifyAndCollect has none, and no function submits an order without a quote (lines 241-287, 594-596).
- Ruled out: a break with nobody migrating: replay 0x983a... succeeds under EIP-8151 alone; replay 0xc34c... fails under EIP-8151 alone but its root is an account's execute (0xe9ae5c53), a tight sender gas limit that belongs to that sender's own card, not to this contract; the recovery here forwards all gas.
- Ruled out: dormancy: paused() is false at the block, and orders are submitted (3,690 calls in the 90 days to the block).
- Ruled out: orders bridged in from peer stations: _lzReceive queues them without a quote (lines 617-632); only submissions on this station need the quote signature.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.

---
id: m4arena-afbfd4e7-signature-rechecked
format: 2
title: M4Arena players moving a fight key to real code can void signed turns
status: confirmed
severity: CRITICAL
justification: An honest player who relied on signed turns can lose its entry, and nobody can change the arena.
category: voided-by-migration
pattern: PQ-15
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xafbfd4e71045a12ee032848d9f965efc16a7d2af'
  name: M4Arena
  code: verified
  code_url: https://etherscan.io/address/0xafbfd4e71045a12ee032848d9f965efc16a7d2af#code
  copies: 1
  upgradeable: 'no'
  admin: '0xbeed5427b0e728ac7efaad279c51d511472f9ee2'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 18
impact: funds-loss
action: Deploy an arena that does not trust ECDSA from fight keys with real code, and pause new challenges here
  before EIP-8151 activates.
evidence_level: source
checks:
- id: signedby
  source: '0xafbfd4e71045a12ee032848d9f965efc16a7d2af'
  file: src/M4Arena.sol
  lines:
  - 497
  - 499
  has: return err == ECDSA.RecoverError.NoError && who != address(0) && who == key;
  says: a signature counts only if ECDSA recovers the side's fight key
  for:
  - action
  - evidence-1
  - justification
  - what
- id: replay-sigs
  source: '0xafbfd4e71045a12ee032848d9f965efc16a7d2af'
  file: src/M4Arena.sol
  lines:
  - 488
  - 489
  has: if (!_signedBy(digest, x.sigB, f.keyB)) revert BadSignature(t, 1);
  says: settle and dispute need both fight keys' signatures on every turn
  for:
  - evidence-1
  - justification
  - what
- id: cheat
  source: '0xafbfd4e71045a12ee032848d9f965efc16a7d2af'
  file: src/M4Arena.sol
  line: 540
  has: 'if (!_signedBy(digest, sig, side == 0 ? f.keyA : f.keyB)) revert BadSignature(turn, side);'
  says: a cheat proof needs the cheater's fight key signature
  for:
  - evidence-1
  - justification
  - what
- id: lockcommit
  source: '0xafbfd4e71045a12ee032848d9f965efc16a7d2af'
  file: src/M4Arena.sol
  line: 314
  has: 'if (!_signedBy(digest, sig, side == 0 ? f.keyA : f.keyB)) revert BadSignature(d.t + 1, side);'
  says: binding a player to its signed seal needs its fight key signature
  for:
  - what
- id: pays
  source: '0xafbfd4e71045a12ee032848d9f965efc16a7d2af'
  file: src/M4Arena.sol
  line: 566
  has: 'spore.safeTransfer(winner == 0 ? f.a : f.b, toWinner);'
  says: the result pays the winner the battle's SPORE
  for:
  - justification
  - what
- id: stake-in
  source: '0xafbfd4e71045a12ee032848d9f965efc16a7d2af'
  file: src/M4Arena.sol
  line: 221
  has: spore.safeTransferFrom(msg.sender, address(this), entry);
  says: the SPORE held is the players' entries
  for:
  - whose
- id: owner-fns
  source: '0xafbfd4e71045a12ee032848d9f965efc16a7d2af'
  file: src/M4Arena.sol
  lines:
  - 395
  - 413
  has: function setRewardsTo(address to) external onlyOwner {
  says: the owner can only pause, set entries and the rewards address
  for:
  - evidence-2
  - justification
- id: pause
  source: '0xafbfd4e71045a12ee032848d9f965efc16a7d2af'
  file: src/M4Arena.sol
  lines:
  - 395
  - 396
  has: paused = paused_;
  says: the owner can pause new challenges
  for:
  - action
- id: owner
  call: '0xafbfd4e71045a12ee032848d9f965efc16a7d2af'
  fn: owner()(address)
  is: '0xbeed5427b0e728ac7efaad279c51d511472f9ee2'
  says: the arena's owner
  for:
  - action
- id: no-proxy
  storage: '0xafbfd4e71045a12ee032848d9f965efc16a7d2af'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: no EIP-1967 implementation
  for:
  - evidence-2
  - justification
- id: spore-bal
  call: '0x34fee42698a94c7c6aa5ff674dcc26655ee9990c'
  fn: balanceOf(address)(uint256)
  args:
  - '0xafbfd4e71045a12ee032848d9f965efc16a7d2af'
  is: '500000000000000000000'
  says: the arena holds 500 SPORE
  for:
  - evidence-2
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: CRITICAL
reviews:
- who: r-afbfd4e7, the row's refuter
  date: 2026-11-30
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-11-30
  by: ai-assisted
  verdict: confirmed
  rating: CRITICAL
  note: 'kept: M4Arena: players stake an entry and play turns signed by per-fight keys; settle, dispute and proveCheat
    recover those ECDSA signatures later. A player that moves its fight key to real code voids its signed turns
    and seals, so the opponent can neither settle nor prove a cheat; no proxy, no key replacement. PQ-15, CRITICAL.
    Fight 2 open with a 500 SPORE challenge. Refuter agreed with no objection. Replay 0x1adf656d belongs to the
    address''s sender-gas-limits row.'
related: []
---

## What happens

M4Arena holds two players' SPORE and pays from turns both fight keys signed with ECDSA; a changed move is proven by the cheater's signed seal. A player who moves its fight key to real code voids those signatures, so the opponent can neither settle nor prove a cheat. EIP-7702 delegations still work.

## Evidence

- [settle and proveCheat](https://etherscan.io/address/0xafbfd4e71045a12ee032848d9f965efc16a7d2af#code) accept a turn or seal only if ECDSA recovers the side's fight key.
- [M4Arena](https://etherscan.io/address/0xafbfd4e71045a12ee032848d9f965efc16a7d2af#code) is not a proxy; its owner can only pause, set entries and the rewards address. It holds 500 SPORE.

## Reviewer notes

### Mechanism

challenge and accept store each side's fight key (keyA, keyB) and take the entry. settle and dispute replay the turns through _replay, which requires each turn's digest to recover, with OpenZeppelin ECDSA in _signedBy, to keyA and keyB (lines 485-489). lockCommit binds a walked-away player to its signed seal the same way (line 314), and proveCheat makes a player lose when its signed seal differs from the one it sealed on chain (_cheat, line 540). The keys are fixed for the fight; the owner functions (lines 395-413) only pause, set entries and the rewards address, and there is no proxy. Under EIP-8151, once a fight key's account has real code, every signature of that key stops recovering: the opponent cannot settle from the signed turns or prove a changed move, so a player can play turns on the site, move its key to real code, take the fight on chain and seal different moves, and the on-chain result pays the winner (lines 549-575). At the block the arena is not paused, six fights exist and it holds 500 SPORE.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: The signer taking its stake back without migrating: once a fight is accepted, cancel no longer applies (line 250) and the entry leaves only through settle, claim, timeout or a cheat proof.
- Ruled out: An ERC-1271 path for fight keys with code: _signedBy has none (lines 497-500).
- Ruled out: Replay 0x1adf656d... fails under EIP-8151 alone on its sender's gas limit; that is the separate sender gas limits finding on this address, not cited here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-30: reviewed again and rewritten from checks that were re-run.

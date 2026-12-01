---
id: pokeraidhookv2-b1160236-own-signature-only-exit
format: 2
title: PokeRaid players lose raid credit once their account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a player migrates; the raid is inactive and the owner would restart it.
category: migration-notice
pattern: PQ-16
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb1160236017bbc3fe961957a785e24efd808c0cc'
  name: PokeRaidHookV2
  code: verified
  code_url: https://etherscan.io/address/0xb1160236017bbc3fe961957a785e24efd808c0cc#code
  copies: 2
  family: 50ec7f1f4326388a5710eb1c24f7366e
  upgradeable: 'no'
  admin: '0x4ff8a2b91be16b6f6217eb2931124747b770fa0a'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 8
impact: liveness
action: Tell router-assisted players to claim before migrating, or add an ERC-1271 path for the proof.
evidence_level: source
checks:
- id: own-sig
  source: '0xb1160236017bbc3fe961957a785e24efd808c0cc'
  file: contracts/MonsterRaidV4HookV2.sol
  lines:
  - 999
  - 1002
  has: if (recovered != proof.user) {
  says: the recovered address must equal the proof's own user field
  for:
  - action
  - evidence-1
  - justification
  - what
- id: router-gate
  source: '0xb1160236017bbc3fe961957a785e24efd808c0cc'
  file: contracts/MonsterRaidV4HookV2.sol
  lines:
  - 491
  - 492
  has: if (_isAuthorizedRouteSender(sender) && routerAssistedPrototypeEnabled) {
  says: the authorized router's swaps run the attribution path
  for:
  - what
- id: skip
  source: '0xb1160236017bbc3fe961957a785e24efd808c0cc'
  file: contracts/MonsterRaidV4HookV2.sol
  lines:
  - 936
  - 937
  has: _setPrototypeSkip(sender, prototype.swapKind, attributionReason);
  says: a failed attribution skips the credit instead of reverting the swap
  for:
  - what
- id: only-hook
  source: '0xb1160236017bbc3fe961957a785e24efd808c0cc'
  file: contracts/PokeRaidCore.sol
  line: 358
  has: function recordVerifiedAttack(address user, uint256 ethAmount) external onlyHook {
  says: only this hook can record verified raid damage
  for:
  - action
  - justification
  - what
- id: credit
  source: '0xb1160236017bbc3fe961957a785e24efd808c0cc'
  file: contracts/PokeRaidCore.sol
  lines:
  - 540
  - 541
  has: userDamage[raidId][user] += creditedDamage;
  says: the credited damage is recorded against the attributed user
  for:
  - whose
- id: trophy
  source: '0xb1160236017bbc3fe961957a785e24efd808c0cc'
  file: contracts/PokeRaidCore.sol
  line: 280
  has: function getTopWarriors(uint256 raidId) external view returns (TopWarrior[3] memory) {
  says: credited damage ranks players toward a trophy
  for:
  - whose
- id: raid-off
  call: '0xfb128ae98aafd5455ad642dd80a8c4f77dc3dd16'
  fn: isRaidActive()(bool)
  is: 'false'
  says: no raid is active at the block
  for:
  - justification
- id: owner-live
  code: '0x4ff8a2b91be16b6f6217eb2931124747b770fa0a'
  is: delegation
  target: '0x63c0c19a282a1b52b07dd5a65b58948a07dae32b'
  says: the owner is a live EIP-7702 account that can restart a raid
  for:
  - justification
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-b1160236, the row's refuter
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: PokeRaidHookV2: _resolveAuthenticatedUser compares the recovery with the proof''s own user field,
    so a player whose account takes code loses its credits (a failed match skips the credit without reverting the
    swap); no direct path credits a user; the raid is dormant but anyone can start the next one. Moved to own-signature-only-exit
    (PQ-16), INFORMATIONAL. Refuter agreed.'
related: []
---

## What happens

A player who swaps through the authorized router is credited for raid damage only if a proof recovers to that player. Once that account takes real code the credit is skipped, not the swap; a delegation keeps working. No direct call grants it.

## Evidence

- [_resolveAuthenticatedUser](https://etherscan.io/address/0xb1160236017bbc3fe961957a785e24efd808c0cc#code) requires the recovered address to equal the proof's own user field.

## Reviewer notes

### Mechanism

_afterSwap (MonsterRaidV4HookV2.sol lines 479-497) routes a swap from the authorized router to _runRouterAssistedPrototype when routerAssistedPrototypeEnabled. That calls _resolveAuthenticatedUser (lines 965-1006): it decodes an AttributionProof from hookData, builds an EIP-712 digest and requires digest.recover(proof.signature) to equal proof.user (lines 999-1002); on mismatch it returns attributionValid=false. _runRouterAssistedPrototype then calls _setPrototypeSkip instead of _executeRouterAssistedBuy/Sell (lines 935-953), so core.recordVerifiedAttack (PokeRaidCore.sol line 358, onlyHook) is never called and the player's raid damage (userDamage, feeding getTopWarriors and the trophy mint at claim time) is not credited for that swap. No function lets the player call recordVerifiedAttack directly or through any other role; onlyHook restricts it to this contract. The swap itself still executes through the pool; only the reward credit is lost. core.isRaidActive() is false at the block, so the whole assisted path is currently unreachable; the owner (an EIP-7702 account) can start a new round.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: a fixed signer: the recovered address is compared with the proof's own user field, not a stored key (lines 999-1002).
- Ruled out: a direct call for the credit: recordVerifiedAttack is onlyHook (PokeRaidCore.sol line 358); nothing else credits userDamage for this path.
- Ruled out: a trusted-attack-router shortcut counting as a direct path for the player: prepareAttackContext (lines 373-384) is a separate privileged caller (trustedAttackRouter), not the player acting for itself.
- Ruled out: locked funds: the swap executes regardless; only the reward attribution for that swap is skipped.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.

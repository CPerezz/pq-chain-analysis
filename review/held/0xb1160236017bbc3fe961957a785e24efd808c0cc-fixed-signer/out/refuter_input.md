# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
PokeRaid players can get raid credit by a direct call, no signature needed

Contract: PokeRaidHookV2 0xb1160236017bbc3fe961957a785e24efd808c0cc
Found by: eip-8151-impact · A signed shortcut (a permit, a signed order, a relayed call) stops working for an account with real code; the direct call still works.
Holds in ETH and priced tokens: $0, users' funds (this address)
Activity: 8 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0xb1160236017bbc3fe961957a785e24efd808c0cc#code)

Why this severity: A player can skip the signed proof entirely by calling PokeRouter.attackWithETH directly for the same credit.

What happens: Swapping through the generic authorized router only credits raid damage if hookData carries a proof signed by that same player. PokeRouter, the trusted attack router, lets any account call attackWithETH directly for the same credit, no signature at all.

What the team can do: (left empty)

Evidence:
- [attackWithETH](https://repo.sourcify.dev/contracts/full_match/1/0xb467ceCFdE94b40106c326f3bc6931c4D4dBF05d/) calls prepareAttackContext(msg.sender) with no signature before swapping.

# Sentences of What happens

- what-1: Swapping through the generic authorized router only credits raid damage if hookData carries a proof signed by that same player.  (checks: own-sig, router-gate)
- what-2: PokeRouter, the trusted attack router, lets any account call attackWithETH directly for the same credit, no signature at all.  (checks: direct-call, prep-call, trusted-match)

# Other parts and their checks

- evidence-1: checks direct-call, prep-call
- justification: checks own-sig, direct-call, prep-call, trusted-match
- whose (users): checks credit, trophy
- pattern PQ-19, severity INFORMATIONAL, impact liveness, evidence level source

# The author's checks, as run

- [ok] own-sig: the generic router's path requires the recovered address to equal the proof's own user field
    {"source": "0xb1160236017bbc3fe961957a785e24efd808c0cc", "file": "contracts/MonsterRaidV4HookV2.sol", "lines": [999, 1002], "has": "if (recovered != proof.user) {"}
    found: contracts/MonsterRaidV4HookV2.sol lines 999-1002: address recovered = digest.recover(proof.signature); if (recovered != proof.user) { return (false, proof.user, 0, SKIP_I
- [ok] router-gate: the authorized router's swaps run the signed attribution path
    {"source": "0xb1160236017bbc3fe961957a785e24efd808c0cc", "file": "contracts/MonsterRaidV4HookV2.sol", "lines": [491, 492], "has": "if (_isAuthorizedRouteSender(sender) && routerAssistedPrototypeEnabled) {"}
    found: contracts/MonsterRaidV4HookV2.sol lines 491-492: if (_isAuthorizedRouteSender(sender) && routerAssistedPrototypeEnabled) { _runRouterAssistedPrototype(sender, key, param
- [ok] direct-call: attackWithETH is a plain external function, open to any caller
    {"source": "0xb467cecfde94b40106c326f3bc6931c4d4dbf05d", "file": "contracts/PokeRouter.sol", "line": 166, "has": "function attackWithETH(uint256 minPonkOut, uint256 deadline) external payable nonReentrant returns (BalanceDelta delta) {"}
    found: contracts/PokeRouter.sol lines 166-166: function attackWithETH(uint256 minPonkOut, uint256 deadline) external payable nonReentrant returns (BalanceDelta delta) 
- [ok] prep-call: PokeRouter credits msg.sender directly, with no signature
    {"source": "0xb467cecfde94b40106c326f3bc6931c4d4dbf05d", "file": "contracts/PokeRouter.sol", "lines": [196, 197], "has": "hook.prepareAttackContext("}
    found: contracts/PokeRouter.sol lines 196-197: hook.prepareAttackContext( msg.sender, expectedPoolId, PokeRaidHook.SwapKind.BuyMonster, hook.ROUTER_DIRECT_BUY_FLAG()
- [ok] trusted-match: PokeRouter is the configured trusted attack router
    {"call": "0xb1160236017bbc3fe961957a785e24efd808c0cc", "fn": "trustedAttackRouter()(address)", "is": "0xb467cecfde94b40106c326f3bc6931c4d4dbf05d"}
    found: 0xb467cecfde94b40106c326f3bc6931c4d4dbf05d
- [ok] credit: the credited damage is recorded against the attributed user either way
    {"source": "0xb1160236017bbc3fe961957a785e24efd808c0cc", "file": "contracts/PokeRaidCore.sol", "lines": [540, 541], "has": "userDamage[raidId][user] += creditedDamage;"}
    found: contracts/PokeRaidCore.sol lines 540-541: userDamage[raidId][user] += creditedDamage;
- [ok] trophy: credited damage ranks players toward a trophy
    {"source": "0xb1160236017bbc3fe961957a785e24efd808c0cc", "file": "contracts/PokeRaidCore.sol", "line": 280, "has": "function getTopWarriors(uint256 raidId) external view returns (TopWarrior[3] memory) {"}
    found: contracts/PokeRaidCore.sol lines 280-280: function getTopWarriors(uint256 raidId) external view returns (TopWarrior[3] memory) {

# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
Curve gauge permit stops working for accounts that take real code

Contract: LiquidityGaugeV6 0x621ef98282ac42d2bf4c20fc73912a16599e12fb · project curve
Found by: eip-8151-impact · A signed shortcut (a permit, a signed order, a relayed call) stops working for an account with real code; the direct call still works.
Holds in ETH and priced tokens: $95, users' funds
Activity: 1 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0x621ef98282ac42d2bf4c20fc73912a16599e12fb#code)

Why this severity: Lost only by moving the holder's account to real code; approve still works and a 7702 delegation keeps permit working.

What happens: A holder can approve a spender by signature (permit) or by a direct call. permit only recovers an ECDSA signature, with no ERC-1271 fallback. A holder whose account takes real code loses permit and keeps approve. No one holds gauge tokens at this block; the live gauge still takes deposits.

What the team can do: Use the direct approve call after moving your account to real code; the signed permit path stops working there.

Evidence:
- [permit](https://etherscan.io/address/0x621ef98282ac42d2bf4c20fc73912a16599e12fb#code) recovers the owner's signature with ecrecover and requires it to equal the owner named in the call.
- [approve](https://etherscan.io/address/0x621ef98282ac42d2bf4c20fc73912a16599e12fb#code) sets the caller's allowance without any signature, so the same act stays open without one.
- [The code](https://etherscan.io/address/0x621ef98282ac42d2bf4c20fc73912a16599e12fb#code) comments that it supports contract wallets through ERC-1271, but never asks one: the interface selector is absent from the bytecode.

# Sentences of What happens

- what-1: A holder can approve a spender by signature (permit) or by a direct call.  (checks: permit-recover, approve-direct)
- what-2: permit only recovers an ECDSA signature, with no ERC-1271 fallback.  (checks: permit-recover, no-erc1271)
- what-3: A holder whose account takes real code loses permit and keeps approve.  (checks: permit-recover, approve-direct)
- what-4: No one holds gauge tokens at this block; the live gauge still takes deposits.  (checks: supply-zero, not-killed, deposit-fn)

# Other parts and their checks

- evidence-1: checks permit-recover, permit-owner-arg
- evidence-2: checks approve-direct
- evidence-3: checks erc1271-comment, no-erc1271, no-erc1271-legacy
- justification: checks permit-recover, approve-direct
- action: checks approve-direct, permit-recover
- whose (users): checks claim-pays, reward-registered
- pattern PQ-19, severity INFORMATIONAL, impact liveness, evidence level source
- facts the author states beside the tool's: {"project": "curve"}

# The author's checks, as run

- [ok] permit-recover: permit recovers the signature with ecrecover and requires it to equal the owner argument
    {"source": "0x621ef98282ac42d2bf4c20fc73912a16599e12fb", "file": "LiquidityGaugeV6.vy", "line": 573, "has": "assert ecrecover(digest, _v, _r, _s) == _owner"}
    found: LiquidityGaugeV6.vy lines 573-573: assert ecrecover(digest, _v, _r, _s) == _owner # dev: invalid signature
- [ok] permit-owner-arg: the owner whose signature permit requires is the address named in the call
    {"source": "0x621ef98282ac42d2bf4c20fc73912a16599e12fb", "file": "LiquidityGaugeV6.vy", "lines": [534, 536], "has": "_owner: address,"}
    found: LiquidityGaugeV6.vy lines 534-536: def permit( _owner: address, _spender: address,
- [ok] no-erc1271: the final ERC-1271 selector appears nowhere in the runtime code
    {"bytecode": "0x621ef98282ac42d2bf4c20fc73912a16599e12fb", "has": "1626ba7e", "absent": true}
    found: absent in 10,725 bytes
- [ok] no-erc1271-legacy: the legacy ERC-1271 selector also appears nowhere in the runtime code
    {"bytecode": "0x621ef98282ac42d2bf4c20fc73912a16599e12fb", "has": "20c13b0b", "absent": true}
    found: absent in 10,725 bytes
- [ok] erc1271-comment: the comment above permit claims contract-wallet support through ERC-1271
    {"source": "0x621ef98282ac42d2bf4c20fc73912a16599e12fb", "file": "LiquidityGaugeV6.vy", "line": 547, "has": "Supports smart contract wallets which implement ERC1271"}
    found: LiquidityGaugeV6.vy lines 547-547: @dev Supports smart contract wallets which implement ERC1271
- [ok] approve-direct: approve sets the caller's allowance directly, with no signature
    {"source": "0x621ef98282ac42d2bf4c20fc73912a16599e12fb", "file": "LiquidityGaugeV6.vy", "lines": [514, 527], "has": "self.allowance[msg.sender][_spender] = _value"}
    found: LiquidityGaugeV6.vy lines 514-527: def approve(_spender : address, _value : uint256) -> bool: """ @notice Approve the passed address to transfer the specif
- [ok] supply-zero: the gauge's total supply is zero, so no account holds its tokens
    {"call": "0x621ef98282ac42d2bf4c20fc73912a16599e12fb", "fn": "totalSupply()(uint256)", "is": 0}
    found: 0
- [ok] not-killed: the gauge is not killed
    {"call": "0x621ef98282ac42d2bf4c20fc73912a16599e12fb", "fn": "is_killed()(bool)", "is": false}
    found: False
- [ok] deposit-fn: deposit mints gauge tokens to a caller who sends the pool's LP tokens
    {"source": "0x621ef98282ac42d2bf4c20fc73912a16599e12fb", "file": "LiquidityGaugeV6.vy", "line": 407, "has": "def deposit(_value: uint256, _addr: address = msg.sender"}
    found: LiquidityGaugeV6.vy lines 407-407: def deposit(_value: uint256, _addr: address = msg.sender, _claim_rewards: bool = False):
- [ok] crv-held: the CRV the gauge holds, about 464 tokens
    {"call": "0xd533a949740bb3306d119cc777fa900ba034cd52", "fn": "balanceOf(address)(uint256)", "args": ["0x621ef98282ac42d2bf4c20fc73912a16599e12fb"], "is": 463719459786634031957}
    found: 463719459786634031957
- [ok] reward-registered: CRV is the gauge's registered reward token
    {"call": "0x621ef98282ac42d2bf4c20fc73912a16599e12fb", "fn": "reward_tokens(uint256)(address)", "args": [0], "is": "0xD533a949740bb3306d119CC777fa900bA034cd52"}
    found: 0xd533a949740bb3306d119cc777fa900ba034cd52
- [ok] claim-pays: on claim the gauge pays a staker their share of the reward token it holds
    {"source": "0x621ef98282ac42d2bf4c20fc73912a16599e12fb", "file": "LiquidityGaugeV6.vy", "line": 343, "has": "assert ERC20(token).transfer(receiver, total_claimable, default_return_value=True)"}
    found: LiquidityGaugeV6.vy lines 343-343: assert ERC20(token).transfer(receiver, total_claimable, default_return_value=True)
- [ok] lp-token: the gauge's LP token is the silocrvUSD/crvUSD pool token
    {"call": "0x621ef98282ac42d2bf4c20fc73912a16599e12fb", "fn": "lp_token()(address)", "is": "0x67701d67b60a96473BFc4873e7a484035c8609B0"}
    found: 0x67701d67b60a96473bfc4873e7a484035c8609b0
- [ok] pool-name: the LP token's name is silocrvUSD/crvUSD
    {"call": "0x67701d67b60a96473bfc4873e7a484035c8609b0", "fn": "name()(string)", "is": "silocrvUSD/crvUSD"}
    found: silocrvUSD/crvUSD
- [ok] team: the verified source names Curve.Fi as the author
    {"source": "0x621ef98282ac42d2bf4c20fc73912a16599e12fb", "file": "LiquidityGaugeV6.vy", "line": 6, "has": "@author Curve.Fi"}
    found: LiquidityGaugeV6.vy lines 6-6: @author Curve.Fi

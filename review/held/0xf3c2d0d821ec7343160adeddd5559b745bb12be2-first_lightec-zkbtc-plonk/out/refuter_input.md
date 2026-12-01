# The card, as a reader sees it

[LOW] Forgeable by a quantum computer · candidate  (as of 2026-11-18)
Lightec zkBTC redeem verifier accepts PLONK proofs a quantum attacker can forge

Contract: unnamed 0xf3c2d0d821ec7343160adeddd5559b745bb12be2
Found by: top-callers-classification · Trusts zero-knowledge proofs whose setup a quantum computer could break, so false proofs would pass.
Holds in ETH and priced tokens: $0, users' funds
Activity: 0 transactions in 90 days
Upgradeable: no
Code: bytecode (https://etherscan.io/address/0xf3c2d0d821ec7343160adeddd5559b745bb12be2#code)

Why this severity: One live deployer key can repoint the bridge to a new transaction verifier with a single call.

What happens: This contract checks the PLONK proof of a Bitcoin redemption for the zkBTC bridge's updateRedeem, which any account can call. With the setup trapdoor a quantum computer recovers, an attacker proves a redemption that never happened on Bitcoin; zkBTC supply is 0.01231898.

What the team can do: Deploy a BtcTxVerifier with a hash-based proof system and have the deployer key call updateBtcTxVerifier on the bridge.

Evidence:
- [Verify](https://etherscan.io/address/0xf3c2d0d821ec7343160adeddd5559b745bb12be2#code) is the gnark PLONK proof check; the code calls the modexp precompile.
- [The bridge](https://etherscan.io/address/0xf90966fd006a5b18cb0e3a0568226010ced426fd#code) uses BtcTxVerifier 0x1f0f891f, whose redeemVerifier is this contract.

# Sentences of What happens

- what-1: This contract checks the PLONK proof of a Bitcoin redemption for the zkBTC bridge's updateRedeem, which any account can call.  (checks: tv-red, br3-tv, br-upd, tv-vr, upd-open, sel)
- what-2: With the setup trapdoor a quantum computer recovers, an attacker proves a redemption that never happened on Bitcoin; zkBTC supply is 0.01231898.  (checks: sel, b4, supply, decimals)

# Other parts and their checks

- evidence-1: checks sel, b4, code
- evidence-2: checks br3-tv, tv-red
- justification: checks r2-member, r2-n, upd-dep, dep-code, dep-nonce
- action: checks upd-dep, r2-member, dep-nonce
- whose (users): checks supply, decimals
- pattern PQ-7, severity LOW, impact funds-loss, evidence level bytecode

# The author's checks, as run

- [ok] tv-red: the bridge's BtcTxVerifier uses this contract for redemptions
    {"call": "0x1f0f891fb88287091dfc6225038336207374ec79", "fn": "redeemVerifier()(address)", "is": "0xf3c2d0d821ec7343160adeddd5559b745bb12be2"}
    found: 0xf3c2d0d821ec7343160adeddd5559b745bb12be2
- [ok] br3-tv: bridge 0xf90966fd uses BtcTxVerifier 0x1f0f891f
    {"call": "0xf90966fd006a5b18cb0e3a0568226010ced426fd", "fn": "txVerifier()(address)", "is": "0x1f0f891fb88287091dfc6225038336207374ec79"}
    found: 0x1f0f891fb88287091dfc6225038336207374ec79
- [ok] r2-member: role 2 holder
    {"call": "0xf90966fd006a5b18cb0e3a0568226010ced426fd", "fn": "getRoleMember(bytes32,uint256)(address)", "args": ["0x0000000000000000000000000000000000000000000000000000000000000002", 0], "is": "0x23761b22d3677d374713069340b30aa9e3861c32"}
    found: 0x23761b22d3677d374713069340b30aa9e3861c32
- [ok] r2-n: the only one
    {"call": "0xf90966fd006a5b18cb0e3a0568226010ced426fd", "fn": "getRoleMemberCount(bytes32)(uint256)", "args": ["0x0000000000000000000000000000000000000000000000000000000000000002"], "is": 1}
    found: 1
- [ok] upd-dep: the role-2 holder can repoint the bridge
    {"call": "0xf90966fd006a5b18cb0e3a0568226010ced426fd", "from": "0x23761b22d3677d374713069340b30aa9e3861c32", "is": "0x", "data": "0x2d2b65320000000000000000000000001111111111111111111111111111111111111111"}
    found: 0x
- [ok] upd-a52: the admin needs role 2 first
    {"call": "0xf90966fd006a5b18cb0e3a0568226010ced426fd", "fn": "updateBtcTxVerifier(address)", "args": ["0x1111111111111111111111111111111111111111"], "from": "0x52d6e268e4a6ea3cc76da23b2a32bf0e96c3be77", "reverts_with": "0xe2517d3f00000000000000000000000052d6e268e4a6ea3cc76da23b2a32bf0e96c3be770000000000000000000000000000000000000000000000000000000000000002"}
    found: reverted (eth_call: {'code': 3, 'message': 'execution reverted', 'data': '0xe2517d3f00000000000000000000000052d6e268e4a6ea3cc76da23b2a32bf0e96c3be770000000000000000000000)
- [ok] dep-code: role-2 holder is an EOA
    {"code": "0x23761b22d3677d374713069340b30aa9e3861c32", "is": "empty"}
    found: empty, 0 bytes
- [ok] dep-nonce: the key has sent transactions
    {"nonce": "0x23761b22d3677d374713069340b30aa9e3861c32", "is": 112}
    found: 112
- [ok] tv3-admin-n: BtcTxVerifier 0x1f0f891f has no admin
    {"call": "0x1f0f891fb88287091dfc6225038336207374ec79", "fn": "getRoleMemberCount(bytes32)(uint256)", "args": ["0x0000000000000000000000000000000000000000000000000000000000000000"], "is": 0}
    found: 0
- [ok] supply: 0.01231898 zkBTC
    {"call": "0x199cc8f0ac008bdc8cf0b1ccd5187f84e168c4d2", "fn": "totalSupply()(uint256)", "is": 1231898}
    found: 1231898
- [ok] decimals: 8 decimals
    {"call": "0x199cc8f0ac008bdc8cf0b1ccd5187f84e168c4d2", "fn": "decimals()(uint8)", "is": 8}
    found: 8
- [ok] code: the address holds 7,045 bytes of code
    {"code": "0xf3c2d0d821ec7343160adeddd5559b745bb12be2", "is": "contract", "bytes": 7045}
    found: contract, 7,045 bytes
- [ok] sel: the code exposes the gnark PLONK Verify entry point
    {"selector": "0xf3c2d0d821ec7343160adeddd5559b745bb12be2", "fn": "Verify(bytes,uint256[])"}
    found: 0x7e4f7a8a present
- [ok] b4: the code calls the modexp precompile while checking a proof
    {"bytecode": "0xf3c2d0d821ec7343160adeddd5559b745bb12be2", "has": "60055afa"}
    found: present in 7,045 bytes
- [ok] br-upd: the bridge exposes updateRedeem
    {"selector": "0xf90966fd006a5b18cb0e3a0568226010ced426fd", "fn": "updateRedeem((bytes32,uint32,uint32,bytes32,uint32,address,uint256,uint32),bytes32,uint256,bytes)"}
    found: 0x40dbb323 present
- [ok] tv-vr: BtcTxVerifier exposes verifyRedeemTx
    {"selector": "0x1f0f891fb88287091dfc6225038336207374ec79", "fn": "verifyRedeemTx((bytes32,uint32,uint32,bytes32,uint32,address,uint256,uint32),bytes32,uint64,uint256,bytes,bool)"}
    found: 0x65d933e6 present
- [ok] upd-open: a plain account reaches updateRedeem's Bitcoin checkpoint check: no role gate comes first
    {"call": "0xf90966fd006a5b18cb0e3a0568226010ced426fd", "fn": "updateRedeem((bytes32,uint32,uint32,bytes32,uint32,address,uint256,uint32),bytes32,uint256,bytes)", "args": [["0x0000000000000000000000000000000000000000000000000000000000000001", 0, 0, "0x0000000000000000000000000000000000000000000000000000000000000000", 0, "0x1111111111111111111111111111111111111111", 0, 0], "0x0000000000000000000000000000000000000000000000000000000000000002", 0, "0x"], "from": "0x1111111111111111111111111111111111111111", "reverts_with": "unknown checkpoint value"}
    found: reverted (eth_call: {'code': 3, 'message': 'execution reverted: unknown checkpoint value', 'data': '0x08c379a0000000000000000000000000000000000000000000000000000000000000)

# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · candidate  (as of 2026-11-18)
Signed token subscriptions stop for subscribers whose accounts take real code

Contract: unnamed 0xb4bae1f0edeea19772d37912888f90a8e7425885
Found by: eip-8151-impact · A signed shortcut (a permit, a signed order, a relayed call) stops working for an account with real code; the direct call still works.
Holds in ETH and priced tokens: $0, users' funds
Activity: 0 transactions in 90 days
Upgradeable: no
Code: bytecode (https://etherscan.io/address/0xb4bae1f0edeea19772d37912888f90a8e7425885#code)

Why this severity: Only a subscriber moving to real code loses the signed pull; paying directly still works.

What happens: This token-subscription contract lets anyone pull a subscriber's tokens to a payee each period, on the subscriber's one signature, recovered with ECDSA on every pull and cancel. A subscriber whose account takes real code can no longer sign; an EIP-7702 delegation keeps working. It holds nothing.

What the team can do: (left empty)

Evidence:
- [Bytecode](https://etherscan.io/address/0xb4bae1f0edeea19772d37912888f90a8e7425885#code): cancelSubscription accepts the subscriber's own ECDSA signature and rejects any other key's.

# Sentences of What happens

- what-1: This token-subscription contract lets anyone pull a subscriber's tokens to a payee each period, on the subscriber's one signature, recovered with ECDSA on every pull and cancel.  (checks: exec, signer, pull, cancel-ok, cancel-bad)
- what-2: A subscriber whose account takes real code can no longer sign; an EIP-7702 delegation keeps working. It holds nothing.  (checks: signer, bal)

# Other parts and their checks

- evidence-1: checks cancel-ok, cancel-bad
- justification: checks cancel-ok, cancel-bad, pull
- whose (users): checks pull, bal
- pattern PQ-19, severity INFORMATIONAL, impact liveness, evidence level bytecode

# The author's checks, as run

- [ok] exec: the contract has executeSubscription
    {"selector": "0xb4bae1f0edeea19772d37912888f90a8e7425885", "fn": "executeSubscription(address,address,address,uint256,uint256,uint256,bytes)"}
    found: 0x691d9352 present
- [ok] pull: the code pulls tokens with transferFrom
    {"bytecode": "0xb4bae1f0edeea19772d37912888f90a8e7425885", "has": "23b872dd"}
    found: present in 4,002 bytes
- [ok] signer: the signer is recovered with ECDSA over the eth-signed-message hash
    {"call": "0xb4bae1f0edeea19772d37912888f90a8e7425885", "fn": "getSubscriptionSigner(bytes32,bytes)(address)", "args": ["0xaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa", "0xf335de81fa20d62f410689f0e2e8533ed77b830bc30768eb4ddf32dfca6aef3a19db1d1d89040cd1cbf013d43ef2de2f3720785f44fc86a56935ddd1ed9621561c"], "is": "0xFCAd0B19bB29D4674531d6f115237E16AfCE377c"}
    found: 0xfcad0b19bb29d4674531d6f115237e16afce377c
- [ok] cancel-ok: a signature by the subscriber named in the call is accepted
    {"call": "0xb4bae1f0edeea19772d37912888f90a8e7425885", "fn": "cancelSubscription(address,address,address,uint256,uint256,uint256,bytes)(bool)", "args": ["0xFCAd0B19bB29D4674531d6f115237E16AfCE377c", "0x000000000000000000000000000000000000dEaD", "0xdAC17F958D2ee523a2206206994597C13D831ec7", "1", "1", "0", "0x69d0ba3380df03d1b745aef5ca3aaf45ffd868370b0748216fc77770153c9de6447786338177863972468107fd9d2aac751db42827a0b8576c14b904e5e5ac721b"], "is": "true"}
    found: True
- [ok] cancel-bad: a signature by any other key is refused
    {"call": "0xb4bae1f0edeea19772d37912888f90a8e7425885", "fn": "cancelSubscription(address,address,address,uint256,uint256,uint256,bytes)(bool)", "args": ["0xFCAd0B19bB29D4674531d6f115237E16AfCE377c", "0x000000000000000000000000000000000000dEaD", "0xdAC17F958D2ee523a2206206994597C13D831ec7", "1", "1", "0", "0x2a13ddd56e23695d12c729b23a54214d4bfa8b300e67ee59289262405f483a0c40643a8abf3e7a22a17a1e9172fabea14575e3565d328714ec99358ad3dc40fb1c"], "reverts_with": "Invalid Signature for subscription cancellation"}
    found: reverted (eth_call: {'code': 3, 'message': 'execution reverted: Invalid Signature for subscription cancellation', 'data': '0x08c379a00000000000000000000000000000000000000)
- [ok] bal: the contract holds no ETH; tokens stay in the subscriber's wallet
    {"call": "0xca11bde05977b3631167028862be2a173976ca11", "fn": "getEthBalance(address)(uint256)", "args": ["0xb4bae1f0edeea19772d37912888f90a8e7425885"], "is": "0"}
    found: 0
- [ok] no1271: the code never asks a signer through ERC-1271
    {"selector": "0xb4bae1f0edeea19772d37912888f90a8e7425885", "fn": "isValidSignature(bytes32,bytes)", "absent": true}
    found: 0x1626ba7e absent

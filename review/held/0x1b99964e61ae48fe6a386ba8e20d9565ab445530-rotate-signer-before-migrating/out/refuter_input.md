# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · candidate  (as of 2026-11-18)
Permit-based gasless swaps stop for users whose accounts take real code

Contract: unnamed 0x1b99964e61ae48fe6a386ba8e20d9565ab445530
Found by: eip-8151-impact · A signed shortcut (a permit, a signed order, a relayed call) stops working for an account with real code; the direct call still works.
Holds in ETH and priced tokens: $0, users' funds (this address)
Activity: 0 transactions in 90 days
Upgradeable: no
Code: decompiled (code/0x6c5b33608d9e67448af6da33487fc99c50055202ffb563459b23f4d5adf17bd4.sol)

Why this severity: Only a user who moves its account to real code loses the permit-based gasless swap; nothing is held here.

What happens: LBSGasless lets two relayers swap a user's tokens when the user signs the swap with ECDSA. A user with real code loses the permit-based swap (an EIP-7702 delegation keeps it); the transferWithAuthorization swap stays open for tokens accepting ERC-1271 like USDC. It is not paused and holds no ETH.

What the team can do: Tell users to swap without this relayer before moving their accounts to real code, or accept ERC-1271 signatures.

Evidence:
- The [code](https://etherscan.io/address/0x1b99964e61ae48fe6a386ba8e20d9565ab445530#code) recovers a permit-based swap's signer with ECDSA and rejects it unless it is the user named; no ERC-1271 path.
- A relayer's call to the [contract](https://etherscan.io/address/0x1b99964e61ae48fe6a386ba8e20d9565ab445530#code) with a correct signature passes to the token's permit; with a wrong one it reverts with InvalidSwapSignature.

# Sentences of What happens

- what-1: LBSGasless lets two relayers swap a user's tokens when the user signs the swap with ECDSA.  (checks: name, relayers, bad-sig, good-sig)
- what-2: A user with real code loses the permit-based swap (an EIP-7702 delegation keeps it); the transferWithAuthorization swap stays open for tokens accepting ERC-1271 like USDC.  (checks: recover, cmp, no1271, sel-27a1, twa-call, usdc-impl, usdc-sigchecker, lib-1271)
- what-3: It is not paused and holds no ETH.  (checks: paused, eth)

# Other parts and their checks

- evidence-1: checks recover, cmp, no1271
- evidence-2: checks good-sig, bad-sig
- justification: checks recover, cmp, eth
- action: checks no1271, cmp
- whose (users): checks good-sig
- pattern PQ-19, severity INFORMATIONAL, impact liveness, evidence level bytecode

# The author's checks, as run

- [ok] name: the code holds the EIP-712 domain name LBSGasless
    {"bytecode": "0x1b99964e61ae48fe6a386ba8e20d9565ab445530", "has": "4c42534761736c657373"}
    found: present in 8,701 bytes
- [ok] recover: the code calls the ecrecover precompile with all remaining gas
    {"bytecode": "0x1b99964e61ae48fe6a386ba8e20d9565ab445530", "has": "60015afa"}
    found: present in 8,701 bytes
- [ok] cmp: the recovered address is compared with the user and a mismatch jumps to the InvalidSwapSignature revert
    {"bytecode": "0x1b99964e61ae48fe6a386ba8e20d9565ab445530", "has": "6001600160a01b03166001600160a01b0390911603610d2a57"}
    found: present in 8,701 bytes
- [ok] no1271: the code has no ERC-1271 isValidSignature selector
    {"bytecode": "0x1b99964e61ae48fe6a386ba8e20d9565ab445530", "has": "1626ba7e", "absent": true}
    found: absent in 8,701 bytes
- [ok] relayers: two accounts hold the relayer role
    {"call": "0x1b99964e61ae48fe6a386ba8e20d9565ab445530", "fn": "getRoleMemberCount(bytes32)(uint256)", "args": ["0xe2b7fb3b832174769106daebcfd6d1970523240dda11281102db9363b83b0dc4"], "is": 2}
    found: 2
- [ok] paused: the contract is not paused
    {"call": "0x1b99964e61ae48fe6a386ba8e20d9565ab445530", "fn": "paused()(bool)", "is": false}
    found: False
- [ok] eth: the contract holds no ETH
    {"call": "0xca11bde05977b3631167028862be2a173976ca11", "fn": "getEthBalance(address)(uint256)", "args": ["0x1b99964e61ae48fe6a386ba8e20d9565ab445530"], "is": 0}
    found: 0
- [ok] good-sig: a swap signed by the named user passes the contract's check and reaches USDC's permit for that user (whose fake permit signature then fails)
    {"call": "0x1b99964e61ae48fe6a386ba8e20d9565ab445530", "from": "0x23ef604850b11edc2bd0ef02c0981082c1a52431", "data": "0x84e156f500000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000001b00000000000000000000000000000000000000000000000000000000000011110000000000000000000000000000000000000000000000000000000000002222000000000000000000000000000000000000000000000000000000000000001c885729981af0fc79303570e41c236af4cdf83090a0b38e263bea14bd218012271a8d0e9f95df32ea18862ce233a166c3bec3474a59dad0f4ce8ce7879c67f5e800000000000000000000000078f63fe16c83728c16c0ae44b0c19d7dd105c215000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb48000000000000000000000000504e4fbab7bc2962b361e3730b965e61f289d0cc00000000000000000000000000000000000000000000000000000000000003e8000000000000000000000000000000000000000000000000000000000000000700000000000000000000000000000000000000000000000000000000000000dd000000000000000000000000000000000000000000000000000000000000018000000000000000000000000000000000000000000000000000000000000000ee00000000000000000000000000000000000000000000000000000000000000ff0000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000", "reverts_with": "ECRecover: invalid signature"}
    found: reverted (eth_call: {'message': 'execution reverted: ECRecover: invalid signature', 'data': '0x08c379a00000000000000000000000000000000000000000000000000000000000000020000)
- [ok] bad-sig: the same swap with a wrong signature reverts InvalidSwapSignature
    {"call": "0x1b99964e61ae48fe6a386ba8e20d9565ab445530", "from": "0x23ef604850b11edc2bd0ef02c0981082c1a52431", "data": "0x84e156f500000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000001b00000000000000000000000000000000000000000000000000000000000011110000000000000000000000000000000000000000000000000000000000002222000000000000000000000000000000000000000000000000000000000000001b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000100000000000000000000000078f63fe16c83728c16c0ae44b0c19d7dd105c215000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb48000000000000000000000000504e4fbab7bc2962b361e3730b965e61f289d0cc00000000000000000000000000000000000000000000000000000000000003e8000000000000000000000000000000000000000000000000000000000000000700000000000000000000000000000000000000000000000000000000000000dd000000000000000000000000000000000000000000000000000000000000018000000000000000000000000000000000000000000000000000000000000000ee00000000000000000000000000000000000000000000000000000000000000ff0000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000", "reverts_with": "0x06a0cf4a"}
    found: reverted (eth_call: {'code': 3, 'message': 'execution reverted', 'data': '0x06a0cf4a'})
- [ok] sel-27a1: the second relayer swap function is in the dispatcher
    {"bytecode": "0x1b99964e61ae48fe6a386ba8e20d9565ab445530", "has": "6327a13a06"}
    found: present in 8,701 bytes
- [ok] twa-call: the code builds a transferWithAuthorization(from, this, ...) call (0x71f70b07<<1 = 0xe3ee160e) to the token
    {"bytecode": "0x1b99964e61ae48fe6a386ba8e20d9565ab445530", "has": "6371f70b0760e11b81526001600160a01b03929092166004830152306024830152"}
    found: present in 8,701 bytes
- [ok] usdc-impl: USDC's implementation at the block
    {"storage": "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48", "slot": "0x7050c9e0f4ca769c69bd3a8ef740bc37934f8e2c036e5a723fd8ee048ed3f8c3", "is": "0x00000000000000000000000043506849d7c04f9138d1a2050bbf3a0c054402dd"}
    found: 0x00000000000000000000000043506849d7c04f9138d1a2050bbf3a0c054402dd
- [ok] usdc-sigchecker: USDC's implementation checks signatures through library 0x800c32ea... isValidSignatureNow(address,bytes32,bytes)
    {"bytecode": "0x43506849d7c04f9138d1a2050bbf3a0c054402dd", "has": "73800c32eaa2a6c93cf4cb51794450ed77fbfbb172636ccea652"}
    found: present in 23,464 bytes
- [ok] lib-1271: the signature library calls isValidSignature (ERC-1271)
    {"bytecode": "0x800c32eaa2a6c93cf4cb51794450ed77fbfbb172", "has": "631626ba7e60e01b"}
    found: present in 1,741 bytes

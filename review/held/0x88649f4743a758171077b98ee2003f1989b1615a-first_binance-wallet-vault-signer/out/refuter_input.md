# The card, as a reader sees it

[MEDIUM] Forgeable by a quantum computer · candidate  (as of 2026-11-18)
Binance Wallet vault trusts a backend ECDSA key a quantum computer could forge

Contract: unnamed 0x88649f4743a758171077b98ee2003f1989b1615a
Found by: top-callers-classification · Trusts one operator's signing key to move value; a quantum computer could forge that key.
Holds in ETH and priced tokens: $622,657, the operator's own
Activity: 14,925 transactions in 90 days
Upgradeable: yes
Code: decompiled (code/0x814af4e7dae3c148e1a0c40206eb3c94a4f60067a7eef63b52ee81693a4407be.sol)

Why this severity: A forged signer key signs any swap of the vault's inventory; MEDIUM, the admin key can upgrade the vault.

What happens: This vault holds about 566k USDT and 57k USDC, swapped for recipients named in orders. A relayer submits an order; the vault recovers its ECDSA signer and requires the one stored signer, which has signed on chain. The vault is paused; an admin key alone can unpause it.

What the team can do: Call upgradeToAndCall (DEFAULT_ADMIN_ROLE) to require a post-quantum signer signature for swaps before the signer's key is at risk.

Evidence:
- The [implementation](https://etherscan.io/address/0x471a8de3eec36775d230070f9704cc86bf0f360d#code) calls the ecrecover precompile before letting a swap proceed.
- The [one ROLE_SIGNER member](https://etherscan.io/address/0x6fa9e206217e6ce7535257e44f03d23acb3044ad) is the signer a traced swap recovered.
- The [one DEFAULT_ADMIN_ROLE member](https://etherscan.io/address/0x9fa1e9f10ba1d9ce014196626067fe4af3e237d9) can call upgradeToAndCall directly.

# Sentences of What happens

- what-1: This vault holds about 566k USDT and 57k USDC, swapped for recipients named in orders.  (checks: usdt, usdc)
- what-2: A relayer submits an order; the vault recovers its ECDSA signer and requires the one stored signer, which has signed on chain.  (checks: ecrec, role-signer-n, role-signer-m, swap-tx)
- what-3: The vault is paused; an admin key alone can unpause it.  (checks: paused, unpause-admin)

# Other parts and their checks

- evidence-1: checks ecrec
- evidence-2: checks role-signer-n, role-signer-m, swap-tx
- evidence-3: checks upg-role0, admin0-member
- justification: checks ecrec, role-signer-n, role-signer-m, swap-tx
- action: checks upg-role0, admin0-member, admin0-nonce
- whose (operator): checks usdt, usdc
- pattern PQ-4, severity MEDIUM, impact funds-loss, evidence level bytecode

# The author's checks, as run

- [ok] ecrec: the implementation calls the ecrecover precompile (address 1) with GAS before branching on success
    {"bytecode": "0x471a8de3eec36775d230070f9704cc86bf0f360d", "has": "82805260015afa15"}
    found: present in 12,116 bytes
- [ok] role-signer-n: ROLE_SIGNER has exactly one member
    {"call": "0x88649f4743a758171077b98ee2003f1989b1615a", "fn": "getRoleMemberCount(bytes32)(uint256)", "args": ["0x2aeb38be3df14d720aeb10a2de6df09b0fb3cd5c5ec256283a22d4593110ca40"], "is": 1}
    found: 1
- [ok] role-signer-m: the one ROLE_SIGNER member is 0x6fa9e206…
    {"call": "0x88649f4743a758171077b98ee2003f1989b1615a", "fn": "getRoleMember(bytes32,uint256)(address)", "args": ["0x2aeb38be3df14d720aeb10a2de6df09b0fb3cd5c5ec256283a22d4593110ca40", 0], "is": "0x6fa9e206217e6ce7535257e44f03d23acb3044ad"}
    found: 0x6fa9e206217e6ce7535257e44f03d23acb3044ad
- [ok] swap-tx: a swap call to this vault succeeded, recovering the ROLE_SIGNER address, which reveals its public key
    {"tx": "0x36ab57e3537f77806cb27ef81e53e3158a642bcd4894b7b8421a99e16b013cba", "to": "0x88649f4743a758171077b98ee2003f1989b1615a", "ok": true}
    found: block 26,301,290, to 0x88649f4743a758171077b98ee2003f1989b1615a, succeeded
- [ok] usdt: the vault holds about 566,270 USDT
    {"call": "0xdac17f958d2ee523a2206206994597c13d831ec7", "fn": "balanceOf(address)(uint256)", "args": ["0x88649f4743a758171077b98ee2003f1989b1615a"], "is": 566270515854}
    found: 566270515854
- [ok] usdc: the vault holds about 56,898 USDC
    {"call": "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48", "fn": "balanceOf(address)(uint256)", "args": ["0x88649f4743a758171077b98ee2003f1989b1615a"], "is": 56898300274}
    found: 56898300274
- [ok] paused: the vault is paused at the block
    {"call": "0x88649f4743a758171077b98ee2003f1989b1615a", "fn": "paused()(bool)", "is": true}
    found: True
- [ok] unpause-admin: unpause reverts for a non-admin, naming the ROLE_ADMIN id
    {"call": "0x88649f4743a758171077b98ee2003f1989b1615a", "data": "0x3f4ba83a", "from": "0x000000000000000000000000000000000000dead", "reverts_with": "0xe2517d3f000000000000000000000000000000000000000000000000000000000000deaddf8b4c520ffe197c5343c6f5aec59570151ef9a492f2c624fd45ddde6135ec42"}
    found: reverted (eth_call: {'code': 3, 'message': 'execution reverted', 'data': '0xe2517d3f000000000000000000000000000000000000000000000000000000000000deaddf8b4c520ffe197c5343c6)
- [ok] admin-member: the ROLE_ADMIN member is 0xAD1B7C3A…
    {"call": "0x88649f4743a758171077b98ee2003f1989b1615a", "fn": "getRoleMember(bytes32,uint256)(address)", "args": ["0xdf8b4c520ffe197c5343c6f5aec59570151ef9a492f2c624fd45ddde6135ec42", 0], "is": "0xad1b7c3a742114e9724f5dfc76221c1bfac38bcb"}
    found: 0xad1b7c3a742114e9724f5dfc76221c1bfac38bcb
- [ok] upg-role0: upgradeToAndCall reverts for a non-admin, naming role 0x00 (DEFAULT_ADMIN_ROLE)
    {"call": "0x88649f4743a758171077b98ee2003f1989b1615a", "data": "0x4f1ef286000000000000000000000000471a8de3eec36775d230070f9704cc86bf0f360d00000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000000", "from": "0x000000000000000000000000000000000000dead", "reverts_with": "0xe2517d3f000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000000"}
    found: reverted (eth_call: {'code': 3, 'message': 'execution reverted', 'data': '0xe2517d3f000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000)
- [ok] admin0-member: the one DEFAULT_ADMIN_ROLE member is 0x9fa1E9f1…
    {"call": "0x88649f4743a758171077b98ee2003f1989b1615a", "fn": "getRoleMember(bytes32,uint256)(address)", "args": ["0x0000000000000000000000000000000000000000000000000000000000000000", 0], "is": "0x9fa1e9f10ba1d9ce014196626067fe4af3e237d9"}
    found: 0x9fa1e9f10ba1d9ce014196626067fe4af3e237d9
- [ok] admin0-nonce: the DEFAULT_ADMIN_ROLE holder is a live EOA that has sent transactions
    {"nonce": "0x9fa1e9f10ba1d9ce014196626067fe4af3e237d9", "min": 1}
    found: 1

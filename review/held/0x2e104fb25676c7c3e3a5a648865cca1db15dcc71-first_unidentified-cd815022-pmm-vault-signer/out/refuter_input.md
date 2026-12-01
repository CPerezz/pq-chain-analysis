# The card, as a reader sees it

[MEDIUM] Forgeable by a quantum computer · candidate  (as of 2026-11-18)
Market-maker vault trusts an operator ECDSA key a quantum computer could forge

Contract: unnamed 0x2e104fb25676c7c3e3a5a648865cca1db15dcc71
Found by: top-callers-classification · Trusts one operator's signing key to move value; a quantum computer could forge that key.
Holds in ETH and priced tokens: $663,870, the operator's own
Activity: 18,980 transactions in 90 days
Upgradeable: yes
Code: decompiled (code/0x88bbffccccd4d989033df93971d0670168b913a81cd6169ebaf14594b5f14ea1.sol)

Why this severity: A forged operator key lets the vault approve any order; MEDIUM, the owner Safe can upgrade the vault.

What happens: The vault holds about 471k USDC, 183k USDT and 5.5 WETH and lets an order contract spend its USDC and USDT. It approves any hash signed with an operator's ECDSA key; its operator has sent 83 transactions, so that public key is known. Whoever forges the key can sign orders that spend them.

What the team can do: Upgrade the vault through its ProxyAdmin, from the 2-of-5 owner Safe, to an isValidSignature that checks a post-quantum operator signature.

Evidence:
- [isValidSignature](https://etherscan.io/address/0xbf95581001997a4ad56b741575cdf94820b2e113#code) recovers an ECDSA signer and returns the ERC-1271 magic value only when that signer is flagged operator.
- The [vault](https://etherscan.io/address/0x2e104fb25676c7c3e3a5a648865cca1db15dcc71) flags 0xdd5ceab2… as operator and lets 0x9ab77220… spend its USDC and USDT.
- [0x9ab77220…](https://etherscan.io/address/0x9ab772204a845ae7192fc433b87055dc158a985e#code) asks makers through ERC-1271 and pulls their tokens with transferFrom.

# Sentences of What happens

- what-1: The vault holds about 471k USDC, 183k USDT and 5.5 WETH and lets an order contract spend its USDC and USDT.  (checks: usdc, usdt, weth, allow-usdc, allow-usdt)
- what-2: It approves any hash signed with an operator's ECDSA key; its operator has sent 83 transactions, so that public key is known.  (checks: ecrec, opmap, isop, op-nonce)
- what-3: Whoever forges the key can sign orders that spend them.  (checks: s5-1271, s5-pull, allow-usdc)

# Other parts and their checks

- evidence-1: checks ecrec, opmap
- evidence-2: checks isop, allow-usdc, allow-usdt
- evidence-3: checks s5-1271, s5-pull
- justification: checks ecrec, opmap, admin-owner, owner, safe-thr
- action: checks admin-owner, owner, safe-thr, safe-owners
- whose (operator): checks owner-only-send, owner
- pattern PQ-4, severity MEDIUM, impact funds-loss, evidence level bytecode

# The author's checks, as run

- [ok] ecrec: the implementation calls the ecrecover precompile (address 1) with all remaining gas
    {"bytecode": "0xbf95581001997a4ad56b741575cdf94820b2e113", "has": "60019060a0016020604051602081039080840390855afa15"}
    found: present in 9,616 bytes
- [ok] opmap: the recovered address is looked up in the operator mapping (slot 2) and the magic value is returned only when its flag is set
    {"bytecode": "0xbf95581001997a4ad56b741575cdf94820b2e113", "has": "81165f9081526002602052604090205490915060ff166108ca57"}
    found: present in 9,616 bytes
- [ok] isop: 0xdd5ceab2 is an operator
    {"call": "0x2e104fb25676c7c3e3a5a648865cca1db15dcc71", "fn": "isOperator(address)(bool)", "args": ["0xdd5ceab2c1a491f66535ead5426032d70a846490"], "is": true}
    found: True
- [ok] op-nonce: the operator has sent 83 transactions, which reveal its public key
    {"nonce": "0xdd5ceab2c1a491f66535ead5426032d70a846490", "is": 83}
    found: 83
- [ok] usdc: the vault holds 471,395 USDC
    {"call": "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48", "fn": "balanceOf(address)(uint256)", "args": ["0x2e104fb25676c7c3e3a5a648865cca1db15dcc71"], "is": 471395201378}
    found: 471395201378
- [ok] usdt: the vault holds 182,859 USDT
    {"call": "0xdac17f958d2ee523a2206206994597c13d831ec7", "fn": "balanceOf(address)(uint256)", "args": ["0x2e104fb25676c7c3e3a5a648865cca1db15dcc71"], "is": 182859303832}
    found: 182859303832
- [ok] weth: the vault holds 5.5 WETH
    {"call": "0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2", "fn": "balanceOf(address)(uint256)", "args": ["0x2e104fb25676c7c3e3a5a648865cca1db15dcc71"], "is": 5495236229051355517}
    found: 5495236229051355517
- [ok] allow-usdc: 0x9ab77220 may spend about 25.2M of the vault's USDC
    {"call": "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48", "fn": "allowance(address,address)(uint256)", "args": ["0x2e104fb25676c7c3e3a5a648865cca1db15dcc71", "0x9ab772204a845ae7192fc433b87055dc158a985e"], "is": 25174918582449}
    found: 25174918582449
- [ok] allow-usdt: 0x9ab77220 may spend about 15.1M of the vault's USDT
    {"call": "0xdac17f958d2ee523a2206206994597c13d831ec7", "fn": "allowance(address,address)(uint256)", "args": ["0x2e104fb25676c7c3e3a5a648865cca1db15dcc71", "0x9ab772204a845ae7192fc433b87055dc158a985e"], "is": 15059374857388}
    found: 15059374857388
- [ok] s5-1271: the order contract calls isValidSignature (ERC-1271)
    {"bytecode": "0x9ab772204a845ae7192fc433b87055dc158a985e", "has": "631626ba7e"}
    found: present in 5,434 bytes
- [ok] s5-pull: the order contract calls transferFrom
    {"bytecode": "0x9ab772204a845ae7192fc433b87055dc158a985e", "has": "7f23b872dd"}
    found: present in 5,434 bytes
- [ok] owner: the vault's owner is Safe 0x91fd0998
    {"call": "0x2e104fb25676c7c3e3a5a648865cca1db15dcc71", "fn": "owner()(address)", "is": "0x91fd09982efff951df4ff80e7e78fee1981ac51d"}
    found: 0x91fd09982efff951df4ff80e7e78fee1981ac51d
- [ok] owner-only-send: only the owner can send the vault's tokens out (multiSend reverts OwnableUnauthorizedAccount for others)
    {"call": "0x2e104fb25676c7c3e3a5a648865cca1db15dcc71", "data": "0x79a1c1570000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb48", "from": "0x000000000000000000000000000000000000dead", "reverts_with": "0x118cdaa7000000000000000000000000000000000000000000000000000000000000dead"}
    found: reverted (eth_call: {'code': 3, 'message': 'execution reverted', 'data': '0x118cdaa7000000000000000000000000000000000000000000000000000000000000dead'})
- [ok] admin-owner: the same Safe owns the ProxyAdmin that can upgrade the vault
    {"call": "0x88e0ab3351446461f16813899fc40cce2d85aceb", "fn": "owner()(address)", "is": "0x91fd09982efff951df4ff80e7e78fee1981ac51d"}
    found: 0x91fd09982efff951df4ff80e7e78fee1981ac51d
- [ok] safe-thr: the owner Safe needs 2 signatures
    {"call": "0x91fd09982efff951df4ff80e7e78fee1981ac51d", "fn": "getThreshold()(uint256)", "is": 2}
    found: 2
- [ok] safe-owners: the owner Safe has 5 owners
    {"call": "0x91fd09982efff951df4ff80e7e78fee1981ac51d", "fn": "getOwners()(address[])", "is": ["0xf37474647197dafed67e9e8955cfd4c3488bb63d", "0xe893e2a572597115b9860a4424ec004b34af9a9c", "0x544f54b979a4631e1391ec6fad8164cd30111491", "0x2be56f64ce953c173f80c9c38cce8d41050b9bca", "0x9af1025d4496b9339f568e6725da42b3acd35f96"]}
    found: ('0xf37474647197dafed67e9e8955cfd4c3488bb63d', '0xe893e2a572597115b9860a4424ec004b34af9a9c', '0x544f54b979a4631e1391ec6fad8164cd30111491', '0x2be56f64ce953c173f80c9c38cce8d41050b9bca', '0x9af1025d4496

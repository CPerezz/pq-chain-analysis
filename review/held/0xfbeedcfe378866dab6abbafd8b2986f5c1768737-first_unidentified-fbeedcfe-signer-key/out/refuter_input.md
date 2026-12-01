# The card, as a reader sees it

[MEDIUM] Forgeable by a quantum computer · candidate  (as of 2026-11-18)
1inch maker trusts one hardcoded ECDSA key a quantum computer could forge

Contract: unnamed 0xfbeedcfe378866dab6abbafd8b2986f5c1768737
Found by: top-callers-classification · Trusts one operator's signing key to move value; a quantum computer could forge that key.
Holds in ETH and priced tokens: $875,904, the operator's own
Activity: 29,443 transactions in 90 days
Upgradeable: not established
Code: decompiled (code/0xe4655f85874e38780979963e8a05a76c8054ccbfe833ab3a3022b821470f5fdb.sol)

Why this severity: The signer is a bytecode constant with no setter; MEDIUM, only a new deployment can replace it.

What happens: The contract holds about 417.5 WETH, 21,818 USDC, 49,999 USDT and 9.97 ETH. It answers isValidSignature by ECDSA, comparing the signer to one address fixed in its bytecode, 0xa009fa1a…. Whoever forges that key can sign 1inch orders that take the inventory.

What the team can do: Deploy a new maker contract with a post-quantum isValidSignature and move the inventory to it.

Evidence:
- The [contract](https://etherscan.io/address/0xfbeedcfe378866dab6abbafd8b2986f5c1768737#code) recovers the signer with ECDSA and compares it to the constant 0xa009fa1a…, returning the ERC-1271 magic value only on a match.
- A real [1inch fill](https://etherscan.io/tx/0x55419b7a0b9928ecdb0f642c2bffc52e54fca3bca0667b433f823a82f7177b76) through the AggregationRouterV6 succeeded against this contract.
- A second real [1inch fill](https://etherscan.io/tx/0xf83fd11f394cd2a2a4fab370c0117edb427cde98920d0e9fd6b94a5878219531) also succeeded.

# Sentences of What happens

- what-1: The contract holds about 417.5 WETH, 21,818 USDC, 49,999 USDT and 9.97 ETH.  (checks: weth, usdc, usdt, eth)
- what-2: It answers isValidSignature by ECDSA, comparing the signer to one address fixed in its bytecode, 0xa009fa1a….  (checks: ecrec, sig-cmp, sig-nonce, sig-code)
- what-3: Whoever forges that key can sign 1inch orders that take the inventory.  (checks: sig-ok, sig-fail, tx1, tx2)

# Other parts and their checks

- evidence-1: checks ecrec, sig-cmp, sig-ok, sig-fail
- evidence-2: checks tx1
- evidence-3: checks tx2
- justification: checks sig-cmp, ecrec, not-proxy
- action: checks sig-cmp, not-proxy
- whose (operator): checks admin-wl, sig-code
- pattern PQ-4, severity MEDIUM, impact funds-loss, evidence level bytecode

# The author's checks, as run

- [ok] ecrec: a function calls the ecrecover precompile with the standard Solidity inline-assembly pattern
    {"bytecode": "0xfbeedcfe378866dab6abbafd8b2986f5c1768737", "has": "604051602081039080840390855afa"}
    found: present in 20,373 bytes
- [ok] sig-cmp: the recovered address is masked and compared with the literal constant 0xa009fa1a… before the recovery function returns
    {"bytecode": "0xfbeedcfe378866dab6abbafd8b2986f5c1768737", "has": "60007f000000000000000000000000a009fa1ac416ec02f6f902a3a4a584b092ae61236001600160a01b031661417f8484614457565b6001600160a01b0316036141b457"}
    found: present in 20,373 bytes
- [ok] sig-ok: on a match the function pushes the ERC-1271 magic value 0x1626ba7e
    {"bytecode": "0xfbeedcfe378866dab6abbafd8b2986f5c1768737", "has": "507f1626ba7e00000000000000000000000000000000000000000000000000000000"}
    found: present in 20,373 bytes
- [ok] sig-fail: on a mismatch the function returns 0xffffffff
    {"bytecode": "0xfbeedcfe378866dab6abbafd8b2986f5c1768737", "has": "5b506001600160e01b03195b8060005260206000f3"}
    found: present in 20,373 bytes
- [ok] admin-wl: an admin function also checks the caller against the same constant 0xa009fa1a…
    {"bytecode": "0xfbeedcfe378866dab6abbafd8b2986f5c1768737", "has": "6001600160a01b037f000000000000000000000000a009fa1ac416ec02f6f902a3a4a584b092ae612316330361055f57"}
    found: present in 20,373 bytes
- [ok] not-proxy: the address holds 20,373 bytes of its own contract code, not a proxy
    {"code": "0xfbeedcfe378866dab6abbafd8b2986f5c1768737", "is": "contract", "bytes": 20373}
    found: contract, 20,373 bytes
- [ok] sig-code: the signer 0xa009fa1a… is an account without code
    {"code": "0xa009fa1ac416ec02f6f902a3a4a584b092ae6123", "is": "empty"}
    found: empty, 0 bytes
- [ok] sig-nonce: the signer has sent 749,445 transactions and is live
    {"nonce": "0xa009fa1ac416ec02f6f902a3a4a584b092ae6123", "is": 749445}
    found: 749445
- [ok] weth: the contract holds about 417.5 WETH
    {"call": "0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2", "fn": "balanceOf(address)(uint256)", "args": ["0xfbeedcfe378866dab6abbafd8b2986f5c1768737"], "is": 417544857531568036581}
    found: 417544857531568036581
- [ok] usdc: the contract holds about 21,818 USDC
    {"call": "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48", "fn": "balanceOf(address)(uint256)", "args": ["0xfbeedcfe378866dab6abbafd8b2986f5c1768737"], "is": 21818306989}
    found: 21818306989
- [ok] usdt: the contract holds about 49,999 USDT
    {"call": "0xdac17f958d2ee523a2206206994597c13d831ec7", "fn": "balanceOf(address)(uint256)", "args": ["0xfbeedcfe378866dab6abbafd8b2986f5c1768737"], "is": 49999985627}
    found: 49999985627
- [ok] eth: the contract holds about 9.97 ETH
    {"call": "0xca11bde05977b3631167028862be2a173976ca11", "fn": "getEthBalance(address)(uint256)", "args": ["0xfbeedcfe378866dab6abbafd8b2986f5c1768737"], "is": 9965753697712897480}
    found: 9965753697712897480
- [ok] tx1: a real 1inch fill through the router succeeded
    {"tx": "0x55419b7a0b9928ecdb0f642c2bffc52e54fca3bca0667b433f823a82f7177b76", "to": "0x3057fe9ce0785055d546e974befa47b5e9f0cccc", "ok": true}
    found: block 26,344,256, to 0x3057fe9ce0785055d546e974befa47b5e9f0cccc, succeeded
- [ok] tx2: a second real 1inch fill through AggregationRouterV6 succeeded
    {"tx": "0xf83fd11f394cd2a2a4fab370c0117edb427cde98920d0e9fd6b94a5878219531", "to": "0x111111125421ca6dc452d289314280a0f8842a65", "ok": true}
    found: block 26,419,733, to 0x111111125421ca6dc452d289314280a0f8842a65, succeeded

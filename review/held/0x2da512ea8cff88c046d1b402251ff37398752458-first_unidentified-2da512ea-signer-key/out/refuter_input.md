# The card, as a reader sees it

[MEDIUM] Forgeable by a quantum computer · candidate  (as of 2026-11-18)
Market-maker Safe's fallback handler trusts one forgeable ECDSA key

Contract: unnamed 0x2da512ea8cff88c046d1b402251ff37398752458
Found by: top-callers-classification · Trusts one operator's signing key to move value; a quantum computer could forge that key.
Holds in ETH and priced tokens: $0, the operator's own
Activity: 43,476 transactions in 90 days
Upgradeable: no
Code: decompiled (code/0xec5b97cf6af5d05d9ea0f9a5778479c94685b4e015e091420e2300d22c1e7efb.sol)

Why this severity: The handler's own code has no ERC-1271 fallback; MEDIUM, only a new handler deployment fixes it.

What happens: The handler holds nothing; the Safe it serves holds Permit2 approvals for unlimited WETH and USDC. It recovers the signer with ECDSA and checks a mapping of authorised addresses, with no ERC-1271 fallback. Whoever forges the authorised key can sign Permit2 transfers that pull the Safe's tokens.

What the team can do: Deploy a fallback handler with post-quantum verification and point the Safe at it with setFallbackHandler.

Evidence:
- The [contract](https://etherscan.io/address/0x2da512ea8cff88c046d1b402251ff37398752458#code) recovers the signer with ECDSA, looks it up in a mapping, and returns the ERC-1271 magic value only when it is marked authorised.
- The [Safe](https://etherscan.io/address/0xb7131fc8cdc43060a6210257f537dba5fcae6aed) stores this contract as its fallback handler and lets Permit2 spend all of its WETH and USDC.
- setSigner is gated to a [2-of-3 Safe](https://etherscan.io/address/0x11f0d0818aa278cce4b1c42240772ee48f4260cd), not a single EOA.

# Sentences of What happens

- what-1: The handler holds nothing; the Safe it serves holds Permit2 approvals for unlimited WETH and USDC.  (checks: safe-handler, p2-weth, p2-usdc)
- what-2: It recovers the signer with ECDSA and checks a mapping of authorised addresses, with no ERC-1271 fallback.  (checks: hrec, hmap, authsig)
- what-3: Whoever forges the authorised key can sign Permit2 transfers that pull the Safe's tokens.  (checks: authsig, p2-weth, p2-usdc)

# Other parts and their checks

- evidence-1: checks hrec, hmap
- evidence-2: checks safe-handler, p2-weth, p2-usdc
- evidence-3: checks hsetter, admin-owners, admin-thr
- justification: checks hmap, safe-handler
- action: checks admin-owners, admin-thr, safe-handler
- whose (operator): checks tx1, safe-weth, safe-usdc
- pattern PQ-4, severity MEDIUM, impact funds-loss, evidence level bytecode

# The author's checks, as run

- [ok] hrec: the handler calls the ecrecover precompile with the standard Solidity inline-assembly pattern
    {"bytecode": "0x2da512ea8cff88c046d1b402251ff37398752458", "has": "604051602081039080840390855afa"}
    found: present in 2,747 bytes
- [ok] hmap: the recovered address is looked up in mapping slot 0, returning the ERC-1271 magic value only when the flag is set
    {"bytecode": "0x2da512ea8cff88c046d1b402251ff37398752458", "has": "5b5f5f610121838561025c90919063ffffffff16565b90505f5f8273ffffffffffffffffffffffffffffffffffffffff1673ffffffffffffffffffffffffffffffffffffffff1681526020019081526020015f205f9054906101000a900460ff161561018157631626ba7e60e01b"}
    found: present in 2,747 bytes
- [ok] hsetter: setSigner checks the caller against the fixed constant 0x11f0d0818aa278cce4b1c42240772ee48f4260cd
    {"bytecode": "0x2da512ea8cff88c046d1b402251ff37398752458", "has": "7f00000000000000000000000011f0d0818aa278cce4b1c42240772ee48f4260cd73ffffffffffffffffffffffffffffffffffffffff163373ffffffffffffffffffffffffffffffffffffffff161461031457"}
    found: present in 2,747 bytes
- [ok] authsig: authorizedSigners(0x95649074…) is true
    {"call": "0x2da512ea8cff88c046d1b402251ff37398752458", "data": "0x5d2b6a4e00000000000000000000000095649074e8e7820d106ed359904996fde898410b", "is": "0x0000000000000000000000000000000000000000000000000000000000000001"}
    found: 0x0000000000000000000000000000000000000000000000000000000000000001
- [ok] safe-handler: the maker Safe's fallback handler slot holds this address
    {"storage": "0xb7131fc8cdc43060a6210257f537dba5fcae6aed", "slot": "0x6c9a6c4a39284e37ed1cf53d337577d14212a4870fb976a4366c693b939918d5", "is": "0x0000000000000000000000002da512ea8cff88c046d1b402251ff37398752458"}
    found: 0x0000000000000000000000002da512ea8cff88c046d1b402251ff37398752458
- [ok] admin-owners: the setSigner caller is a Safe with 3 owners
    {"call": "0x11f0d0818aa278cce4b1c42240772ee48f4260cd", "fn": "getOwners()(address[])", "is": ["0x5d1bb9fc307ed198c7bce78da22b998bd53e5d14", "0x6f8d3549eaa993755a99536566a4849b78517969", "0x6e64095a0170b8c1721694b49fb58c974a4c45f0"]}
    found: ('0x5d1bb9fc307ed198c7bce78da22b998bd53e5d14', '0x6f8d3549eaa993755a99536566a4849b78517969', '0x6e64095a0170b8c1721694b49fb58c974a4c45f0')
- [ok] admin-thr: that Safe's threshold is 2 of 3
    {"call": "0x11f0d0818aa278cce4b1c42240772ee48f4260cd", "fn": "getThreshold()(uint256)", "is": 2}
    found: 2
- [ok] safe-weth: the maker Safe holds about 106.8 WETH
    {"call": "0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2", "fn": "balanceOf(address)(uint256)", "args": ["0xb7131fc8cdc43060a6210257f537dba5fcae6aed"], "is": 106794363440526817854}
    found: 106794363440526817854
- [ok] safe-usdc: the maker Safe holds about 1,797 USDC
    {"call": "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48", "fn": "balanceOf(address)(uint256)", "args": ["0xb7131fc8cdc43060a6210257f537dba5fcae6aed"], "is": 1797016916}
    found: 1797016916
- [ok] safe-usdt: the maker Safe holds about 11,256 USDT
    {"call": "0xdac17f958d2ee523a2206206994597c13d831ec7", "fn": "balanceOf(address)(uint256)", "args": ["0xb7131fc8cdc43060a6210257f537dba5fcae6aed"], "is": 11255926803}
    found: 11255926803
- [ok] p2-weth: Permit2 may spend all the Safe's WETH
    {"call": "0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2", "fn": "allowance(address,address)(uint256)", "args": ["0xb7131fc8cdc43060a6210257f537dba5fcae6aed", "0x000000000022d473030f116ddee9f6b43ac78ba3"], "is": 115792089237316195423570985008687907853269984665640564039457584007913129639935}
    found: 115792089237316195423570985008687907853269984665640564039457584007913129639935
- [ok] p2-usdc: Permit2 may spend all the Safe's USDC
    {"call": "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48", "fn": "allowance(address,address)(uint256)", "args": ["0xb7131fc8cdc43060a6210257f537dba5fcae6aed", "0x000000000022d473030f116ddee9f6b43ac78ba3"], "is": 115792089237316195423570985008687907853269984665640564039457583989400941327960}
    found: 115792089237316195423570985008687907853269984665640564039457583989400941327960
- [ok] tx1: a real transaction trading the Safe's own inventory succeeded
    {"tx": "0xb733e1c973cfc03d50dda15484d718e2b6a4110815b59e7530623deea055a2d5", "to": "0x9008d19f58aabd9ed0d60971565aa8510560ab41", "ok": true}
    found: block 26,344,053, to 0x9008d19f58aabd9ed0d60971565aa8510560ab41, succeeded

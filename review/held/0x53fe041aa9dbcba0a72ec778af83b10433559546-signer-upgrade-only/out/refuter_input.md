# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · candidate  (as of 2026-11-18)
Withdrawal co-signers stop counting once their accounts take real code

Contract: unnamed 0x53fe041aa9dbcba0a72ec778af83b10433559546
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0
Activity: 12 transactions in 90 days
Upgradeable: not established
Code: decompiled (code/0x5d5064d3d4e531e24331b72862a68f3183ccff556ba2e7608660dd7b9e67aaa7.sol)

Why this severity: Breaks only if withdrawers move to real code; the admins can add new withdrawers first.

What happens: One withdrawer sends a withdrawal or swap; a different withdrawer must sign it with ECDSA. It holds no ETH. A co-signer whose account takes real code stops counting (an EIP-7702 delegation keeps working); withdrawals stop once every withdrawer has real code, unless admins add one.

What the team can do: Add a withdrawer whose account has no real code with setWithdrawer before the last such withdrawer moves its account to real code.

Evidence:
- [The contract's code](https://etherscan.io/address/0x53fe041aa9dbcba0a72ec778af83b10433559546#code) recovers a co-signer with ecrecover and refuses the caller itself (SAME_SIGNER) or anyone off its list (INVALID_COSIGNER).
- [An admin's setWithdrawer call](https://etherscan.io/tx/0x8708532a5a4b808d80a369a6669405d3133f1156aa653ad054001de6a7592165) succeeded shortly before the block.

# Sentences of What happens

- what-1: One withdrawer sends a withdrawal or swap; a different withdrawer must sign it with ECDSA. It holds no ETH.  (checks: ecdsa, same, cosigner, wd, impl, fallback, impl-cos, impl-same, eth, w0, w1)
- what-2: A co-signer whose account takes real code stops counting (an EIP-7702 delegation keeps working); withdrawals stop once every withdrawer has real code, unless admins add one.  (checks: ecdsa, cosigner, sel-wd, admin0, admin1, admin2, acode0, acode1, acode2, tx0, tx1)

# Other parts and their checks

- evidence-1: checks ecdsa, same, cosigner, wd
- evidence-2: checks tx0, sel-wd
- justification: checks ecdsa, cosigner, sel-wd, nadmins, admin0, admin1, admin2, acode0, acode1, acode2, tx0, tx1
- action: checks sel-wd, admin0, admin1, admin2, acode0, acode1, acode2, tx0, tx1
- pattern PQ-17, severity INFORMATIONAL, impact liveness, evidence level bytecode

# The author's checks, as run

- [ok] ecdsa: the code calls the ecrecover precompile (address 1) with all remaining gas
    {"bytecode": "0x53fe041aa9dbcba0a72ec778af83b10433559546", "has": "60019060a0016020604051602081039080840390855afa"}
    found: present in 13,164 bytes
- [ok] same: a recovered co-signer equal to the caller is refused (SAME_SIGNER)
    {"bytecode": "0x53fe041aa9dbcba0a72ec778af83b10433559546", "has": "336001600160a01b03821603611a485760405162461bcd60e51b815260206004820152600b60248201526a29a0a6a2afa9a4a3a722a9"}
    found: present in 13,164 bytes
- [ok] cosigner: a recovered co-signer missing from a stored list is refused (INVALID_COSIGNER)
    {"bytecode": "0x53fe041aa9dbcba0a72ec778af83b10433559546", "has": "565b6001600160a01b03811660009081526020879052604090205460ff16611aa35760405162461bcd60e51b815260206004820152601060248201526f24a72b20a624a22fa1a7a9a4a3a722a9"}
    found: present in 13,164 bytes
- [ok] wd: the withdrawal function first requires the caller to be in the withdrawer map (storage slot 7)
    {"bytecode": "0x53fe041aa9dbcba0a72ec778af83b10433559546", "has": "5b3360009081526007602052604090205460ff16"}
    found: present in 13,164 bytes
- [ok] sel-wd: the contract has setWithdrawer
    {"selector": "0x53fe041aa9dbcba0a72ec778af83b10433559546", "fn": "setWithdrawer(address,bool)"}
    found: 0x82c3b965 present
- [ok] nadmins: three admins are stored
    {"storage": "0x53fe041aa9dbcba0a72ec778af83b10433559546", "slot": "0x3", "is": "0x0000000000000000000000000000000000000000000000000000000000000003"}
    found: 0x0000000000000000000000000000000000000000000000000000000000000003
- [ok] admin0: admin 0 is 0x57343e1798f152be51559d988a62bf065df5e5b2
    {"storage": "0x53fe041aa9dbcba0a72ec778af83b10433559546", "slot": "0xc2575a0e9e593c00f959f8c92f12db2869c3395a3b0502d05e2516446f71f85b", "is": "0x00000000000000000000000057343e1798f152be51559d988a62bf065df5e5b2"}
    found: 0x00000000000000000000000057343e1798f152be51559d988a62bf065df5e5b2
- [ok] admin1: admin 1 is 0xd2f116a4f4831469adc1c4ffec0975c9804ab0b9
    {"storage": "0x53fe041aa9dbcba0a72ec778af83b10433559546", "slot": "0xc2575a0e9e593c00f959f8c92f12db2869c3395a3b0502d05e2516446f71f85c", "is": "0x000000000000000000000000d2f116a4f4831469adc1c4ffec0975c9804ab0b9"}
    found: 0x000000000000000000000000d2f116a4f4831469adc1c4ffec0975c9804ab0b9
- [ok] admin2: admin 2 is 0x3d6f93bba80fc0c205b46f815b5bfea13d602140
    {"storage": "0x53fe041aa9dbcba0a72ec778af83b10433559546", "slot": "0xc2575a0e9e593c00f959f8c92f12db2869c3395a3b0502d05e2516446f71f85d", "is": "0x0000000000000000000000003d6f93bba80fc0c205b46f815b5bfea13d602140"}
    found: 0x0000000000000000000000003d6f93bba80fc0c205b46f815b5bfea13d602140
- [ok] admin3: there is no fourth admin entry
    {"storage": "0x53fe041aa9dbcba0a72ec778af83b10433559546", "slot": "0xc2575a0e9e593c00f959f8c92f12db2869c3395a3b0502d05e2516446f71f85e", "is": "0x0000000000000000000000000000000000000000000000000000000000000000"}
    found: 0x0000000000000000000000000000000000000000000000000000000000000000
- [ok] acode0: admin 0 has no code
    {"code": "0x57343e1798f152be51559d988a62bf065df5e5b2", "is": "empty"}
    found: empty, 0 bytes
- [ok] acode1: admin 1 has no code
    {"code": "0xd2f116a4f4831469adc1c4ffec0975c9804ab0b9", "is": "empty"}
    found: empty, 0 bytes
- [ok] acode2: admin 2 has no code
    {"code": "0x3d6f93bba80fc0c205b46f815b5bfea13d602140", "is": "empty"}
    found: empty, 0 bytes
- [ok] w0: 0x3d6f93bba80fc0c205b46f815b5bfea13d602140 is a withdrawer
    {"storage": "0x53fe041aa9dbcba0a72ec778af83b10433559546", "slot": "0x17d9cae175c2611930937237137fdd81cc61af5ec7069a37333445a6b072834e", "is": "0x0000000000000000000000000000000000000000000000000000000000000001"}
    found: 0x0000000000000000000000000000000000000000000000000000000000000001
- [ok] w1: 0x0162244265f3a110d5cf0dbb0cdd7c1a4b918614 is a withdrawer
    {"storage": "0x53fe041aa9dbcba0a72ec778af83b10433559546", "slot": "0xbbb91a74137970970537eab3f2a2c834a2e9ab23f88987db9aeb69d591614822", "is": "0x0000000000000000000000000000000000000000000000000000000000000001"}
    found: 0x0000000000000000000000000000000000000000000000000000000000000001
- [ok] tx0: setWithdrawer sent by admin 0x57343e1798f152be51559d988a62bf065df5e5b2 succeeded
    {"tx": "0x8708532a5a4b808d80a369a6669405d3133f1156aa653ad054001de6a7592165", "to": "0x53fe041aa9dbcba0a72ec778af83b10433559546", "ok": true}
    found: block 26,426,685, to 0x53fe041aa9dbcba0a72ec778af83b10433559546, succeeded
- [ok] tx1: setWithdrawer sent by admin 0xd2f116a4f4831469adc1c4ffec0975c9804ab0b9 succeeded
    {"tx": "0x46271c50295ec27ce57e4f5b1427febcaafb9ebcd83f690d0fce1b27956c4922", "to": "0x53fe041aa9dbcba0a72ec778af83b10433559546", "ok": true}
    found: block 26,426,681, to 0x53fe041aa9dbcba0a72ec778af83b10433559546, succeeded
- [ok] impl: slot 1 holds 0x03c0992e3678c158a1fe9b5f6cd508b86894b853
    {"storage": "0x53fe041aa9dbcba0a72ec778af83b10433559546", "slot": "0x1", "is": "0x00000000000000000000000003c0992e3678c158a1fe9b5f6cd508b86894b853"}
    found: 0x00000000000000000000000003c0992e3678c158a1fe9b5f6cd508b86894b853
- [ok] fallback: unknown selectors are delegated to the address in slot 1
    {"bytecode": "0x53fe041aa9dbcba0a72ec778af83b10433559546", "has": "5b3660008037600080366000845af4"}
    found: present in 13,164 bytes
- [ok] impl-cos: the delegated code's signed swap checks its co-signer against map slot 7 (the withdrawers)
    {"bytecode": "0x03c0992e3678c158a1fe9b5f6cd508b86894b853", "has": "85858560076105b156"}
    found: present in 10,639 bytes
- [ok] impl-same: the delegated code refuses a swap co-signer not on that list (INVALID_SWAP_COSIGNER)
    {"bytecode": "0x03c0992e3678c158a1fe9b5f6cd508b86894b853", "has": "7424a72b20a624a22fa9aba0a82fa1a7a9a4a3a722a9"}
    found: present in 10,639 bytes
- [ok] eth: the contract holds no ETH
    {"call": "0xca11bde05977b3631167028862be2a173976ca11", "fn": "getEthBalance(address)(uint256)", "args": ["0x53fe041aa9dbcba0a72ec778af83b10433559546"], "is": 0}
    found: 0

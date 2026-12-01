# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · candidate  (as of 2026-11-18)
Withdrawal co-signers stop counting once their accounts take real code

Contract: unnamed 0xdce246b9778e63714fc085c498d908295acad0e8
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0
Activity: 12 transactions in 90 days
Upgradeable: not established
Code: decompiled (code/0x0701ec7fd2c74a0898afae01b8b1462b9441e19e9dc5cb5b8a9f8728945afff9.sol)

Why this severity: Breaks only if withdrawers move to real code; the admins can add new withdrawers first.

What happens: One withdrawer sends a withdrawal or swap; a different withdrawer must sign it with ECDSA. It holds no ETH. A co-signer whose account takes real code stops counting (an EIP-7702 delegation keeps working); withdrawals stop once every withdrawer has real code, unless admins add one.

What the team can do: Add a withdrawer whose account has no real code with setWithdrawer before the last such withdrawer moves its account to real code.

Evidence:
- [The contract's code](https://etherscan.io/address/0xdce246b9778e63714fc085c498d908295acad0e8#code) recovers a co-signer with ecrecover and refuses the caller itself (SAME_SIGNER) or anyone off its list (INVALID_COSIGNER).
- [An admin's setWithdrawer call](https://etherscan.io/tx/0xd5409090ee04afb682d991978c8374669f7d6d82c1aace469e682f2a6163feb9) succeeded shortly before the block.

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
    {"bytecode": "0xdce246b9778e63714fc085c498d908295acad0e8", "has": "60019060a0016020604051602081039080840390855afa"}
    found: present in 12,875 bytes
- [ok] same: a recovered co-signer equal to the caller is refused (SAME_SIGNER)
    {"bytecode": "0xdce246b9778e63714fc085c498d908295acad0e8", "has": "336001600160a01b038216036119dc5760405162461bcd60e51b815260206004820152600b60248201526a29a0a6a2afa9a4a3a722a9"}
    found: present in 12,875 bytes
- [ok] cosigner: a recovered co-signer missing from a stored list is refused (INVALID_COSIGNER)
    {"bytecode": "0xdce246b9778e63714fc085c498d908295acad0e8", "has": "7e565b6001600160a01b0381165f9081526020879052604090205460ff16611a365760405162461bcd60e51b815260206004820152601060248201526f24a72b20a624a22fa1a7a9a4a3a722a9"}
    found: present in 12,875 bytes
- [ok] wd: the withdrawal function first requires the caller to be in the withdrawer map (storage slot 7)
    {"bytecode": "0xdce246b9778e63714fc085c498d908295acad0e8", "has": "335f9081526007602052604090205460ff16"}
    found: present in 12,875 bytes
- [ok] sel-wd: the contract has setWithdrawer
    {"selector": "0xdce246b9778e63714fc085c498d908295acad0e8", "fn": "setWithdrawer(address,bool)"}
    found: 0x82c3b965 present
- [ok] nadmins: three admins are stored
    {"storage": "0xdce246b9778e63714fc085c498d908295acad0e8", "slot": "0x3", "is": "0x0000000000000000000000000000000000000000000000000000000000000003"}
    found: 0x0000000000000000000000000000000000000000000000000000000000000003
- [ok] admin0: admin 0 is 0x28acfb94d1ecf1740bc43c7bba1b28bb01345c4e
    {"storage": "0xdce246b9778e63714fc085c498d908295acad0e8", "slot": "0xc2575a0e9e593c00f959f8c92f12db2869c3395a3b0502d05e2516446f71f85b", "is": "0x00000000000000000000000028acfb94d1ecf1740bc43c7bba1b28bb01345c4e"}
    found: 0x00000000000000000000000028acfb94d1ecf1740bc43c7bba1b28bb01345c4e
- [ok] admin1: admin 1 is 0xddebab8a7204b7e81e03a3caca58f49450f8eabe
    {"storage": "0xdce246b9778e63714fc085c498d908295acad0e8", "slot": "0xc2575a0e9e593c00f959f8c92f12db2869c3395a3b0502d05e2516446f71f85c", "is": "0x000000000000000000000000ddebab8a7204b7e81e03a3caca58f49450f8eabe"}
    found: 0x000000000000000000000000ddebab8a7204b7e81e03a3caca58f49450f8eabe
- [ok] admin2: admin 2 is 0x5561f40594e6b31101dfc60836e944f2c5ca22e6
    {"storage": "0xdce246b9778e63714fc085c498d908295acad0e8", "slot": "0xc2575a0e9e593c00f959f8c92f12db2869c3395a3b0502d05e2516446f71f85d", "is": "0x0000000000000000000000005561f40594e6b31101dfc60836e944f2c5ca22e6"}
    found: 0x0000000000000000000000005561f40594e6b31101dfc60836e944f2c5ca22e6
- [ok] admin3: there is no fourth admin entry
    {"storage": "0xdce246b9778e63714fc085c498d908295acad0e8", "slot": "0xc2575a0e9e593c00f959f8c92f12db2869c3395a3b0502d05e2516446f71f85e", "is": "0x0000000000000000000000000000000000000000000000000000000000000000"}
    found: 0x0000000000000000000000000000000000000000000000000000000000000000
- [ok] acode0: admin 0 holds an EIP-7702 delegation
    {"code": "0x28acfb94d1ecf1740bc43c7bba1b28bb01345c4e", "is": "delegation"}
    found: delegation, 23 bytes, delegated to 0x63c0c19a282a1b52b07dd5a65b58948a07dae32b
- [ok] acode1: admin 1 has no code
    {"code": "0xddebab8a7204b7e81e03a3caca58f49450f8eabe", "is": "empty"}
    found: empty, 0 bytes
- [ok] acode2: admin 2 has no code
    {"code": "0x5561f40594e6b31101dfc60836e944f2c5ca22e6", "is": "empty"}
    found: empty, 0 bytes
- [ok] w0: 0x28acfb94d1ecf1740bc43c7bba1b28bb01345c4e is a withdrawer
    {"storage": "0xdce246b9778e63714fc085c498d908295acad0e8", "slot": "0xe2142fdf12ba645477fb2c4817616ea7079c1f0c9fd309e31e29d08647f54274", "is": "0x0000000000000000000000000000000000000000000000000000000000000001"}
    found: 0x0000000000000000000000000000000000000000000000000000000000000001
- [ok] w1: 0xb6248c0bfd5c1c18a7695ed4d693496053481d01 is a withdrawer
    {"storage": "0xdce246b9778e63714fc085c498d908295acad0e8", "slot": "0x5a1c6581b193754730d98c9f1065bf735d8e5d20476de99d7a33272793990c8b", "is": "0x0000000000000000000000000000000000000000000000000000000000000001"}
    found: 0x0000000000000000000000000000000000000000000000000000000000000001
- [ok] tx0: setWithdrawer sent by admin 0x28acfb94d1ecf1740bc43c7bba1b28bb01345c4e succeeded
    {"tx": "0xd5409090ee04afb682d991978c8374669f7d6d82c1aace469e682f2a6163feb9", "to": "0xdce246b9778e63714fc085c498d908295acad0e8", "ok": true}
    found: block 26,426,353, to 0xdce246b9778e63714fc085c498d908295acad0e8, succeeded
- [ok] tx1: setWithdrawer sent by admin 0xddebab8a7204b7e81e03a3caca58f49450f8eabe succeeded
    {"tx": "0x9b3cef5a8097d233d74cc2ee829fc587383bc1f348baa9aafc41a759dfcb5773", "to": "0xdce246b9778e63714fc085c498d908295acad0e8", "ok": true}
    found: block 26,426,348, to 0xdce246b9778e63714fc085c498d908295acad0e8, succeeded
- [ok] impl: slot 1 holds 0x03c0992e3678c158a1fe9b5f6cd508b86894b853
    {"storage": "0xdce246b9778e63714fc085c498d908295acad0e8", "slot": "0x1", "is": "0x00000000000000000000000003c0992e3678c158a1fe9b5f6cd508b86894b853"}
    found: 0x00000000000000000000000003c0992e3678c158a1fe9b5f6cd508b86894b853
- [ok] fallback: unknown selectors are delegated to the address in slot 1
    {"bytecode": "0xdce246b9778e63714fc085c498d908295acad0e8", "has": "5b365f5f375f5f365f845af4"}
    found: present in 12,875 bytes
- [ok] impl-cos: the delegated code's signed swap checks its co-signer against map slot 7 (the withdrawers)
    {"bytecode": "0x03c0992e3678c158a1fe9b5f6cd508b86894b853", "has": "85858560076105b156"}
    found: present in 10,639 bytes
- [ok] impl-same: the delegated code refuses a swap co-signer not on that list (INVALID_SWAP_COSIGNER)
    {"bytecode": "0x03c0992e3678c158a1fe9b5f6cd508b86894b853", "has": "7424a72b20a624a22fa9aba0a82fa1a7a9a4a3a722a9"}
    found: present in 10,639 bytes
- [ok] eth: the contract holds no ETH
    {"call": "0xca11bde05977b3631167028862be2a173976ca11", "fn": "getEthBalance(address)(uint256)", "args": ["0xdce246b9778e63714fc085c498d908295acad0e8"], "is": 0}
    found: 0

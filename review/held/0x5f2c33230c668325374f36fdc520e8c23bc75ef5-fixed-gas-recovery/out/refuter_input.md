# The card, as a reader sees it

[CRITICAL] Breaks when EIP-8151 goes live · candidate  (as of 2026-11-18)
LuckyStrike copy: fixed 3,000-gas recovery stops every jackpot draw for good

Contract: unnamed 0x5f2c33230c668325374f36fdc520e8c23bc75ef5
Found by: eip-8151-impact · Gives the signature check a fixed amount of gas; once the check costs more, every signature fails.
Holds in ETH and priced tokens: $36, the operator's own (this address)
Activity: 0 transactions in 90 days
Upgradeable: no
Code: decompiled (code/0x67668d9351f2b872d2fd22cb83f82ccb5244d7cd1769d1fbb452cde82e45a337.sol)

Why this severity: The 3,000 gas given to the signature check is a constant in the code, and the contract has no proxy or upgrade path.

What happens: This LuckyStrike copy's jackpot callback checks its Oraclize proof with a 3,000-gas recovery. Under EIP-8151 every proof fails; no bet yet, so nothing is locked today. Provable's connector accepts neither known callback sender today, so draws are dormant; its admin can register one again.

What the team can do: (left empty)

Evidence:
- The [runtime code](https://etherscan.io/address/0x5f2c33230c668325374f36fdc520e8c23bc75ef5#code) calls the precompile with a constant 3,000 gas (PUSH2 0x0bb8).
- At the block, [the contract](https://etherscan.io/address/0x5f2c33230c668325374f36fdc520e8c23bc75ef5#code) has no bets and all its pools are zero.
- [The Oraclize callback sender](https://etherscan.io/address/0x26588a9301b0428d95e6fc3a5024fce8bec12d51) has sent nothing since January 2022.

# Sentences of What happens

- what-1: This LuckyStrike copy's jackpot callback checks its Oraclize proof with a 3,000-gas recovery.  (checks: gas, evfail, evresult, evwithdraw)
- what-2: Under EIP-8151 every proof fails; no bet yet, so nothing is locked today.  (checks: gas, no-proxy, bets, s1, s2, s3, s4)
- what-3: Provable's connector accepts neither known callback sender today, so draws are dormant; its admin can register one again.  (checks: resolver, unreg, s2unreg, connadmin, admincode, addcb)

# Other parts and their checks

- evidence-1: checks gas
- evidence-2: checks bets, s1, s2, s3, s4
- evidence-3: checks o1a, o1b, o2a, o2b, o2c
- justification: checks gas, no-proxy, no-upgrade
- whose (operator): checks bal, tickets, bets, king, admin, s1, s2, s3, s4, s5, s6, s7, s8
- pattern PQ-14, severity CRITICAL, impact liveness, evidence level bytecode

# The author's checks, as run

- [ok] gas: PUSH1 0, PUSH1 1 (the precompile), PUSH2 3000, CALL: the recovery gets a constant 3,000 gas
    {"bytecode": "0x5f2c33230c668325374f36fdc520e8c23bc75ef5", "has": "60006001610bb8f1"}
    found: present in 21,360 bytes
- [ok] evfail: the callback's failure branch emits OraclizeRandomValueVerificationWasFailed
    {"bytecode": "0x5f2c33230c668325374f36fdc520e8c23bc75ef5", "has": "cc23abb90dcb2ae81381211f0cbfe02a81c2508b5c57408fe1714e3401122901"}
    found: present in 21,360 bytes
- [ok] evresult: the success branch emits JackpotResult when it assigns a pool to a winner
    {"bytecode": "0x5f2c33230c668325374f36fdc520e8c23bc75ef5", "has": "cede46e600614331f8d4e36044c53664530bd26f0822e563c532fb3716c5d871"}
    found: present in 21,360 bytes
- [ok] evwithdraw: a winner withdraws an assigned prize (JackpotWithdrawal)
    {"bytecode": "0x5f2c33230c668325374f36fdc520e8c23bc75ef5", "has": "027c49b687bf6cdb82d475100c95ef7ee881ffeeef7201dcdb63b7209be03404"}
    found: present in 21,360 bytes
- [ok] no-proxy: the EIP-1967 implementation slot is empty
    {"storage": "0x5f2c33230c668325374f36fdc520e8c23bc75ef5", "slot": "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc", "is": 0}
    found: 0x0000000000000000000000000000000000000000000000000000000000000000
- [ok] no-upgrade: the code has no upgradeTo
    {"selector": "0x5f2c33230c668325374f36fdc520e8c23bc75ef5", "fn": "upgradeTo(address)", "absent": true}
    found: 0x3659cfe6 absent
- [ok] bal: the contract holds 0.02 ETH
    {"call": "0xca11bde05977b3631167028862be2a173976ca11", "fn": "getEthBalance(address)(uint256)", "args": ["0x5f2c33230c668325374f36fdc520e8c23bc75ef5"], "is": "20000000000000000"}
    found: 20000000000000000
- [ok] tickets: only the opening ticket the admin bought at init exists
    {"call": "0x5f2c33230c668325374f36fdc520e8c23bc75ef5", "fn": "ticketsTotal()(uint256)", "is": 1}
    found: 1
- [ok] bets: no bet was ever placed
    {"call": "0x5f2c33230c668325374f36fdc520e8c23bc75ef5", "fn": "betCounter()(uint256)", "is": 0}
    found: 0
- [ok] king: the opening ticket's holder is the admin
    {"call": "0x5f2c33230c668325374f36fdc520e8c23bc75ef5", "fn": "kingOfTheHill()(address)", "is": "0x18559fec3da99c730b60c4dcd59151d76e9ce932"}
    found: 0x18559fec3da99c730b60c4dcd59151d76e9ce932
- [ok] admin: the admin that ran init, an account with nonce 970
    {"storage": "0x5f2c33230c668325374f36fdc520e8c23bc75ef5", "slot": "0x6", "is": "0x18559fec3da99c730b60c4dcd59151d76e9ce932"}
    found: 0x00000000000000000000000018559fec3da99c730b60c4dcd59151d76e9ce932
- [ok] s1: daily jackpot pool is empty
    {"call": "0x5f2c33230c668325374f36fdc520e8c23bc75ef5", "fn": "sum(uint8)(uint256)", "args": [1], "is": 0}
    found: 0
- [ok] s2: weekly jackpot pool is empty
    {"call": "0x5f2c33230c668325374f36fdc520e8c23bc75ef5", "fn": "sum(uint8)(uint256)", "args": [2], "is": 0}
    found: 0
- [ok] s3: monthly jackpot pool is empty
    {"call": "0x5f2c33230c668325374f36fdc520e8c23bc75ef5", "fn": "sum(uint8)(uint256)", "args": [3], "is": 0}
    found: 0
- [ok] s4: yearly jackpot pool is empty
    {"call": "0x5f2c33230c668325374f36fdc520e8c23bc75ef5", "fn": "sum(uint8)(uint256)", "args": [4], "is": 0}
    found: 0
- [ok] s5: income bucket is empty
    {"call": "0x5f2c33230c668325374f36fdc520e8c23bc75ef5", "fn": "sum(uint8)(uint256)", "args": [5], "is": 0}
    found: 0
- [ok] s6: marketing bucket is empty
    {"call": "0x5f2c33230c668325374f36fdc520e8c23bc75ef5", "fn": "sum(uint8)(uint256)", "args": [6], "is": 0}
    found: 0
- [ok] s7: affiliate rewards bucket is empty
    {"call": "0x5f2c33230c668325374f36fdc520e8c23bc75ef5", "fn": "sum(uint8)(uint256)", "args": [7], "is": 0}
    found: 0
- [ok] s8: players' bets bucket is empty
    {"call": "0x5f2c33230c668325374f36fdc520e8c23bc75ef5", "fn": "sum(uint8)(uint256)", "args": [8], "is": 0}
    found: 0
- [ok] o1a: Oraclize sender nonce in 2021
    {"nonce": "0x26588a9301b0428d95e6fc3a5024fce8bec12d51", "is": 584553, "at": 12000000}
    found: 584553
- [ok] o1b: unchanged at the block
    {"nonce": "0x26588a9301b0428d95e6fc3a5024fce8bec12d51", "is": 584553}
    found: 584553
- [ok] o2a: second sender in August 2021
    {"nonce": "0x000042425e06b0b1e8e20a811c91d6864608324b", "is": 63418, "at": 13000000}
    found: 63418
- [ok] o2b: second sender in January 2022
    {"nonce": "0x000042425e06b0b1e8e20a811c91d6864608324b", "is": 63426, "at": 14000000}
    found: 63426
- [ok] o2c: unchanged since January 2022
    {"nonce": "0x000042425e06b0b1e8e20a811c91d6864608324b", "is": 63426}
    found: 63426
- [ok] resolver: the mainnet Provable resolver names connector 0x3dbd...fcf6
    {"call": "0x1d3b2638a7cc9f2cb3d298a3da7a90b67e5506ed", "fn": "getAddress()(address)", "is": "0x3dbdc81a6edc94c720b0b88fb65dbd7e395fdcf6"}
    found: 0x3dbdc81a6edc94c720b0b88fb65dbd7e395fdcf6
- [ok] unreg: Provable's historical callback sender is not a registered callback address at the block
    {"call": "0x3dbdc81a6edc94c720b0b88fb65dbd7e395fdcf6", "fn": "cbAddress()(address)", "from": "0x26588a9301b0428d95e6fc3a5024fce8bec12d51", "is": "0x0000000000000000000000000000000000000000"}
    found: 0x0000000000000000000000000000000000000000
- [ok] s2unreg: the second known sender is not registered either
    {"call": "0x3dbdc81a6edc94c720b0b88fb65dbd7e395fdcf6", "fn": "cbAddress()(address)", "from": "0x000042425e06b0b1e8e20a811c91d6864608324b", "is": "0x0000000000000000000000000000000000000000"}
    found: 0x0000000000000000000000000000000000000000
- [ok] connadmin: the connector's admin is 0xa35f...61cb
    {"storage": "0x3dbdc81a6edc94c720b0b88fb65dbd7e395fdcf6", "slot": "0x3", "is": "0x000000000000000000000000a35fe1bcfde297a328dd4ef0bc902fb1ca7661cb"}
    found: 0x000000000000000000000000a35fe1bcfde297a328dd4ef0bc902fb1ca7661cb
- [ok] admincode: the admin is an account with no code, which can still register a callback sender
    {"code": "0xa35fe1bcfde297a328dd4ef0bc902fb1ca7661cb", "is": "empty"}
    found: empty, 0 bytes
- [ok] addcb: the connector has addCbAddress, the admin's way to register a callback sender
    {"selector": "0x3dbdc81a6edc94c720b0b88fb65dbd7e395fdcf6", "fn": "addCbAddress(address,bytes1)"}
    found: 0x627fd3bb present

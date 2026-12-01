# The card, as a reader sees it

[CRITICAL] Breaks when EIP-8151 goes live · candidate  (as of 2026-11-18)
Random-number contract's fixed 3,000-gas recovery rejects every Provable answer

Contract: unnamed 0xfcd61090654e690801a64abf123171379f514d0b
Found by: eip-8151-impact · Gives the signature check a fixed amount of gas; once the check costs more, every signature fails.
Holds in ETH and priced tokens: $5, whose funds not established
Activity: 0 transactions in 90 days
Upgradeable: no
Code: decompiled (code/0x8c9e59b3bc4495c00d8cfe1005d5fdc7c0a03db2b3bd837a22fa995b87155d03.sol)

Why this severity: The 3,000 gas is a constant in the code, which has no proxy and no owner function to change the proof check.

What happens: This contract stores random numbers from Provable after a proof check that gives ecrecover a fixed 3,000 gas; under EIP-8151 every proof fails and the callback stores nothing. Provable's two known callback senders, silent since early 2022, are not registered today; its admin can register one.

What the team can do: (left empty)

Evidence:
- [The code](https://etherscan.io/address/0xfcd61090654e690801a64abf123171379f514d0b#code) calls the precompile with a fixed 3,000 gas (PUSH2 0x0bb8 before the CALL to address 1).
- [__callback](https://etherscan.io/address/0xfcd61090654e690801a64abf123171379f514d0b#code) returns without a new number when the proof fails.

# Sentences of What happens

- what-1: This contract stores random numbers from Provable after a proof check that gives ecrecover a fixed 3,000 gas; under EIP-8151 every proof fails and the callback stores nothing.  (checks: gas, key, cb, failret, rand)
- what-2: Provable's two known callback senders, silent since early 2022, are not registered today; its admin can register one.  (checks: resolver, unreg, s2unreg, connadmin, admincode, addcb, snonce, snonce12m, s2nonce, s2nonce13m, s2nonce14m)

# Other parts and their checks

- evidence-1: checks gas
- evidence-2: checks failret, cbx
- justification: checks gas, no-proxy, upd, cb
- pattern PQ-14, severity CRITICAL, impact liveness, evidence level bytecode

# The author's checks, as run

- [ok] gas: PUSH1 1, PUSH2 3000, CALL: the precompile gets a fixed 3,000 gas
    {"bytecode": "0xfcd61090654e690801a64abf123171379f514d0b", "has": "6001610bb8f1"}
    found: present in 15,096 bytes
- [ok] key: the Ledger key of Provable's random-number proof is a constant in the code
    {"bytecode": "0xfcd61090654e690801a64abf123171379f514d0b", "has": "7fb956469c5c9b89840d55b43537e66a98dd4811ea0a27224272c2e5622911e8"}
    found: present in 15,096 bytes
- [ok] cb: the code has Provable's proof callback
    {"selector": "0xfcd61090654e690801a64abf123171379f514d0b", "fn": "__callback(bytes32,string,bytes)"}
    found: 0x38bbfa50 present
- [ok] cbx: a callback from an address that is not Provable's sender reverts
    {"call": "0xfcd61090654e690801a64abf123171379f514d0b", "fn": "__callback(bytes32,string,bytes)()", "args": ["0x0000000000000000000000000000000000000000000000000000000000000001", "x", "0x4c50010000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000"], "from": "0x0000000000000000000000000000000000000001", "reverts": true}
    found: reverted (eth_call: {'code': 3, 'message': 'execution reverted', 'data': '0x'})
- [ok] failret: a callback with a failing proof, simulated from the zero address (unregistered sender's check value), returns without reverting
    {"call": "0xfcd61090654e690801a64abf123171379f514d0b", "fn": "__callback(bytes32,string,bytes)()", "args": ["0x0000000000000000000000000000000000000000000000000000000000000001", "x", "0x4c50010000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000"], "from": "0x0000000000000000000000000000000000000000", "is": ""}
    found: 
- [ok] no-proxy: the EIP-1967 implementation slot is empty
    {"storage": "0xfcd61090654e690801a64abf123171379f514d0b", "slot": "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc", "is": 0}
    found: 0x0000000000000000000000000000000000000000000000000000000000000000
- [ok] upd: update sends a new random query
    {"selector": "0xfcd61090654e690801a64abf123171379f514d0b", "fn": "update()"}
    found: 0xa2e62045 present
- [ok] rand: the last random number stored
    {"call": "0xfcd61090654e690801a64abf123171379f514d0b", "fn": "rand()(uint256)", "is": "70583054782800412"}
    found: 70583054782800412
- [ok] bal: ETH held at the block
    {"call": "0xca11bde05977b3631167028862be2a173976ca11", "fn": "getEthBalance(address)(uint256)", "args": ["0xfcd61090654e690801a64abf123171379f514d0b"], "is": "2802000000000000"}
    found: 2802000000000000
- [ok] cbtx: a past Provable proof callback to this contract
    {"tx": "0x80020ef6b2285193f7c678a3156b30f858a456a3392f40b0dc985d398cd3eb98", "to": "0xfcd61090654e690801a64abf123171379f514d0b", "ok": true}
    found: block 5,312,754, to 0xfcd61090654e690801a64abf123171379f514d0b, succeeded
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
- [ok] snonce: the first known sender's transaction count at the block
    {"nonce": "0x26588a9301b0428d95e6fc3a5024fce8bec12d51", "is": 584553}
    found: 584553
- [ok] snonce12m: the same count at block 12,000,000
    {"nonce": "0x26588a9301b0428d95e6fc3a5024fce8bec12d51", "is": 584553, "at": 12000000}
    found: 584553
- [ok] s2nonce: the second known sender's transaction count at the block
    {"nonce": "0x000042425e06b0b1e8e20a811c91d6864608324b", "is": 63426}
    found: 63426
- [ok] s2nonce13m: the second sender's count at block 13,000,000 (2021-08-10)
    {"nonce": "0x000042425e06b0b1e8e20a811c91d6864608324b", "is": 63418, "at": 13000000}
    found: 63418
- [ok] s2nonce14m: unchanged since block 14,000,000 (2022-01-13): silent since early 2022
    {"nonce": "0x000042425e06b0b1e8e20a811c91d6864608324b", "is": 63426, "at": 14000000}
    found: 63426

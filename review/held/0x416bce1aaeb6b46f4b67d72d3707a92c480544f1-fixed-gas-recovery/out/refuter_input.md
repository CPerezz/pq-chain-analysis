# The card, as a reader sees it

[CRITICAL] Breaks when EIP-8151 goes live · candidate  (as of 2026-11-18)
An unverified HEX lottery's fixed-gas proof check stops every draw for good

Contract: unnamed 0x416bce1aaeb6b46f4b67d72d3707a92c480544f1
Found by: eip-8151-impact · Gives the signature check a fixed amount of gas; once the check costs more, every signature fails.
Holds in ETH and priced tokens: $0
Activity: 0 transactions in 90 days
Upgradeable: no
Code: bytecode (https://etherscan.io/address/0x416bce1aaeb6b46f4b67d72d3707a92c480544f1#code)

Why this severity: The 3,000 gas given to the signature check is a constant in the code, with no proxy or upgrade path.

What happens: This HEX lottery runs a draw only on Provable's callback, whose proof it checks with signature recoveries given a fixed 3,000 gas. Under EIP-8151 every recovery fails, so every draw reverts. It holds nothing. Provable's known senders, silent since 2022, are unregistered; its admin can add one.

What the team can do: Tell players not to enter this lottery: under EIP-8151 no draw callback can pass its proof check.

Evidence:
- The [code](https://etherscan.io/address/0x416bce1aaeb6b46f4b67d72d3707a92c480544f1#code) calls the signature precompile with a constant 3,000 gas, for v = 27 and then v = 28.
- The [proof callback](https://etherscan.io/address/0x416bce1aaeb6b46f4b67d72d3707a92c480544f1#code) admits only Provable's sender and reverts with "Proof verification failed." when the proof does not verify.

# Sentences of What happens

- what-1: This HEX lottery runs a draw only on Provable's callback, whose proof it checks with signature recoveries given a fixed 3,000 gas.  (checks: hex, guard, v27, gas)
- what-2: Under EIP-8151 every recovery fails, so every draw reverts.  (checks: gas, guard, msg)
- what-3: It holds nothing. Provable's known senders, silent since 2022, are unregistered; its admin can add one.  (checks: bal, eth, hpot, resolver, conn, unreg, s2unreg, connadmin, admincode, addcb, snonce, snonce12m, s2nonce, s2nonce13m, s2nonce14m)

# Other parts and their checks

- evidence-1: checks gas, v27, v28
- evidence-2: checks guard, msg, cbsel
- justification: checks gas, no-proxy
- action: checks gas, guard, entry
- pattern PQ-14, severity CRITICAL, impact liveness, evidence level bytecode

# The author's checks, as run

- [ok] gas: the CALL to precompile 0x01 is given the literal 0x0bb8 = 3,000 gas
    {"bytecode": "0x416bce1aaeb6b46f4b67d72d3707a92c480544f1", "has": "60208160808360006001610bb8f1"}
    found: present in 23,899 bytes
- [ok] v27: verifySig recovers with v = 27 through the 3,000-gas routine at 0x4434
    {"bytecode": "0x416bce1aaeb6b46f4b67d72d3707a92c480544f1", "has": "8b601b878761443456"}
    found: present in 23,899 bytes
- [ok] v28: and retries with v = 28 through the same routine
    {"bytecode": "0x416bce1aaeb6b46f4b67d72d3707a92c480544f1", "has": "8b601c878761443456"}
    found: present in 23,899 bytes
- [ok] guard: the callback requires the Provable sender, runs the proof check and reverts when it fails
    {"bytecode": "0x416bce1aaeb6b46f4b67d72d3707a92c480544f1", "has": "5b6107f661137d565b6001600160a01b0316336001600160a01b03161461081357600080fd5b61081e838383611550565b60ff161561083e5760405162461bcd60e51b815260040161077990615b2c56"}
    found: present in 23,899 bytes
- [ok] msg: the revert reason is 'Proof verification failed.'
    {"bytecode": "0x416bce1aaeb6b46f4b67d72d3707a92c480544f1", "has": "50726f6f6620766572696669636174696f6e206661696c65642e"}
    found: present in 23,899 bytes
- [ok] cbsel: the contract has the Provable proof callback
    {"selector": "0x416bce1aaeb6b46f4b67d72d3707a92c480544f1", "fn": "__callback(bytes32,string,bytes)"}
    found: 0x38bbfa50 present
- [ok] entry: the contract has the ticket entry function
    {"selector": "0x416bce1aaeb6b46f4b67d72d3707a92c480544f1", "fn": "entry(uint256,address)"}
    found: 0x83a28894 present
- [ok] hex: the stored token is HEX
    {"storage": "0x416bce1aaeb6b46f4b67d72d3707a92c480544f1", "slot": "0xf", "is": "0x0000000000000000000000002b591e99afe9f32eaa6214f7b7629768c40eeb39"}
    found: 0x0000000000000000000000002b591e99afe9f32eaa6214f7b7629768c40eeb39
- [ok] conn: the contract's stored Provable connector is 0x3dbd...fcf6
    {"storage": "0x416bce1aaeb6b46f4b67d72d3707a92c480544f1", "slot": "0x1", "is": "0x0000000000000000000000003dbdc81a6edc94c720b0b88fb65dbd7e395fdcf6"}
    found: 0x0000000000000000000000003dbdc81a6edc94c720b0b88fb65dbd7e395fdcf6
- [ok] bal: the contract holds no HEX
    {"call": "0x2b591e99afe9f32eaa6214f7b7629768c40eeb39", "fn": "balanceOf(address)(uint256)", "args": ["0x416bce1aaeb6b46f4b67d72d3707a92c480544f1"], "is": "0"}
    found: 0
- [ok] eth: the contract holds no ETH
    {"call": "0xca11bde05977b3631167028862be2a173976ca11", "fn": "getEthBalance(address)(uint256)", "args": ["0x416bce1aaeb6b46f4b67d72d3707a92c480544f1"], "is": "0"}
    found: 0
- [ok] hpot: the hourly pot is empty
    {"call": "0x416bce1aaeb6b46f4b67d72d3707a92c480544f1", "fn": "hourlyPot()(uint256)", "is": "0"}
    found: 0
- [ok] no-proxy: the EIP-1967 implementation slot is empty
    {"storage": "0x416bce1aaeb6b46f4b67d72d3707a92c480544f1", "slot": "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc", "is": "0"}
    found: 0x0000000000000000000000000000000000000000000000000000000000000000
- [ok] resolver: the mainnet Provable resolver names connector 0x3dbd...fcf6
    {"call": "0x1d3b2638a7cc9f2cb3d298a3da7a90b67e5506ed", "fn": "getAddress()(address)", "is": "0x3dbdc81a6edc94c720b0b88fb65dbd7e395fdcf6"}
    found: 0x3dbdc81a6edc94c720b0b88fb65dbd7e395fdcf6
- [ok] unreg: Provable's first known callback sender is not registered at the block
    {"call": "0x3dbdc81a6edc94c720b0b88fb65dbd7e395fdcf6", "fn": "cbAddress()(address)", "from": "0x26588a9301b0428d95e6fc3a5024fce8bec12d51", "is": "0x0000000000000000000000000000000000000000"}
    found: 0x0000000000000000000000000000000000000000
- [ok] s2unreg: the second known sender is not registered either
    {"call": "0x3dbdc81a6edc94c720b0b88fb65dbd7e395fdcf6", "fn": "cbAddress()(address)", "from": "0x000042425e06b0b1e8e20a811c91d6864608324b", "is": "0x0000000000000000000000000000000000000000"}
    found: 0x0000000000000000000000000000000000000000
- [ok] connadmin: the connector's admin is 0xa35f...61cb
    {"storage": "0x3dbdc81a6edc94c720b0b88fb65dbd7e395fdcf6", "slot": "0x3", "is": "0x000000000000000000000000a35fe1bcfde297a328dd4ef0bc902fb1ca7661cb"}
    found: 0x000000000000000000000000a35fe1bcfde297a328dd4ef0bc902fb1ca7661cb
- [ok] admincode: the admin is an account without code, which can still act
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

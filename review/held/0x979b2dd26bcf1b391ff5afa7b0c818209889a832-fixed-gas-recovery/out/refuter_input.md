# The card, as a reader sees it

[CRITICAL] Breaks when EIP-8151 goes live · candidate  (as of 2026-11-18)
Game's oracle proof check fails for everyone once EIP-8151 is live

Contract: unnamed 0x979b2dd26bcf1b391ff5afa7b0c818209889a832
Found by: eip-8151-impact · Gives the signature check a fixed amount of gas; once the check costs more, every signature fails.
Holds in ETH and priced tokens: $0
Activity: 0 transactions in 90 days
Upgradeable: no
Code: bytecode (https://etherscan.io/address/0x979b2dd26bcf1b391ff5afa7b0c818209889a832#code)

Why this severity: Every proof-carrying oracle callback reverts under EIP-8151, and no upgrade or setting can change the gas.

What happens: This game takes its random numbers from Oraclize callbacks that must carry a signed proof. Its proof check gives recovery a fixed 3,000 gas, so under EIP-8151 every proof fails and the callback reverts. It is paused, holds no ETH, and the oracle's known senders have sent nothing since January 2022.

What the team can do: Keep this game paused and retire it; its proof check gives recovery a fixed gas amount that cannot be changed.

Evidence:
- The [contract code](https://etherscan.io/address/0x979b2dd26bcf1b391ff5afa7b0c818209889a832#code) calls the recovery precompile with a constant 3,000 gas inside the oracle proof check.
- The owner [paused the game](https://etherscan.io/tx/0x59fd94f0f4c81326f8c00e73840d2a8a81cebe7bbd5664adceda5dc2f8bd3b12) and it is still paused.

# Sentences of What happens

- what-1: This game takes its random numbers from Oraclize callbacks that must carry a signed proof.  (checks: callback, cb-guard, proof-revert)
- what-2: Its proof check gives recovery a fixed 3,000 gas, so under EIP-8151 every proof fails and the callback reverts.  (checks: fixed-gas, proof-revert)
- what-3: It is paused, holds no ETH, and the oracle's known senders have sent nothing since January 2022.  (checks: paused, balance, oracle-a-2021, oracle-a-now, oracle-b-2021, oracle-b-2022, oracle-b-now)

# Other parts and their checks

- evidence-1: checks fixed-gas, proof-revert
- evidence-2: checks pause-tx, paused, owner
- justification: checks fixed-gas, proof-revert, no-proxy, no-upgrade
- action: checks fixed-gas, paused, owner, no-proxy, no-upgrade
- pattern PQ-14, severity CRITICAL, impact liveness, evidence level bytecode

# The author's checks, as run

- [ok] fixed-gas: the code calls address 0x01 with a constant 3,000 gas (PUSH2 0x0bb8 CALL), 128 bytes in and 32 out
    {"bytecode": "0x979b2dd26bcf1b391ff5afa7b0c818209889a832", "has": "60808360006001610bb8f1"}
    found: present in 17,410 bytes
- [ok] proof-revert: the callback reverts unless the proof check returns zero
    {"bytecode": "0x979b2dd26bcf1b391ff5afa7b0c818209889a832", "has": "60ff1615610d5557600080fd"}
    found: present in 17,410 bytes
- [ok] callback: the contract has the Oraclize callback that carries a proof
    {"selector": "0x979b2dd26bcf1b391ff5afa7b0c818209889a832", "fn": "__callback(bytes32,string,bytes)"}
    found: 0x38bbfa50 present
- [ok] cb-guard: the callback requires the caller to be the address the oracle connector returns
    {"bytecode": "0x979b2dd26bcf1b391ff5afa7b0c818209889a832", "has": "5b600160a060020a031633600160a060020a0316141515610d3d57600080fd"}
    found: present in 17,410 bytes
- [ok] paused: the contract is paused at the block
    {"call": "0x979b2dd26bcf1b391ff5afa7b0c818209889a832", "fn": "paused()(bool)", "is": true}
    found: True
- [ok] owner: the owner, who can pause and unpause, is this address
    {"call": "0x979b2dd26bcf1b391ff5afa7b0c818209889a832", "fn": "owner()(address)", "is": "0xd3c4ed0b731ade717fd0fdfac725f47b14bdc9ad"}
    found: 0xd3c4ed0b731ade717fd0fdfac725f47b14bdc9ad
- [ok] owner-eoa: the owner is an account without code
    {"code": "0xd3c4ed0b731ade717fd0fdfac725f47b14bdc9ad", "is": "empty"}
    found: empty, 0 bytes
- [ok] pause-tx: the owner's pause() transaction succeeded
    {"tx": "0x59fd94f0f4c81326f8c00e73840d2a8a81cebe7bbd5664adceda5dc2f8bd3b12", "to": "0x979b2dd26bcf1b391ff5afa7b0c818209889a832", "ok": true}
    found: block 6,324,467, to 0x979b2dd26bcf1b391ff5afa7b0c818209889a832, succeeded
- [ok] balance: the contract holds no ETH
    {"call": "0xca11bde05977b3631167028862be2a173976ca11", "fn": "getEthBalance(address)(uint256)", "args": ["0x979b2dd26bcf1b391ff5afa7b0c818209889a832"], "is": 0}
    found: 0
- [ok] no-proxy: the EIP-1967 implementation slot is empty
    {"storage": "0x979b2dd26bcf1b391ff5afa7b0c818209889a832", "slot": "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc", "is": 0}
    found: 0x0000000000000000000000000000000000000000000000000000000000000000
- [ok] no-upgrade: the code has no upgrade function
    {"selector": "0x979b2dd26bcf1b391ff5afa7b0c818209889a832", "fn": "upgradeTo(address)", "absent": true}
    found: 0x3659cfe6 absent
- [ok] connector: the contract uses the Oraclize connector 0x3dbd...dcf6
    {"storage": "0x979b2dd26bcf1b391ff5afa7b0c818209889a832", "slot": "0x1", "is": "0x3dbdc81a6edc94c720b0b88fb65dbd7e395fdcf6"}
    found: 0x0000000000000000000000003dbdc81a6edc94c720b0b88fb65dbd7e395fdcf6
- [ok] cb-zero-a: the connector does not name the first known sender as a callback address
    {"call": "0x3dbdc81a6edc94c720b0b88fb65dbd7e395fdcf6", "fn": "cbAddress()(address)", "from": "0x26588a9301b0428d95e6fc3a5024fce8bec12d51", "is": "0x0000000000000000000000000000000000000000"}
    found: 0x0000000000000000000000000000000000000000
- [ok] cb-zero-b: the connector does not name the second known sender as a callback address
    {"call": "0x3dbdc81a6edc94c720b0b88fb65dbd7e395fdcf6", "fn": "cbAddress()(address)", "from": "0x000042425e06b0b1e8e20a811c91d6864608324b", "is": "0x0000000000000000000000000000000000000000"}
    found: 0x0000000000000000000000000000000000000000
- [ok] oracle-a-2021: the first known oracle sender had sent 584,553 transactions by block 12,000,000
    {"nonce": "0x26588a9301b0428d95e6fc3a5024fce8bec12d51", "is": 584553, "at": 12000000}
    found: 584553
- [ok] oracle-a-now: and has sent none since
    {"nonce": "0x26588a9301b0428d95e6fc3a5024fce8bec12d51", "is": 584553}
    found: 584553
- [ok] oracle-b-2021: the second known oracle sender was at 63,418 at block 13,000,000
    {"nonce": "0x000042425e06b0b1e8e20a811c91d6864608324b", "is": 63418, "at": 13000000}
    found: 63418
- [ok] oracle-b-2022: it was at 63,426 at block 14,000,000
    {"nonce": "0x000042425e06b0b1e8e20a811c91d6864608324b", "is": 63426, "at": 14000000}
    found: 63426
- [ok] oracle-b-now: and has sent none since
    {"nonce": "0x000042425e06b0b1e8e20a811c91d6864608324b", "is": 63426}
    found: 63426

# The card, as a reader sees it

[CRITICAL] Breaks when EIP-8151 goes live · candidate  (as of 2026-11-18)
Oraclize lottery's proof check fails for everyone once EIP-8151 is live

Contract: unnamed 0x4c1f06cdc59dd46f6d763d995e938605c0d9e8f0
Found by: eip-8151-impact · Gives the signature check a fixed amount of gas; once the check costs more, every signature fails.
Holds in ETH and priced tokens: $509, users' funds
Activity: 0 transactions in 90 days
Upgradeable: no
Code: decompiled (code/0xa1a8e7872fcc26d4f66cd7e8e77a1b8e29c36e97b4512f7ed703d77c6a999b0f.sol)

Why this severity: The 3,000 gas given to the signature check is a constant in code that cannot be upgraded.

What happens: This lottery settles rounds in an Oraclize callback that checks a signed proof with a fixed 3,000 gas. Under EIP-8151 every proof fails and the 0.28 ETH pot stays. Provable's connector accepts neither known callback sender today, so draws are dormant; its admin can register one again.

What the team can do: Have Oraclize settle a round so winners can claim the 0.28 ETH before EIP-8151 activates, if Provable answers again; the code cannot change.

Evidence:
- The [runtime code](https://etherscan.io/address/0x4c1f06cdc59dd46f6d763d995e938605c0d9e8f0#code) calls precompile 1 with PUSH2 0x0bb8 (3,000 gas).

# Sentences of What happens

- what-1: This lottery settles rounds in an Oraclize callback that checks a signed proof with a fixed 3,000 gas.  (checks: fixed-gas, proof-fail, oar)
- what-2: Under EIP-8151 every proof fails and the 0.28 ETH pot stays.  (checks: fixed-gas, pot, kill-needs-zero)
- what-3: Provable's connector accepts neither known callback sender today, so draws are dormant; its admin can register one again.  (checks: resolver, unreg, s2unreg, connadmin, admincode, addcb)

# Other parts and their checks

- evidence-1: checks fixed-gas
- justification: checks fixed-gas, no-proxy, no-upgrade
- action: checks connadmin, no-upgrade, pot, unreg
- whose (users): checks pot, kill-needs-zero
- pattern PQ-14, severity CRITICAL, impact funds-locked, evidence level bytecode

# The author's checks, as run

- [ok] fixed-gas: the call to the signature-recovery precompile (address 1) gets a constant 3,000 gas
    {"bytecode": "0x4c1f06cdc59dd46f6d763d995e938605c0d9e8f0", "has": "60208160808360006001610bb8f19250"}
    found: present in 18,641 bytes
- [ok] proof-fail: the oracle callbacks emit 'Proof Verification Failed' when the proof check fails
    {"bytecode": "0x4c1f06cdc59dd46f6d763d995e938605c0d9e8f0", "has": "50726f6f6620566572696669636174696f6e204661696c6564"}
    found: present in 18,641 bytes
- [ok] no-proxy: the EIP-1967 implementation slot is empty
    {"storage": "0x4c1f06cdc59dd46f6d763d995e938605c0d9e8f0", "slot": "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc", "is": 0}
    found: 0x0000000000000000000000000000000000000000000000000000000000000000
- [ok] no-upgrade: the code has no upgrade function
    {"selector": "0x4c1f06cdc59dd46f6d763d995e938605c0d9e8f0", "fn": "upgradeTo(address)", "absent": true}
    found: 0x3659cfe6 absent
- [ok] oar: slot 0 holds Oraclize's address resolver
    {"storage": "0x4c1f06cdc59dd46f6d763d995e938605c0d9e8f0", "slot": "0x0", "is": "0x0000000000000000000000001d3b2638a7cc9f2cb3d298a3da7a90b67e5506ed"}
    found: 0x0000000000000000000000001d3b2638a7cc9f2cb3d298a3da7a90b67e5506ed
- [ok] pot: the contract holds 0.282 ETH
    {"call": "0xca11bde05977b3631167028862be2a173976ca11", "fn": "getEthBalance(address)(uint256)", "args": ["0x4c1f06cdc59dd46f6d763d995e938605c0d9e8f0"], "is": "282104083655281302"}
    found: 282104083655281302
- [ok] kill-needs-zero: the owner's kill function requires a zero balance ('require balance == 0')
    {"bytecode": "0x4c1f06cdc59dd46f6d763d995e938605c0d9e8f0", "has": "726571756972652062616c616e6365203d3d2030"}
    found: present in 18,641 bytes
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

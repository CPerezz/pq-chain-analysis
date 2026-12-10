# The author proposes: not-affected

This address is upgradeable implementation code (OpenZeppelin 5 Initializable and UUPS) whose initializers are disabled, so it can never be set up here: its stored signer slot is empty, the signer the proxy uses holds no role here, and it holds no ETH. Its code runs at the proxy 0x41dee1855293e4450cd67459047f372d4d818143 with that proxy's own state (its stored signer is 0x960f1e3181e928210c02a34ee29bf3d354dd2ff5), which is a row of its own. Not used on its own, so not affected here.

# The author's checks, as run

- [ok] locked: OpenZeppelin 5 Initializable holds its highest version here: the initializers are disabled at this address
    {"storage": "0x3954a5bf350cb660a681152d7a30eb2124041f99", "slot": "0xf0c57e16840df040f15088dc2f81fe391c3923bec73e23a9662efc9c229c6a00", "is": 18446744073709551615}
    found: 0x000000000000000000000000000000000000000000000000ffffffffffffffff
- [ok] lock-slot: the code keeps OpenZeppelin 5 Initializable's version in that slot
    {"bytecode": "0x3954a5bf350cb660a681152d7a30eb2124041f99", "has": "f0c57e16840df040f15088dc2f81fe391c3923bec73e23a9662efc9c229c6a00"}
    found: present in 21,121 bytes
- [ok] initializer: the code has the initializer (selector 0x35876476) that sets the contract up
    {"bytecode": "0x3954a5bf350cb660a681152d7a30eb2124041f99", "has": "6335876476"}
    found: present in 21,121 bytes
- [ok] uups: the code is UUPS upgradeable implementation code
    {"selector": "0x3954a5bf350cb660a681152d7a30eb2124041f99", "fn": "upgradeToAndCall(address,bytes)"}
    found: 0x4f1ef286 present
- [ok] code: the address holds contract code
    {"code": "0x3954a5bf350cb660a681152d7a30eb2124041f99", "is": "contract"}
    found: contract, 21,121 bytes
- [ok] empty-signer: the signer slot is empty at this address
    {"storage": "0x3954a5bf350cb660a681152d7a30eb2124041f99", "slot": "0x1", "is": 0}
    found: 0x0000000000000000000000000000000000000000000000000000000000000000
- [ok] no-role: the proxy's signer holds no admin role at this address
    {"call": "0x3954a5bf350cb660a681152d7a30eb2124041f99", "fn": "hasRole(bytes32,address)(bool)", "args": ["0x0000000000000000000000000000000000000000000000000000000000000000", "0x960f1e3181e928210c02a34ee29bf3d354dd2ff5"], "is": false}
    found: False
- [ok] no-eth: the address holds no ETH
    {"call": "0xcA11bde05977b3631167028862bE2a173976CA11", "fn": "getEthBalance(address)(uint256)", "args": ["0x3954a5bf350cb660a681152d7a30eb2124041f99"], "is": 0}
    found: 0
- [ok] copy: the proxy 0x41dee185 runs this code with its own state
    {"storage": "0x41dee1855293e4450cd67459047f372d4d818143", "slot": "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc", "is": "0x0000000000000000000000003954a5bf350cb660a681152d7a30eb2124041f99"}
    found: 0x0000000000000000000000003954a5bf350cb660a681152d7a30eb2124041f99
- [ok] copy-signer: the proxy keeps its signer in the slot that is empty here
    {"storage": "0x41dee1855293e4450cd67459047f372d4d818143", "slot": "0x1", "is": "0x000000000000000000000000960f1e3181e928210c02a34ee29bf3d354dd2ff5"}
    found: 0x000000000000000000000000960f1e3181e928210c02a34ee29bf3d354dd2ff5

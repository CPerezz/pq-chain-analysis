# The author proposes: not-affected

This address is linked library code, not a contract in use. Its runtime code begins with Solidity's library call guard: it compares its own address with the running address, and both of its functions (0x00f33e50 and the signed-delegation function 0xee778a76) revert when called directly. Only a contract that delegatecalls it runs that code, with the caller's own storage, so the signed-delegation check belongs to that caller. This address keeps no intent owners or delegations and holds no ETH. The live deBridge intent manager (proxy 0xd2a4ca9da7b84c16b888df340d96a5a92aa44f07, implementation 0x87da5cb5ab2d98d4f0c0c9df195f33d08f6cad59), which has its own card for this issue, does not link this address.

# The author's checks, as run

- [ok] guard: the code starts by comparing its own address with the running address (Solidity's library call guard)
    {"bytecode": "0x125ee93fff9e791b153fd16959f6f041e5691201", "has": "73125ee93fff9e791b153fd16959f6f041e56912013014"}
    found: present in 3,599 bytes
- [ok] guard-ee: the 0xee778a76 entry reverts when the code runs at its own address (direct call)
    {"bytecode": "0x125ee93fff9e791b153fd16959f6f041e5691201", "has": "5b81801561007257600080fd"}
    found: present in 3,599 bytes
- [ok] guard-f3: the 0x00f33e50 entry reverts when the code runs at its own address (direct call)
    {"bytecode": "0x125ee93fff9e791b153fd16959f6f041e5691201", "has": "5b81801561005057600080fd"}
    found: present in 3,599 bytes
- [ok] direct: a direct call to the signed-delegation function reverts
    {"call": "0x125ee93fff9e791b153fd16959f6f041e5691201", "data": "0xee778a76", "reverts": true}
    found: reverted (eth_call: {'code': 3, 'message': 'execution reverted', 'data': '0x'})
- [ok] eth: the library address holds no ETH
    {"call": "0xcA11bde05977b3631167028862bE2a173976CA11", "fn": "getEthBalance(address)(uint256)", "args": ["0x125ee93fff9e791b153fd16959f6f041e5691201"], "is": 0}
    found: 0
- [ok] impl: the deBridge intent manager proxy runs implementation 0x87da5cb5... at the block
    {"storage": "0xd2a4ca9da7b84c16b888df340d96a5a92aa44f07", "slot": "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc", "is": "0x87da5cb5ab2d98d4f0c0c9df195f33d08f6cad59"}
    found: 0x00000000000000000000000087da5cb5ab2d98d4f0c0c9df195f33d08f6cad59
- [ok] notlinked: the deBridge manager implementation does not link this library address
    {"bytecode": "0x87da5cb5ab2d98d4f0c0c9df195f33d08f6cad59", "has": "125ee93fff9e791b153fd16959f6f041e5691201", "absent": true}
    found: absent in 24,489 bytes

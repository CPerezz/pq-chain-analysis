# The author proposes: not-affected

This address is implementation code for proxies and is not in use itself: its initializers are disabled, its owner is zero and it holds no ETH. The proxies that run this code are their own rows.

# The author's checks, as run

- [ok] uups: the address is a UUPS implementation
    {"call": "0x7f06281fa4738c3cc5b635d5917ec55fcf4f8ac1", "fn": "proxiableUUID()(bytes32)", "is": "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"}
    found: 0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc
- [ok] init-disabled: initializers are disabled
    {"storage": "0x7f06281fa4738c3cc5b635d5917ec55fcf4f8ac1", "slot": "0xf0c57e16840df040f15088dc2f81fe391c3923bec73e23a9662efc9c229c6a00", "is": "0x000000000000000000000000000000000000000000000000ffffffffffffffff"}
    found: 0x000000000000000000000000000000000000000000000000ffffffffffffffff
- [ok] owner-zero: no owner is set here
    {"call": "0x7f06281fa4738c3cc5b635d5917ec55fcf4f8ac1", "fn": "owner()(address)", "is": "0x0000000000000000000000000000000000000000"}
    found: 0x0000000000000000000000000000000000000000
- [ok] eth-zero: the address holds no ETH
    {"call": "0xcA11bde05977b3631167028862bE2a173976CA11", "fn": "getEthBalance(address)(uint256)", "args": ["0x7f06281fa4738c3cc5b635d5917ec55fcf4f8ac1"], "is": "0"}
    found: 0

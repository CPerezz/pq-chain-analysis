# The author proposes: not-affected

This address is UUPS implementation code, not a contract in use: proxiableUUID returns the EIP-1967 implementation slot, its initializers are disabled for good (the initialized version is the maximum), its owner is zero and it holds no ETH. Nobody can set a signer or call a signed path here; proxies that run this code are their own findings.

# The author's checks, as run

- [ok] uuid: the address is a UUPS implementation
    {"call": "0x50a793775c5e6c89fb0ae385d9e19e5a6c38f418", "fn": "proxiableUUID()(bytes32)", "is": "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"}
    found: 0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc
- [ok] init: initializers are disabled for good, so no owner or signer can be set here
    {"storage": "0x50a793775c5e6c89fb0ae385d9e19e5a6c38f418", "slot": "0xf0c57e16840df040f15088dc2f81fe391c3923bec73e23a9662efc9c229c6a00", "is": "0x000000000000000000000000000000000000000000000000ffffffffffffffff"}
    found: 0x000000000000000000000000000000000000000000000000ffffffffffffffff
- [ok] owner: no owner is set at this address
    {"call": "0x50a793775c5e6c89fb0ae385d9e19e5a6c38f418", "fn": "owner()(address)", "is": "0x0000000000000000000000000000000000000000"}
    found: 0x0000000000000000000000000000000000000000
- [ok] eth: the address holds no ETH
    {"call": "0xca11bde05977b3631167028862be2a173976ca11", "fn": "getEthBalance(address)(uint256)", "args": ["0x50a793775c5e6c89fb0ae385d9e19e5a6c38f418"], "is": "0"}
    found: 0

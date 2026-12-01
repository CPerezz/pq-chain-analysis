# The author proposes: not-affected

This address is UUPS implementation code whose initializers are disabled for good: no owner or signer key is set in its own storage and it holds no ETH, so no key here needs to migrate. Proxy 0x8fa38b0a runs this code; it that runs this code keeps its own keys and is its own finding.

# The author's checks, as run

- [ok] uups: the address is UUPS implementation code meant to run behind an ERC-1967 proxy
    {"call": "0x1fe638b2a72235c6a0538f7bffa42951ead9796a", "fn": "proxiableUUID()(bytes32)", "is": "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"}
    found: 0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc
- [ok] init: its initializers are disabled for good, so its own storage can never be set up
    {"storage": "0x1fe638b2a72235c6a0538f7bffa42951ead9796a", "slot": "0xf0c57e16840df040f15088dc2f81fe391c3923bec73e23a9662efc9c229c6a00", "is": "0x000000000000000000000000000000000000000000000000ffffffffffffffff"}
    found: 0x000000000000000000000000000000000000000000000000ffffffffffffffff
- [ok] owner: no owner is set on the implementation itself
    {"call": "0x1fe638b2a72235c6a0538f7bffa42951ead9796a", "fn": "owner()(address)", "is": "0x0000000000000000000000000000000000000000"}
    found: 0x0000000000000000000000000000000000000000
- [ok] slot0: its first storage slot is empty
    {"storage": "0x1fe638b2a72235c6a0538f7bffa42951ead9796a", "slot": "0x0", "is": "0x0000000000000000000000000000000000000000000000000000000000000000"}
    found: 0x0000000000000000000000000000000000000000000000000000000000000000
- [ok] eth: it holds no ETH
    {"call": "0xca11bde05977b3631167028862be2a173976ca11", "fn": "getEthBalance(address)(uint256)", "args": ["0x1fe638b2a72235c6a0538f7bffa42951ead9796a"], "is": 0}
    found: 0
- [ok] proxy: proxy 0x8fa38b0a runs this code; it is the copy in use
    {"storage": "0x8fa38b0a1c6cc0ddaddf4da8fd54d3cea1266a77", "slot": "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc", "is": "0x0000000000000000000000001fe638b2a72235c6a0538f7bffa42951ead9796a"}
    found: 0x0000000000000000000000001fe638b2a72235c6a0538f7bffa42951ead9796a

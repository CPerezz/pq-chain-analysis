# The author proposes: not-affected

This address is a library: its code begins with a guard that compares the running address with its own, so its state-changing functions work only when another contract runs them in that contract's storage, with signers that contract supplies. It holds no ETH and keeps no key in its own storage; each caller is its own finding.

# The author's checks, as run

- [ok] guard: the runtime code starts with PUSH20 of its own address, ADDRESS, EQ: the Solidity library call guard
    {"bytecode": "0x82a9528ef49b95d4364741b96ced566b11715a1a", "has": "7382a9528ef49b95d4364741b96ced566b11715a1a3014"}
    found: present in 4,251 bytes
- [ok] slot0: its first storage slot is empty
    {"storage": "0x82a9528ef49b95d4364741b96ced566b11715a1a", "slot": "0x0", "is": "0x0000000000000000000000000000000000000000000000000000000000000000"}
    found: 0x0000000000000000000000000000000000000000000000000000000000000000
- [ok] eth: it holds no ETH
    {"call": "0xca11bde05977b3631167028862be2a173976ca11", "fn": "getEthBalance(address)(uint256)", "args": ["0x82a9528ef49b95d4364741b96ced566b11715a1a"], "is": 0}
    found: 0

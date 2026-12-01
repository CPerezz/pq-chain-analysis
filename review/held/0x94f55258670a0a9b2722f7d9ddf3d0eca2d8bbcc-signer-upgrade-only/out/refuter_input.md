# The author proposes: not-affected

This address is the implementation code behind 13 proxies (for example 0x61d895084594df523ca7df5b4d14642c0b17dcff and 0x682350c9d4c9d7ecbd3a60deddb10f1eb20076a1), not a wallet in use. Its own owner key is unset, its initializer is spent, and its upgrade functions refuse to run except through a proxy, so no key can ever sign here. Each proxy in use is its own row.

# The author's checks, as run

- [ok] owner0: slot 0 holds only the initialized flag: the owner is zero
    {"storage": "0x94f55258670a0a9b2722f7d9ddf3d0eca2d8bbcc", "slot": "0x0", "is": "0x0000000000000000000000000000000000000000000000000000000000000001"}
    found: 0x0000000000000000000000000000000000000000000000000000000000000001
- [ok] init: nobody can set an owner at this address
    {"call": "0x94f55258670a0a9b2722f7d9ddf3d0eca2d8bbcc", "data": "0xc4d66de80000000000000000000000000000000000000000000000000000000000000000", "reverts_with": "Initializable: contract is already initialized"}
    found: reverted (eth_call: {'code': 3, 'message': 'execution reverted: Initializable: contract is already initialized', 'data': '0x08c379a000000000000000000000000000000000000000)
- [ok] upg: this address cannot be upgraded itself
    {"call": "0x94f55258670a0a9b2722f7d9ddf3d0eca2d8bbcc", "data": "0x3659cfe60000000000000000000000000000000000000000000000000000000000000000", "reverts_with": "Function must be called through delegatecall"}
    found: reverted (eth_call: {'code': 3, 'message': 'execution reverted: Function must be called through delegatecall', 'data': '0x08c379a00000000000000000000000000000000000000000)
- [ok] p1: a proxy runs this code
    {"storage": "0x61d895084594df523ca7df5b4d14642c0b17dcff", "slot": "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc", "is": "0x00000000000000000000000094f55258670a0a9b2722f7d9ddf3d0eca2d8bbcc"}
    found: 0x00000000000000000000000094f55258670a0a9b2722f7d9ddf3d0eca2d8bbcc
- [ok] p2: another proxy runs this code
    {"storage": "0x682350c9d4c9d7ecbd3a60deddb10f1eb20076a1", "slot": "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc", "is": "0x00000000000000000000000094f55258670a0a9b2722f7d9ddf3d0eca2d8bbcc"}
    found: 0x00000000000000000000000094f55258670a0a9b2722f7d9ddf3d0eca2d8bbcc
- [ok] eth: the implementation holds no ETH
    {"call": "0xca11bde05977b3631167028862be2a173976ca11", "fn": "getEthBalance(address)(uint256)", "args": ["0x94f55258670a0a9b2722f7d9ddf3d0eca2d8bbcc"], "is": "0"}
    found: 0

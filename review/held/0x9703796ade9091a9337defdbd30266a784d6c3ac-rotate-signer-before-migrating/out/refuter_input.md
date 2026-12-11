# The author proposes: not-affected

This address is the implementation of a proxy and is not used on its own: its own owner is unset (zero address) and its nonce is 1, while the proxy at 0xa7dce89c262f93e7ee1aace7a9cdecedd1c4db92 points to it. The proxy is the address that runs this code and needs its own row.

# The author's checks, as run

- [ok] owner0: this address's own owner is the zero address
    {"call": "0x9703796ade9091a9337defdbd30266a784d6c3ac", "fn": "owner()(address)", "args": [], "is": "0x0000000000000000000000000000000000000000"}
    found: 0x0000000000000000000000000000000000000000
- [ok] nonce: the contract has only its creation nonce
    {"nonce": "0x9703796ade9091a9337defdbd30266a784d6c3ac", "is": 1}
    found: 1
- [ok] impl: the proxy's implementation slot holds this address
    {"storage": "0xa7dce89c262f93e7ee1aace7a9cdecedd1c4db92", "slot": "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc", "is": "0x0000000000000000000000009703796ade9091a9337defdbd30266a784d6c3ac"}
    found: 0x0000000000000000000000009703796ade9091a9337defdbd30266a784d6c3ac

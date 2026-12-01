# The author proposes: not-affected

This account's code recovers a signature with ECDSA and, when that does not match the owner, asks the owner through ERC-1271, so an owner whose account takes real code is asked by its own code. No signer is fixed: the owner is whoever holds the bound NFT.

# The author's checks, as run

- [ok] clone: the address is a minimal clone that delegates to 0x93a1222f
    {"bytecode": "0x21f540367421aa58e98e8ec49a13a0ae77cd3df7", "has": "7393a1222f62de5b6012af8b4fdd3d2053c55009345af4"}
    found: present in 173 bytes
- [ok] default: 0x93a1222f runs the AccountImplementation 0x7b7b32f2 when the ERC-1967 slot is empty
    {"bytecode": "0x93a1222f62de5b6012af8b4fdd3d2053c5500934", "has": "7f0000000000000000000000007b7b32f2eeb50f30782ee1dd3a53494b09e18423"}
    found: present in 219 bytes
- [ok] slot1967: the account has not been upgraded, so it runs the default code
    {"storage": "0x21f540367421aa58e98e8ec49a13a0ae77cd3df7", "slot": "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc", "is": "0x0000000000000000000000000000000000000000000000000000000000000000"}
    found: 0x0000000000000000000000000000000000000000000000000000000000000000
- [ok] ecrec: the signature routine calls the ecrecover precompile
    {"bytecode": "0x7b7b32f2eeb50f30782ee1dd3a53494b09e18423", "has": "602060016080600060015afa"}
    found: present in 6,674 bytes
- [ok] erc1271: the same routine then calls isValidSignature (ERC-1271) on the signer
    {"bytecode": "0x7b7b32f2eeb50f30782ee1dd3a53494b09e18423", "has": "631626ba7e60e01b"}
    found: present in 6,674 bytes
- [ok] owner: the owner is the holder of the bound NFT
    {"call": "0x21f540367421aa58e98e8ec49a13a0ae77cd3df7", "fn": "owner()(address)", "is": "0x56f5a8750c9b15d207a532223bf52ebf5e48e8e3"}
    found: 0x56f5a8750c9b15d207a532223bf52ebf5e48e8e3

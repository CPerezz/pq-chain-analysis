# The author proposes: not-affected

This account's code recovers a signature with ECDSA and, when that does not match the owner, asks the owner through ERC-1271, so an owner whose account takes real code is still asked by its own code. The owner is whoever holds the bound NFT; no signer here is fixed or admin-replaceable.

# The author's checks, as run

- [ok] clone: the address is a minimal clone that delegates to 0x93a1222f, the same template as the sibling account 0x21f54036
    {"bytecode": "0x067965bcd6c7fa1c57a330028f3a8f26110eba95", "has": "7393a1222f62de5b6012af8b4fdd3d2053c55009345af4"}
    found: present in 173 bytes
- [ok] slot1967: this account's own ERC-1967 slot is set to AccountImplementation 0x7b7b32f2, the same logic 0x93a1222f defaults to
    {"storage": "0x067965bcd6c7fa1c57a330028f3a8f26110eba95", "slot": "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc", "is": "0x7b7b32f2eeb50f30782ee1dd3a53494b09e18423"}
    found: 0x0000000000000000000000007b7b32f2eeb50f30782ee1dd3a53494b09e18423
- [ok] ecrec: the signature routine calls the ecrecover precompile
    {"bytecode": "0x7b7b32f2eeb50f30782ee1dd3a53494b09e18423", "has": "602060016080600060015afa"}
    found: present in 6,674 bytes
- [ok] erc1271: the same routine then calls isValidSignature (ERC-1271) on the signer
    {"bytecode": "0x7b7b32f2eeb50f30782ee1dd3a53494b09e18423", "has": "631626ba7e60e01b"}
    found: present in 6,674 bytes
- [ok] owner: the owner is the holder of the bound NFT
    {"call": "0x067965bcd6c7fa1c57a330028f3a8f26110eba95", "fn": "owner()(address)", "is": "0x6b021413ff724893efb89ec34aab84f293923943"}
    found: 0x6b021413ff724893efb89ec34aab84f293923943
- [ok] token: the account is bound to token 42 of 0x220d87fe…5049 on chain 1
    {"call": "0x067965bcd6c7fa1c57a330028f3a8f26110eba95", "fn": "token()(uint256,address,uint256)", "is": [1, "0x220d87fe6cfb81c85faf921c86cb22fb81eb5049", 42]}
    found: 1, 0x220d87fe6cfb81c85faf921c86cb22fb81eb5049, 42

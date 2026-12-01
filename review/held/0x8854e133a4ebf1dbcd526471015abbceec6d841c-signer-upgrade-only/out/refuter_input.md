# The author proposes: not-affected

This address is the implementation code of an ERC-4337 account used by two proxies, 0x31b04f91d5e34360abf8a78ca325d866c96459bd and 0x43ac9fe5d9c3547b5bc794e9b5dc07bf87da7f04, each with its own owner. Here the owner slot is empty and the initializer is locked, so no owner can ever be set and no signature can act at this address.

# The author's checks, as run

- [ok] pone: proxy 0x31b04f91 runs this code
    {"storage": "0x31b04f91d5e34360abf8a78ca325d866c96459bd", "slot": "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc", "is": "0x0000000000000000000000008854e133a4ebf1dbcd526471015abbceec6d841c"}
    found: 0x0000000000000000000000008854e133a4ebf1dbcd526471015abbceec6d841c
- [ok] ptwo: proxy 0x43ac9fe5 runs this code
    {"storage": "0x43ac9fe5d9c3547b5bc794e9b5dc07bf87da7f04", "slot": "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc", "is": "0x0000000000000000000000008854e133a4ebf1dbcd526471015abbceec6d841c"}
    found: 0x0000000000000000000000008854e133a4ebf1dbcd526471015abbceec6d841c
- [ok] ownerzero: the owner slot that initialize writes is empty here
    {"storage": "0x8854e133a4ebf1dbcd526471015abbceec6d841c", "slot": "0x6", "is": "0x0000000000000000000000000000000000000000000000000000000000000000"}
    found: 0x0000000000000000000000000000000000000000000000000000000000000000
- [ok] initoff: the initialized counter is 255: initialize can never run here
    {"storage": "0x8854e133a4ebf1dbcd526471015abbceec6d841c", "slot": "0x1", "is": "0x00000000000000000000000000000000000000000000000000000000000000ff"}
    found: 0x00000000000000000000000000000000000000000000000000000000000000ff
- [ok] initsel: the owner is set by initialize(address)
    {"selector": "0x8854e133a4ebf1dbcd526471015abbceec6d841c", "fn": "initialize(address)"}
    found: 0xc4d66de8 present
- [ok] powner: the proxy has its own owner
    {"storage": "0x31b04f91d5e34360abf8a78ca325d866c96459bd", "slot": "0x6", "is": "0x0000000000000000000000005b51c093c64833fd139a7ada260a2c39aa28aac6"}
    found: 0x0000000000000000000000005b51c093c64833fd139a7ada260a2c39aa28aac6
- [ok] qowner: the proxy has its own owner
    {"storage": "0x43ac9fe5d9c3547b5bc794e9b5dc07bf87da7f04", "slot": "0x6", "is": "0x000000000000000000000000b1f40170fc97d673f0588994e22d2c98e2897704"}
    found: 0x000000000000000000000000b1f40170fc97d673f0588994e22d2c98e2897704

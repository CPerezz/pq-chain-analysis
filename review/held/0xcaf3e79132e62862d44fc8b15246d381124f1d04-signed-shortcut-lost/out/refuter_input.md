# The author proposes: not-affected

This address is a linked Solidity library, not a contract anyone uses on its own: every function first compares the running address with its own address and reverts when they match, so a direct call does nothing, and it holds no ETH. Its signed path runs only by delegate call inside the contracts that link it, with their storage. The address in use is the proxy 0x90e32979611db01cdfba49c1446995ecb97a26bf, whose implementation 0x43b41911afbd2dd2aedb7d5006cc9d2a567e87ca links this library and which had a successful call on 2026-10-20; that proxy is where a card belongs.

# The author's checks, as run

- [ok] self-guard: the code compares the running address with its own address before dispatching
    {"bytecode": "0xcaf3e79132e62862d44fc8b15246d381124f1d04", "has": "307f000000000000000000000000caf3e79132e62862d44fc8b15246d381124f1d0414906004361015610036575f80fd"}
    found: present in 7,337 bytes
- [ok] entry-guard: the signed entry point 0xd3db81af jumps to a bare revert when the running address is the library's own
    {"bytecode": "0xcaf3e79132e62862d44fc8b15246d381124f1d04", "has": "5b5061064e57600560ff"}
    found: present in 7,337 bytes
- [ok] direct-reverts: a direct call to the signed entry point reverts
    {"call": "0xcaf3e79132e62862d44fc8b15246d381124f1d04", "data": "0xd3db81af", "reverts": true}
    found: reverted (eth_call: {'message': 'execution reverted', 'data': '0x', 'code': 3})
- [ok] lib-eth: the library holds no ETH
    {"call": "0xcA11bde05977b3631167028862bE2a173976CA11", "fn": "getEthBalance(address)(uint256)", "args": ["0xcaf3e79132e62862d44fc8b15246d381124f1d04"], "is": "0"}
    found: 0
- [ok] proxy-impl: the proxy 0x90e32979 runs implementation 0x43b41911
    {"storage": "0x90e32979611db01cdfba49c1446995ecb97a26bf", "slot": "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc", "is": "0x00000000000000000000000043b41911afbd2dd2aedb7d5006cc9d2a567e87ca"}
    found: 0x00000000000000000000000043b41911afbd2dd2aedb7d5006cc9d2a567e87ca
- [ok] impl-links: the implementation pushes this library's address and checks its code size, the prelude of a library delegate call
    {"bytecode": "0x43b41911afbd2dd2aedb7d5006cc9d2a567e87ca", "has": "73caf3e79132e62862d44fc8b15246d381124f1d04803b15"}
    found: present in 23,196 bytes
- [ok] proxy-used: the proxy had a successful call at block 26,234,952
    {"tx": "0x7ba7a60ba3d32643dde196d02411ca311ffdd1ebb537864184d12b5e95b41a4a", "to": "0x90e32979611db01cdfba49c1446995ecb97a26bf", "ok": true}
    found: block 26,234,952, to 0x90e32979611db01cdfba49c1446995ecb97a26bf, succeeded
- [ok] proxy-eth: the proxy holds no ETH
    {"call": "0xcA11bde05977b3631167028862bE2a173976CA11", "fn": "getEthBalance(address)(uint256)", "args": ["0x90e32979611db01cdfba49c1446995ecb97a26bf"], "is": "0"}
    found: 0
- [ok] proxy-usdc: the proxy holds no USDC
    {"call": "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48", "fn": "balanceOf(address)(uint256)", "args": ["0x90e32979611db01cdfba49c1446995ecb97a26bf"], "is": "0"}
    found: 0
- [ok] other-impl: a second implementation also links this library
    {"bytecode": "0xad332b457d60ba1de35db378ca0ddae1d98e7888", "has": "73caf3e79132e62862d44fc8b15246d381124f1d04803b15"}
    found: present in 23,890 bytes

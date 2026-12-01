[INFORMATIONAL] Check before you migrate · candidate  (as of 2026-11-18)
ETH claim signer key loses signed claims if it takes real code

Contract: unnamed 0x2e42b3af52f6ffaff822e48411a7d7b7dbac38d3
Found by: eip-8151-impact · A signed shortcut (a permit, a signed order, a relayed call) stops working for an account with real code; the direct call still works.
Holds in ETH and priced tokens: $13,878, the operator's own
Activity: 0 transactions in 90 days
Upgradeable: no
Code: decompiled (code/0x758beddaa1ae2b764f11bcc9593ba1a86e6f1f56650f8c3c48dfe554de220322.sol)

Why this severity: Breaks only if key 0xd59ceaa6 takes real code; as owner it still credits claims directly.

What happens: This contract holds 7.69 ETH; users claim a share with a signature from 0xd59ceaa6, a signer fixed at deployment with no setter. If 0xd59ceaa6 takes real code its signatures stop counting (an EIP-7702 delegation keeps working); as owner it can still credit claims and withdraw directly.

What the team can do: Holder of 0xd59ceaa6: once on real code, credit claims with owner batch call 0x71ebd8f9.

Evidence:
- [Bytecode](https://etherscan.io/address/0x2e42b3af52f6ffaff822e48411a7d7b7dbac38d3#code): the signed claim 0x4c7a8554 rejects a bad signature with "checkSign: invalid signature".
- [Bytecode](https://etherscan.io/address/0x2e42b3af52f6ffaff822e48411a7d7b7dbac38d3#code): owner-only 0x71ebd8f9 takes address and amount lists and runs for the owner 0xd59ceaa6.

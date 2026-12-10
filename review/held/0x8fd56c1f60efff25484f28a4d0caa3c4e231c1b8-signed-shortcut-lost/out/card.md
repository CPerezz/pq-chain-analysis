[INFORMATIONAL] Check before you migrate · candidate  (as of 2026-11-18)
UNICORN holders whose accounts take real code lose permit, keep approve

Contract: unnamed 0x8fd56c1f60efff25484f28a4d0caa3c4e231c1b8
Found by: eip-8151-impact · A signed shortcut (a permit, a signed order, a relayed call) stops working for an account with real code; the direct call still works.
Holds in ETH and priced tokens: $0 (this address)
Activity: 2 transactions in 90 days
Upgradeable: no
Code: bytecode (https://etherscan.io/address/0x8fd56c1f60efff25484f28a4d0caa3c4e231c1b8#code)

Why this severity: Only the signed shortcut is lost: a holder can still approve by a direct call, so nothing is locked.

What happens: This UNICORN token lets a holder approve a spender with an ECDSA-signed permit or by calling approve itself. A holder whose account takes real code no longer passes the permit check; an EIP-7702 delegation keeps working, and approve still works.

What the team can do: Tell holders that permit stops working once their accounts take real code, and that they can still call approve themselves.

Evidence:
- [The code](https://etherscan.io/address/0x8fd56c1f60efff25484f28a4d0caa3c4e231c1b8#code) accepts a permit only if the signature recovers to the holder, with no ERC-1271 path; approve sets the caller's allowance.

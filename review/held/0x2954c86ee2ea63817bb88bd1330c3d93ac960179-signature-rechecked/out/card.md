[INFORMATIONAL] Check before you migrate · candidate  (as of 2026-11-18)
Subscribers whose accounts take real code can no longer be charged here

Contract: unnamed 0x2954c86ee2ea63817bb88bd1330c3d93ac960179
Found by: eip-8151-impact · A signed shortcut (a permit, a signed order, a relayed call) stops working for an account with real code; the direct call still works.
Holds in ETH and priced tokens: $0, users' funds (this address)
Activity: not established
Upgradeable: no
Code: bytecode (https://etherscan.io/address/0x2954c86ee2ea63817bb88bd1330c3d93ac960179#code)

Why this severity: Breaks only if a subscriber moves its account to real code; it can stop or pay by a direct ZRX call.

What happens: It charges a subscriber 25.6 ZRX every 30 days when the subscriber's ECDSA signature recovers to the subscriber named in the call. A subscriber whose account takes real code can no longer be charged (an EIP-7702 delegation still works). It holds no ETH.

What the team can do: (left empty)

Evidence:
- [Bytecode](https://etherscan.io/address/0x2954c86ee2ea63817bb88bd1330c3d93ac960179#code): executeSubscription reverts unless the recovered signer equals the subscriber passed in.

# The card, as a reader sees it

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

# Sentences of What happens

- what-1: It charges a subscriber 25.6 ZRX every 30 days when the subscriber's ECDSA signature recovers to the subscriber named in the call.  (checks: exec, notready, amount, period, token)
- what-2: A subscriber whose account takes real code can no longer be charged (an EIP-7702 delegation still works). It holds no ETH.  (checks: notready, eth)

# Other parts and their checks

- evidence-1: checks exec, notready
- justification: checks notready, exec, approve
- whose (users): checks fromgas
- pattern PQ-19, severity INFORMATIONAL, impact liveness, evidence level bytecode

# The author's checks, as run

- [ok] exec: executeSubscription is in the code
    {"selector": "0x2954c86ee2ea63817bb88bd1330c3d93ac960179", "fn": "executeSubscription(address,address,address,uint256,uint256,uint256,uint256,bytes)"}
    found: 0xd3c576cd present
- [ok] notready: the revert when the recovered signer is not the subscriber passed in
    {"bytecode": "0x2954c86ee2ea63817bb88bd1330c3d93ac960179", "has": "537562736372697074696f6e206973206e6f74207265616479"}
    found: present in 4,496 bytes
- [ok] fromgas: the code pulls tokens with transferFrom from the subscriber
    {"bytecode": "0x2954c86ee2ea63817bb88bd1330c3d93ac960179", "has": "6323b872dd"}
    found: present in 4,496 bytes
- [ok] token: the token is ZRX
    {"storage": "0x2954c86ee2ea63817bb88bd1330c3d93ac960179", "slot": "0x2", "is": "0x000000000000000000000000e41d2489571d322189246dafa5ebde1f4699f498"}
    found: 0x000000000000000000000000e41d2489571d322189246dafa5ebde1f4699f498
- [ok] amount: 25.6 ZRX per period
    {"storage": "0x2954c86ee2ea63817bb88bd1330c3d93ac960179", "slot": "0x3", "is": "0x00000000000000000000000000000000000000000000000163f71b19b8c50000"}
    found: 0x00000000000000000000000000000000000000000000000163f71b19b8c50000
- [ok] period: period of 2,592,000 seconds
    {"storage": "0x2954c86ee2ea63817bb88bd1330c3d93ac960179", "slot": "0x4", "is": "0x0000000000000000000000000000000000000000000000000000000000278d00"}
    found: 0x0000000000000000000000000000000000000000000000000000000000278d00
- [ok] approve: ZRX lets a holder change its allowance directly
    {"selector": "0xe41d2489571d322189246dafa5ebde1f4699f498", "fn": "approve(address,uint256)"}
    found: 0x095ea7b3 present
- [ok] eth: holds no ETH
    {"call": "0xca11bde05977b3631167028862be2a173976ca11", "fn": "getEthBalance(address)(uint256)", "args": ["0x2954c86ee2ea63817bb88bd1330c3d93ac960179"], "is": "0"}
    found: 0

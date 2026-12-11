[INFORMATIONAL] Check before you migrate · candidate  (as of 2026-11-18)
Permit signatures of holders whose accounts take real code stop working

Contract: unnamed 0x1c49fb3ee29c758fea23c7f75d0166f974358246
Found by: eip-8151-impact · A signed shortcut (a permit, a signed order, a relayed call) stops working for an account with real code; the direct call still works.
Holds in ETH and priced tokens: $0 (this address)
Activity: 2 transactions in 90 days
Upgradeable: no
Code: bytecode (https://etherscan.io/address/0x1c49fb3ee29c758fea23c7f75d0166f974358246#code)

Why this severity: Only the signed permit path is lost; the holder can still approve by a direct call.

What happens: This token accepts a permit signed by the owner it names, and never asks the owner's account. A holder whose account takes real code loses permit; approve by a direct call still works. No tokens exist at the block, so the path is dormant.

What the team can do: Approve spenders with a direct call, not a permit signature, once an account takes real code.

Evidence:
- [Permit call](https://etherscan.io/address/0x1c49fb3ee29c758fea23c7f75d0166f974358246#code) accepts a valid owner signature and refuses a wrong owner.

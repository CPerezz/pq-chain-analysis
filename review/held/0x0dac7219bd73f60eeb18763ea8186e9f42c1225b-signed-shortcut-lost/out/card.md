[INFORMATIONAL] Check before you migrate · candidate  (as of 2026-11-18)
PassionToken holders whose accounts take real code lose delegation by signature

Contract: unnamed 0x0dac7219bd73f60eeb18763ea8186e9f42c1225b
Found by: eip-8151-impact · A signed shortcut (a permit, a signed order, a relayed call) stops working for an account with real code; the direct call still works.
Holds in ETH and priced tokens: $0 (this address)
Activity: 0 transactions in 90 days
Upgradeable: no
Code: bytecode (https://etherscan.io/address/0x0dac7219bd73f60eeb18763ea8186e9f42c1225b#code)

Why this severity: Signed delegation stops for an account with real code; delegating by a direct call stays open.

What happens: PassionToken lets a holder delegate votes by ECDSA signature, with no ERC-1271 path. A holder whose account takes real code loses that path; a direct delegate call still works. The path is live, but the total supply is only 647 of the smallest unit.

What the team can do: Delegate votes with a direct call from the account itself before moving that account to real code.

Evidence:
- [Contract bytecode](https://etherscan.io/address/0x0dac7219bd73f60eeb18763ea8186e9f42c1225b#code) has no ERC-1271 function; a valid ECDSA signature is accepted.

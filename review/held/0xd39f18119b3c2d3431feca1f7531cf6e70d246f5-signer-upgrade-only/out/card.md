[INFORMATIONAL] Check before you migrate · candidate  (as of 2026-11-18)
Bot contract's signatures stop if its key's account takes real code

Contract: unnamed 0xd39f18119b3c2d3431feca1f7531cf6e70d246f5
Found by: eip-8151-impact · A signed shortcut (a permit, a signed order, a relayed call) stops working for an account with real code; the direct call still works.
Holds in ETH and priced tokens: $0, the operator's own
Activity: 0 transactions in 90 days
Upgradeable: not established
Code: bytecode (https://etherscan.io/address/0xd39f18119b3c2d3431feca1f7531cf6e70d246f5#code)

Why this severity: Breaks only if the one key moves to real code; that key can still act by calling the contract directly.

What happens: This unverified bot contract answers ERC-1271 checks by recovering the signer and comparing it with one address in its code. If that key's account takes real code, its signatures stop counting; a 7702 delegation keeps working, and the key can still call the contract directly.

What the team can do: Act through direct calls from the key instead of signatures before moving the key's account to real code.

Evidence:
- The [bytecode](https://etherscan.io/address/0xd39f18119b3c2d3431feca1f7531cf6e70d246f5#code) recovers the signer and compares it with a constant address; the same address alone may call the contract directly.

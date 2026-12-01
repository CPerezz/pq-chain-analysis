[INFORMATIONAL] Check before you migrate · candidate  (as of 2026-11-18)
Ambire account keys that take real code lose signing but keep direct calls

Contract: AmbireAccount 0xfde6d7303868fd2046c15263c9268618092664d1
Found by: eip-8151-impact · A signed shortcut (a permit, a signed order, a relayed call) stops working for an account with real code; the direct call still works.
Holds in ETH and priced tokens: $604,303, users' funds (this address)
Activity: 0 transactions in 90 days
Upgradeable: not established
Code: verified (https://etherscan.io/address/0x0f2aa7bcda3d9d210df69a394b6965cb2566c828#code)

Why this severity: Breaks only for a key that moves its own account to real code; it still acts by direct call.

What happens: This Ambire account runs calls signed with ECDSA by any key it has privileged. A key whose account takes real code stops signing; an EIP-7702 delegation keeps working. That key can still call executeBySender directly, and the account can grant other keys; nothing locks.

What the team can do: Before a key of this account moves to real code, act through executeBySender from it, or grant another key first.

Evidence:
- [execute](https://etherscan.io/address/0x0f2aa7bcda3d9d210df69a394b6965cb2566c828#code) recovers the signer and requires a privilege; executeBySender needs only a privileged caller.

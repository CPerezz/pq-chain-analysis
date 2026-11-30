[INFORMATIONAL] Check before you migrate · candidate  (as of 2026-11-18)
Wallet with fixed owners locks its funds if they move accounts to real code

Contract: unnamed 0x14a635549fc5d087d39a0cd1339345b8b8c6fdba
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $1,728,278, whose funds not established (this address)
Activity: 120 transactions in 90 days
Upgradeable: no
Code: decompiled (code/0x523d6772caa412f3549457cb2ab68d0959565cb1a130c39631077a87d99e7693.sol)

Why this severity: Breaks only if owners move to real code; two owners can first move the funds to a wallet with changeable owners.

What happens: This wallet pays out only when two of its owners sign with ECDSA. Owners are fixed at initialization; no function changes them. An owner whose account takes real code stops counting, so with too few owners left, the funds lock; an EIP-7702 delegation still works.

What the team can do: Before any owner moves its account to real code, have two owners sign a transfer of the funds to a wallet whose owners can change.

Evidence:
- [The wallet's code](https://etherscan.io/address/0x14a635549fc5d087d39a0cd1339345b8b8c6fdba#code) recovers each signature with ECDSA and requires it to come from an owner.
- [A payout in November 2026](https://etherscan.io/tx/0x90e3e098564c5302f7dcd58f10e686fab22a640d749dd357fd619122667132bf) succeeded; the three owners it has used have no code at the block.

[INFORMATIONAL] Check before you migrate · candidate  (as of 2026-11-18)
Two-of-two fixed-owner wallet locks once one owner moves to real code

Contract: unnamed 0xa24e89ffa7de1c1810d613833864d4d83b928b77
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $1, whose funds not established
Activity: 0 transactions in 90 days
Upgradeable: no
Code: decompiled (code/0x66a33e55490927eb7604b9b6e1174da74079813fb789193f0d1524b4c504fc25.sol)

Why this severity: Breaks only if an owner moves its account to real code; before that, the two owners can sign the funds out.

What happens: This wallet spends only on ECDSA signatures of both of its owners, which no function can change; the caller never counts as an owner. An owner whose account takes real code can no longer sign; an EIP-7702 delegation still works. Once one owner takes real code, its 0.0005 ETH is locked.

What the team can do: Before an owner moves to real code, have both owners sign a spend of the ETH to an account that accepts a 2,300-gas transfer.

Evidence:
- [The wallet's code](https://etherscan.io/address/0xa24e89ffa7de1c1810d613833864d4d83b928b77#code) recovers each signature with ecrecover and requires as many distinct stored owners as getRequired, which is two.

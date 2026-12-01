[INFORMATIONAL] Check before you migrate · candidate  (as of 2026-11-18)
Two-of-two fixed-owner wallet locks once one owner moves to real code

Contract: unnamed 0xa7a52f5fef1289e0d45fd278597c2a05b40c5a40
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0 (this address)
Activity: 0 transactions in 90 days
Upgradeable: no
Code: decompiled (code/0x33ef3ac0f0cf330a061da8826043858cdd0eed9072a01d412b8a43ee868323bb.sol)

Why this severity: Breaks only if an owner moves its account to real code; before that, both owners can sign the funds out.

What happens: This wallet spends only on ECDSA signatures of both its owners, which no function can change; the caller never counts as an owner. An owner whose account takes real code can no longer sign; an EIP-7702 delegation still works. Once one owner has real code, its small ETH balance locks.

What the team can do: Before either owner moves its account to real code, have both owners sign the ETH out to a wallet whose owners can change.

Evidence:
- [The wallet's code](https://etherscan.io/address/0xa7a52f5fef1289e0d45fd278597c2a05b40c5a40#code) recovers each signature with ecrecover and requires getRequired (two) distinct stored owners.

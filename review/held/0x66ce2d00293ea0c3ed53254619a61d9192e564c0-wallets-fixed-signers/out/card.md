[INFORMATIONAL] Check before you migrate · candidate  (as of 2026-11-18)
Two-of-two fixed-owner wallet locks once one owner moves to real code

Contract: unnamed 0x66ce2d00293ea0c3ed53254619a61d9192e564c0
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0 (this address)
Activity: 0 transactions in 90 days
Upgradeable: no
Code: decompiled (code/0xdc5c624699dda832e8efa2fdcfd4163caff8de5e2f4828c81e2bbb178b792046.sol)

Why this severity: Breaks only if an owner moves its account to real code; before that, both owners can sign the funds out.

What happens: This wallet spends only on ECDSA signatures of both its owners, which no function can change; the caller never counts as an owner. An owner whose account takes real code can no longer sign; an EIP-7702 delegation still works. Once one owner has real code, its ETH, USDT and LINK lock.

What the team can do: Before either owner moves its account to real code, have both owners sign its ETH, USDT and LINK out to a wallet whose owners can change.

Evidence:
- [The wallet's code](https://etherscan.io/address/0x66ce2d00293ea0c3ed53254619a61d9192e564c0#code) recovers each signature with ecrecover and requires getRequired (two) distinct stored owners.

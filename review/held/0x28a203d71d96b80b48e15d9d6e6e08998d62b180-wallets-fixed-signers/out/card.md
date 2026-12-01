[INFORMATIONAL] Check before you migrate · candidate  (as of 2026-11-18)
Unused two-of-three fixed-owner wallet locks if two owners take real code

Contract: unnamed 0x28a203d71d96b80b48e15d9d6e6e08998d62b180
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $2, whose funds not established (this address)
Activity: 0 transactions in 90 days
Upgradeable: no
Code: decompiled (code/0x530005e5ded8ac67415e95320de9f18c2e49103872f210f86bedf7fa5a410fe1.sol)

Why this severity: Breaks only if owners move their accounts to real code; before that, two owners can sign the ETH out.

What happens: This wallet pays out only when two of its three owners sign with ECDSA; no function changes the owners and the caller never counts. It never paid out. An owner whose account takes real code can no longer sign; an EIP-7702 delegation still works. Once two owners do, its 0.001 ETH is locked.

What the team can do: Before a second owner moves its account to real code, have two owners sign a transfer of the ETH to a wallet whose owners can change.

Evidence:
- [The wallet's code](https://etherscan.io/address/0x28a203d71d96b80b48e15d9d6e6e08998d62b180#code) recovers each signature with ecrecover and requires owners in increasing order, two in all.

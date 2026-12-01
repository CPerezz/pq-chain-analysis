[INFORMATIONAL] Check before you migrate · candidate  (as of 2026-11-18)
Two-of-three fixed-owner wallet locks its ETH once two owners move to real code

Contract: unnamed 0xfa53fd95cc839363e8aacbd205ce39509be0ef0f
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $1, whose funds not established (this address)
Activity: 0 transactions in 90 days
Upgradeable: no
Code: bytecode (https://etherscan.io/address/0xfa53fd95cc839363e8aacbd205ce39509be0ef0f#code)

Why this severity: Breaks only if owners move to real code; two owners can first sign the funds out to another wallet.

What happens: This wallet pays out only when two of its three fixed owners sign with ECDSA; the caller never counts as an owner. An owner whose account takes real code can no longer sign; an EIP-7702 delegation still works. Once two owners do, its 0.0005 ETH is locked.

What the team can do: Before a second owner moves its account to real code, have two owners sign a transfer of the ETH to a wallet whose owners can change.

Evidence:
- [The wallet's code](https://etherscan.io/address/0xfa53fd95cc839363e8aacbd205ce39509be0ef0f#code) recovers each signature with ecrecover and requires owners in increasing order, two in all.

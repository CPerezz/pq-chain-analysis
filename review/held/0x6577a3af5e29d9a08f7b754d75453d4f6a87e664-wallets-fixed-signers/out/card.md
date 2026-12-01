[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
Unused wallet with three fixed owners locks its ETH if two move to real code

Contract: SimpleMultiSig 0x6577a3af5e29d9a08f7b754d75453d4f6a87e664
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $80, whose funds not established (this address)
Activity: 0 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0x6577a3af5e29d9a08f7b754d75453d4f6a87e664#code)

Why this severity: Breaks only if owners move to real code; two owners can first sign the ETH out to another wallet.

What happens: This wallet pays out only when two of its three fixed owners sign with ECDSA; the caller never counts. It has never paid out. An owner whose account takes real code can no longer sign; a delegation still works. Once two owners take real code, the 0.044 ETH is locked.

What the team can do: Before a second owner moves its account to real code, have two owners sign a transfer of the 0.044 ETH to a wallet whose owners can change.

Evidence:
- [The wallet's code](https://etherscan.io/address/0x6577a3af5e29d9a08f7b754d75453d4f6a87e664#code) recovers each signature with ecrecover and requires owners in increasing order, two in all.

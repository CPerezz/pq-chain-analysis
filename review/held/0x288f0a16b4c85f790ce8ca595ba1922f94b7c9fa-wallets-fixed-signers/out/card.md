[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
SimpleMultiSig 3-of-4 wallet locks if 2 owners move their accounts to real code

Contract: SimpleMultiSig 0x288f0a16b4c85f790ce8ca595ba1922f94b7c9fa
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $180, users' funds (this address)
Activity: 0 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0x288f0a16b4c85f790ce8ca595ba1922f94b7c9fa#code)

Why this severity: Breaks only if owners move their own accounts to real code; the owners are fixed, so funds lock once 2 of 4 do.

What happens: This wallet sends funds only with 3 ECDSA signatures from its 4 owners, all keys with no code today. Owners are fixed. Once 2 owners' accounts take real code, the 0.1 ETH it holds locks for good.

What the team can do: Move the funds to a new wallet before any owner moves its account to real code; an EIP-7702 delegation keeps working.

Evidence:
- [execute](https://etherscan.io/address/0x288f0a16b4c85f790ce8ca595ba1922f94b7c9fa#code) recovers exactly threshold signatures and requires each to be a stored owner; the owners are written only in the constructor.

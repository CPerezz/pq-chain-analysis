[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
SimpleMultiSig 2-of-3 wallet locks if 2 owners move their accounts to real code

Contract: SimpleMultiSig 0xe5cf25b503ca5cf7779ad7af9f320b1db1354eb2
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $304, users' funds (this address)
Activity: 0 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0xe5cf25b503ca5cf7779ad7af9f320b1db1354eb2#code)

Why this severity: Breaks only if owners move their own accounts to real code; the owners are fixed, so funds lock once 2 of 3 do.

What happens: This wallet sends funds only with 2 ECDSA signatures from its 3 owners, all keys with no code today. Owners are fixed. Once 2 owners' accounts take real code, the 0.168194 ETH it holds locks for good.

What the team can do: Move the funds to a new wallet before any owner moves its account to real code; an EIP-7702 delegation keeps working.

Evidence:
- [execute](https://etherscan.io/address/0xe5cf25b503ca5cf7779ad7af9f320b1db1354eb2#code) recovers exactly threshold signatures and requires each to be a stored owner; the owners are written only in the constructor.

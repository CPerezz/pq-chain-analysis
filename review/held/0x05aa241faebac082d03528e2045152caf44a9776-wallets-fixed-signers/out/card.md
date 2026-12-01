[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
Trezor 2-of-3 multisig locks if two owners move their accounts to real code

Contract: TrezorMultiSig2of3 0x05aa241faebac082d03528e2045152caf44a9776
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $180, users' funds (this address)
Activity: 0 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0x05aa241faebac082d03528e2045152caf44a9776#code)

Why this severity: Breaks only if owners move to real code; the three owners are fixed, so funds lock once two of them do.

What happens: This wallet spends only with ECDSA signatures from two of its three fixed owners, all keys with no code today. Owners cannot change. Once two owners' accounts take real code, the 0.1 ETH it holds locks for good.

What the team can do: Move the funds to a new wallet before any owner moves its account to real code; an EIP-7702 delegation keeps working.

Evidence:
- [spend](https://etherscan.io/address/0x05aa241faebac082d03528e2045152caf44a9776#code) recovers two signatures and requires two distinct owners; the owners are written only in the constructor.

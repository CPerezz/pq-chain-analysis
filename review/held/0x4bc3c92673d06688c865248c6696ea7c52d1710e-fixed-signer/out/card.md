[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
LiteSig 2-of-3 wallet locks its 13.19 ETH if two owners move to real code

Contract: LiteSig 0x4bc3c92673d06688c865248c6696ea7c52d1710e
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $23,797, users' funds (this address)
Activity: 0 transactions in 90 days
Upgradeable: not established
Code: verified (https://etherscan.io/address/0x141a01b4ec8e9424dec5b866c0f580d552007ac5#code)

Why this severity: Nothing breaks unless owners move their accounts to real code, and two owners can first move the ETH to a new wallet.

What happens: This LiteSig wallet moves funds only with ECDSA signatures from two of its three owners, set once at creation; it has never executed a transaction. An owner whose account takes real code stops counting (an EIP-7702 delegation still counts), so two such owners lock its 13.19 ETH.

What the team can do: Move this wallet's ETH to a new wallet before a second of its three owners moves its account to real code.

Evidence:
- [submit](https://etherscan.io/address/0x141a01b4ec8e9424dec5b866c0f580d552007ac5#code) recovers each signature with ecrecover and needs exactly two distinct owners, in ascending order.
- [The wallet](https://etherscan.io/address/0x4bc3c92673d06688c865248c6696ea7c52d1710e) holds 13.19 ETH and has three owners; none has code.

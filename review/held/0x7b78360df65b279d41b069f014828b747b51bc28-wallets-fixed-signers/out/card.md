[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
SimpleMultiSig 2-of-3 wallet locks once two fixed owners take real code

Contract: SimpleMultiSig 0x7b78360df65b279d41b069f014828b747b51bc28
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $760, users' funds (this address)
Activity: 0 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0x7b78360df65b279d41b069f014828b747b51bc28#code)

Why this severity: Nothing breaks unless two owners move their accounts to real code; the owners are fixed.

What happens: This wallet runs a transfer only when 2 of its 3 fixed owners sign it with ECDSA; anyone may submit it. An owner whose account takes real code no longer counts; an EIP-7702 delegation still does. Two such owners lock the 0.42 ETH it holds for good.

What the team can do: Move the ETH out with a signed execute before a second owner moves its account to real code.

Evidence:
- [execute](https://etherscan.io/address/0x7b78360df65b279d41b069f014828b747b51bc28#code) recovers each signature with ecrecover and requires a stored owner.
- [The wallet](https://etherscan.io/address/0x7b78360df65b279d41b069f014828b747b51bc28) holds 0.42111 ETH; none of its three owners holds code or has sent a transaction.

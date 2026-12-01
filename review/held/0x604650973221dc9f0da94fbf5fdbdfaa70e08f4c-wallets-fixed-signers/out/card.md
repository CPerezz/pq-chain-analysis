[INFORMATIONAL] Check before you migrate · candidate  (as of 2026-11-18)
Two-of-three fixed-owner wallet locks its ETH once two owners move to real code

Contract: unnamed 0x604650973221dc9f0da94fbf5fdbdfaa70e08f4c
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $18, whose funds not established
Activity: 0 transactions in 90 days
Upgradeable: no
Code: decompiled (code/0x6bcade7cd4954af7df6cc86273d3119f8930a03a7af9198bf0d67df53c807a26.sol)

Why this severity: Breaks only if owners move their accounts to real code; before that, two owners can sign the ETH out.

What happens: This wallet pays out ETH only on ECDSA signatures of two of its three stored owners, with a 2,300-gas transfer; no function changes the owners. An owner whose account takes real code can no longer sign; an EIP-7702 delegation still works. Once two owners take real code, its 0.01 ETH is locked.

What the team can do: Before a second owner takes real code, have two owners sign the 0.01 ETH out to an account with no code (it accepts 2,300 gas).

Evidence:
- [The wallet's code](https://etherscan.io/address/0x604650973221dc9f0da94fbf5fdbdfaa70e08f4c#code) recovers each signature with ecrecover and requires two distinct stored owners.
- [A signed spend](https://etherscan.io/tx/0x89e7fb3c76e99e005e85b84804ab4d8f592bc9d009cc89b8336ec1a41da15b70) on this wallet succeeded.

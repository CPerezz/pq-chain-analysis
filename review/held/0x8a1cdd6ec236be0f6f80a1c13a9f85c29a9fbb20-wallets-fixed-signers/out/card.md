[INFORMATIONAL] Check before you migrate · candidate  (as of 2026-11-18)
Two-of-two fixed-owner wallet locks once one owner moves to real code

Contract: unnamed 0x8a1cdd6ec236be0f6f80a1c13a9f85c29a9fbb20
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $2, whose funds not established (this address)
Activity: 0 transactions in 90 days
Upgradeable: no
Code: decompiled (code/0x98362588c5f9ba5372d948f53753d634e96c0ea1a419897462a08f7654ece649.sol)

Why this severity: Breaks only if owners move their accounts to real code; before that, two owners can sign the funds out.

What happens: This wallet spends ETH or tokens on ECDSA signatures from two of its 2 owners, fixed in its code; anyone can relay them. An owner whose account takes real code can no longer sign; a delegation still works. Once one owner takes real code, its 0.0010139 ETH is locked.

What the team can do: Before either owner moves to real code, have two owners sign the ETH out to an account that accepts a 2,300-gas transfer.

Evidence:
- [The wallet's code](https://etherscan.io/address/0x8a1cdd6ec236be0f6f80a1c13a9f85c29a9fbb20#code) recovers each signature with ecrecover and requires each to be a stored owner.

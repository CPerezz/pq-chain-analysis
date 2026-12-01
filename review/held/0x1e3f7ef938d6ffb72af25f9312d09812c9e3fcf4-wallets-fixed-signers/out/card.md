[INFORMATIONAL] Check before you migrate · candidate  (as of 2026-11-18)
Wallet with two fixed owners locks its ETH once both move to real code

Contract: unnamed 0x1e3f7ef938d6ffb72af25f9312d09812c9e3fcf4
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $90, whose funds not established (this address)
Activity: 0 transactions in 90 days
Upgradeable: no
Code: decompiled (code/0xbf2d7bf6282cc27ff07e14d857405ecbf88d157b7a1cd083a5d9010c34eba6ee.sol)

Why this severity: Breaks only if owners move their accounts to real code; before that, one owner can sign the funds out.

What happens: This wallet pays out when its fixed executor calls with one ECDSA signature from either of its two fixed owners. It has never paid out. An owner whose account takes real code can no longer sign; a delegation still works. Once both owners take real code, the 0.05 ETH is locked.

What the team can do: Before both owners take real code, have one owner sign and the executor send the ETH to an account that accepts a 2,300-gas transfer.

Evidence:
- [The wallet's code](https://etherscan.io/address/0x1e3f7ef938d6ffb72af25f9312d09812c9e3fcf4#code) recovers each signature with ecrecover and requires a stored owner.

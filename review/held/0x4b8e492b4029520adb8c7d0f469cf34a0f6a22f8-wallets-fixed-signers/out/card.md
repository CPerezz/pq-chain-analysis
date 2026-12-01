[INFORMATIONAL] Check before you migrate · candidate  (as of 2026-11-18)
Wallet with two fixed owners locks its ETH once both move to real code

Contract: unnamed 0x4b8e492b4029520adb8c7d0f469cf34a0f6a22f8
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $54, whose funds not established
Activity: 0 transactions in 90 days
Upgradeable: not established
Code: decompiled (code/0xdecd78eb64416e8c89e2929b7be440cc3c30e9ca99fe37fb7ba9e5d759746534.sol)

Why this severity: Breaks only if owners move their accounts to real code; before that, one owner can sign the funds out.

What happens: This wallet pays out when its fixed executor calls with one ECDSA signature from either of its two fixed owners. It has never paid out. An owner whose account takes real code can no longer sign; a delegation still works. Once both owners take real code, the 0.03 ETH is locked.

What the team can do: Before both owners take real code, have one owner sign and the executor send the ETH to an account that accepts a 2,300-gas transfer.

Evidence:
- [The wallet's code](https://etherscan.io/address/0x4b8e492b4029520adb8c7d0f469cf34a0f6a22f8#code) recovers each signature with ecrecover and requires a stored owner.

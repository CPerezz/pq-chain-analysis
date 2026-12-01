[INFORMATIONAL] Check before you migrate · candidate  (as of 2026-11-18)
Wallet with two fixed owners locks its ETH once both move to real code

Contract: unnamed 0x5a40b0e1eb3d64ca3e64158ae292b486ee5f2ec0
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $116, whose funds not established (this address)
Activity: 0 transactions in 90 days
Upgradeable: no
Code: decompiled (code/0x7ba30b1f9662173f3f4e286857900efe354122f47d39f788710e2da499f9bab1.sol)

Why this severity: Breaks only if owners move their accounts to real code; before that, one owner can sign the funds out.

What happens: This wallet pays out when its fixed executor calls with one ECDSA signature from either of its two fixed owners. An owner whose account takes real code can no longer sign; a delegation still works. Once both owners take real code, the 0.064 ETH is locked.

What the team can do: Before both owners take real code, have one owner sign and the executor send the ETH to an account that accepts a 2,300-gas transfer.

Evidence:
- [The wallet's code](https://etherscan.io/address/0x5a40b0e1eb3d64ca3e64158ae292b486ee5f2ec0#code) recovers each signature with ecrecover and requires a stored owner.
- [A signed payout](https://etherscan.io/tx/0xc7998b333cd1d8487ac21050b50904a2edfabc09da75db516d9c1b61c933dcd8) sent by the executor succeeded; 101 have run.

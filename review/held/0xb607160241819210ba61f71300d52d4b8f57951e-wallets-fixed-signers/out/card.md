[INFORMATIONAL] Check before you migrate · candidate  (as of 2026-11-18)
Ownbit-style 1-of-1 wallet locks its USDT once its one owner takes real code

Contract: unnamed 0xb607160241819210ba61f71300d52d4b8f57951e
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $3, whose funds not established
Activity: 0 transactions in 90 days
Upgradeable: no
Code: decompiled (code/0xeef08840ae99246e3d587c603625a1f7e873ea100fc99b638f4c7a4757748cb6.sol)

Why this severity: Breaks only once the sole owner moves to real code; before that, the owner can still sign the USDT out.

What happens: This wallet moves out its token only when its one stored owner signs with ECDSA; the caller need not be the owner. Once the owner moves to real code it can no longer sign that approval; an EIP-7702 delegation still works. Its 3 USDT locks once the owner has real code.

What the team can do: Before its account takes real code, have the owner sign the USDT out to a wallet whose owner can change.

Evidence:
- [The wallet's code](https://etherscan.io/address/0xb607160241819210ba61f71300d52d4b8f57951e#code) recovers each signature with the precompile and checks it against the stored owner mapping.

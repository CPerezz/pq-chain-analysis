[INFORMATIONAL] Check before you migrate · candidate  (as of 2026-11-18)
Ownbit-style wallet locks its ETH once either of its two fixed owners migrates

Contract: unnamed 0xa6e7219077d88d8a3f07e81f72aa76b2f031beef
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $77, users' funds (this address)
Activity: 0 transactions in 90 days
Upgradeable: no
Code: decompiled (code/0xffc3639c72355eef4304634a43cb5aa9fbb21674e4c3ad072011f08136fb6ce4.sol)

Why this severity: spend never checks who calls it; both owners must sign with ECDSA, and no function replaces an owner.

What happens: This wallet pays out its 0.043 ETH only when both of its two fixed owners sign with ECDSA; spend never reads who calls it. An owner whose account takes real code can no longer sign; a delegation still works. Once either owner takes real code, the ETH is locked.

What the team can do: Before either owner moves its account to real code, have both owners sign the ETH out to a wallet whose owners can change.

Evidence:
- [The wallet's code](https://etherscan.io/address/0xa6e7219077d88d8a3f07e81f72aa76b2f031beef) recovers each signature with ecrecover and checks it against a stored owner flag; six selectors, none sets an owner.

[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
Wallets must replace this module's ECDSA key before it moves to real code

Contract: ECDSASigner 0x6a6f069e2a08c2468e7724ab3250cdbfba14d4ff · deployed by Stackup: Bundler 2
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0, users' funds
Activity: 3,215 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0x6a6f069e2a08c2468e7724ab3250cdbfba14d4ff#code)

Why this severity: Breaks only if a key holder moves its account to real code; the wallet can replace the key first.

What happens: This module checks signatures for smart wallets: each wallet stores one ECDSA key per permission, and an operation passes only if its signature recovers to that key. If the key's account moves to real code, that permission stops working; an EIP-7702 delegation keeps working.

What the team can do: Tell wallet users to reinstall the permission with a new key before moving the old key's account to real code.

Evidence:
- [checkUserOpSignature](https://etherscan.io/address/0x6a6f069e2a08c2468e7724ab3250cdbfba14d4ff#code) recovers the signature with ECDSA and compares it with the key the wallet stored.
- A wallet replaces its key by [uninstalling and reinstalling](https://etherscan.io/address/0x6a6f069e2a08c2468e7724ab3250cdbfba14d4ff#code) the permission; each wallet changes only its own entry.
- One wallet in use holds key [0xa538…7b56](https://etherscan.io/address/0xa53835d3eb7a8a6666c4771c29bc4db546137b56), an account without code.

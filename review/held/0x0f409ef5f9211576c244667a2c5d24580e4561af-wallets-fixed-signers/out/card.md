[INFORMATIONAL] Check before you migrate · candidate  (as of 2026-11-18)
Single-owner wallet locks once its one owner moves to real code

Contract: unnamed 0x0f409ef5f9211576c244667a2c5d24580e4561af
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0 (this address)
Activity: 0 transactions in 90 days
Upgradeable: no
Code: decompiled (code/0x27eddce0c3138568829b7637322203bf38132f06927be23a2c17bd6d86f26516.sol)

Why this severity: Breaks only if the owner moves its account to real code; before that it can sign the funds out itself.

What happens: This wallet runs a call only when its one fixed owner signs with ECDSA; no function can ever change that owner. An owner whose account takes real code can no longer sign; an EIP-7702 delegation still works. Its owner is a live key that has sent 466 transactions.

What the team can do: Before moving its account to real code, the owner should sign a transfer of any funds to an account whose key can change.

Evidence:
- [The wallet's code](https://etherscan.io/address/0x0f409ef5f9211576c244667a2c5d24580e4561af#code) recovers a signature with ecrecover and checks it against a stored owner mapping.
- [A signed execute](https://etherscan.io/tx/0x37b4d26dad3fa2c13d86234b1f0caffa29b5353cce2f42e7dc856ab20a09aa3d) succeeded, recovering this wallet's owner.

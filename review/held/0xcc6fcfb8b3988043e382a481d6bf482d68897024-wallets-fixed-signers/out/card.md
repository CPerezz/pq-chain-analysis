[INFORMATIONAL] Check before you migrate · candidate  (as of 2026-11-18)
Wallet with five fixed owners locks its funds if three move to real code

Contract: unnamed 0xcc6fcfb8b3988043e382a481d6bf482d68897024
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $1,827, whose funds not established (this address)
Activity: 1 transactions in 90 days
Upgradeable: no
Code: decompiled (code/0xae0d00dce9cf9c183d2482d07ddf5d2753fcdc2b2369faf73bc48912e9ab81dc.sol)

Why this severity: Breaks only if owners move to real code; three owners can first sign the funds out to another wallet.

What happens: This wallet pays out only when three of its five fixed owners sign with ECDSA; the caller never counts as an owner. An owner whose account takes real code can no longer sign; a delegation still works. Once three owners take real code, the 1.01 ETH is locked.

What the team can do: Before a third owner moves its account to real code, have three owners sign a transfer of the funds to a wallet whose owners can change.

Evidence:
- [The wallet's code](https://etherscan.io/address/0xcc6fcfb8b3988043e382a481d6bf482d68897024#code) recovers each signature with ecrecover and requires owners in increasing order, three in all.
- [The wallet](https://etherscan.io/address/0xcc6fcfb8b3988043e382a481d6bf482d68897024) has run 8,874 signed payouts; its five owners hold no code and have never sent a transaction.

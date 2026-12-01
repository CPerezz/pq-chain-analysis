[INFORMATIONAL] Check before you migrate · candidate  (as of 2026-11-18)
Wallet with seven fixed owners locks its funds if five move to real code

Contract: unnamed 0x3307c77fcef08bbac57e324e44ac0d7aa53bb9d3
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $12, whose funds not established (this address)
Activity: 0 transactions in 90 days
Upgradeable: not established
Code: decompiled (code/0x2e530edc2730f6403dc2d7ddbaad5fc0bf9120d109e238521449f56ac8ba5865.sol)

Why this severity: Breaks only if owners move to real code; three owners can first sign the funds out to another wallet.

What happens: This wallet pays out only when three of its seven fixed owners sign with ECDSA, in increasing address order. An owner whose account takes real code can no longer sign; a delegation still works. Once five owners take real code, the 0.0066 ETH is locked.

What the team can do: Before a fifth owner moves its account to real code, have three owners sign a transfer of the funds to a wallet whose owners can change.

Evidence:
- [The wallet's code](https://etherscan.io/address/0x3307c77fcef08bbac57e324e44ac0d7aa53bb9d3#code) recovers each signature with ecrecover and requires owners in increasing order, three in all.
- [A signed payout](https://etherscan.io/tx/0x0786b809966f74b8f9e0ce45b9c88dbbf22741bc6d7ccf759f6ae43a46edc7d6) succeeded; the wallet has made five, and its seven owners hold no code.

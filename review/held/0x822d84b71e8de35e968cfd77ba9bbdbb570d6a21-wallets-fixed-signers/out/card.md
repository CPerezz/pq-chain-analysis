[INFORMATIONAL] Check before you migrate · candidate  (as of 2026-11-18)
Three-owner multisig locks its funds once any one owner migrates

Contract: unnamed 0x822d84b71e8de35e968cfd77ba9bbdbb570d6a21
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $1,303, whose funds not established (this address)
Activity: 0 transactions in 90 days
Upgradeable: no
Code: decompiled (code/0x63b551a6b30b71bfbae79d1ba09df5368ebd84cfefabe976d4d5bdd9caf78820.sol)

Why this severity: Every payout needs all three fixed owners' ECDSA signatures; once any one owner has real code, no payout passes.

What happens: This wallet pays out only when three fixed owners sign with ECDSA in increasing order; nothing checks who calls it. An owner with real code can no longer sign; a delegation still works. Once any one owner migrates, the 2.2 BNB held locks.

What the team can do: Have all three owners sign a transfer of the funds to a wallet with replaceable owners before any one moves to real code.

Evidence:
- [The wallet's code](https://etherscan.io/address/0x822d84b71e8de35e968cfd77ba9bbdbb570d6a21) recovers each signature with ecrecover, requires owners in strictly increasing order, three in all.
- [A 3-of-3 signed payout](https://etherscan.io/tx/0xe2ea2243828da99e83c19da426158bb1cbd582dfe415ed5b5544295a0f2a1fb5) moved its BNB out; all three owners hold no code.

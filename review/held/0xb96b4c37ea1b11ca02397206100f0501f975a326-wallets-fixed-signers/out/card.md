[INFORMATIONAL] Check before you migrate · candidate  (as of 2026-11-18)
Two-signature wallet locks its USDT once owners take real code

Contract: unnamed 0xb96b4c37ea1b11ca02397206100f0501f975a326
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $240, whose funds not established
Activity: 0 transactions in 90 days
Upgradeable: no
Code: decompiled (code/0xb00e670c4898db513332b22b9a374145b48306f7cf091a677b0fc6330adc1f5a.sol)

Why this severity: Each payout needs two owners' ECDSA signatures and the owners are fixed; a direct call is not enough.

What happens: This wallet pays ETH or tokens when an owner calls it with ECDSA signatures of two distinct fixed owners. An owner whose account takes real code no longer signs; with the two owners seen, either one doing so locks the funds. An EIP-7702 delegation keeps working.

What the team can do: Have the owners move the funds to a wallet with replaceable owners before either owner account takes real code.

Evidence:
- [The wallet's code](https://etherscan.io/address/0xb96b4c37ea1b11ca02397206100f0501f975a326) requires an owner caller and two recovered owner signatures.
- [A payout](https://etherscan.io/tx/0xf35cffef87f375f5a13c6ac24c0232f781310bb95a5bcb5113691eaad9f98ec8) was signed by both owners seen, who hold no code. The wallet holds 236.79 USDT.

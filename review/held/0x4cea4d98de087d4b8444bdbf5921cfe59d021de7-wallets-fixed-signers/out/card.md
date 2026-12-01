[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
Wallet with three fixed owners locks its USDC if two move to real code

Contract: LiteSig 0x4cea4d98de087d4b8444bdbf5921cfe59d021de7
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $87, whose funds not established (this address)
Activity: 0 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0x4cea4d98de087d4b8444bdbf5921cfe59d021de7#code)

Why this severity: Breaks only if owners move to real code; two owners can first sign the funds out to another wallet.

What happens: This wallet acts only when two of its three fixed owners sign with ECDSA; the caller never counts as an owner. An owner whose account takes real code can no longer sign; a delegation still works. Once two owners take real code, the 87 USDC is locked.

What the team can do: Before a second owner moves its account to real code, have two owners sign a transfer of the 87 USDC to a wallet whose owners can change.

Evidence:
- [The wallet's code](https://etherscan.io/address/0x4cea4d98de087d4b8444bdbf5921cfe59d021de7#code) recovers each signature with ecrecover and requires distinct owners, two in all.

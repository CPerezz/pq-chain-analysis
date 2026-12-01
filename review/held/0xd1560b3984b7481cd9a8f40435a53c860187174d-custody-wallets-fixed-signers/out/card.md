[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
Old BitGo wallet locks its funds if all three owners move to real code

Contract: WalletSimple 0xd1560b3984b7481cd9a8f40435a53c860187174d
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $393, whose funds not established
Activity: 0 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0xd1560b3984b7481cd9a8f40435a53c860187174d#code)

Why this severity: A migrated owner still approves by calling directly; funds lock only once all three owners have real code.

What happens: This wallet pays out when one owner calls directly and a second owner's ECDSA signature names a third. Owners are fixed at deployment. An owner whose account takes real code can still call directly, but its signature can no longer be recovered; a delegation still works.

What the team can do: Have any owner move the funds to a wallet with changeable owners before all three take real code.

Evidence:
- [The wallet's code](https://etherscan.io/address/0xd1560b3984b7481cd9a8f40435a53c860187174d#code) lets any listed owner call directly and checks a second owner's signature with ECDSA.
- [The three signer accounts](https://etherscan.io/address/0x6820511d43111a941d3e187b9e36ec64af763bde) hold no code; the wallet's sequence counter shows 16,835 completed payouts and it holds $393 today.

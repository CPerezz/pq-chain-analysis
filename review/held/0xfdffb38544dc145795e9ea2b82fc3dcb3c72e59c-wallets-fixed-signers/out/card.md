[INFORMATIONAL] Check before you migrate · candidate  (as of 2026-11-18)
Wallet holding 19 ETH locks once five of its 15 fixed owners take real code

Contract: unnamed 0xfdffb38544dc145795e9ea2b82fc3dcb3c72e59c
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $34,597, whose funds not established (this address)
Activity: 0 transactions in 90 days
Upgradeable: no
Code: decompiled (code/0x27a689bdb0a2b6bae609b945e090ac1c4dc96555d12d78ba7dcee59a7ee79a75.sol)

Why this severity: Breaks only if owners move their accounts to real code; five such owners lock it, as no function replaces them.

What happens: This wallet pays out when one of its 15 fixed owners calls it with ECDSA signatures from at least 11 owners. An owner whose account takes real code no longer counts, and calling does not replace its signature; a delegation still works. Funds lock once five owners take real code.

What the team can do: Before five owners take real code, have 11 owners sign a transfer of the funds to a wallet whose owners can be replaced.

Evidence:
- [The wallet](https://etherscan.io/address/0xfdffb38544dc145795e9ea2b82fc3dcb3c72e59c#code) needs 11 of 15 owner signatures and holds 19.17 ETH; none of its owners has code.
- [A 2022 payout](https://etherscan.io/tx/0xd6931777b73cdf1d1506b3983e69094c6f2f635a101824b4d6683d16dc4ff1b4) is a direct call to this wallet from its owner 0x4266905e.

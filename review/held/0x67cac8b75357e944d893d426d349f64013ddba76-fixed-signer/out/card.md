[INFORMATIONAL] Check before you migrate · candidate  (as of 2026-11-18)
Weighted multisig: fixed owners, funds lock if enough of them get real code

Contract: unnamed 0x67cac8b75357e944d893d426d349f64013ddba76
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $927, whose funds not established (this address)
Activity: 1,480 transactions in 90 days
Upgradeable: not established
Code: decompiled (code/0x2292f359a7f12f381115525c993737376254f796b80aca2fec58a64a8c83d5b6.sol)

Why this severity: Works until owners move to real code; owners are fixed, so losing enough signing weight locks funds.

What happens: This wallet pays out when an owner calls it with ECDSA signatures of owners whose weights reach 3; the three fixed owners weigh 2, 1 and 1. An owner with real code no longer adds weight; an EIP-7702 delegation keeps working. If the weight-2 owner or both others take real code, the funds lock.

What the team can do: Owners: move the funds to a wallet with replaceable owners before owner 0x924c…2b2d, or both other owners, move their accounts to real code.

Evidence:
- [A real transfer](https://etherscan.io/tx/0x000ab01904fef9623a27be6930e6142ae1cf5567489382a5543cfe811de5c611) passes today and reverts on the fork once co-signer 0xd3c0…a78b has real code.
- [The wallet](https://etherscan.io/address/0x67cac8b75357e944d893d426d349f64013ddba76#code) is in use: owner 0x924c…2b2d has sent 6,083 transactions; no owner has code.

[INFORMATIONAL] Check before you migrate · candidate  (as of 2026-11-18)
Wallet clone stops accepting its account key once that key moves to real code

Contract: unnamed 0x4184449cd85cdfd4836fd282214174850d5fca9c
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $70,678, whose funds not established (this address)
Activity: 0 transactions in 90 days
Upgradeable: no
Code: decompiled (code/0x75238ded1175fcd6c19d105da6537222020ea51b7c25556392977a9e173bab30.sol)

Why this severity: Breaks only if a key holder moves its account to real code; the wallet can replace its keys first.

What happens: This wallet clone holds 39.17 ETH and checks signatures with ecrecover against two stored keys; a listed relayer submits them. A key whose account takes real code stops counting (an EIP-7702 delegation still counts); a function only the wallet itself may call rewrites both keys.

What the team can do: Replace the account key through the wallet's own key setter before that key's account moves to real code.

Evidence:
- [The wallet's code](https://etherscan.io/address/0x30e3da29d03702ef45d2765feaa6e98b89195241#code) calls ecrecover and stores two keys; selector 0x72494bd6 rewrites both and refuses any caller but the wallet.
- [A relayed transaction](https://etherscan.io/tx/0x789dfb890a4e26d10e31a8c0b17e2d7f3c255d1dbef30ebbd4147ed6ae5b617f) to this wallet succeeded in 2024.

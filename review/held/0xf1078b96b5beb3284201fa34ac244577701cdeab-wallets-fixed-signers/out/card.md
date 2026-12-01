[INFORMATIONAL] Check before you migrate · candidate  (as of 2026-11-18)
Ownbit 2-of-2 wallet holding USDT locks once either owner takes real code

Contract: unnamed 0xf1078b96b5beb3284201fa34ac244577701cdeab
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0, users' funds (this address)
Activity: 0 transactions in 90 days
Upgradeable: no
Code: decompiled (code/0x411d0e7b7c1d4905d241ecef359a1be37f9ade217169a81101b825ee7fb25f5d.sol)

Why this severity: Every spend needs both owners' ECDSA signatures; nothing replaces one, so it locks once either takes real code.

What happens: This wallet holds 0.001 USDT and spends only when both of its two fixed owners sign with ECDSA. It locks as soon as either owner's account takes real code, since both signatures are always required and nothing replaces an owner. An EIP-7702 delegation keeps working.

What the team can do: Have both owners move the 0.001 USDT to a wallet with replaceable owners before either account takes real code.

Evidence:
- [The wallet's code](https://etherscan.io/address/0xf1078b96b5beb3284201fa34ac244577701cdeab#code) requires the signature count to be between its owner count and threshold, both 2, and recovers each one.
- [getOwners](https://etherscan.io/address/0xf1078b96b5beb3284201fa34ac244577701cdeab) returns the same two owner addresses stored on-chain.

[INFORMATIONAL] Check before you migrate · candidate  (as of 2026-11-18)
Ownbit 2-of-2 wallet locks once either fixed owner takes real code

Contract: unnamed 0x5f003f5e57fa3fd73ccba385ad44b804e1e96600
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0
Activity: 1 transactions in 90 days
Upgradeable: no
Code: decompiled (code/0xe8fc4134ccff2dec74205fa75641075bccf416a20dbd02055d1d20ff1c4a4c12.sol)

Why this severity: Every spend needs both owners' ECDSA signatures; nothing replaces one, so it locks once either takes real code.

What happens: This wallet spends only when both of its two fixed owners sign with ECDSA; it holds no ETH or tokens at the block. It locks as soon as either owner's account takes real code, since both signatures are always required and nothing replaces an owner. An EIP-7702 delegation keeps working.

What the team can do: Have both owners move any future deposit to a wallet with replaceable owners before either account takes real code.

Evidence:
- [The wallet's code](https://etherscan.io/address/0x5f003f5e57fa3fd73ccba385ad44b804e1e96600#code) requires the signature count to be between its owner count and threshold, both 2, and recovers each one.
- [getOwners](https://etherscan.io/address/0x5f003f5e57fa3fd73ccba385ad44b804e1e96600) returns the same two owner addresses stored on-chain.

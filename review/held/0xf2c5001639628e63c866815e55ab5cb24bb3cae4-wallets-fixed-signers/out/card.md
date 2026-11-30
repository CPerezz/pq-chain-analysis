[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
Ownbit 2-of-2 wallet locks its funds if either owner moves to real code

Contract: OwnbitMultiSigProxy 0xf2c5001639628e63c866815e55ab5cb24bb3cae4 · project ownbit
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $252,280, users' funds (this address)
Activity: 7 transactions in 90 days
Upgradeable: not established
Code: verified (https://etherscan.io/address/0xf2c5001639628e63c866815e55ab5cb24bb3cae4#code)

Why this severity: Nothing breaks unless an owner moves to real code, and the owners can move the funds to a new wallet first.

What happens: This Ownbit wallet moves funds only with ECDSA signatures from both of its two owners; owners and threshold are set once, at deployment, and anyone may relay a signed spend. An owner whose account takes real code stops counting (an EIP-7702 delegation still counts), so one such owner locks it.

What the team can do: Move this wallet's funds to a new wallet before either of its two owners moves its account to real code.

Evidence:
- [_validSignature](https://etherscan.io/address/0x8ff6ebd112577e471530d175ce151f1dcbdc4b8a#code) recovers each signature with ecrecover and accepts only distinct owners, at least two of them.
- [The wallet](https://etherscan.io/address/0xf2c5001639628e63c866815e55ab5cb24bb3cae4#readProxyContract) holds 91,389.00 USDT, 161,005.88 USDC and 0.009 ETH; its two owners have no code.

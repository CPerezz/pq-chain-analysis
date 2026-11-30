[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
Ownbit 2-of-2 wallet locks its funds if both owners move to real code

Contract: OwnbitMultiSigProxy 0x4ea9872da75e204182a5011d347374ab3e50b96e · project ownbit
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $65,183, users' funds (this address)
Activity: 10 transactions in 90 days
Upgradeable: not established
Code: verified (https://etherscan.io/address/0x4ea9872da75e204182a5011d347374ab3e50b96e#code)

Why this severity: Nothing breaks unless owners move their accounts to real code, and the owners can move the funds to a new wallet first.

What happens: This Ownbit wallet moves funds only with ECDSA signatures from both owners, set once at deployment. An owner whose account takes real code stops counting (an EIP-7702 delegation still counts): the other spends alone only after 416 days of its inactivity; both lock the funds.

What the team can do: Move this wallet's funds to a new wallet before either of its two owners moves its account to real code.

Evidence:
- [_validSignature](https://etherscan.io/address/0x89e816865646d5a88a8f38518a3964a6c31ae5f4#code) recovers each signature with ecrecover and needs distinct owners, two while both are active.
- [A real spend](https://etherscan.io/tx/0xc45cb92ac6c7c3dac83cf76ed4b7c71858f972cb70a33624e01ee0a581ab0423) on a copy of this wallet reverts when its signer has real code, and passes with a delegation.
- [The wallet](https://etherscan.io/address/0x4ea9872da75e204182a5011d347374ab3e50b96e) holds 54,196.58 USDT and 10,834.51 USDC; neither owner has code.

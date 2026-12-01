[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
Ownbit 2-of-2 wallet locks once either fixed owner takes real code

Contract: OwnbitMultiSig 0xf8c52a0161b2b819ac5e4d582d4345e2ffdba280
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $504, users' funds (this address)
Activity: 0 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0xf8c52a0161b2b819ac5e4d582d4345e2ffdba280#code)

Why this severity: Nothing breaks unless an owner moves its account to real code; the owners are fixed, so the funds must move out first.

What happens: This wallet spends only when both of its 2 fixed owners sign with ECDSA; anyone may submit the signatures. An owner whose account takes real code no longer counts; an EIP-7702 delegation still does. One such owner locks the 0.28 ETH it holds for good.

What the team can do: Move the ETH out with a signed spend before either owner moves its account to real code.

Evidence:
- [spend](https://etherscan.io/address/0xf8c52a0161b2b819ac5e4d582d4345e2ffdba280#code) recovers each signature with ecrecover and requires distinct stored owners.
- [A relayed spend](https://etherscan.io/tx/0xa99873d02c2e08d78a74f7d107af3fe721957fca2ff089035d09f6109d7ec7b2) succeeded; neither owner has sent a transaction or holds code.
- [The wallet](https://etherscan.io/address/0xf8c52a0161b2b819ac5e4d582d4345e2ffdba280) holds 0.2792 ETH.

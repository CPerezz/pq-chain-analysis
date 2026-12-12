[INFORMATIONAL] Check before you migrate · candidate  (as of 2026-11-18)
A dormant escrow's signer key must be replaced before it moves to real code

Contract: unnamed 0x9a009f7ab7f3245cacf6c953d865a23ca1afceaf
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0, users' funds
Activity: 0 transactions in 90 days
Upgradeable: no
Code: bytecode (https://etherscan.io/address/0x9a009f7ab7f3245cacf6c953d865a23ca1afceaf#code)

Why this severity: Breaks only if the signer key's account moves to real code; the owner can replace that key with setSigner first.

What happens: It opens a trade, or lets a seller cancel one, on an ECDSA signature of one stored signer key. If that key's account moves to real code, opening stops; sellers still cancel through relay with their own signature. It is dormant: its data store serves another contract; the live owner can switch it.

What the team can do: Replace the signer with setSigner before the signer key's account moves to real code.

Evidence:
- [The code](https://etherscan.io/address/0x9a009f7ab7f3245cacf6c953d865a23ca1afceaf#code) reverts with "Must be signer" unless the recovered address is the stored signer; it has no ERC-1271 check.
- [Its data store](https://etherscan.io/address/0xde10b97ece8d31f2a0fbe1586c280e0950f9dbae#code) serves another contract and refuses this one with "Must be dexc2c".

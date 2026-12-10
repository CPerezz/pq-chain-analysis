[INFORMATIONAL] Check before you migrate · candidate  (as of 2026-11-18)
Wallet owners must replace their keys before moving to real code

Contract: unnamed 0x99c9542413a100bc5a4fbc787ea81b6b47e5a28f
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $2, the operator's own
Activity: 0 transactions in 90 days
Upgradeable: no
Code: bytecode (https://etherscan.io/address/0x99c9542413a100bc5a4fbc787ea81b6b47e5a28f#code)

Why this severity: Owner signatures count until an owner's account takes real code; two owners can replace that key first.

What happens: This multisig wallet runs a call when two of its three owners sign it with ECDSA. An owner whose account takes real code stops counting; an EIP-7702 delegation keeps working. It holds 0.001 ETH and its nonce is 0.

What the team can do: Replace an owner's key, through a change two owners sign, before that owner's account moves to real code.

Evidence:
- [Unverified bytecode](https://etherscan.io/address/0x99c9542413a100bc5a4fbc787ea81b6b47e5a28f#code) recovers each signature and reverts unless at least two stored owners sign.
- [The deployment](https://etherscan.io/tx/0xc600e9963ea87ba0068c32f55f141892c45a9e2c1f02c0fefc4aee581d78d397) set three owners, all plain accounts at the block.

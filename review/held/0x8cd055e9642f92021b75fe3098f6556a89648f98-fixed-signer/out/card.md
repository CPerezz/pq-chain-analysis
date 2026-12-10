[INFORMATIONAL] Check before you migrate · candidate  (as of 2026-11-18)
PersonalBotVault order signer must not move to real code: it is fixed

Contract: PersonalBotVault 0x8cd055e9642f92021b75fe3098f6556a89648f98
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $1,805, users' funds (this address)
Activity: 0 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0x8cd055e9642f92021b75fe3098f6556a89648f98#code)

Why this severity: Works until the signer moves to real code; nothing can replace it, but the owner trades directly.

What happens: This vault approves marketplace orders through ERC-1271 when the hash is signed by its signer, set once at deployment. If that signer's account takes real code, the vault approves no signed order; an EIP-7702 delegation keeps working. The owner can still trade and withdraw directly.

What the team can do: Keep the signer account free of real code, or deploy a new vault with a new signer and withdraw from this one before it moves.

Evidence:
- [isValidSignature](https://etherscan.io/address/0x8cd055e9642f92021b75fe3098f6556a89648f98#code) recovers the hash and accepts only the stored signer, which no function sets after the constructor.

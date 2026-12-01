[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
Trading account locks if its fixed signer key takes real code

Contract: unnamed 0xa2b6f21d10118aac0c74f8e4df4195b6d26b4e0b
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0, the operator's own
Activity: 7 transactions in 90 days
Upgradeable: no
Code: decompiled (code/0xb39eab8c59b4af2a0d09c3fc83eadb7444fac28e88426e9f1e2939ca74fab97f.sol)

Why this severity: Locks only if the signer moves its own key to real code, and the key cannot be replaced.

What happens: This ERC-4337 account accepts an operation only if it is signed by one key fixed in its code. Its fund-moving functions answer only EntryPoint, never a direct call. If the signer's account takes real code, its deposit and holdings lock; an EIP-7702 delegation keeps working.

What the team can do: Withdraw the EntryPoint deposit and any assets with a signed operation before the signer key's account takes real code.

Evidence:
- [Operation](https://etherscan.io/tx/0xe82efbac4d6d270b84bb6dc4fa3179e85f281fb33fb4b5a0a257fc5b5bbcac52) of this account through EntryPoint; replayed with real code at the signer, it reverts.
- [Bytecode](https://etherscan.io/address/0xa2b6f21d10118aac0c74f8e4df4195b6d26b4e0b#code) holds the signer as a constant and checks the caller against EntryPoint.

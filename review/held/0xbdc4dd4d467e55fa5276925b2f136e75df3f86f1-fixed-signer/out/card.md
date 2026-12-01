[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
zkLink fast pool locks if two of its three fixed signers take real code

Contract: ZklinkFastPool 0xbdc4dd4d467e55fa5276925b2f136e75df3f86f1
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $1,423,325, the operator's own
Activity: 482 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0xbdc4dd4d467e55fa5276925b2f136e75df3f86f1#code)

Why this severity: Breaks only if two of the three signers move their own accounts to real code.

What happens: zkLink's fast pool pays out only with ECDSA signatures from two of three signers fixed at deployment. No function replaces them, and no path pays on a signer's direct call. Once two signers take real code its funds lock; an EIP-7702 delegation keeps working.

What the team can do: Keep at least two of the three pool signer keys without real code, or move the pool's funds out first.

Evidence:
- [withdrawETH](https://etherscan.io/address/0xbdc4dd4d467e55fa5276925b2f136e75df3f86f1#code) recovers each signature with ECDSA and requires an allowed signer; the others do the same.
- [The constructor](https://etherscan.io/address/0xbdc4dd4d467e55fa5276925b2f136e75df3f86f1#code) stores three signers that cannot be changed.

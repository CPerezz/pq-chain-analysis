[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
A signer key stops working here once its account takes real code

Contract: RoleBasedECDSAValidator 0xa24bd06230f3f54e5bf266ae7a41750ee3b789fa
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0
Activity: 370 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0xa24bd06230f3f54e5bf266ae7a41750ee3b789fa#code)

Why this severity: Nothing breaks unless a key holder moves its account to real code, and each key can be replaced first.

What happens: Each smart account stores its admin, cosigner and session keys here, and a user operation is approved only by signatures that recover to those keys. A key whose account takes real code stops recovering, so operations that need it fail. An EIP-7702 delegation still recovers.

What the team can do: Rotate each admin, cosigner and session key to a key that has no real code before moving that signer's account to real code.

Evidence:
- The [verified source](https://etherscan.io/address/0xa24bd06230f3f54e5bf266ae7a41750ee3b789fa#code) recovers each signature with ECDSA and matches it against the account's stored keys.
- Smart account [0x8c13…8a46](https://etherscan.io/address/0x8c138c6f5fb546fc933fe30ed32ebd90c3378a46) has one key, 0x1001…b30d, as its admin, cosigner and session key at block 26,438,999.
- The [code](https://etherscan.io/address/0xa24bd06230f3f54e5bf266ae7a41750ee3b789fa#code) writes a new key with rotateAdmin or rotateCosignerWithCosigner and answers ERC-1271 as invalid.

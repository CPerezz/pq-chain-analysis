[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
Via Early User mints stop if its signer key moves to real code

Contract: ViaEarlyUser 0x34f08f2a3f4a86531e9c4139fde571a62689afec
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0, users' funds
Activity: 36 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0x34f08f2a3f4a86531e9c4139fde571a62689afec#code)

Why this severity: Breaks only if the signer key's account takes real code; the owner can install a new signer first.

What happens: This NFT contract mints one token to a caller who shows a mint permit signed with ECDSA by its stored signer key. If that key's account takes real code, new permits stop working; an EIP-7702 delegation keeps working. It has minted 28,233 tokens, none since 2022.

What the team can do: Install a new signer key with setSigner before the current signer's account takes real code.

Evidence:
- [mint](https://etherscan.io/address/0x34f08f2a3f4a86531e9c4139fde571a62689afec#code) recovers the permit's signer with ECDSA and requires it to be the stored signer or the previous one.
- The [owner](https://etherscan.io/address/0x1a27cdf069f2e8cc5b77b72bea43851086af5d83) can replace the signer with setSigner.

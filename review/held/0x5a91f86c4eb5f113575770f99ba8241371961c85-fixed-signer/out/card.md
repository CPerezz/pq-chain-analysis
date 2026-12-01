[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
The Everyones whitelist mint stops once its constant signer takes real code

Contract: TheEveryones 0x5a91f86c4eb5f113575770f99ba8241371961c85
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0
Activity: 15 transactions in 90 days
Upgradeable: not established
Code: verified (https://etherscan.io/address/0x5a91f86c4eb5f113575770f99ba8241371961c85#code)

Why this severity: The whitelist route needs a constant signer, but mintNFT is the same mint at the same price with no signature.

What happens: whitelistMintNFT checks an ECDSA signature by a fixed signer; code there reverts the signed path. An EIP-7702 delegation keeps working. mintNFT is the same mint at the same price with no signature, so buyers keep it. Sold out; the owner can raise maxSupply.

What the team can do: Point whitelist buyers to mintNFT, which needs no signature, before the signer account takes real code.

Evidence:
- [isWhitelisted](https://etherscan.io/address/0x5a91f86c4eb5f113575770f99ba8241371961c85#code) compares the recovered address with the constant WHITELIST_SIGNER.

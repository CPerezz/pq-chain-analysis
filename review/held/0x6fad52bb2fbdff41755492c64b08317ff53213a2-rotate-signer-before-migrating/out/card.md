[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
NAV yield minter signer keys must rotate before moving to real code

Contract: SignedNavYieldMinter 0x6fad52bb2fbdff41755492c64b08317ff53213a2
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0
Activity: 8 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0x6fad52bb2fbdff41755492c64b08317ff53213a2#code)

Why this severity: Works until a key's account takes real code that cannot answer ERC-1271; the admin can replace the key first.

What happens: Minting needs an order signed by one stored key and a NAV statement signed by a second stored key. Each signature is checked with ECDSA, then by asking the key's account through ERC-1271. Both keys are accounts without code today, and the admin can replace them. The contract is not paused.

What the team can do: Rotate a signer with setKmsSigner or setAccountableSigner before its account takes real code that cannot answer ERC-1271.

Evidence:
- [executeYieldMint](https://etherscan.io/address/0x6fad52bb2fbdff41755492c64b08317ff53213a2#code) checks the order signature against the stored key with SignatureChecker.

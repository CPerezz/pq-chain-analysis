[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
Breeder whitelist signer must be replaced before it moves to real code

Contract: Breeder 0x7fe2d15b82a54eef3c0a5167b7579cd972ba420b
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $3,384, the operator's own
Activity: 0 transactions in 90 days
Upgradeable: not established
Code: verified (https://etherscan.io/address/0x7fe2d15b82a54eef3c0a5167b7579cd972ba420b#code)

Why this severity: Whitelist mints stop if the signing key's account takes real code; the owner can set a new key.

What happens: The whitelist mint needs an ECDSA signature from a stored key, which the owner can replace. If that key's account takes real code, the mint fails; an EIP-7702 delegation keeps working. The window ended at block 17,770,812; the owner, a whitelister, can reopen it.

What the team can do: Set a new key with setWhitelistSigningAddress before the signing account moves to real code.

Evidence:
- [mintWhitelistedChronic](https://etherscan.io/address/0x7fe2d15b82a54eef3c0a5167b7579cd972ba420b#code) requires the recovered address to equal the stored whitelist signing key.
- [setWhitelistSigningAddress](https://etherscan.io/address/0x7fe2d15b82a54eef3c0a5167b7579cd972ba420b#code) lets the owner replace that key.

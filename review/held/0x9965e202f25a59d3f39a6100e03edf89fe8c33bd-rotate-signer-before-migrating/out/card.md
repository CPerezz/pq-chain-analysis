[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
MetaMask SBT minting stops if its signer key moves to real code

Contract: MetaMaskSBT 0x9965e202f25a59d3f39a6100e03edf89fe8c33bd
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0 (this address)
Activity: 0 transactions in 90 days
Upgradeable: not established
Code: verified (https://etherscan.io/address/0x9965e202f25a59d3f39a6100e03edf89fe8c33bd#code)

Why this severity: Mints stop if the signer key's account takes real code; the owner can replace that key first.

What happens: This soulbound token mints one token per wallet to a caller who brings an EIP-712 signature from one stored signer key; minting is open and free. If that key's account takes real code, every mint fails; an EIP-7702 delegation keeps working.

What the team can do: Replace the signer with setVerificationSigner before moving the signing key's account to real code.

Evidence:
- [mint](https://etherscan.io/address/0x9965e202f25a59d3f39a6100e03edf89fe8c33bd#code) recovers the signature with ECDSA and reverts unless it equals the stored verificationSigner.
- [setVerificationSigner](https://etherscan.io/address/0x9965e202f25a59d3f39a6100e03edf89fe8c33bd#code) lets the owner replace the signer key.

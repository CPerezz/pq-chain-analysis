[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
TheTwoBoys mint key must be replaced before it moves to real code

Contract: TheTwoBoys 0x053172d4e4d53e3b6f021cc3213bf1f0f24ed131
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0 (this address)
Activity: not established
Upgradeable: not established
Code: verified (https://etherscan.io/address/0x053172d4e4d53e3b6f021cc3213bf1f0f24ed131#code)

Why this severity: The mint is dormant; if reopened, it breaks only when its key takes real code, and the owner can replace it.

What happens: TheTwoBoys gives a free NFT mint only to callers whose request is signed with ECDSA by one stored key. The mint is dormant: no key is set and the sale is off, but the owner can set both again. If a key is set and its account later takes real code, mints stop; an EIP-7702 delegation keeps working.

What the team can do: Replace the mint signing key with setSignatureVerifier before its account moves to real code, if the mint is reopened.

Evidence:
- [_froopyMint](https://etherscan.io/address/0x053172d4e4d53e3b6f021cc3213bf1f0f24ed131#code) reverts unless the signature recovers to the stored signatureVerifier.
- [setSignatureVerifier](https://etherscan.io/address/0x053172d4e4d53e3b6f021cc3213bf1f0f24ed131#code) lets the owner replace the key at any time.

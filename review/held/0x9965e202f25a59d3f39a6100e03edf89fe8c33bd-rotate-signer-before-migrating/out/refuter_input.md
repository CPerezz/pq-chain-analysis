# The card, as a reader sees it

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

# Sentences of What happens

- what-1: This soulbound token mints one token per wallet to a caller who brings an EIP-712 signature from one stored signer key; minting is open and free.  (checks: ecdsa, signer, open, price)
- what-2: If that key's account takes real code, every mint fails; an EIP-7702 delegation keeps working.  (checks: ecdsa, no1271, no1271oz)

# Other parts and their checks

- evidence-1: checks ecdsa
- evidence-2: checks rotate, owner
- justification: checks ecdsa, rotate, owner, owner-live
- action: checks rotate, owner, owner-live, backend
- pattern PQ-17, severity INFORMATIONAL, impact liveness, evidence level source

# The author's checks, as run

- [ok] ecdsa: mint accepts only a signature that recovers to the stored signer
    {"source": "0x9965e202f25a59d3f39a6100e03edf89fe8c33bd", "file": "MetaMaskSBT.sol", "line": 86, "has": "if (ECDSA.recover(digest, signature) != verificationSigner) revert InvalidSignature();"}
    found: MetaMaskSBT.sol lines 86-86: if (ECDSA.recover(digest, signature) != verificationSigner) revert InvalidSignature();
- [ok] rotate: the owner can replace the signer key
    {"source": "0x9965e202f25a59d3f39a6100e03edf89fe8c33bd", "file": "MetaMaskSBT.sol", "lines": [99, 101], "has": "verificationSigner = newSigner;"}
    found: MetaMaskSBT.sol lines 99-101: function setVerificationSigner(address newSigner) external onlyOwner { if (newSigner == address(0)) revert ZeroAddress()
- [ok] backend: the signer is the team's backend signing key
    {"source": "0x9965e202f25a59d3f39a6100e03edf89fe8c33bd", "file": "MetaMaskSBT.sol", "line": 23, "has": "the backend's signing key"}
    found: MetaMaskSBT.sol lines 23-23: /// the configured `verificationSigner` (the backend's signing key).
- [ok] signer: the stored signer at the block
    {"call": "0x9965e202f25a59d3f39a6100e03edf89fe8c33bd", "fn": "verificationSigner()(address)", "is": "0x44d1cca704b92b695768510d12f54bb407961299"}
    found: 0x44d1cca704b92b695768510d12f54bb407961299
- [ok] signer-eoa: the signer has no code at the block
    {"code": "0x44d1cca704b92b695768510d12f54bb407961299", "is": "empty"}
    found: empty, 0 bytes
- [ok] owner: the owner at the block
    {"call": "0x9965e202f25a59d3f39a6100e03edf89fe8c33bd", "fn": "owner()(address)", "is": "0xa13f7b45d505a541d72e9a82da304b84c119d5fb"}
    found: 0xa13f7b45d505a541d72e9a82da304b84c119d5fb
- [ok] owner-live: the owner is a live account that has sent transactions
    {"nonce": "0xa13f7b45d505a541d72e9a82da304b84c119d5fb", "min": 324}
    found: 324
- [ok] open: minting is open at the block
    {"call": "0x9965e202f25a59d3f39a6100e03edf89fe8c33bd", "fn": "mintOpen()(bool)", "is": true}
    found: True
- [ok] price: minting is free at the block
    {"call": "0x9965e202f25a59d3f39a6100e03edf89fe8c33bd", "fn": "mintPrice()(uint256)", "is": 0}
    found: 0
- [ok] no1271: no ERC-1271 call in the code
    {"bytecode": "0x9965e202f25a59d3f39a6100e03edf89fe8c33bd", "has": "1626ba7e", "absent": true}
    found: absent in 8,124 bytes
- [ok] no1271oz: no shifted ERC-1271 selector in the code
    {"bytecode": "0x9965e202f25a59d3f39a6100e03edf89fe8c33bd", "has": "0b135d3f", "absent": true}
    found: absent in 8,124 bytes

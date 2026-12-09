# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
NFT referral links stop if the affiliate signer takes real code

Contract: Archetype 0x1629da0810eb1ff313090e051f9a47e768353e51 · deployed by Xanthous Core: Deployer
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $2,200, whose funds not established (this address)
Activity: 3 transactions in 90 days
Upgradeable: not established
Code: verified (https://etherscan.io/address/0xf657758befd6d8c054ccb824ecd74f39cc96f042#code)

Why this severity: Breaks only if the affiliate signer moves its account to real code, and no function can replace that key.

What happens: This NFT mint accepts an affiliate only with that affiliate's address signed by one key set when the collection was created. No function changes that key. If its account takes real code, mints with an affiliate fail; mints without one still work. An EIP-7702 delegation keeps working.

What the team can do: (left empty)

Evidence:
- [validateAffiliate](https://etherscan.io/address/0xf657758befd6d8c054ccb824ecd74f39cc96f042#code) recovers the signature with ECDSA and reverts unless it matches the stored affiliate signer.
- [initialize](https://etherscan.io/address/0xf657758befd6d8c054ccb824ecd74f39cc96f042#code) is the only place the affiliate signer is written; it is the stored config.

# Sentences of What happens

- what-1: This NFT mint accepts an affiliate only with that affiliate's address signed by one key set when the collection was created.  (checks: optional, recover, init, signer)
- what-2: No function changes that key. If its account takes real code, mints with an affiliate fail; mints without one still work. An EIP-7702 delegation keeps working.  (checks: init, optional, eoa)

# Other parts and their checks

- evidence-1: checks recover
- evidence-2: checks init, signer
- justification: checks recover, init, signer
- pattern PQ-17, severity INFORMATIONAL, impact liveness, evidence level source
- facts the author states beside the tool's: {"label": "deployed by Xanthous Core: Deployer"}

# The author's checks, as run

- [ok] recover: the affiliate signature is recovered with ECDSA and must equal the stored affiliate signer
    {"source": "0xf657758befd6d8c054ccb824ecd74f39cc96f042", "file": "contracts/Archetype.sol", "lines": [728, 731], "has": "address signer = ECDSA.recover(signedMessagehash, signature);"}
    found: contracts/Archetype.sol lines 728-731: address signer = ECDSA.recover(signedMessagehash, signature); if (signer != affiliateSigner) { revert InvalidSignature()
- [ok] optional: the signature is checked only when a mint names an affiliate
    {"source": "0xf657758befd6d8c054ccb824ecd74f39cc96f042", "file": "contracts/Archetype.sol", "lines": [659, 664], "has": "validateAffiliate(affiliate, signature, config.affiliateSigner);"}
    found: contracts/Archetype.sol lines 659-664: if (affiliate != address(0)) { if (affiliate == PLATFORM || affiliate == owner() || affiliate == msg.sender) { revert In
- [ok] init: initialize writes the whole config, the affiliate signer included
    {"source": "0xf657758befd6d8c054ccb824ecd74f39cc96f042", "file": "contracts/Archetype.sol", "line": 181, "has": "config = config_;"}
    found: contracts/Archetype.sol lines 181-181: config = config_;
- [ok] signer: the stored affiliate signer
    {"call": "0x1629da0810eb1ff313090e051f9a47e768353e51", "fn": "config()(string,address)", "args": [], "is": ["ipfs://bafybeibp4tkkropub4c2l5hfl7gn32vqqjr4555roftabcqmyortrt5fmu/", "0x1f285dd528cf4cde3081c6d48d9df7a4f8fa9383"]}
    found: ipfs://bafybeibp4tkkropub4c2l5hfl7gn32vqqjr4555roftabcqmyortrt5fmu/, 0x1f285dd528cf4cde3081c6d48d9df7a4f8fa9383
- [ok] eoa: the affiliate signer has no code at the block
    {"code": "0x1f285dd528cf4cde3081c6d48d9df7a4f8fa9383", "is": "empty"}
    found: empty, 0 bytes

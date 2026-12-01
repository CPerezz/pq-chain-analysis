# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
NFT referral mints stop if the affiliate signer's account takes real code

Contract: Archetype 0xf86a01143eedecd880aa2cbf4b3c7b125b583189
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $1,101, users' and the operator's (this address)
Activity: 2 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0x6aad73c8ca98b8e34f314f74875f88f9bdbee339#code)

Why this severity: The signer is fixed in code with no upgrade path, but a mint with no referrer stays open: nothing is locked.

What happens: This NFT clone pays a referral commission on a mint only if its affiliate signer, fixed at deployment, signed the referrer. If that signer's account takes real code, referral mints revert until it is redeployed; plain mints and withdrawals keep working.

What the team can do: None in the contract: mint without naming a referrer; referrers withdraw their commissions by their own call.

Evidence:
- [validateAffiliate](https://etherscan.io/address/0x6aad73c8ca98b8e34f314f74875f88f9bdbee339#code) recovers the signer with ECDSA and reverts unless it equals the stored affiliate signer.
- This clone has no proxy or admin slot: it is an [EIP-1167](https://etherscan.io/address/0xf86a01143eedecd880aa2cbf4b3c7b125b583189#code) minimal proxy with no way to replace the signer.

# Sentences of What happens

- what-1: This NFT clone pays a referral commission on a mint only if its affiliate signer, fixed at deployment, signed the referrer.  (checks: gate, cmp, signer)
- what-2: If that signer's account takes real code, referral mints revert until it is redeployed; plain mints and withdrawals keep working.  (checks: recover, cmp)

# Other parts and their checks

- evidence-1: checks cmp, recover
- evidence-2: checks clone
- justification: checks clone, cmp, gate
- action: checks gate
- whose (mixed): checks credit
- pattern PQ-17, severity INFORMATIONAL, impact liveness, evidence level source
- facts the author states beside the tool's: {"upgradeable": "no"}

# The author's checks, as run

- [ok] clone: 0xf86a…3189 is an EIP-1167 clone of 0x6aad…f339 with no upgrade mechanism
    {"bytecode": "0xf86a01143eedecd880aa2cbf4b3c7b125b583189", "has": "363d3d373d3d3d363d736aad73c8ca98b8e34f314f74875f88f9bdbee3395af43d82803e903d91602b57fd5bf3"}
    found: present in 45 bytes
- [ok] gate: the signature is checked only when a referrer is named
    {"source": "0x6aad73c8ca98b8e34f314f74875f88f9bdbee339", "file": "contracts/ArchetypeLogic.sol", "line": 214, "has": "if (args.affiliate != address(0)) {"}
    found: contracts/ArchetypeLogic.sol lines 214-214: if (args.affiliate != address(0)) {
- [ok] cmp: a mint with a referrer reverts unless the recovered signer is the affiliate signer
    {"source": "0x6aad73c8ca98b8e34f314f74875f88f9bdbee339", "file": "contracts/ArchetypeLogic.sol", "lines": [398, 401], "has": "address signer = ECDSA.recover(signedMessagehash, signature);\n\n    if (signer != affiliateSigner) {\n      revert InvalidSignature();"}
    found: contracts/ArchetypeLogic.sol lines 398-401: address signer = ECDSA.recover(signedMessagehash, signature); if (signer != affiliateSigner) { revert InvalidSignature()
- [ok] recover: the signer is recovered with ECDSA
    {"source": "0x6aad73c8ca98b8e34f314f74875f88f9bdbee339", "file": "contracts/ArchetypeLogic.sol", "line": 398, "has": "address signer = ECDSA.recover(signedMessagehash, signature);"}
    found: contracts/ArchetypeLogic.sol lines 398-398: address signer = ECDSA.recover(signedMessagehash, signature);
- [ok] signer: the affiliate signer field of config is 0x1f28…9383
    {"call": "0xf86a01143eedecd880aa2cbf4b3c7b125b583189", "fn": "config()(string,address,address,address,uint32,uint16,uint16,uint16,uint16,uint16)", "is": ["ipfs://bafybeihzqv5hkasxga73y5kkwsnik4ww35xh3qqzbe3sey45ryv7zxqgpe/", "0x1f285dd528cf4cde3081c6d48d9df7a4f8fa9383", "0x0000000000000000000000000000000000000000", "0x0000000000000000000000000000000000000000", 4000, 100, 0, 500, 0, 448]}
    found: ipfs://bafybeihzqv5hkasxga73y5kkwsnik4ww35xh3qqzbe3sey45ryv7zxqgpe/, 0x1f285dd528cf4cde3081c6d48d9df7a4f8fa9383, 0x0000000000000000000000000000000000000000, 0x0000000000000000000000000000000000000000,
- [ok] minted: the collection has 71 tokens minted
    {"call": "0xf86a01143eedecd880aa2cbf4b3c7b125b583189", "fn": "totalSupply()(uint256)", "is": 71}
    found: 71
- [ok] credit: referral commissions are credited to the referrer's own balance
    {"source": "0x6aad73c8ca98b8e34f314f74875f88f9bdbee339", "file": "contracts/ArchetypeLogic.sol", "line": 312, "has": "_affiliateBalance[affiliate][tokenAddress] += affiliateWad;"}
    found: contracts/ArchetypeLogic.sol lines 312-312: _affiliateBalance[affiliate][tokenAddress] += affiliateWad;

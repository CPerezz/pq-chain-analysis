# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
NFT referral mints stop if the affiliate signer key takes real code

Contract: Archetype 0xfed18c828277e3bd8610f9bae432e65a651706f7
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $2,988, whose funds not established (this address)
Activity: 148 transactions in 90 days
Upgradeable: not established
Code: verified (https://etherscan.io/address/0x4f855a1db3038d0ce37b99da2a555ad8fceace3d#code)

Why this severity: Only referral mints need the key, no function replaces it, and the sale is minted out today.

What happens: Mints that name an affiliate need a signature from one key set at deployment. If that key's account takes real code, those mints fail; an EIP-7702 delegation keeps working, and mints without an affiliate need no signature. All 5,656 tokens are minted; the owner can raise the cap.

What the team can do: (left empty)

Evidence:
- [validateAffiliate](https://etherscan.io/address/0x4f855a1db3038d0ce37b99da2a555ad8fceace3d#code) recovers the signer of the affiliate's address and requires the configured affiliate signer.

# Sentences of What happens

- what-1: Mints that name an affiliate need a signature from one key set at deployment.  (checks: validate, recover, signer)
- what-2: If that key's account takes real code, those mints fail; an EIP-7702 delegation keeps working, and mints without an affiliate need no signature.  (checks: recover, validate)
- what-3: All 5,656 tokens are minted; the owner can raise the cap.  (checks: supply, total, setmax, options, ownernonce)

# Other parts and their checks

- evidence-1: checks recover
- justification: checks validate, recover, noset, supply
- pattern PQ-17, severity INFORMATIONAL, impact liveness, evidence level source

# The author's checks, as run

- [ok] validate: the signature is checked only when the mint names an affiliate
    {"source": "0x4f855a1db3038d0ce37b99da2a555ad8fceace3d", "file": "contracts/ArchetypeLogic.sol", "lines": [177, 182], "has": "if (affiliate != address(0)) {"}
    found: contracts/ArchetypeLogic.sol lines 177-182: if (affiliate != address(0)) { if (affiliate == PLATFORM || affiliate == owner || affiliate == msg.sender) { revert Inva
- [ok] recover: the recovered address must equal the configured affiliate signer
    {"source": "0x4f855a1db3038d0ce37b99da2a555ad8fceace3d", "file": "contracts/ArchetypeLogic.sol", "lines": [298, 311], "has": "address signer = ECDSA.recover(signedMessagehash, signature); if (signer != affiliateSigner) { revert InvalidSignature();"}
    found: contracts/ArchetypeLogic.sol lines 298-311: function validateAffiliate( address affiliate, bytes calldata signature, address affiliateSigner ) public view { bytes32
- [ok] noset: the configuration, with its signer, is written in initialize
    {"source": "0x4f855a1db3038d0ce37b99da2a555ad8fceace3d", "file": "contracts/Archetype.sol", "line": 87, "has": "config = config_;"}
    found: contracts/Archetype.sol lines 87-87: config = config_;
- [ok] signer: the affiliate signer and the max supply of 5,656
    {"call": "0xfed18c828277e3bd8610f9bae432e65a651706f7", "fn": "config()(uint256,address,address,address,uint256)", "args": [], "is": [320, "0x1f285dd528cf4cde3081c6d48d9df7a4f8fa9383", "0x0000000000000000000000000000000000000000", "0x0000000000000000000000000000000000000000", 5656]}
    found: 320, 0x1f285dd528cf4cde3081c6d48d9df7a4f8fa9383, 0x0000000000000000000000000000000000000000, 0x0000000000000000000000000000000000000000, 5656
- [ok] signercode: the affiliate signer has no code
    {"code": "0x1f285dd528cf4cde3081c6d48d9df7a4f8fa9383", "is": "empty"}
    found: empty, 0 bytes
- [ok] supply: no mint can pass the max supply
    {"source": "0x4f855a1db3038d0ce37b99da2a555ad8fceace3d", "file": "contracts/ArchetypeLogic.sol", "lines": [215, 216], "has": "if ((curSupply + quantity) > config.maxSupply) { revert MaxSupplyExceeded();"}
    found: contracts/ArchetypeLogic.sol lines 215-216: if ((curSupply + quantity) > config.maxSupply) { revert MaxSupplyExceeded();
- [ok] total: 5,656 tokens exist
    {"call": "0xfed18c828277e3bd8610f9bae432e65a651706f7", "fn": "totalSupply()(uint256)", "args": [], "is": 5656}
    found: 5656
- [ok] setmax: the owner can raise the max supply unless locked
    {"source": "0x4f855a1db3038d0ce37b99da2a555ad8fceace3d", "file": "contracts/Archetype.sol", "lines": [332, 347], "has": "function setMaxSupply(uint32 maxSupply, string memory password) external onlyOwner {"}
    found: contracts/Archetype.sol lines 332-347: function setMaxSupply(uint32 maxSupply, string memory password) external onlyOwner { if (keccak256(abi.encodePacked(pass
- [ok] options: the max supply is not locked
    {"call": "0xfed18c828277e3bd8610f9bae432e65a651706f7", "fn": "options()(bool,bool)", "args": [], "is": [false, false]}
    found: False, False
- [ok] ownernonce: the owner account has sent transactions
    {"nonce": "0xd91c8fe4ce51e400cee8a4ad49b774e7f2668200", "min": 1}
    found: 240

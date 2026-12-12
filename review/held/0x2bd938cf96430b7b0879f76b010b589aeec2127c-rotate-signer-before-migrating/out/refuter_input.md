# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
Fair.xyz signed mints stop if the signer's account takes real code

Contract: FairxyzPolygonzkEVM 0x2bd938cf96430b7b0879f76b010b589aeec2127c · project fair-xyz
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0 (this address)
Activity: 100 transactions in 90 days
Upgradeable: yes
Code: verified (https://etherscan.io/address/0xf01b7acce442950909d31328c6919e6be084ed35#code)

Why this severity: Breaks only if the signer's account takes real code; the key is fixed in the code, so only an upgrade can replace it.

What happens: The mint needs an ECDSA signature that recovers to a signer fixed in the code. If that account takes real code, signatures stop recovering to it and signed mints revert; a delegation works. The signed path is dormant: no stage is open, the owner can open one, and only an upgrade changes the signer.

What the team can do: Upgrade the implementation to a new signer key before the Fair.xyz signer's account takes real code.

Evidence:
- [mint](https://etherscan.io/address/0xf01b7acce442950909d31328c6919e6be084ed35#code) recovers the signature with ECDSA and requires the recovered address to equal the signer constant 0x7A6F...cb71.
- The signer [0x7A6F...cb71](https://etherscan.io/address/0x7A6F5866f97034Bb7153829bdAaC1FFCb8Facb71) has no code at the block and has never sent a transaction: it can still sign.
- The owner, [0x1075...bdb7](https://etherscan.io/address/0x1075266C86Cd9b1B021Af63e09102AF3D2DCBDb7), has no code, has sent 422 transactions and can upgrade the implementation, the only way to change the signer.

# Sentences of What happens

- what-1: The mint needs an ECDSA signature that recovers to a signer fixed in the code.  (checks: mintsel, sigconst, recover, ecrec, implcode)
- what-2: If that account takes real code, signatures stop recovering to it and signed mints revert; a delegation works.  (checks: recover, ecrec, throw, signercode, eip)
- what-3: The signed path is dormant: no stage is open, the owner can open one, and only an upgrade changes the signer.  (checks: nostage, latest, stages, stageadmin, setstages, upgrade, owner, ownercode, ownernonce, sigconst)

# Other parts and their checks

- evidence-1: checks recover, sigconst, implcode
- evidence-2: checks signercode, signernonce, sigconst
- evidence-3: checks owner, ownercode, ownernonce, upgrade, sigconst
- justification: checks sigconst, recover, notreleased, upgrade
- action: checks upgrade, owner, ownercode, ownernonce, stageadmin, setstages
- pattern PQ-17, severity INFORMATIONAL, impact liveness, evidence level source
- facts the author states beside the tool's: {"project": "fair-xyz"}

# The author's checks, as run

- [ok] mintsel: the implementation behind the proxy has mint
    {"selector": "0xf01b7acce442950909d31328c6919e6be084ed35", "fn": "mint(bytes,uint256,uint256,uint256,address)"}
    found: 0x2955a21d present
- [ok] sigconst: the trusted signer is a constant of the code: 0x7A6F5866f97034Bb7153829bdAaC1FFCb8Facb71
    {"source": "0xf01b7acce442950909d31328c6919e6be084ed35", "file": "FairxyzPolygonzkEVM.sol", "lines": [84, 85], "has": "address internal constant FairxyzSignerAddress = 0x7A6F5866f97034Bb7153829bdAaC1FFCb8Facb71;"}
    found: FairxyzPolygonzkEVM.sol lines 84-85: address internal constant FairxyzSignerAddress = 0x7A6F5866f97034Bb7153829bdAaC1FFCb8Facb71;
- [ok] recover: mint recovers the signature with ECDSA and requires the constant signer
    {"source": "0xf01b7acce442950909d31328c6919e6be084ed35", "file": "FairxyzPolygonzkEVM.sol", "lines": [588, 599], "has": "if (messageHash.recover(signature) != FairxyzSignerAddress) revert UnrecognizableHash();"}
    found: FairxyzPolygonzkEVM.sol lines 588-599: if (!signatureReleased) { // Hash the variables bytes32 messageHash = hashMintParams( recipient, numberOfTokens, nonce, 
- [ok] ecrec: the recovery is ecrecover: ECDSA only
    {"source": "0xf01b7acce442950909d31328c6919e6be084ed35", "file": "ECDSAUpgradeable.sol", "line": 152, "has": "address signer = ecrecover(hash, v, r, s);"}
    found: ECDSAUpgradeable.sol lines 152-152: address signer = ecrecover(hash, v, r, s);
- [ok] throw: a recovery that returns nothing reverts the mint
    {"source": "0xf01b7acce442950909d31328c6919e6be084ed35", "file": "ECDSAUpgradeable.sol", "line": 27, "has": "revert(\"ECDSA: invalid signature\");"}
    found: ECDSAUpgradeable.sol lines 27-27: revert("ECDSA: invalid signature");
- [ok] upgrade: only the owner can replace the implementation
    {"source": "0xf01b7acce442950909d31328c6919e6be084ed35", "file": "FairxyzPolygonzkEVM.sol", "line": 818, "has": "function _authorizeUpgrade(address) internal override onlyOwner {}"}
    found: FairxyzPolygonzkEVM.sol lines 818-818: function _authorizeUpgrade(address) internal override onlyOwner {}
- [ok] owner: the owner is 0x1075266c86cd9b1b021af63e09102af3d2dcbdb7
    {"call": "0x2bd938cf96430b7b0879f76b010b589aeec2127c", "fn": "owner()(address)", "is": "0x1075266c86cd9b1b021af63e09102af3d2dcbdb7"}
    found: 0x1075266c86cd9b1b021af63e09102af3d2dcbdb7
- [ok] ownercode: the owner is an account with no code
    {"code": "0x1075266c86cd9b1b021af63e09102af3d2dcbdb7", "is": "empty"}
    found: empty, 0 bytes
- [ok] ownernonce: the owner has sent 422 transactions: a live key
    {"nonce": "0x1075266c86cd9b1b021af63e09102af3d2dcbdb7", "is": 422}
    found: 422
- [ok] stageadmin: the owner holds the stage-admin role
    {"call": "0x2bd938cf96430b7b0879f76b010b589aeec2127c", "fn": "hasRole(bytes32,address)(bool)", "args": ["0xfd63b67fde00b77f1f54f050135a475665b815acd10a8e7fd785ba074846734a", "0x1075266c86cd9b1b021af63e09102af3d2dcbdb7"], "is": true}
    found: True
- [ok] setstages: setStages opens sale stages for the stage-admin role
    {"source": "0xf01b7acce442950909d31328c6919e6be084ed35", "file": "FairxyzPolygonzkEVM.sol", "lines": [218, 219], "has": "if (!hasRole(SECOND_ADMIN_ROLE, msg.sender)) revert UnauthorisedUser();"}
    found: FairxyzPolygonzkEVM.sol lines 218-219: function setStages(StageData[] calldata stages, uint256 startId) external { if (!hasRole(SECOND_ADMIN_ROLE, msg.sender))
- [ok] nostage: no sale stage is open at the block
    {"call": "0x2bd938cf96430b7b0879f76b010b589aeec2127c", "fn": "viewCurrentStage()(uint256)", "reverts_with": "0xb7b24097"}
    found: reverted (eth_call: {'code': 3, 'message': 'execution reverted', 'data': '0xb7b24097'})
- [ok] latest: the next free stage index is past all stages: every stage ended
    {"call": "0x2bd938cf96430b7b0879f76b010b589aeec2127c", "fn": "viewLatestStage()(uint256)", "is": 3}
    found: 3
- [ok] stages: the contract has three sale stages
    {"call": "0x2bd938cf96430b7b0879f76b010b589aeec2127c", "fn": "totalStages()(uint256)", "is": 3}
    found: 3
- [ok] notreleased: the signature check is not switched off
    {"call": "0x2bd938cf96430b7b0879f76b010b589aeec2127c", "fn": "signatureReleased()(bool)", "is": false}
    found: False
- [ok] signercode: the signer has no code at the block
    {"code": "0x7a6f5866f97034bb7153829bdaac1ffcb8facb71", "is": "empty"}
    found: empty, 0 bytes
- [ok] signernonce: the signer has never sent a transaction; it signs off chain
    {"nonce": "0x7a6f5866f97034bb7153829bdaac1ffcb8facb71", "is": 0}
    found: 0
- [ok] implcode: the signer constant is in the runtime code the proxy runs
    {"bytecode": "0xf01b7acce442950909d31328c6919e6be084ed35", "has": "7a6f5866f97034bb7153829bdaac1ffcb8facb71"}
    found: present in 23,147 bytes
- [ok] proxyslot: the proxy runs the implementation 0xf01b7acce442950909d31328c6919e6be084ed35
    {"storage": "0x2bd938cf96430b7b0879f76b010b589aeec2127c", "slot": "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc", "is": "0x000000000000000000000000f01b7acce442950909d31328c6919e6be084ed35"}
    found: 0x000000000000000000000000f01b7acce442950909d31328c6919e6be084ed35
- [ok] merkle: the allowlist mint is gated by a merkle proof
    {"source": "0xf01b7acce442950909d31328c6919e6be084ed35", "file": "FairxyzPolygonzkEVM.sol", "lines": [681, 699], "has": "revert MerkleProofFail();"}
    found: FairxyzPolygonzkEVM.sol lines 681-699: if (dropData.merkleRoot == bytes32(0)) revert PublicStage(); uint256 currentMintedTokens = _mintedTokens; // The number 
- [ok] team: the verified source names the team: Fair.xyz
    {"source": "0xf01b7acce442950909d31328c6919e6be084ed35", "file": "FairxyzPolygonzkEVM.sol", "line": 3, "has": "@author: Fair.xyz dev"}
    found: FairxyzPolygonzkEVM.sol lines 3-3: // @author: Fair.xyz dev
- [skip] eip: ecrecover returns nothing for an account with real code; a delegation still recovers
    {"ref": "https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md"}
    found: a written record, not re-run

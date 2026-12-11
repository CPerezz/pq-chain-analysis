# The card, as a reader sees it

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

# Sentences of What happens

- what-1: Minting needs an order signed by one stored key and a NAV statement signed by a second stored key.  (checks: kms, att)
- what-2: Each signature is checked with ECDSA, then by asking the key's account through ERC-1271.  (checks: sigchk)
- what-3: Both keys are accounts without code today, and the admin can replace them. The contract is not paused.  (checks: kmsget, attget, kmscode, attcode, setk, seta, admin, paused)

# Other parts and their checks

- evidence-1: checks kms
- justification: checks sigchk, setk, seta, admin
- action: checks setk, seta, admin
- pattern PQ-17, severity INFORMATIONAL, impact liveness, evidence level source

# The author's checks, as run

- [ok] kms: the order signature is checked against the stored kmsSigner
    {"source": "0x6fad52bb2fbdff41755492c64b08317ff53213a2", "file": "contracts/yield/SignedNavYieldMinter.sol", "line": 218, "has": "SignatureChecker.isValidSignatureNow(kmsSigner, orderHash, orderSig)"}
    found: contracts/yield/SignedNavYieldMinter.sol lines 218-218: if (!SignatureChecker.isValidSignatureNow(kmsSigner, orderHash, orderSig)) {
- [ok] att: the statement signature is checked against the stored accountableSigner
    {"source": "0x6fad52bb2fbdff41755492c64b08317ff53213a2", "file": "contracts/yield/SignedNavYieldMinter.sol", "line": 493, "has": "SignatureChecker.isValidSignatureNow(accountableSigner, attHash, attSig)"}
    found: contracts/yield/SignedNavYieldMinter.sol lines 493-493: if (!SignatureChecker.isValidSignatureNow(accountableSigner, attHash, attSig)) {
- [ok] sigchk: a signature counts on an ECDSA match, or else if the signer's account answers ERC-1271
    {"source": "0x6fad52bb2fbdff41755492c64b08317ff53213a2", "file": "lib/openzeppelin-contracts/contracts/utils/cryptography/SignatureChecker.sol", "lines": [24, 29], "has": "isValidERC1271SignatureNow(signer, hash, signature)"}
    found: lib/openzeppelin-contracts/contracts/utils/cryptography/SignatureChecker.sol lines 24-29: function isValidSignatureNow(address signer, bytes32 hash, bytes memory signature) internal view returns (bool) { (addre
- [ok] setk: setKmsSigner replaces the order signer and needs the admin role
    {"source": "0x6fad52bb2fbdff41755492c64b08317ff53213a2", "file": "contracts/yield/SignedNavYieldMinter.sol", "line": 364, "has": "function setKmsSigner(address newSigner) external onlyRole(DEFAULT_ADMIN_ROLE) {"}
    found: contracts/yield/SignedNavYieldMinter.sol lines 364-364: function setKmsSigner(address newSigner) external onlyRole(DEFAULT_ADMIN_ROLE) {
- [ok] seta: setAccountableSigner replaces the statement signer and needs the admin role
    {"source": "0x6fad52bb2fbdff41755492c64b08317ff53213a2", "file": "contracts/yield/SignedNavYieldMinter.sol", "line": 356, "has": "function setAccountableSigner(address newSigner) external onlyRole(DEFAULT_ADMIN_ROLE) {"}
    found: contracts/yield/SignedNavYieldMinter.sol lines 356-356: function setAccountableSigner(address newSigner) external onlyRole(DEFAULT_ADMIN_ROLE) {
- [ok] admin: the admin address holds the admin role
    {"call": "0x6fad52bb2fbdff41755492c64b08317ff53213a2", "fn": "hasRole(bytes32,address)(bool)", "args": ["0x0000000000000000000000000000000000000000000000000000000000000000", "0x2af4fe2fa6fed42a2f2c4ee317cd56496cfe1cc6"], "is": "true"}
    found: True
- [ok] kmscode: the order signer account has no code
    {"code": "0xfe2f9302c030155f61dfb6e1ecd578957c68f8fa", "is": "empty"}
    found: empty, 0 bytes
- [ok] attcode: the statement signer account has no code
    {"code": "0x837f1950e7b5826c5be5b0925dbaee1b77431b0b", "is": "empty"}
    found: empty, 0 bytes
- [ok] paused: the contract is not paused
    {"call": "0x6fad52bb2fbdff41755492c64b08317ff53213a2", "fn": "paused()(bool)", "is": "false"}
    found: False
- [ok] kmsget: the stored order signer is the address with no code below
    {"call": "0x6fad52bb2fbdff41755492c64b08317ff53213a2", "fn": "kmsSigner()(address)", "is": "0xFE2f9302c030155f61dFB6e1ecd578957c68F8FA"}
    found: 0xfe2f9302c030155f61dfb6e1ecd578957c68f8fa
- [ok] attget: the stored statement signer is the address with no code below
    {"call": "0x6fad52bb2fbdff41755492c64b08317ff53213a2", "fn": "accountableSigner()(address)", "is": "0x837f1950E7B5826c5be5b0925dbAee1B77431b0b"}
    found: 0x837f1950e7b5826c5be5b0925dbaee1b77431b0b

# The author proposes: not-affected

The only signature this NFT contract checks is the cosigner's, through OpenZeppelin 4.9 SignatureChecker: when ECDSA does not return the cosigner, it asks the cosigner through ERC-1271 with the full signature. A cosigner whose account takes real code, and which then no longer recovers, still signs through ERC-1271, so the contract does not refuse it. At the block no cosigner is set; the live owner can set one with setCosigner, and that cosigner is asked the same way.

# The author's checks, as run

- [ok] gate: a mint checks a cosign signature only when a cosigner is set
    {"source": "0x3d34097bcd526d7f554ff5e19efbdfd07d2aba7a", "file": "contracts/ERC721CM.sol", "line": 416, "has": "if (_cosigner != address(0)) {"}
    found: contracts/ERC721CM.sol lines 416-416: if (_cosigner != address(0)) {
- [ok] sigcheck: assertValidCosign checks the cosigner's signature with SignatureChecker and reverts if it fails
    {"source": "0x3d34097bcd526d7f554ff5e19efbdfd07d2aba7a", "file": "contracts/ERC721CM.sol", "lines": [596, 608], "has": "SignatureChecker.isValidSignatureNow("}
    found: contracts/ERC721CM.sol lines 596-608: function assertValidCosign( address minter, uint32 qty, uint64 timestamp, bytes memory signature ) public view { if ( !S
- [ok] version: the library is OpenZeppelin SignatureChecker 4.9.0
    {"source": "0x3d34097bcd526d7f554ff5e19efbdfd07d2aba7a", "file": "@openzeppelin/contracts/utils/cryptography/SignatureChecker.sol", "line": 2, "has": "v4.9.0"}
    found: @openzeppelin/contracts/utils/cryptography/SignatureChecker.sol lines 2-2: // OpenZeppelin Contracts (last updated v4.9.0) (utils/cryptography/SignatureChecker.sol)
- [ok] ecdsa-first: isValidSignatureNow accepts when ECDSA returns the signer, or else when the ERC-1271 check passes
    {"source": "0x3d34097bcd526d7f554ff5e19efbdfd07d2aba7a", "file": "@openzeppelin/contracts/utils/cryptography/SignatureChecker.sol", "lines": [24, 28], "has": "isValidERC1271SignatureNow(signer, hash, signature);"}
    found: @openzeppelin/contracts/utils/cryptography/SignatureChecker.sol lines 24-28: function isValidSignatureNow(address signer, bytes32 hash, bytes memory signature) internal view returns (bool) { (addre
- [ok] erc1271-after: the ERC-1271 check calls the signer and accepts its magic value
    {"source": "0x3d34097bcd526d7f554ff5e19efbdfd07d2aba7a", "file": "@openzeppelin/contracts/utils/cryptography/SignatureChecker.sol", "lines": [38, 49], "has": "abi.decode(result, (bytes32)) == bytes32(IERC1271.isValidSignature.selector));"}
    found: @openzeppelin/contracts/utils/cryptography/SignatureChecker.sol lines 38-49: function isValidERC1271SignatureNow( address signer, bytes32 hash, bytes memory signature ) internal view returns (bool)
- [ok] erc1271-full-sig: the cosigner's account receives the hash and the full signature
    {"source": "0x3d34097bcd526d7f554ff5e19efbdfd07d2aba7a", "file": "@openzeppelin/contracts/utils/cryptography/SignatureChecker.sol", "line": 44, "has": "abi.encodeWithSelector(IERC1271.isValidSignature.selector, hash, signature)"}
    found: @openzeppelin/contracts/utils/cryptography/SignatureChecker.sol lines 44-44: abi.encodeWithSelector(IERC1271.isValidSignature.selector, hash, signature)
- [ok] cosigner-unset-call: getCosignDigest reverts with CosignerNotSet: no cosigner is set
    {"call": "0x3d34097bcd526d7f554ff5e19efbdfd07d2aba7a", "fn": "getCosignDigest(address,uint32,uint64)(bytes32)", "args": ["0x0000000000000000000000000000000000000001", 1, 1], "reverts_with": "0xa77a9f66"}
    found: reverted (eth_call: {'code': 3, 'message': 'execution reverted', 'data': '0xa77a9f66'})
- [ok] setter: the owner sets or replaces the cosigner with setCosigner
    {"source": "0x3d34097bcd526d7f554ff5e19efbdfd07d2aba7a", "file": "contracts/ERC721CM.sol", "lines": [119, 120], "has": "function setCosigner(address cosigner) external onlyOwner {"}
    found: contracts/ERC721CM.sol lines 119-120: function setCosigner(address cosigner) external onlyOwner { _cosigner = cosigner;
- [ok] owner: the owner
    {"call": "0x3d34097bcd526d7f554ff5e19efbdfd07d2aba7a", "fn": "owner()(address)", "is": "0x10f5eb1b0aa3ca4f9b86f0ae7c527f873d3186a2"}
    found: 0x10f5eb1b0aa3ca4f9b86f0ae7c527f873d3186a2
- [ok] owner-nonce: the owner has sent 27 transactions: a live key
    {"nonce": "0x10f5eb1b0aa3ca4f9b86f0ae7c527f873d3186a2", "is": 27}
    found: 27
- [ok] owner-nocode: the owner's account has no code
    {"code": "0x10f5eb1b0aa3ca4f9b86f0ae7c527f873d3186a2", "is": "empty"}
    found: empty, 0 bytes

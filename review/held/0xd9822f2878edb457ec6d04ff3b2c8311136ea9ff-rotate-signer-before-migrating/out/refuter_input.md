# The author proposes: not-affected

mint checks the pass with SignatureChecker.isValidSignatureNow (OpenZeppelin 5.1), which calls ecrecover only while passSigner has no code; a pass signer with code (real code or an EIP-7702 delegation) is asked through ERC-1271 instead, today and after EIP-8151 alike. The signer recovered in the latest traced mint, 0x9d2c3d18…, is passSigner and has no code at block 26438999. So EIP-8151, which only changes ecrecover for accounts with real code, changes nothing on this path; and the recovery forwards all gas, so no fixed gas amount breaks. The path is open at the block (mintOpen true, 769 of 1,111 minted, keelToken set), and the owner, a live key (nonce 112), can still replace the signer with setPassSigner.

# The author's checks, as run

- [ok] mintcheck: mint checks the pass against passSigner with SignatureChecker
    {"source": "0xd9822f2878edb457ec6d04ff3b2c8311136ea9ff", "file": "src/KeelNotes.sol", "line": 157, "has": "SignatureChecker.isValidSignatureNow(passSigner, mintPassDigest(msg.sender, minKeel, deadline), sig)"}
    found: src/KeelNotes.sol lines 157-157: if (!SignatureChecker.isValidSignatureNow(passSigner, mintPassDigest(msg.sender, minKeel, deadline), sig)) {
- [ok] codebranch: ecrecover is tried only when the signer has no code
    {"source": "0xd9822f2878edb457ec6d04ff3b2c8311136ea9ff", "file": "lib/openzeppelin-contracts/contracts/utils/cryptography/SignatureChecker.sol", "lines": [23, 24], "has": "if (signer.code.length == 0) {"}
    found: lib/openzeppelin-contracts/contracts/utils/cryptography/SignatureChecker.sol lines 23-24: if (signer.code.length == 0) { (address recovered, ECDSA.RecoverError err,) = ECDSA.tryRecover(hash, signature);
- [ok] erc1271: a signer with code is asked through ERC-1271 instead
    {"source": "0xd9822f2878edb457ec6d04ff3b2c8311136ea9ff", "file": "lib/openzeppelin-contracts/contracts/utils/cryptography/SignatureChecker.sol", "lines": [26, 27], "has": "return isValidERC1271SignatureNow(signer, hash, signature);"}
    found: lib/openzeppelin-contracts/contracts/utils/cryptography/SignatureChecker.sol lines 26-27: } else { return isValidERC1271SignatureNow(signer, hash, signature);
- [ok] ecrecover: the recovery uses the builtin with all remaining gas
    {"source": "0xd9822f2878edb457ec6d04ff3b2c8311136ea9ff", "file": "lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol", "line": 148, "has": "address signer = ecrecover(hash, v, r, s);"}
    found: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol lines 148-148: address signer = ecrecover(hash, v, r, s);
- [ok] signer: the pass signer at the block
    {"call": "0xd9822f2878edb457ec6d04ff3b2c8311136ea9ff", "fn": "passSigner()(address)", "is": "0x9d2c3d1808488fc863207746d6ac8ce5be78217b"}
    found: 0x9d2c3d1808488fc863207746d6ac8ce5be78217b
- [ok] signercode: the pass signer has no code at the block, so the ECDSA branch runs for it today
    {"code": "0x9d2c3d1808488fc863207746d6ac8ce5be78217b", "is": "empty"}
    found: empty, 0 bytes
- [ok] open: minting is open at the block
    {"call": "0xd9822f2878edb457ec6d04ff3b2c8311136ea9ff", "fn": "mintOpen()(bool)", "is": "true"}
    found: True
- [ok] minted: 769 of the 1,111 notes are minted
    {"call": "0xd9822f2878edb457ec6d04ff3b2c8311136ea9ff", "fn": "totalMinted()(uint256)", "is": "769"}
    found: 769
- [ok] keel: the token mint requires is set
    {"call": "0xd9822f2878edb457ec6d04ff3b2c8311136ea9ff", "fn": "keelToken()(address)", "is": "0x69f0b2a3f690acd73cf9fe631a6aa9f203a6529f"}
    found: 0x69f0b2a3f690acd73cf9fe631a6aa9f203a6529f
- [ok] owner: the owner at the block
    {"call": "0xd9822f2878edb457ec6d04ff3b2c8311136ea9ff", "fn": "owner()(address)", "is": "0x51a9ca901c0cb5c222d244b2ccb0ebfc5c9aba99"}
    found: 0x51a9ca901c0cb5c222d244b2ccb0ebfc5c9aba99
- [ok] ownernonce: the owner key has sent transactions
    {"nonce": "0x51a9ca901c0cb5c222d244b2ccb0ebfc5c9aba99", "is": 112}
    found: 112
- [ok] setter: the owner can replace the pass signer
    {"source": "0xd9822f2878edb457ec6d04ff3b2c8311136ea9ff", "file": "src/KeelNotes.sol", "lines": [116, 121], "has": "function setPassSigner(address signer) external onlyOwner {"}
    found: src/KeelNotes.sol lines 116-121: function setPassSigner(address signer) external onlyOwner { if (signer == address(0)) revert ZeroAddress(); address prev

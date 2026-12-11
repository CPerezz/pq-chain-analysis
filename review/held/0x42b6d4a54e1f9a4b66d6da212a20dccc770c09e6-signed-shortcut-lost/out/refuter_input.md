# The author proposes: not-affected

Every signed entry point of this token hands the signer's address and the full signature to one shared check: both EIP-3009 transfer authorisations, the cancellation and the permit. That check tries an ECDSA recovery first and, when it does not give the signer, asks the signer's account through ERC-1271 if the signer has code, accepting only the ERC-1271 magic value. A signature that is not 65 bytes, or one that recovers nothing, gives an error the code carries on from rather than a revert. On the code at the block, a transfer authorised by an account with code that answers the magic value goes through, and the same call is refused when the signer has no code or answers something else. So the signed path stays open to a holder whose account takes real code: what the change removes for such an account is the ECDSA recovery, and here the account's own answer is what decides. A holder whose account answers no ERC-1271 request is refused today as well.

# The author's checks, as run

- [ok] code: this address runs 9,894 bytes of contract code at the block
    {"code": "0x42b6d4a54e1f9a4b66d6da212a20dccc770c09e6", "is": "contract", "bytes": 9894}
    found: contract, 9,894 bytes
- [ok] signer-nocode: the account used in the test calls has no code at the block, so the code it sees is the test's
    {"code": "0x1111111111111111111111111111111111111111", "is": "empty"}
    found: empty, 0 bytes
- [ok] erc1271sel: the deployed code carries the ERC-1271 check's selector
    {"selector": "0x42b6d4a54e1f9a4b66d6da212a20dccc770c09e6", "fn": "isValidSignature(bytes32,bytes)"}
    found: 0x1626ba7e present
- [ok] verifier: a signer with code is not refused: the check goes on to ask it
    {"source": "0x42b6d4a54e1f9a4b66d6da212a20dccc770c09e6", "file": "contracts/src/tea/SignatureVerifier.sol", "lines": [8, 24], "has": "if (signer.code.length == 0) { return (false, recovered); }"}
    found: contracts/src/tea/SignatureVerifier.sol lines 8-24: function isValidSignature(address signer, bytes32 digest, bytes memory signature) internal view returns (bool valid, add
- [ok] verifier1271: the signer's account is asked with the full signature and only the magic value is accepted
    {"source": "0x42b6d4a54e1f9a4b66d6da212a20dccc770c09e6", "file": "contracts/src/tea/SignatureVerifier.sol", "lines": [19, 23], "has": "try IERC1271(signer).isValidSignature(digest, signature) returns (bytes4 magicValue) { return (magicValue == IERC1271.isValidSignature.selector, recovered); }"}
    found: contracts/src/tea/SignatureVerifier.sol lines 19-23: try IERC1271(signer).isValidSignature(digest, signature) returns (bytes4 magicValue) { return (magicValue == IERC1271.is
- [ok] ecdsa-len: a signature that is not 65 bytes gives an error, not a revert, so a long signature reaches the account
    {"source": "0x42b6d4a54e1f9a4b66d6da212a20dccc770c09e6", "file": "node_modules/@openzeppelin/contracts/utils/cryptography/ECDSA.sol", "lines": [55, 71], "has": "return (address(0), RecoverError.InvalidSignatureLength);"}
    found: ../node_modules/@openzeppelin/contracts/utils/cryptography/ECDSA.sol lines 55-71: function tryRecover(bytes32 hash, bytes memory signature) internal pure returns (address, RecoverError) { if (signature.
- [ok] ecdsa-zero: a recovery that gives nothing is an error the code handles, not a revert
    {"source": "0x42b6d4a54e1f9a4b66d6da212a20dccc770c09e6", "file": "node_modules/@openzeppelin/contracts/utils/cryptography/ECDSA.sol", "lines": [139, 142], "has": "address signer = ecrecover(hash, v, r, s); if (signer == address(0)) { return (address(0), RecoverError.InvalidSignature); }"}
    found: ../node_modules/@openzeppelin/contracts/utils/cryptography/ECDSA.sol lines 139-142: address signer = ecrecover(hash, v, r, s); if (signer == address(0)) { return (address(0), RecoverError.InvalidSignature
- [ok] sig-transfer: transferWithAuthorization hands the full signature to the shared check
    {"source": "0x42b6d4a54e1f9a4b66d6da212a20dccc770c09e6", "file": "contracts/src/tea/EIP3009WithERC1271.sol", "lines": [45, 55], "has": "_transferWithAuthorization(TRANSFER_WITH_AUTHORIZATION_TYPEHASH, from, to, value, validAfter, validBefore, nonce, signature);"}
    found: contracts/src/tea/EIP3009WithERC1271.sol lines 45-55: function transferWithAuthorization( address from, address to, uint256 value, uint256 validAfter, uint256 validBefore, by
- [ok] sig-receive: receiveWithAuthorization uses the same check
    {"source": "0x42b6d4a54e1f9a4b66d6da212a20dccc770c09e6", "file": "contracts/src/tea/EIP3009WithERC1271.sol", "lines": [71, 85], "has": "_transferWithAuthorization(RECEIVE_WITH_AUTHORIZATION_TYPEHASH, from, to, value, validAfter, validBefore, nonce, signature);"}
    found: contracts/src/tea/EIP3009WithERC1271.sol lines 71-85: function receiveWithAuthorization( address from, address to, uint256 value, uint256 validAfter, uint256 validBefore, byt
- [ok] sig-erc3009: the EIP-3009 path checks the signature against the named authorizer
    {"source": "0x42b6d4a54e1f9a4b66d6da212a20dccc770c09e6", "file": "contracts/src/tea/EIP3009WithERC1271.sol", "lines": [146, 158], "has": "(bool valid,) = SignatureVerifier.isValidSignature(from, digest, signature);"}
    found: contracts/src/tea/EIP3009WithERC1271.sol lines 146-158: _authorizationStates[from][nonce] = true; bytes32 digest = _hashTypedDataV4(keccak256(abi.encode(typehash, from, to, val
- [ok] sig-cancel: the cancellation checks the signature against the named authorizer
    {"source": "0x42b6d4a54e1f9a4b66d6da212a20dccc770c09e6", "file": "contracts/src/tea/EIP3009WithERC1271.sol", "lines": [105, 116], "has": "(bool valid,) = SignatureVerifier.isValidSignature(authorizer, digest, signature);"}
    found: contracts/src/tea/EIP3009WithERC1271.sol lines 105-116: _authorizationStates[authorizer][nonce] = true; bytes32 digest = _hashTypedDataV4(keccak256(abi.encode(CANCEL_AUTHORIZAT
- [ok] sig-permit: the permit checks the signature against the named owner
    {"source": "0x42b6d4a54e1f9a4b66d6da212a20dccc770c09e6", "file": "contracts/src/tea/HTEAXERC20.sol", "lines": [133, 141], "has": "(bool valid, address recovered) = SignatureVerifier.isValidSignature(owner, digest, signature);"}
    found: contracts/src/tea/HTEAXERC20.sol lines 133-141: uint256 currentNonce = _nonces[owner]++; bytes32 digest = _hashTypedDataV4(keccak256(abi.encode(PERMIT_TYPEHASH, owner, 
- [ok] call-1271: a transfer authorised by an account with code that answers the ERC-1271 check goes through
    {"call": "0x42b6d4a54e1f9a4b66d6da212a20dccc770c09e6", "fn": "transferWithAuthorization(address,address,uint256,uint256,uint256,bytes32,bytes)()", "args": ["0x1111111111111111111111111111111111111111", "0x2222222222222222222222222222222222222222", 0, 0, 115792089237316195423570985008687907853269984665640564039457584007913129639935, "0x00000000000000000000000000000000000000000000000000000000c0ffee01", "0x01"], "override": {"0x1111111111111111111111111111111111111111": {"code": "0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3"}}, "is": "0x"}
    found: 
- [ok] call-wrong: the same transfer is refused when the account's answer is not the magic value
    {"call": "0x42b6d4a54e1f9a4b66d6da212a20dccc770c09e6", "fn": "transferWithAuthorization(address,address,uint256,uint256,uint256,bytes32,bytes)()", "args": ["0x1111111111111111111111111111111111111111", "0x2222222222222222222222222222222222222222", 0, 0, 115792089237316195423570985008687907853269984665640564039457584007913129639935, "0x00000000000000000000000000000000000000000000000000000000c0ffee01", "0x01"], "override": {"0x1111111111111111111111111111111111111111": {"code": "0x7fdeadbeef0000000000000000000000000000000000000000000000000000000060005260206000f3"}}, "reverts_with": "0xa6acd333"}
    found: reverted (eth_call: {'code': 3, 'message': 'execution reverted', 'data': '0xa6acd333'})
- [ok] call-nocode: with no code at the signer the same transfer is refused, so the test code is what made it pass
    {"call": "0x42b6d4a54e1f9a4b66d6da212a20dccc770c09e6", "fn": "transferWithAuthorization(address,address,uint256,uint256,uint256,bytes32,bytes)()", "args": ["0x1111111111111111111111111111111111111111", "0x2222222222222222222222222222222222222222", 0, 0, 115792089237316195423570985008687907853269984665640564039457584007913129639935, "0x00000000000000000000000000000000000000000000000000000000c0ffee01", "0x01"], "reverts_with": "0xa6acd333"}
    found: reverted (eth_call: {'message': 'execution reverted', 'data': '0xa6acd333', 'code': 3})
- [ok] call-permit: the permit goes through for an owner whose account answers the ERC-1271 check
    {"call": "0x42b6d4a54e1f9a4b66d6da212a20dccc770c09e6", "fn": "permit(address,address,uint256,uint256,bytes)()", "args": ["0x1111111111111111111111111111111111111111", "0x2222222222222222222222222222222222222222", 0, 115792089237316195423570985008687907853269984665640564039457584007913129639935, "0x01"], "override": {"0x1111111111111111111111111111111111111111": {"code": "0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3"}}, "is": "0x"}
    found: 

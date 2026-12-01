# The author proposes: not-affected

This Safe proxy still runs the launchpad, with a setup pending. The setup's owner signatures are checked by CheckNSignatures, which asks an owner that signs with v = 0 through ERC-1271 instead of recovering it, so an owner whose account takes real code with ERC-1271 can still sign; a validator module named in the setup data is a second path that does not recover owners.

# The author's checks, as run

- [ok] singleton: the proxy's singleton is still the Safe7579Launchpad: the Safe has not been set up
    {"storage": "0x00f1d033343bc17f9672878ec97cd8c0eccf514a", "slot": "0x0", "is": "0x0000000000000000000000007579011ab74c46090561ea277ba79d510c6c00ff"}
    found: 0x0000000000000000000000007579011ab74c46090561ea277ba79d510c6c00ff
- [ok] inithash: a setup is pending: its InitData hash (owners, threshold, validators) is stored
    {"storage": "0x00f1d033343bc17f9672878ec97cd8c0eccf514a", "slot": "0x982e06ee6a56dfc0f1ac189a5d23506361ca0a3ce45a9c7b8d33d65d43746a24", "is": "0xad993e9508643ec77f94ccb405267c906e450a0dcb0bd5fb3bf1490430ee8f03"}
    found: 0xad993e9508643ec77f94ccb405267c906e450a0dcb0bd5fb3bf1490430ee8f03
- [ok] recover: the fallback validation checks the owners' signatures with CheckNSignatures
    {"source": "0x7579011ab74c46090561ea277ba79d510c6c00ff", "file": "node_modules/@rhinestone/safe7579/src/Safe7579Launchpad.sol", "line": 296, "has": "address[] memory signers = _hash.recoverNSignatures(signatures, safeSetupCallData.threshold);"}
    found: node_modules/@rhinestone/safe7579/src/Safe7579Launchpad.sol lines 296-296: address[] memory signers = _hash.recoverNSignatures(signatures, safeSetupCallData.threshold);
- [ok] module: a validator module installed by the setup data validates the operation instead, without the owner signature check
    {"source": "0x7579011ab74c46090561ea277ba79d510c6c00ff", "file": "node_modules/@rhinestone/safe7579/src/Safe7579Launchpad.sol", "lines": [257, 259], "has": "validationData = IValidator(validator).validateUserOp(userOp, userOpHash);"}
    found: node_modules/@rhinestone/safe7579/src/Safe7579Launchpad.sol lines 257-259: if (userOpValidatorInstalled) { // validate userOp with selected validation module. validationData = IValidator(validato
- [ok] v0: a signature with v = 0 is a contract signature
    {"source": "0x7579011ab74c46090561ea277ba79d510c6c00ff", "file": "node_modules/@rhinestone/checknsignatures/src/CheckNSignatures.sol", "line": 49, "has": "if (v == 0) {"}
    found: node_modules/@rhinestone/checknsignatures/src/CheckNSignatures.sol lines 49-49: if (v == 0) {
- [ok] v0signer: the signer address is taken from the signature, not recovered
    {"source": "0x7579011ab74c46090561ea277ba79d510c6c00ff", "file": "node_modules/@rhinestone/checknsignatures/src/CheckNSignatures.sol", "line": 53, "has": "_signer = address(uint160(uint256(r)));"}
    found: node_modules/@rhinestone/checknsignatures/src/CheckNSignatures.sol lines 53-53: _signer = address(uint160(uint256(r)));
- [ok] erc1271: that signer is asked through ERC-1271
    {"source": "0x7579011ab74c46090561ea277ba79d510c6c00ff", "file": "node_modules/@rhinestone/checknsignatures/src/CheckNSignatures.sol", "line": 89, "has": "ISignatureValidator(_signer).isValidSignature(dataHash, contractSignature)"}
    found: node_modules/@rhinestone/checknsignatures/src/CheckNSignatures.sol lines 89-89: ISignatureValidator(_signer).isValidSignature(dataHash, contractSignature)

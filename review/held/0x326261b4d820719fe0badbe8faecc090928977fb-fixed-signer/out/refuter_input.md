# The author proposes: not-affected

The planner fixes no signer: the authority is read from each call's input, and OpenZeppelin's SignatureChecker recovers with ECDSA only when the authority has no code; an authority whose account takes real code is asked through ERC-1271 instead.

# The author's checks, as run

- [ok] auth: the authority comes from the call's input, not from storage or a constant
    {"source": "0x326261b4d820719fe0badbe8faecc090928977fb", "file": "src/planners/AuthorityPlanner.sol", "line": 52, "has": "address authority = address(bytes20(input[:20]));"}
    found: src/planners/AuthorityPlanner.sol lines 52-52: address authority = address(bytes20(input[:20]));
- [ok] check: the plan signature is checked with SignatureChecker
    {"source": "0x326261b4d820719fe0badbe8faecc090928977fb", "file": "src/planners/AuthorityPlanner.sol", "line": 60, "has": "SignatureChecker.isValidSignatureNow(authority, d, signature)"}
    found: src/planners/AuthorityPlanner.sol lines 60-60: if (!SignatureChecker.isValidSignatureNow(authority, d, signature)) {
- [ok] nocode: ECDSA is used only when the authority has no code
    {"source": "0x326261b4d820719fe0badbe8faecc090928977fb", "file": "lib/openzeppelin-contracts/contracts/utils/cryptography/SignatureChecker.sol", "lines": [23, 25], "has": "if (signer.code.length == 0) {"}
    found: lib/openzeppelin-contracts/contracts/utils/cryptography/SignatureChecker.sol lines 23-25: if (signer.code.length == 0) { (address recovered, ECDSA.RecoverError err, ) = ECDSA.tryRecover(hash, signature); return
- [ok] erc1271: an authority with code is asked through ERC-1271
    {"source": "0x326261b4d820719fe0badbe8faecc090928977fb", "file": "lib/openzeppelin-contracts/contracts/utils/cryptography/SignatureChecker.sol", "line": 27, "has": "return isValidERC1271SignatureNow(signer, hash, signature);"}
    found: lib/openzeppelin-contracts/contracts/utils/cryptography/SignatureChecker.sol lines 27-27: return isValidERC1271SignatureNow(signer, hash, signature);
- [ok] call1271: the ERC-1271 call passes the full signature
    {"source": "0x326261b4d820719fe0badbe8faecc090928977fb", "file": "lib/openzeppelin-contracts/contracts/utils/cryptography/SignatureChecker.sol", "lines": [43, 44], "has": "abi.encodeCall(IERC1271.isValidSignature, (hash, signature))"}
    found: lib/openzeppelin-contracts/contracts/utils/cryptography/SignatureChecker.sol lines 43-44: (bool success, bytes memory result) = signer.staticcall( abi.encodeCall(IERC1271.isValidSignature, (hash, signature))

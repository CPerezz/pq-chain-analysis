# The author proposes: not-affected

This address is a library. Its mint function checks the signature against a signer address the calling contract passes in, and the code refuses state-changing calls that are not delegate calls from that contract. The key and the funds belong to the callers, which are separate addresses with their own findings. Nothing called this address in the 90 days to the block.

# The author's checks, as run

- [ok] guard: the code compares its running address with its own address: the Solidity library guard against direct calls
    {"bytecode": "0xbe44d672aacc9d87c636e5eedbb7d2e957fe1e25", "has": "307f000000000000000000000000be44d672aacc9d87c636e5eedbb7d2e957fe1e2514"}
    found: present in 4,931 bytes
- [ok] param: mintFixedSaleToken takes the signer as an argument from the caller
    {"source": "0xbe44d672aacc9d87c636e5eedbb7d2e957fe1e25", "file": "src/lib/AttributeFixedSaleLib.sol", "line": 143, "has": "address signerAddress,"}
    found: src/lib/AttributeFixedSaleLib.sol lines 143-143: address signerAddress,
- [ok] pass: that argument is the address the signature must match
    {"source": "0xbe44d672aacc9d87c636e5eedbb7d2e957fe1e25", "file": "src/lib/AttributeFixedSaleLib.sol", "lines": [167, 168], "has": "signerAddress, tokenId, quantity, eligibleDePunkTokenId, ticketId, totalPrice, deadline, signature"}
    found: src/lib/AttributeFixedSaleLib.sol lines 167-168: _verifyFixedSaleSignature( signerAddress, tokenId, quantity, eligibleDePunkTokenId, ticketId, totalPrice, deadline, sign
- [ok] recover: the recovery is compared with the passed-in signer
    {"source": "0xbe44d672aacc9d87c636e5eedbb7d2e957fe1e25", "file": "src/lib/AttributeFixedSaleLib.sol", "line": 355, "has": "if (_recoverSigner(ethSignedMessageHash, signature) != signerAddress) revert InvalidFixedSaleSignature();"}
    found: src/lib/AttributeFixedSaleLib.sol lines 355-355: if (_recoverSigner(ethSignedMessageHash, signature) != signerAddress) revert InvalidFixedSaleSignature();

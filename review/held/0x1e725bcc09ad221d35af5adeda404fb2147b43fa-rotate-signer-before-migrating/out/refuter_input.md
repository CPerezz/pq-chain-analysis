# The author proposes: not-affected

The signed mints are the only path that checks a signer, and they can never mint again: totalSupply is 999 at the block, equal to the constant MAX_NUM_TOKENS, _processMint reverts any mint above it, totalSupply is written only there and only grows, and the contract is not upgradeable. A changeable signer set therefore guards nothing that can still happen; whatever the owner sets (signers, mint windows), no token can be minted.

# The author's checks, as run

- [ok] supply: 999 tokens are minted at the block
    {"call": "0x1e725bcc09ad221d35af5adeda404fb2147b43fa", "fn": "totalSupply()(uint32)", "is": "999"}
    found: 999
- [ok] max: the cap is a constant of 999 tokens
    {"source": "0x1e725bcc09ad221d35af5adeda404fb2147b43fa", "file": "contracts/collections/Koripo/Koripo.sol", "line": 47, "has": "uint32 public constant MAX_NUM_TOKENS = 999;"}
    found: contracts/collections/Koripo/Koripo.sol lines 47-47: uint32 public constant MAX_NUM_TOKENS = 999;
- [ok] cap: every mint reverts once totalSupply plus the requested number exceeds the cap
    {"source": "0x1e725bcc09ad221d35af5adeda404fb2147b43fa", "file": "contracts/collections/Koripo/Koripo.sol", "lines": [299, 302], "has": "if (nextTokenId + num > MAX_NUM_TOKENS)"}
    found: contracts/collections/Koripo/Koripo.sol lines 299-302: uint32 nextTokenId = totalSupply; if (nextTokenId + num > MAX_NUM_TOKENS) revert InsufficientTokensRemanining();
- [ok] write: the only write to totalSupply, after minting, so it never decreases
    {"source": "0x1e725bcc09ad221d35af5adeda404fb2147b43fa", "file": "contracts/collections/Koripo/Koripo.sol", "line": 309, "has": "totalSupply = nextTokenId;"}
    found: contracts/collections/Koripo/Koripo.sol lines 309-309: totalSupply = nextTokenId;
- [ok] loop: the only mint in the contract; a request of zero tokens mints nothing
    {"source": "0x1e725bcc09ad221d35af5adeda404fb2147b43fa", "file": "contracts/collections/Koripo/Koripo.sol", "lines": [304, 305], "has": "ERC721._safeMint(to, nextTokenId);"}
    found: contracts/collections/Koripo/Koripo.sol lines 304-305: for (uint256 i = 0; i < num; i++) { ERC721._safeMint(to, nextTokenId);
- [ok] early: early access remaining is at most 606 minus 999, which reverts on underflow
    {"source": "0x1e725bcc09ad221d35af5adeda404fb2147b43fa", "file": "contracts/collections/Koripo/Koripo.sol", "line": 242, "has": "return maxMints - totalSupply;"}
    found: contracts/collections/Koripo/Koripo.sol lines 242-242: return maxMints - totalSupply;
- [ok] signed: the signature check sits in _mintSigned, followed by payment and _processMint
    {"source": "0x1e725bcc09ad221d35af5adeda404fb2147b43fa", "file": "contracts/collections/Koripo/Koripo.sol", "lines": [200, 204], "has": "signers.requireValidSignature(message, signature);"}
    found: contracts/collections/Koripo/Koripo.sol lines 200-204: signers.requireValidSignature(message, signature); numMintedFrom[message] += num; _processPayment(); _processMint(to, nu
- [ok] recover: the recovered address is matched against the stored signer set
    {"source": "0x1e725bcc09ad221d35af5adeda404fb2147b43fa", "file": "@divergencetech/ethier/contracts/crypto/SignatureChecker.sol", "line": 78, "has": "return signers.contains(ECDSA.recover(message, signature));"}
    found: @divergencetech/ethier/contracts/crypto/SignatureChecker.sol lines 78-78: return signers.contains(ECDSA.recover(message, signature));
- [ok] nocode: no EIP-1967 implementation slot: the address runs its own code and is not a proxy
    {"storage": "0x1e725bcc09ad221d35af5adeda404fb2147b43fa", "slot": "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc", "is": "0x0000000000000000000000000000000000000000000000000000000000000000"}
    found: 0x0000000000000000000000000000000000000000000000000000000000000000

# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
Via Early User mints stop if its signer key moves to real code

Contract: ViaEarlyUser 0x34f08f2a3f4a86531e9c4139fde571a62689afec
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0, users' funds
Activity: 36 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0x34f08f2a3f4a86531e9c4139fde571a62689afec#code)

Why this severity: Breaks only if the signer key's account takes real code; the owner can install a new signer first.

What happens: This NFT contract mints one token to a caller who shows a mint permit signed with ECDSA by its stored signer key. If that key's account takes real code, new permits stop working; an EIP-7702 delegation keeps working. It has minted 28,233 tokens, none since 2022.

What the team can do: Install a new signer key with setSigner before the current signer's account takes real code.

Evidence:
- [mint](https://etherscan.io/address/0x34f08f2a3f4a86531e9c4139fde571a62689afec#code) recovers the permit's signer with ECDSA and requires it to be the stored signer or the previous one.
- The [owner](https://etherscan.io/address/0x1a27cdf069f2e8cc5b77b72bea43851086af5d83) can replace the signer with setSigner.

# Sentences of What happens

- what-1: This NFT contract mints one token to a caller who shows a mint permit signed with ECDSA by its stored signer key.  (checks: mint, recover, compare, tomsg)
- what-2: If that key's account takes real code, new permits stop working; an EIP-7702 delegation keeps working.  (checks: recover, compare)
- what-3: It has minted 28,233 tokens, none since 2022.  (checks: supply, supply-2022)

# Other parts and their checks

- evidence-1: checks mint, recover, compare
- evidence-2: checks setsigner, onlyowner, owner, owner-live
- justification: checks compare, setsigner, owner, owner-live
- action: checks setsigner, owner, owner-live
- whose (users): checks mint, tomsg
- pattern PQ-17, severity INFORMATIONAL, impact liveness, evidence level source

# The author's checks, as run

- [ok] mint: mint checks the permit signature before minting
    {"source": "0x34f08f2a3f4a86531e9c4139fde571a62689afec", "file": "contracts/merged/ViaEarlyUser.sol", "lines": [1519, 1521], "has": "_checkSignature(signature, expiry);"}
    found: contracts/merged/ViaEarlyUser.sol lines 1519-1521: function mint(bytes memory signature, uint256 expiry) external { _checkSignature(signature, expiry); require(!hasMinted[
- [ok] tomsg: the token goes to the caller
    {"source": "0x34f08f2a3f4a86531e9c4139fde571a62689afec", "file": "contracts/merged/ViaEarlyUser.sol", "line": 1525, "has": "_mint(msg.sender, tokenId);"}
    found: contracts/merged/ViaEarlyUser.sol lines 1525-1525: _mint(msg.sender, tokenId);
- [ok] recover: the permit's signer is recovered with ECDSA
    {"source": "0x34f08f2a3f4a86531e9c4139fde571a62689afec", "file": "contracts/merged/ViaEarlyUser.sol", "line": 1571, "has": "address realSigner = ECDSA.recover(digest, signature);"}
    found: contracts/merged/ViaEarlyUser.sol lines 1571-1571: address realSigner = ECDSA.recover(digest, signature);
- [ok] compare: the recovered address must be the stored signer or the previous one
    {"source": "0x34f08f2a3f4a86531e9c4139fde571a62689afec", "file": "contracts/merged/ViaEarlyUser.sol", "line": 1573, "has": "realSigner == signer || realSigner == oldSigner,"}
    found: contracts/merged/ViaEarlyUser.sol lines 1573-1573: realSigner == signer || realSigner == oldSigner,
- [ok] setsigner: the owner can set a new signer
    {"source": "0x34f08f2a3f4a86531e9c4139fde571a62689afec", "file": "contracts/merged/ViaEarlyUser.sol", "lines": [1532, 1534], "has": "function setSigner(address signer_) external onlyOwner {"}
    found: contracts/merged/ViaEarlyUser.sol lines 1532-1534: function setSigner(address signer_) external onlyOwner { oldSigner = signer; signer = signer_;
- [ok] onlyowner: onlyOwner admits only the owner
    {"source": "0x34f08f2a3f4a86531e9c4139fde571a62689afec", "file": "contracts/merged/ViaEarlyUser.sol", "line": 1184, "has": "require(owner() == _msgSender(), \"Ownable: caller is not the owner\");"}
    found: contracts/merged/ViaEarlyUser.sol lines 1184-1184: require(owner() == _msgSender(), "Ownable: caller is not the owner");
- [ok] owner: the owner at the block
    {"call": "0x34f08f2a3f4a86531e9c4139fde571a62689afec", "fn": "owner()(address)", "is": "0x1a27cdf069f2e8cc5b77b72bea43851086af5d83"}
    found: 0x1a27cdf069f2e8cc5b77b72bea43851086af5d83
- [ok] owner-live: the owner is an account that has sent 155 transactions
    {"nonce": "0x1a27cdf069f2e8cc5b77b72bea43851086af5d83", "is": 155}
    found: 155
- [ok] signer: the stored signer key at the block
    {"call": "0x34f08f2a3f4a86531e9c4139fde571a62689afec", "fn": "signer()(address)", "is": "0xfa00077fdd35858f32861a0d9ea36cc2f374588a"}
    found: 0xfa00077fdd35858f32861a0d9ea36cc2f374588a
- [ok] signer-code: the signer account has no code at the block
    {"code": "0xfa00077fdd35858f32861a0d9ea36cc2f374588a", "is": "empty"}
    found: empty, 0 bytes
- [ok] oldsigner: no previous signer is set
    {"call": "0x34f08f2a3f4a86531e9c4139fde571a62689afec", "fn": "oldSigner()(address)", "is": "0x0000000000000000000000000000000000000000"}
    found: 0x0000000000000000000000000000000000000000
- [ok] supply: 28,233 tokens minted by the block
    {"call": "0x34f08f2a3f4a86531e9c4139fde571a62689afec", "fn": "lastTokenId()(uint256)", "is": 28233}
    found: 28233
- [ok] supply-2022: the same count at block 15,428,822 (2022): no mint since
    {"call": "0x34f08f2a3f4a86531e9c4139fde571a62689afec", "fn": "lastTokenId()(uint256)", "is": 28233, "at": 15428822}
    found: 28233

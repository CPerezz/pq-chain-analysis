# The author proposes: not-affected

The fixed signer only approves mints, and minting is closed for good: all 1,000 tokens are minted, both mint functions require the supply plus the quantity to stay within 1,000, a zero quantity reverts, and no public function burns tokens.

# The author's checks, as run

- [ok] recover: the recovered address is compared with a constant signer
    {"source": "0xec003381a709becf146037c0999ab5ffcfee1369", "file": "LostObjects.sol", "line": 104, "has": "return _signerAddress == ECDSA.recover(hash, signature);"}
    found: LostObjects.sol lines 104-104: return _signerAddress == ECDSA.recover(hash, signature);
- [ok] claim-cap: claimMint stops at the collection size
    {"source": "0xec003381a709becf146037c0999ab5ffcfee1369", "file": "LostObjects.sol", "line": 55, "has": "require(totalSupply() + quantity <= COLLECTION_SIZE"}
    found: LostObjects.sol lines 55-55: require(totalSupply() + quantity <= COLLECTION_SIZE, "Reached max supply");
- [ok] sale-cap: saleMint stops at the collection size
    {"source": "0xec003381a709becf146037c0999ab5ffcfee1369", "file": "LostObjects.sol", "line": 73, "has": "require(totalSupply() + quantity <= COLLECTION_SIZE"}
    found: LostObjects.sol lines 73-73: require(totalSupply() + quantity <= COLLECTION_SIZE, "Reached max supply");
- [ok] zero: a zero-quantity mint reverts
    {"source": "0xec003381a709becf146037c0999ab5ffcfee1369", "file": "ERC721A.sol", "line": 737, "has": "if (quantity == 0) revert MintZeroQuantity();"}
    found: ERC721A.sol lines 737-737: if (quantity == 0) revert MintZeroQuantity();
- [ok] supply: all tokens are minted
    {"call": "0xec003381a709becf146037c0999ab5ffcfee1369", "fn": "totalSupply()(uint256)", "is": "1000"}
    found: 1000
- [ok] size: the collection size is 1,000
    {"call": "0xec003381a709becf146037c0999ab5ffcfee1369", "fn": "COLLECTION_SIZE()(uint16)", "is": "1000"}
    found: 1000

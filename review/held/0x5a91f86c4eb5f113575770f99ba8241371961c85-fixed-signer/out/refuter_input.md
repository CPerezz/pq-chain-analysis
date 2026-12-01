# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
The Everyones whitelist mint stops once its constant signer takes real code

Contract: TheEveryones 0x5a91f86c4eb5f113575770f99ba8241371961c85
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0
Activity: 15 transactions in 90 days
Upgradeable: not established
Code: verified (https://etherscan.io/address/0x5a91f86c4eb5f113575770f99ba8241371961c85#code)

Why this severity: The whitelist route needs a constant signer, but mintNFT is the same mint at the same price with no signature.

What happens: whitelistMintNFT checks an ECDSA signature by a fixed signer; code there reverts the signed path. An EIP-7702 delegation keeps working. mintNFT is the same mint at the same price with no signature, so buyers keep it. Sold out; the owner can raise maxSupply.

What the team can do: Point whitelist buyers to mintNFT, which needs no signature, before the signer account takes real code.

Evidence:
- [isWhitelisted](https://etherscan.io/address/0x5a91f86c4eb5f113575770f99ba8241371961c85#code) compares the recovered address with the constant WHITELIST_SIGNER.

# Sentences of What happens

- what-1: whitelistMintNFT checks an ECDSA signature by a fixed signer; code there reverts the signed path. An EIP-7702 delegation keeps working.  (checks: const, cmp, wl)
- what-2: mintNFT is the same mint at the same price with no signature, so buyers keep it. Sold out; the owner can raise maxSupply.  (checks: price-wl, price-pub, pub, supply, max, setmax, owner, owner-eoa)

# Other parts and their checks

- evidence-1: checks const, cmp
- justification: checks const, cmp, price-wl, price-pub
- action: checks const, pub
- pattern PQ-17, severity INFORMATIONAL, impact liveness, evidence level source

# The author's checks, as run

- [ok] const: the signer is a constant
    {"source": "0x5a91f86c4eb5f113575770f99ba8241371961c85", "file": "contracts/TheEveryones.sol", "line": 47, "has": "address public constant WHITELIST_SIGNER = 0x9Ae97e577C40AE33443917828E4485C6c3894741;"}
    found: contracts/TheEveryones.sol lines 47-47: address public constant WHITELIST_SIGNER = 0x9Ae97e577C40AE33443917828E4485C6c3894741;
- [ok] cmp: the recovered address must equal the constant
    {"source": "0x5a91f86c4eb5f113575770f99ba8241371961c85", "file": "contracts/TheEveryones.sol", "line": 85, "has": "return recoverSigner(ethSignedMessageHash, signature) == WHITELIST_SIGNER;"}
    found: contracts/TheEveryones.sol lines 85-85: return recoverSigner(ethSignedMessageHash, signature) == WHITELIST_SIGNER;
- [ok] wl: whitelistMintNFT requires the signature
    {"source": "0x5a91f86c4eb5f113575770f99ba8241371961c85", "file": "contracts/TheEveryones.sol", "line": 126, "has": "require(isWhitelisted(msg.sender, signature), \"Address not whitelisted\");"}
    found: contracts/TheEveryones.sol lines 126-126: require(isWhitelisted(msg.sender, signature), "Address not whitelisted");
- [ok] wl-gate: whitelistMintNFT's only time check is the sale start, not disableWhitelistTimestamp
    {"source": "0x5a91f86c4eb5f113575770f99ba8241371961c85", "file": "contracts/TheEveryones.sol", "line": 119, "has": "require(block.timestamp > SALE_START_TIMESTAMP, \"Sale has not started\");"}
    found: contracts/TheEveryones.sol lines 119-119: require(block.timestamp > SALE_START_TIMESTAMP, "Sale has not started");
- [ok] pub: a public mint needs no signature
    {"source": "0x5a91f86c4eb5f113575770f99ba8241371961c85", "file": "contracts/TheEveryones.sol", "line": 103, "has": "function mintNFT(uint256 numberOfNfts) public payable nonReentrant {"}
    found: contracts/TheEveryones.sol lines 103-103: function mintNFT(uint256 numberOfNfts) public payable nonReentrant {
- [ok] mint-gate: disableWhitelistTimestamp gates only mintNFT's own start, not the whitelist route
    {"source": "0x5a91f86c4eb5f113575770f99ba8241371961c85", "file": "contracts/TheEveryones.sol", "line": 104, "has": "require(block.timestamp > disableWhitelistTimestamp, \"Public Sale has not started\");"}
    found: contracts/TheEveryones.sol lines 104-104: require(block.timestamp > disableWhitelistTimestamp, "Public Sale has not started");
- [ok] price-wl: whitelistMintNFT prices off the shared `price` variable
    {"source": "0x5a91f86c4eb5f113575770f99ba8241371961c85", "file": "contracts/TheEveryones.sol", "line": 124, "has": "require(msg.value >= price * numberOfNfts, \"Not Enough ETH\");"}
    found: contracts/TheEveryones.sol lines 124-124: require(msg.value >= price * numberOfNfts, "Not Enough ETH");
- [ok] price-pub: mintNFT prices off the same `price` variable, same check
    {"source": "0x5a91f86c4eb5f113575770f99ba8241371961c85", "file": "contracts/TheEveryones.sol", "line": 109, "has": "require(msg.value >= price * numberOfNfts, \"Not Enough ETH\");"}
    found: contracts/TheEveryones.sol lines 109-109: require(msg.value >= price * numberOfNfts, "Not Enough ETH");
- [ok] setmax: the owner can change the supply cap
    {"source": "0x5a91f86c4eb5f113575770f99ba8241371961c85", "file": "contracts/TheEveryones.sol", "line": 172, "has": "function setmaxSupply(uint256 _newMaxSupply) public onlyOwner {"}
    found: contracts/TheEveryones.sol lines 172-172: function setmaxSupply(uint256 _newMaxSupply) public onlyOwner {
- [ok] supply: 2,500 tokens are minted
    {"call": "0x5a91f86c4eb5f113575770f99ba8241371961c85", "fn": "totalSupply()(uint256)", "is": "2500"}
    found: 2500
- [ok] max: the cap is 2,500
    {"call": "0x5a91f86c4eb5f113575770f99ba8241371961c85", "fn": "maxSupply()(uint256)", "is": "2500"}
    found: 2500
- [ok] owner: the owner
    {"call": "0x5a91f86c4eb5f113575770f99ba8241371961c85", "fn": "owner()(address)", "is": "0xb2c7c59fb26932a673993a85d0fa66c6298f8f01"}
    found: 0xb2c7c59fb26932a673993a85d0fa66c6298f8f01
- [ok] owner-eoa: the owner is a used account
    {"nonce": "0xb2c7c59fb26932a673993a85d0fa66c6298f8f01", "is": "872"}
    found: 872

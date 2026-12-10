# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
NVDA price adapter stops updating if three RedStone signers take real code

Contract: RedstoneCoreOracle 0xfb8f044995655fef33a49f3ff39ca33e5eefc14a · project euler
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0 (this address)
Activity: not established
Upgradeable: no
Code: verified (https://etherscan.io/address/0xfb8f044995655fef33a49f3ff39ca33e5eefc14a#code)

Why this severity: Breaks only if three of five fixed signer keys move to real code; then only a new deployment restores prices.

What happens: This Euler adapter prices NVIDIA (Ondo Tokenized) in USD from RedStone data that three of five signer keys fixed in its code must sign. If three of them move to real code, price updates fail. It has never stored a price, so it gives none today.

What the team can do: Deploy a new adapter with RedStone's current signer keys before three of these five keys move to real code.

Evidence:
- The [verified source](https://etherscan.io/address/0xfb8f044995655fef33a49f3ff39ca33e5eefc14a#code) recovers each package's signer with ECDSA, accepts only five fixed addresses and needs three of them.
- Its stored price and timestamp are zero, so [quotes](https://etherscan.io/address/0xfb8f044995655fef33a49f3ff39ca33e5eefc14a#readContract) revert as stale until someone posts signed data.

# Sentences of What happens

- what-1: This Euler adapter prices NVIDIA (Ondo Tokenized) in USD from RedStone data that three of five signer keys fixed in its code must sign.  (checks: author, base, basename, quote, signers, threshold, recover, count)
- what-2: If three of them move to real code, price updates fail. It has never stored a price, so it gives none today.  (checks: insufficient, cache, stale)

# Other parts and their checks

- evidence-1: checks recover, signers, threshold, count
- evidence-2: checks cache, stale, update
- justification: checks signers, threshold, recover, insufficient, s0, s1, s2, s3, s4
- action: checks signers, service, author
- pattern PQ-17, severity INFORMATIONAL, impact liveness, evidence level source
- facts the author states beside the tool's: {"project": "euler"}

# The author's checks, as run

- [ok] author: the adapter is written by Euler Labs and inherits RedStone's primary-prod consumer
    {"source": "0xfb8f044995655fef33a49f3ff39ca33e5eefc14a", "file": "dependencies/euler-price-oracle-1/src/adapter/redstone/RedstoneCoreOracle.sol", "lines": [10, 14], "has": "@author Euler Labs"}
    found: dependencies/euler-price-oracle-1/src/adapter/redstone/RedstoneCoreOracle.sol lines 10-14: /// @title RedstoneCoreOracle /// @custom:security-contact security@euler.xyz /// @author Euler Labs (https://www.eulerl
- [ok] service: the signed data comes from RedStone's primary-prod data service
    {"source": "0xfb8f044995655fef33a49f3ff39ca33e5eefc14a", "file": "dependencies/euler-price-oracle-1/dependencies/@redstone-finance-evm-connector-0.8.0/contracts/data-services/PrimaryProdDataServiceConsumerBase.sol", "line": 9, "has": "return \"redstone-primary-prod\";"}
    found: dependencies/euler-price-oracle-1/dependencies/@redstone-finance-evm-connector-0.8.0/contracts/data-services/PrimaryProdDataServiceConsumerBase.sol lines 9-9: return "redstone-primary-prod";
- [ok] signers: five signer addresses are constants in the code; any other recovered address reverts
    {"source": "0xfb8f044995655fef33a49f3ff39ca33e5eefc14a", "file": "dependencies/euler-price-oracle-1/dependencies/@redstone-finance-evm-connector-0.8.0/contracts/data-services/PrimaryProdDataServiceConsumerBase.sol", "lines": [16, 31], "has": "revert SignerNotAuthorised(signerAddress);"}
    found: dependencies/euler-price-oracle-1/dependencies/@redstone-finance-evm-connector-0.8.0/contracts/data-services/PrimaryProdDataServiceConsumerBase.sol lines 16-31: function getAuthorisedSignerIndex( address signerAddress ) public view virtual override returns (uint8) { if (signerAddr
- [ok] threshold: three distinct authorised signers are needed
    {"call": "0xfb8f044995655fef33a49f3ff39ca33e5eefc14a", "fn": "getUniqueSignersThreshold()(uint8)", "is": "3"}
    found: 3
- [ok] recover: each data package's signer is recovered with ecrecover only
    {"source": "0xfb8f044995655fef33a49f3ff39ca33e5eefc14a", "file": "dependencies/euler-price-oracle-1/dependencies/@redstone-finance-evm-connector-0.8.0/contracts/libs/SignatureLib.sol", "line": 27, "has": "signerAddress = ecrecover(signedHash, v, r, s);"}
    found: dependencies/euler-price-oracle-1/dependencies/@redstone-finance-evm-connector-0.8.0/contracts/libs/SignatureLib.sol lines 27-27: signerAddress = ecrecover(signedHash, v, r, s);
- [ok] count: the recovered address is mapped through the fixed list
    {"source": "0xfb8f044995655fef33a49f3ff39ca33e5eefc14a", "file": "dependencies/euler-price-oracle-1/dependencies/@redstone-finance-evm-connector-0.8.0/contracts/core/RedstoneConsumerBase.sol", "lines": [238, 242], "has": "signerIndex = getAuthorisedSignerIndex(signerAddress);"}
    found: dependencies/euler-price-oracle-1/dependencies/@redstone-finance-evm-connector-0.8.0/contracts/core/RedstoneConsumerBase.sol lines 238-242: signerAddress = SignatureLib.recoverSignerAddress( signedHash, calldataNegativeOffset + SIG_BS ); signerIndex = getAutho
- [ok] insufficient: the update reverts with fewer than the threshold of distinct signers
    {"source": "0xfb8f044995655fef33a49f3ff39ca33e5eefc14a", "file": "dependencies/euler-price-oracle-1/dependencies/@redstone-finance-evm-connector-0.8.0/contracts/core/RedstoneConsumerBase.sol", "lines": [317, 321], "has": "revert InsufficientNumberOfUniqueSigners("}
    found: dependencies/euler-price-oracle-1/dependencies/@redstone-finance-evm-connector-0.8.0/contracts/core/RedstoneConsumerBase.sol lines 317-321: if (uniqueSignerCountForDataFeedIds[dataFeedIndex] < uniqueSignersThreshold) { revert InsufficientNumberOfUniqueSigners(
- [ok] base: the base asset
    {"call": "0xfb8f044995655fef33a49f3ff39ca33e5eefc14a", "fn": "base()(address)", "is": "0x2D1F7226Bd1F780AF6B9A49DCC0aE00E8Df4bDEE"}
    found: 0x2d1f7226bd1f780af6b9a49dcc0ae00e8df4bdee
- [ok] basename: the base asset is NVIDIA (Ondo Tokenized)
    {"call": "0x2d1f7226bd1f780af6b9a49dcc0ae00e8df4bdee", "fn": "name()(string)", "is": "NVIDIA (Ondo Tokenized)"}
    found: NVIDIA (Ondo Tokenized)
- [ok] quote: the quote is USD (ISO 4217 code 840)
    {"call": "0xfb8f044995655fef33a49f3ff39ca33e5eefc14a", "fn": "quote()(address)", "is": "0x0000000000000000000000000000000000000348"}
    found: 0x0000000000000000000000000000000000000348
- [ok] cache: no price and no timestamp have ever been stored
    {"call": "0xfb8f044995655fef33a49f3ff39ca33e5eefc14a", "fn": "cache()(uint208,uint48)", "is": [0, 0]}
    found: 0, 0
- [ok] stale: quotes revert when the stored timestamp is older than maxStaleness
    {"source": "0xfb8f044995655fef33a49f3ff39ca33e5eefc14a", "file": "dependencies/euler-price-oracle-1/src/adapter/redstone/RedstoneCoreOracle.sol", "lines": [121, 127], "has": "revert Errors.PriceOracle_TooStale(priceStaleness, maxStaleness);"}
    found: dependencies/euler-price-oracle-1/src/adapter/redstone/RedstoneCoreOracle.sol lines 121-127: Cache memory _cache = cache; if (block.timestamp > _cache.priceTimestamp) { // No need to check price timestamps in the 
- [ok] update: anyone can post signed RedStone data through updatePrice
    {"source": "0xfb8f044995655fef33a49f3ff39ca33e5eefc14a", "file": "dependencies/euler-price-oracle-1/src/adapter/redstone/RedstoneCoreOracle.sol", "line": 78, "has": "function updatePrice(uint48 timestamp) external {"}
    found: dependencies/euler-price-oracle-1/src/adapter/redstone/RedstoneCoreOracle.sol lines 78-78: function updatePrice(uint48 timestamp) external {
- [ok] s0: signer 0 has no code
    {"code": "0x8bb8f32df04c8b654987daaed53d6b6091e3b774", "is": "empty"}
    found: empty, 0 bytes
- [ok] s1: signer 1 has no code
    {"code": "0xdeb22f54738d54976c4c0fe5ce6d408e40d88499", "is": "empty"}
    found: empty, 0 bytes
- [ok] s2: signer 2 has no code
    {"code": "0x51ce04be4b3e32572c4ec9135221d0691ba7d202", "is": "empty"}
    found: empty, 0 bytes
- [ok] s3: signer 3 has no code
    {"code": "0xdd682daec5a90dd295d14da4b0bec9281017b5be", "is": "empty"}
    found: empty, 0 bytes
- [ok] s4: signer 4 has no code
    {"code": "0x9c5ae89c4af6aa32ce58588dbaf90d18a855b6de", "is": "empty"}
    found: empty, 0 bytes

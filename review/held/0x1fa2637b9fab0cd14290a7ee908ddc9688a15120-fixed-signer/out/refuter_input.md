# The author proposes: not-affected

This Gearbox price feed compressor never recovers a signature. Its RedStone support is a separate serializer contract, created when the compressor was deployed, that only reads a RedStone feed's signer list, threshold and last price through view calls. The compressor has no price update function of its own.

# The author's checks, as run

- [ok] serreads: the serializer only reads the feed's signer addresses through getters
    {"source": "0x1fa2637b9fab0cd14290a7ee908ddc9688a15120", "file": "contracts/serializers/oracles/RedstonePriceFeedSerializer.sol", "lines": [13, 24], "has": "pf.signerAddress0(),"}
    found: contracts/serializers/oracles/RedstonePriceFeedSerializer.sol lines 13-24: address[10] memory signers = [ pf.signerAddress0(), pf.signerAddress1(), pf.signerAddress2(), pf.signerAddress3(), pf.si
- [ok] isview: the serializer is a view function that verifies nothing
    {"source": "0x1fa2637b9fab0cd14290a7ee908ddc9688a15120", "file": "contracts/serializers/oracles/RedstonePriceFeedSerializer.sol", "line": 10, "has": "function serialize(address priceFeed) external view override returns (bytes memory) {"}
    found: contracts/serializers/oracles/RedstonePriceFeedSerializer.sol lines 10-10: function serialize(address priceFeed) external view override returns (bytes memory) {
- [ok] sernew: the RedStone serializer is a separate contract created in the constructor
    {"source": "0x1fa2637b9fab0cd14290a7ee908ddc9688a15120", "file": "contracts/compressors/PriceFeedCompressor.sol", "line": 66, "has": "serializers[\"PRICE_FEED::REDSTONE\"] = address(new RedstonePriceFeedSerializer());"}
    found: contracts/compressors/PriceFeedCompressor.sol lines 66-66: serializers["PRICE_FEED::REDSTONE"] = address(new RedstonePriceFeedSerializer());
- [ok] noupdate: the compressor has no RedStone price update entry point
    {"selector": "0x1fa2637b9fab0cd14290a7ee908ddc9688a15120", "fn": "updatePrice(bytes)", "absent": true}
    found: 0x8736ec47 absent

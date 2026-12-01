# The author proposes: not-affected

The only function that checks the fixed signer is mint, and mint reverts once the sale has ended. The end time is a constant in the code, it passed in January 2023, and the contract reports the sale stage as ended at the block. No function or key can reopen the sale.

# The author's checks, as run

- [ok] signer: the recovered address is compared with a constant signer
    {"source": "0x593d2af58aeca16d387cea55ae96c3aa132a023f", "file": "contracts/SneakerHeadsxMagPark.sol", "line": 352, "has": "return SIGNER_ADDRESS == ECDSA.recover(hash, signature);"}
    found: contracts/SneakerHeadsxMagPark.sol lines 352-352: return SIGNER_ADDRESS == ECDSA.recover(hash, signature);
- [ok] only-mint: mint checks the signer
    {"source": "0x593d2af58aeca16d387cea55ae96c3aa132a023f", "file": "contracts/SneakerHeadsxMagPark.sol", "line": 108, "has": "if (!_isTrustedSigner(hash, signature)) revert SneakerHeadsxMagPark__UntrustedSigner();"}
    found: contracts/SneakerHeadsxMagPark.sol lines 108-108: if (!_isTrustedSigner(hash, signature)) revert SneakerHeadsxMagPark__UntrustedSigner();
- [ok] end-const: the sale end time is a constant
    {"source": "0x593d2af58aeca16d387cea55ae96c3aa132a023f", "file": "contracts/SneakerHeadsxMagPark.sol", "line": 60, "has": "uint32 private constant SALES_END_TIME = 1674216000;"}
    found: contracts/SneakerHeadsxMagPark.sol lines 60-60: uint32 private constant SALES_END_TIME = 1674216000;
- [ok] stage-ended-code: after the end time the stage is ENDED
    {"source": "0x593d2af58aeca16d387cea55ae96c3aa132a023f", "file": "contracts/SneakerHeadsxMagPark.sol", "line": 187, "has": "if (block.timestamp >= SALES_END_TIME) return SALE_STAGE.ENDED;"}
    found: contracts/SneakerHeadsxMagPark.sol lines 187-187: if (block.timestamp >= SALES_END_TIME) return SALE_STAGE.ENDED;
- [ok] mint-ended: mint reverts before the signature check once the sale ended
    {"source": "0x593d2af58aeca16d387cea55ae96c3aa132a023f", "file": "contracts/SneakerHeadsxMagPark.sol", "line": 99, "has": "if (saleStage == SALE_STAGE.ENDED) revert SneakerHeadsxMagPark__SalesHaveEnded();"}
    found: contracts/SneakerHeadsxMagPark.sol lines 99-99: if (saleStage == SALE_STAGE.ENDED) revert SneakerHeadsxMagPark__SalesHaveEnded();
- [ok] stage-now: the stage is ENDED at the block
    {"call": "0x593d2af58aeca16d387cea55ae96c3aa132a023f", "fn": "getCurrentSaleStage()(uint8)", "is": "4"}
    found: 4

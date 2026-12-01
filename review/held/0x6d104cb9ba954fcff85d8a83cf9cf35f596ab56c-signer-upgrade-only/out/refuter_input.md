# The author proposes: question



Questions:
- The reader's eth_getLogs scan found no EmissaryConfigUpdated from 0x6d104cb9 or proxy 0x1c61d49e between blocks 24,534,681 and 26,438,999. setConfig is the only writer of a sponsor's ECDSA signer (line 168) and always emits that event (line 217), so no signer is stored here; but the signer slots are hashed per sponsor, config id and lock tag, so no state read at the block can show that every slot is empty. Can not-affected rest on the log read alone, or is a log check over that range runnable some other way?

# The author's checks, as run

- [ok] impl: a proxy runs this address as its implementation
    {"call": "0x1c61d49eef44ef278d2fd8ae7d2c6806a8ac4263", "fn": "implementation()(address)", "is": "0x6d104cb9ba954fcff85d8a83cf9cf35f596ab56c"}
    found: 0x6d104cb9ba954fcff85d8a83cf9cf35f596ab56c
- [ok] ecdsa: the ECDSA validator compares a recovery with the sponsor's stored signer
    {"source": "0x6d104cb9ba954fcff85d8a83cf9cf35f596ab56c", "file": "src/emissary/Emissary.sol", "line": 303, "has": "return (ECDSA.recoverCalldata(digest, signatureData) == signer);"}
    found: src/emissary/Emissary.sol lines 303-303: return (ECDSA.recoverCalldata(digest, signatureData) == signer);
- [ok] store: setConfig is where the signer is stored
    {"source": "0x6d104cb9ba954fcff85d8a83cf9cf35f596ab56c", "file": "src/emissary/Emissary.sol", "line": 168, "has": "slot.storeAddress(signer);"}
    found: src/emissary/Emissary.sol lines 168-168: slot.storeAddress(signer);
- [ok] emit: setConfig always emits EmissaryConfigUpdated
    {"source": "0x6d104cb9ba954fcff85d8a83cf9cf35f596ab56c", "file": "src/emissary/Emissary.sol", "line": 217, "has": "emit EmissaryConfigUpdated(account, config.validator, lockTag);"}
    found: src/emissary/Emissary.sol lines 217-217: emit EmissaryConfigUpdated(account, config.validator, lockTag);

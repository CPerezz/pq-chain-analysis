# The author proposes: not-affected

DlnDestination at this address is upgradeable implementation code whose initializers are disabled, so it can never be set up here. Nothing is held here. Its code runs at 0xe7351fd770a37282b91d153ee690b63579d6dd7f with that account's own state, which is a row of its own. Not used on its own, so not affected here.

# The author's checks, as run

- [ok] locked: OpenZeppelin 4 Initializable's version is 255 and nothing else is set in its slot: the initializers are disabled
    {"storage": "0xd9b4f9cacffb59f2b982ad3c45096e3aa4b4020e", "slot": "0x0", "is": 255}
    found: 0x00000000000000000000000000000000000000000000000000000000000000ff
- [ok] lock-slot: Initializable's version is the first field of the storage
    {"source": "0xd9b4f9cacffb59f2b982ad3c45096e3aa4b4020e", "file": "@openzeppelin/contracts-upgradeable/proxy/utils/Initializable.sol", "line": 62, "has": "_initialized"}
    found: @openzeppelin/contracts-upgradeable/proxy/utils/Initializable.sol lines 62-62: uint8 private _initialized;
- [ok] disable: the code disables its initializers
    {"source": "0xd9b4f9cacffb59f2b982ad3c45096e3aa4b4020e", "file": "@openzeppelin/contracts-upgradeable/proxy/utils/Initializable.sol", "line": 52, "has": "_disableInitializers"}
    found: @openzeppelin/contracts-upgradeable/proxy/utils/Initializable.sol lines 52-52: * _disableInitializers();
- [ok] initializer: the code is set up through an initializer
    {"source": "0xd9b4f9cacffb59f2b982ad3c45096e3aa4b4020e", "file": "@openzeppelin/contracts-upgradeable/proxy/utils/Initializable.sol", "line": 23, "has": "function initiali"}
    found: @openzeppelin/contracts-upgradeable/proxy/utils/Initializable.sol lines 23-23: * function initialize() initializer public {
- [ok] code: the address holds contract code
    {"code": "0xd9b4f9cacffb59f2b982ad3c45096e3aa4b4020e", "is": "contract"}
    found: contract, 23,205 bytes
- [ok] copy: the proxy 0xe7351fd770a37282b91d153ee690b63579d6dd7f runs this code with its own state
    {"storage": "0xe7351fd770a37282b91d153ee690b63579d6dd7f", "slot": "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc", "is": "0x000000000000000000000000d9b4f9cacffb59f2b982ad3c45096e3aa4b4020e"}
    found: 0x000000000000000000000000d9b4f9cacffb59f2b982ad3c45096e3aa4b4020e

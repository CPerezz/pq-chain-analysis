# The author proposes: not-affected

FundToken at this address is upgradeable implementation code whose initializers are disabled, so it can never be set up here: no token exists and no owner is set at this address. Nothing is held here. Its code runs at 0x37930a05ebf7b719c58a306fcaa307892bce528d with that account's own state, which is a row of its own. Not used on its own, so not affected here.

# The author's checks, as run

- [ok] locked: OpenZeppelin 4 Initializable's version is 255 and nothing else is set in its slot: the initializers are disabled
    {"storage": "0x05a0dda87567e452993d3b7aeb1d7cc67da72907", "slot": "0x0", "is": 255}
    found: 0x00000000000000000000000000000000000000000000000000000000000000ff
- [ok] lock-slot: Initializable's version is the first field of the storage
    {"source": "0x05a0dda87567e452993d3b7aeb1d7cc67da72907", "file": "protocol/token/src/fund/v1.3.0/FundTokenV1_3_0.sol", "line": 1797, "has": "_initialized"}
    found: protocol/token/src/fund/v1.3.0/FundTokenV1_3_0.sol lines 1797-1797: uint8 private _initialized;
- [ok] disable: the code disables its initializers
    {"source": "0x05a0dda87567e452993d3b7aeb1d7cc67da72907", "file": "protocol/token/src/fund/v1.3.0/FundTokenV1_3_0.sol", "line": 1787, "has": "_disableInitializers"}
    found: protocol/token/src/fund/v1.3.0/FundTokenV1_3_0.sol lines 1787-1787: * _disableInitializers();
- [ok] initializer: the code is set up through an initializer
    {"source": "0x05a0dda87567e452993d3b7aeb1d7cc67da72907", "file": "protocol/token/src/fund/v1.3.0/FundTokenV1_3_0.sol", "line": 1757, "has": "function initiali"}
    found: protocol/token/src/fund/v1.3.0/FundTokenV1_3_0.sol lines 1757-1757: * function initialize() initializer public {
- [ok] code: the address holds contract code
    {"code": "0x05a0dda87567e452993d3b7aeb1d7cc67da72907", "is": "contract"}
    found: contract, 21,989 bytes
- [ok] no-supply: no token exists at this address
    {"call": "0x05a0dda87567e452993d3b7aeb1d7cc67da72907", "fn": "totalSupply()(uint256)", "is": 0}
    found: 0
- [ok] no-owner: no owner is set at this address
    {"call": "0x05a0dda87567e452993d3b7aeb1d7cc67da72907", "fn": "owner()(address)", "is": "0x0000000000000000000000000000000000000000"}
    found: 0x0000000000000000000000000000000000000000
- [ok] copy: the proxy 0x37930a05ebf7b719c58a306fcaa307892bce528d runs this code with its own state
    {"storage": "0x37930a05ebf7b719c58a306fcaa307892bce528d", "slot": "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc", "is": "0x00000000000000000000000005a0dda87567e452993d3b7aeb1d7cc67da72907"}
    found: 0x00000000000000000000000005a0dda87567e452993d3b7aeb1d7cc67da72907

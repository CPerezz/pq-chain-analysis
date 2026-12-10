# The author proposes: not-affected

EdgeToken at this address is upgradeable implementation code whose initializers are disabled, so it can never be set up here: no token exists at this address. Nothing is held here. Its code runs at 0xb0076de78dc50581770bba1d211ddc0ad4f2a241 with that account's own state, which is a row of its own. Not used on its own, so not affected here.

# The author's checks, as run

- [ok] locked: OpenZeppelin 4 Initializable's version is 255 and nothing else is set in its slot: the initializers are disabled
    {"storage": "0x9406dd76452c172b3cc77092b42398e87dab3161", "slot": "0x0", "is": 255}
    found: 0x00000000000000000000000000000000000000000000000000000000000000ff
- [ok] lock-slot: Initializable's version is the first field of the storage
    {"source": "0x9406dd76452c172b3cc77092b42398e87dab3161", "file": "lib/openzeppelin-contracts-upgradeable/contracts/proxy/utils/Initializable.sol", "line": 63, "has": "_initialized"}
    found: lib/openzeppelin-contracts-upgradeable/contracts/proxy/utils/Initializable.sol lines 63-63: uint8 private _initialized;
- [ok] disable: the code disables its initializers
    {"source": "0x9406dd76452c172b3cc77092b42398e87dab3161", "file": "lib/openzeppelin-contracts-upgradeable/contracts/proxy/utils/Initializable.sol", "line": 53, "has": "_disableInitializers"}
    found: lib/openzeppelin-contracts-upgradeable/contracts/proxy/utils/Initializable.sol lines 53-53: * _disableInitializers();
- [ok] initializer: the code is set up through an initializer
    {"source": "0x9406dd76452c172b3cc77092b42398e87dab3161", "file": "lib/openzeppelin-contracts-upgradeable/contracts/proxy/utils/Initializable.sol", "line": 23, "has": "function initiali"}
    found: lib/openzeppelin-contracts-upgradeable/contracts/proxy/utils/Initializable.sol lines 23-23: * function initialize() initializer public {
- [ok] code: the address holds contract code
    {"code": "0x9406dd76452c172b3cc77092b42398e87dab3161", "is": "contract"}
    found: contract, 10,699 bytes
- [ok] no-supply: no token exists at this address
    {"call": "0x9406dd76452c172b3cc77092b42398e87dab3161", "fn": "totalSupply()(uint256)", "is": 0}
    found: 0
- [ok] copy: the proxy 0xb0076de78dc50581770bba1d211ddc0ad4f2a241 runs this code with its own state
    {"storage": "0xb0076de78dc50581770bba1d211ddc0ad4f2a241", "slot": "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc", "is": "0x0000000000000000000000009406dd76452c172b3cc77092b42398e87dab3161"}
    found: 0x0000000000000000000000009406dd76452c172b3cc77092b42398e87dab3161

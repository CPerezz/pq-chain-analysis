# The author proposes: not-affected

SponsorPaymaster at this address is upgradeable implementation code whose initializers are disabled, so it can never be set up here: no owner is set at this address. Nothing is held here. Its code runs at 0x7cea357b5ac0639f89f9e378a1f03aa5005c0a25 with that account's own state, which is a row of its own. Not used on its own, so not affected here.

# The author's checks, as run

- [ok] locked: OpenZeppelin 4 Initializable's version is 255 and nothing else is set in its slot: the initializers are disabled
    {"storage": "0x26f77c6455518caf29a5414004c5a2ef441228b1", "slot": "0x0", "is": 255}
    found: 0x00000000000000000000000000000000000000000000000000000000000000ff
- [ok] lock-slot: Initializable's version is the first field of the storage
    {"source": "0x26f77c6455518caf29a5414004c5a2ef441228b1", "file": "lib/openzeppelin-contracts-upgradeable/contracts/proxy/utils/Initializable.sol", "line": 63, "has": "_initialized"}
    found: lib/openzeppelin-contracts-upgradeable/contracts/proxy/utils/Initializable.sol lines 63-63: uint8 private _initialized;
- [ok] disable: the code disables its initializers
    {"source": "0x26f77c6455518caf29a5414004c5a2ef441228b1", "file": "lib/openzeppelin-contracts-upgradeable/contracts/proxy/utils/Initializable.sol", "line": 53, "has": "_disableInitializers"}
    found: lib/openzeppelin-contracts-upgradeable/contracts/proxy/utils/Initializable.sol lines 53-53: * _disableInitializers();
- [ok] initializer: the code is set up through an initializer
    {"source": "0x26f77c6455518caf29a5414004c5a2ef441228b1", "file": "lib/openzeppelin-contracts-upgradeable/contracts/proxy/utils/Initializable.sol", "line": 23, "has": "function initiali"}
    found: lib/openzeppelin-contracts-upgradeable/contracts/proxy/utils/Initializable.sol lines 23-23: * function initialize() initializer public {
- [ok] code: the address holds contract code
    {"code": "0x26f77c6455518caf29a5414004c5a2ef441228b1", "is": "contract"}
    found: contract, 11,165 bytes
- [ok] no-owner: no owner is set at this address
    {"call": "0x26f77c6455518caf29a5414004c5a2ef441228b1", "fn": "owner()(address)", "is": "0x0000000000000000000000000000000000000000"}
    found: 0x0000000000000000000000000000000000000000
- [ok] copy: the proxy 0x7cea357b5ac0639f89f9e378a1f03aa5005c0a25 runs this code with its own state
    {"storage": "0x7cea357b5ac0639f89f9e378a1f03aa5005c0a25", "slot": "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc", "is": "0x00000000000000000000000026f77c6455518caf29a5414004c5a2ef441228b1"}
    found: 0x00000000000000000000000026f77c6455518caf29a5414004c5a2ef441228b1

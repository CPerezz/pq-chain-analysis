# The author proposes: not-affected

FlyingTulipUSD at this address is upgradeable implementation code whose initializers are disabled, so it can never be set up here: no token exists and no owner is set at this address. Nothing is held here. Its code runs at 0xf7d85ec4e7710f71992752eac2111312e73e9c9c with that account's own state, which is a row of its own. Not used on its own, so not affected here.

# The author's checks, as run

- [ok] locked: OpenZeppelin 5 Initializable holds its highest version here: the initializers are disabled
    {"storage": "0xf47bb65fb0886be183db541afce555345e3e1885", "slot": "0xf0c57e16840df040f15088dc2f81fe391c3923bec73e23a9662efc9c229c6a00", "is": 18446744073709551615}
    found: 0x000000000000000000000000000000000000000000000000ffffffffffffffff
- [ok] lock-slot: Initializable keeps its version in that slot
    {"source": "0xf47bb65fb0886be183db541afce555345e3e1885", "file": "lib/openzeppelin-contracts/contracts/proxy/utils/Initializable.sol", "line": 77, "has": "f0c57e16840df040f15088dc2f81fe391c3923bec73e23a9662efc9c229c6a00"}
    found: lib/openzeppelin-contracts/contracts/proxy/utils/Initializable.sol lines 77-77: bytes32 private constant INITIALIZABLE_STORAGE = 0xf0c57e16840df040f15088dc2f81fe391c3923bec73e23a9662efc9c229c6a00;
- [ok] initializer: the code is set up through an initializer
    {"source": "0xf47bb65fb0886be183db541afce555345e3e1885", "file": "contracts/ftUSD.sol", "line": 149, "has": "function initiali"}
    found: contracts/ftUSD.sol lines 149-149: function initialize(
- [ok] code: the address holds contract code
    {"code": "0xf47bb65fb0886be183db541afce555345e3e1885", "is": "contract"}
    found: contract, 13,383 bytes
- [ok] no-supply: no token exists at this address
    {"call": "0xf47bb65fb0886be183db541afce555345e3e1885", "fn": "totalSupply()(uint256)", "is": 0}
    found: 0
- [ok] no-owner: no owner is set at this address
    {"call": "0xf47bb65fb0886be183db541afce555345e3e1885", "fn": "owner()(address)", "is": "0x0000000000000000000000000000000000000000"}
    found: 0x0000000000000000000000000000000000000000
- [ok] copy: the proxy 0xf7d85ec4e7710f71992752eac2111312e73e9c9c runs this code with its own state
    {"storage": "0xf7d85ec4e7710f71992752eac2111312e73e9c9c", "slot": "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc", "is": "0x000000000000000000000000f47bb65fb0886be183db541afce555345e3e1885"}
    found: 0x000000000000000000000000f47bb65fb0886be183db541afce555345e3e1885

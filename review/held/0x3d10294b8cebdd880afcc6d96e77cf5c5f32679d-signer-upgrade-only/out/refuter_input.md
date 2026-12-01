# The author proposes: not-affected

SettlementLib is an external library: verifyOracle reads the trusted-oracle list from storage the calling contract passes in, and its code refuses any direct call to a state-changing function, so the oracle check runs only inside the callers, which are separate addresses.

# The author's checks, as run

- [ok] lib: the contract is a library
    {"source": "0x3d10294b8cebdd880afcc6d96e77cf5c5f32679d", "file": "contracts/libraries/SettlementLib.sol", "line": 20, "has": "library SettlementLib {"}
    found: contracts/libraries/SettlementLib.sol lines 20-20: library SettlementLib {
- [ok] storagearg: the trusted oracles are a storage mapping passed in by the caller
    {"source": "0x3d10294b8cebdd880afcc6d96e77cf5c5f32679d", "file": "contracts/libraries/SettlementLib.sol", "line": 306, "has": "mapping(address => bool) storage trustedOracles,"}
    found: contracts/libraries/SettlementLib.sol lines 306-306: mapping(address => bool) storage trustedOracles,
- [ok] guard: the runtime starts with the library guard comparing ADDRESS with its own address
    {"bytecode": "0x3d10294b8cebdd880afcc6d96e77cf5c5f32679d", "has": "6080604052307f0000000000000000000000003d10294b8cebdd880afcc6d96e77cf5c5f32679d"}
    found: present in 4,452 bytes

// heimdall 0.9.2 decompile of 0x16621e8c419ef1522c123ab73406b6e0f4e25d11, runtime code at block 26,590,000
// SPDX-License-Identifier: MIT
pragma solidity >=0.8.0;

/// @title            Decompiled Contract
/// @author           Jonathan Becker <jonathan@jbecker.dev>
/// @custom:version   heimdall-rs v0.9.2
///
/// @notice           This contract was decompiled using the heimdall-rs decompiler.
///                     It was generated directly by tracing the EVM opcodes from this contract.
///                     As a result, it may not compile or even be valid solidity code.
///                     Despite this, it should be obvious what each function does. Overall
///                     logic should have been preserved throughout decompiling.
///
/// @custom:github    You can find the open-source decompiler here:
///                       https://heimdall.rs

contract DecompiledContract {
    uint256 public constant proxiableUUID = 9f03a026;
    bytes public constant unresolved_47da73be = ;
    uint256 public constant attestationFacet = 1285596451006680271655875038577293544111554209606;
    uint256 public constant vaultFacet = 140611895284748548456709302122195741768972735874;
    
    mapping(bytes32 => bytes32) storage_map_h;
    mapping(bytes32 => bytes32) storage_map_a;
    uint256 public committeeThreshold;
    mapping(bytes32 => bytes32) storage_map_s;
    uint256 public governanceSnapshotHash;
    uint256 public withdrawalQuorum;
    mapping(bytes32 => bytes32) storage_map_j;
    bytes public governanceNonces;
    mapping(bytes32 => bytes32) storage_map_m;
    uint256 store_k;
    mapping(bytes32 => bytes32) storage_map_n;
    uint256 public securityCouncilThreshold;
    address public registryContract;
    bytes32 store_l;
    bytes32 store_i;
    bytes32 store_g;
    mapping(bytes32 => bytes32) storage_map_o;
    address public measurementProfileRegistry;
    bytes32 store_r;
    address public automataVerifier;
    address store_d;
    
    event Upgraded(address);
    error InvalidCommitteeThreshold();
    
    /// @custom:selector    0xbec80fc6
    /// @custom:signature   Unresolved_bec80fc6(uint256 arg0, address arg1, address arg2, uint256 arg3, uint256 arg4, uint256 arg5) public pure
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg2 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    /// @param              arg5 ["uint256", "bytes32", "int256"]
    function Unresolved_bec80fc6(uint256 arg0, address arg1, address arg2, uint256 arg3, uint256 arg4, uint256 arg5) public pure {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0xc0);
        require(arg1 - (address(arg1)));
        require(arg2 - (address(arg2)));
        require(arg3 > 0xffffffffffffffff);
        require(arg3 > 0xffffffffffffffff);
        require(arg4 > 0xffffffffffffffff);
        require(arg4 > 0xffffffffffffffff);
        require(arg5 > 0xffffffffffffffff);
        require(arg5 > 0xffffffffffffffff);
        var_a = var_a;
        require(((var_e + 0x60) < var_e) | ((var_e + 0x60) > 0xffffffffffffffff));
    }
    
    /// @custom:selector    0x23e3fdb2
    /// @custom:signature   vaultManagementModes(bytes32 arg0) public view returns (bool)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function vaultManagementModes(bytes32 arg0) public view returns (bool) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20);
        uint256 var_a = arg0;
        require(!0x02 > (bytes1(storage_map_a[var_a])));
        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        return bytes1(storage_map_a[var_a]);
    }
    
    /// @custom:selector    0x0666a232
    /// @custom:signature   pendingId(bytes32 arg0) public view returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function pendingId(bytes32 arg0) public view returns (uint256) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20);
        uint256 var_a = arg0;
        return storage_map_a[var_a];
    }
    
    /// @custom:selector    0x4f1ef286
    /// @custom:signature   Unresolved_4f1ef286(address arg0, uint256 arg1) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_4f1ef286(address arg0, uint256 arg1) public payable {
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x40);
        require(arg0 - (address(arg0)));
        require(arg1 > 0xffffffffffffffff);
        require(arg1 > 0xffffffffffffffff);
        require(0x16621e8c419ef1522c123ab73406b6e0f4e25d11 == address(this), CustomError_9f03a026());
        require(!(!address(store_d)), CustomError_c8ab00cf());
        require(!(address(arg0) == (address(store_d))), CustomError_c8ab00cf());
        store_d = uint96(store_d);
        var_a = var_a;
        (bool success, bytes memory ret0) = address(arg0).Unresolved_(var_c); // staticcall
        require(var_d - var_a);
        emit Upgraded(address(arg0));
        store_d = address(arg0);
        require(arg1);
        (bool success, bytes memory ret0) = address(arg0).Unresolved_(var_f); // delegatecall
        require(!(address(store_d)), CustomError_c8ab00cf());
    }
    
    /// @custom:selector    0x5350e725
    /// @custom:signature   executeKeyRotation(bytes32 arg0, address arg1, address arg2, address[] arg3, bytes[] arg4) public pure
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg2 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    function executeKeyRotation(bytes32 arg0, address arg1, address arg2, address[] arg3, bytes[] arg4) public pure {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0xa0);
        require(arg1 - (address(arg1)));
        require(arg2 - (address(arg2)));
        require(arg3 > 0xffffffffffffffff);
        require(arg3 > 0xffffffffffffffff);
        require(arg4 > 0xffffffffffffffff);
        require(arg4 > 0xffffffffffffffff);
        var_a = var_a;
        require(((var_e + 0x60) < var_e) | ((var_e + 0x60) > 0xffffffffffffffff));
    }
    
    /// @custom:selector    0x9886de0f
    /// @custom:signature   vaultKey(uint8 arg0, uint64 arg1, bytes32 arg2) public pure returns (uint256)
    /// @param              arg0 ["bool", "uint8", "bytes1", "int8"]
    /// @param              arg1 ["uint64", "bytes8", "int64"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    function vaultKey(uint8 arg0, uint64 arg1, bytes32 arg2) public pure returns (uint256) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x60);
        require(arg0 - (bytes1(arg0)));
        require(arg1 - (uint64(arg1)));
        require(((var_e + 0x80) < var_e) | ((var_e + 0x80) > 0xffffffffffffffff));
        return keccak256(var_i);
    }
    
    /// @custom:selector    0x33a30680
    /// @custom:signature   deploymentOpType(bytes32 arg0) public view returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function deploymentOpType(bytes32 arg0) public view returns (uint256) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20);
        var_a = var_a;
        require(!arg0 == var_a);
        require(!arg0 == var_a);
        require(!arg0 == var_a);
        require(!arg0 == var_a);
        require(!arg0 == var_a);
        require(!arg0 == var_a);
        require(!arg0 == var_a);
        require(!arg0 == var_a);
        require(!arg0 == var_a);
        require(arg0 == var_a);
        var_a = var_a;
        require(((var_g + 0xa0) < var_g) | ((var_g + 0xa0) > 0xffffffffffffffff));
        return keccak256(var_j);
        return arg0;
    }
    
    /// @custom:selector    0xe77d2d97
    /// @custom:signature   operatorPublicKey(address arg0) public view returns (bytes memory)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function operatorPublicKey(address arg0) public view returns (bytes memory) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20);
        require(arg0 - (address(arg0)));
        address var_a = address(arg0);
        require(!bytes1(storage_map_a[var_a]));
        var_a = address(arg0);
        require(!bytes1(storage_map_a[var_a]));
        require(((storage_map_a[var_a] >> 0x01) < 0x20) == (bytes1(storage_map_a[var_a])));
        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        require(!bytes1(storage_map_a[var_a]));
        require(0x01 == (bytes1(storage_map_a[var_a])));
        var_a = keccak256(var_a);
        require(0 < (storage_map_a[var_a] >> 0x01));
        require(((var_e + (uint248((((var_e + 0) + 0x20) - var_e) + 0x1f))) < var_e) | ((var_e + (uint248((((var_e + 0) + 0x20) - var_e) + 0x1f))) > 0xffffffffffffffff));
        uint248 var_e = var_e + (uint248((((var_e + 0) + 0x20) - var_e) + 0x1f));
        return abi.encodePacked(0x20, var_e.length);
        require(((var_e + (uint248((0 - var_e) + 0x1f))) < var_e) | ((var_e + (uint248((0 - var_e) + 0x1f))) > 0xffffffffffffffff));
    }
    
    /// @custom:selector    0x6d70f7ae
    /// @custom:signature   isOperator(address arg0) public view returns (bool)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function isOperator(address arg0) public view returns (bool) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20);
        require(arg0 - (address(arg0)));
        address var_a = address(arg0);
        return !(!bytes1(storage_map_a[var_a]));
    }
    
    /// @custom:selector    0xdd8ed530
    /// @custom:signature   Unresolved_dd8ed530(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3, uint256 arg4) public view
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    /// @param              arg5 ["uint256", "bytes32", "int256"]
    function Unresolved_dd8ed530(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3, uint256 arg4) public view {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0xc0);
        require(arg1 > 0xffffffffffffffff);
        require(arg1 > 0xffffffffffffffff);
        require(arg4 > 0xffffffffffffffff);
        require(arg4 > 0xffffffffffffffff);
        require(arg5 > 0xffffffffffffffff);
        require(arg5 > 0xffffffffffffffff);
        var_a = var_a;
        require(!arg0 == var_a);
        require(!arg0 == var_a);
        require(!arg0 == var_a);
        require(!arg0 == var_a);
        require(!arg0 == var_a);
        require(!arg0 == var_a);
        require(!arg0 == var_a);
        require(!arg0 == var_a);
        require(!arg0 == var_a);
        require(arg0 == var_a);
        var_a = var_a;
        require(((var_g + 0xa0) < var_g) | ((var_g + 0xa0) > 0xffffffffffffffff));
        uint256 var_g = var_g + 0xa0;
        var_a = var_a;
        require(arg0 - var_a);
        require(((0x04 + arg1) + 0x20) + (arg1) - ((0x04 + arg1) + 0x20) < 0x40);
        require((arg1 + 0x20) - (address(arg1 + 0x20)));
        require(((arg1 + 0x20) + 0x20) > 0xffffffffffffffff);
        require(!((((0x04 + arg1) + 0x20) + ((arg1 + 0x20) + 0x20) + 0x1f) < (((0x04 + arg1) + 0x20) + (arg1))), CustomError_42a86221());
        require((arg1 + 0x20) + ((arg1 + 0x20) + 0x20) > 0xffffffffffffffff, CustomError_42a86221());
        require(((var_g + (uint248((0x20 + (0x1f + ((arg1 + 0x20) + ((arg1 + 0x20) + 0x20)))) + 0x1f))) < var_g) | ((var_g + (uint248((0x20 + (0x1f + ((arg1 + 0x20) + ((arg1 + 0x20) + 0x20)))) + 0x1f))) > 0xffffffffffffffff), CustomError_42a86221());
        var_g = var_g + (uint248((0x20 + (0x1f + ((arg1 + 0x20) + ((arg1 + 0x20) + 0x20)))) + 0x1f));
        require((((0x04 + arg1) + 0x20) + ((arg1 + 0x20) + 0x20) + 0x20) + ((arg1 + 0x20) + ((arg1 + 0x20) + 0x20)) > (((0x04 + arg1) + 0x20) + (arg1)), CustomError_42a86221());
        var_j = msg.data[68:68];
        uint256 var_a = address(arg1 + 0x20);
        require(bytes1(storage_map_a[var_a]), CustomError_42a86221());
        var_a = address(arg1 + 0x20);
        require(!(bytes1(storage_map_a[var_a])), CustomError_f58e21d4());
        require(((storage_map_a[var_a] >> 0x01) < 0x20) == (bytes1(storage_map_a[var_a])), CustomError_f58e21d4());
        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        require(storage_map_a[var_a] >> 0x01, CustomError_f58e21d4());
        require(var_g.length == 0x40, CustomError_ffc44e88());
        require(!(address(keccak256(var_j)) == (address(arg1 + 0x20))), CustomError_ffc44e88());
        var_a = var_a;
        require(arg0 - var_a);
        require(((0x04 + arg1) + 0x20) + (arg1) - ((0x04 + arg1) + 0x20) < 0x20);
        var_a = var_a;
        require(arg0 - var_a, CustomError_9a3f64e4());
        require(((0x04 + arg1) + 0x20) + (arg1) - ((0x04 + arg1) + 0x20) < 0x20, CustomError_9a3f64e4());
        require(!(!(arg1) + 0x20), CustomError_9a3f64e4());
        require(store_g < (arg1 + 0x20), CustomError_9a3f64e4());
        require(((var_g + 0x40) > 0xffffffffffffffff) | ((var_g + 0x40) < var_g), CustomError_9a3f64e4());
        require(!(arg1 + 0x20), CustomError_9a3f64e4());
        var_a = var_a;
        require(arg0 - var_a);
        require(((0x04 + arg1) + 0x20) + (arg1) - ((0x04 + arg1) + 0x20) < 0x40);
        require((arg1 + 0x20) > 0xffffffffffffffff);
        require(!(((0x04 + arg1) + 0x20) + (arg1 + 0x20) + 0x1f) < (((0x04 + arg1) + 0x20) + (arg1)));
        require((arg1 + 0x20) + (arg1 + 0x20) > 0xffffffffffffffff);
        var_a = var_a;
        require(arg0 - var_a);
        require(((0x04 + arg1) + 0x20) + (arg1) - ((0x04 + arg1) + 0x20) < 0x20);
        var_a = var_a;
        require(arg0 - var_a);
        require(((0x04 + arg1) + 0x20) + (arg1) - ((0x04 + arg1) + 0x20) < 0x20);
        var_a = var_a;
        require(arg0 - var_a);
        require(((0x04 + arg1) + 0x20) + (arg1) - ((0x04 + arg1) + 0x20) < 0x20);
        var_a = var_a;
        require(arg0 - var_a);
        require(((0x04 + arg1) + 0x20) + (arg1) - ((0x04 + arg1) + 0x20) < 0x20);
        var_a = var_a;
        require(!arg0 == var_a);
        require(!arg0 == var_a);
        require(!arg0 == var_a);
        require(!arg0 == var_a);
        require(!arg0 == var_a);
        var_a = var_a;
        require(arg0 - var_a);
        require(((0x04 + arg1) + 0x20) + (arg1) - ((0x04 + arg1) + 0x20) < 0x40);
    }
    
    /// @custom:selector    0xe6a6072a
    /// @custom:signature   securityCouncil(uint256 arg0) public view returns (address)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function securityCouncil(uint256 arg0) public view returns (address) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20);
        require(!arg0 < store_i);
        require(!arg0 < store_i);
        var_a = 0x09;
        return address(storage_map_j[var_a] >> 0);
    }
    
    /// @custom:selector    0xe8e6af55
    /// @custom:signature   Unresolved_e8e6af55(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3, uint256 arg4) public view
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    function Unresolved_e8e6af55(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3, uint256 arg4) public view {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0xa0);
        require(arg2 > 0xffffffffffffffff);
        require(arg2 > 0xffffffffffffffff);
        require(arg3 > 0xffffffffffffffff);
        require(arg3 > 0xffffffffffffffff);
        require(arg4 > 0xffffffffffffffff);
        require(arg4 > 0xffffffffffffffff);
        var_a = var_a;
        require(!arg1 == var_a);
        require(!arg1 == var_a);
        require(!arg1 == var_a);
        require(!arg1 == var_a);
        require(!arg1 == var_a);
        require(!arg1 == var_a);
        require(!arg1 == var_a);
        require(!arg1 == var_a);
        require(!arg1 == var_a);
        require(arg1 == var_a);
        var_a = var_a;
        require(((var_g + 0xa0) < var_g) | ((var_g + 0xa0) > 0xffffffffffffffff));
        uint256 var_g = var_g + 0xa0;
        var_a = var_a;
        require(arg1 - var_a);
        require(((0x04 + arg2) + 0x20) + (arg2) - ((0x04 + arg2) + 0x20) < 0x40);
        require((arg2 + 0x20) - (address(arg2 + 0x20)));
        require(((arg2 + 0x20) + 0x20) > 0xffffffffffffffff);
        require(!((((0x04 + arg2) + 0x20) + ((arg2 + 0x20) + 0x20) + 0x1f) < (((0x04 + arg2) + 0x20) + (arg2))), CustomError_42a86221());
        require((arg2 + 0x20) + ((arg2 + 0x20) + 0x20) > 0xffffffffffffffff, CustomError_42a86221());
        require(((var_g + (uint248((0x20 + (0x1f + ((arg2 + 0x20) + ((arg2 + 0x20) + 0x20)))) + 0x1f))) < var_g) | ((var_g + (uint248((0x20 + (0x1f + ((arg2 + 0x20) + ((arg2 + 0x20) + 0x20)))) + 0x1f))) > 0xffffffffffffffff), CustomError_42a86221());
        var_g = var_g + (uint248((0x20 + (0x1f + ((arg2 + 0x20) + ((arg2 + 0x20) + 0x20)))) + 0x1f));
        require((((0x04 + arg2) + 0x20) + ((arg2 + 0x20) + 0x20) + 0x20) + ((arg2 + 0x20) + ((arg2 + 0x20) + 0x20)) > (((0x04 + arg2) + 0x20) + (arg2)), CustomError_42a86221());
        var_j = msg.data[68:68];
        uint256 var_a = address(arg2 + 0x20);
        require(bytes1(storage_map_a[var_a]), CustomError_42a86221());
        var_a = address(arg2 + 0x20);
        require(!(bytes1(storage_map_a[var_a])), CustomError_f58e21d4());
        require(((storage_map_a[var_a] >> 0x01) < 0x20) == (bytes1(storage_map_a[var_a])), CustomError_f58e21d4());
        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        require(storage_map_a[var_a] >> 0x01, CustomError_f58e21d4());
        require(var_g.length == 0x40, CustomError_ffc44e88());
        require(!(address(keccak256(var_j)) == (address(arg2 + 0x20))), CustomError_ffc44e88());
        var_a = var_a;
        require(arg1 - var_a);
        require(((0x04 + arg2) + 0x20) + (arg2) - ((0x04 + arg2) + 0x20) < 0x20);
        var_a = var_a;
        require(arg1 - var_a, CustomError_9a3f64e4());
        require(((0x04 + arg2) + 0x20) + (arg2) - ((0x04 + arg2) + 0x20) < 0x20, CustomError_9a3f64e4());
        require(!(!(arg2) + 0x20), CustomError_9a3f64e4());
        require(store_g < (arg2 + 0x20), CustomError_9a3f64e4());
        require(!(arg2 + 0x20), CustomError_9a3f64e4());
        var_a = var_a;
        require(arg1 - var_a);
        require(((0x04 + arg2) + 0x20) + (arg2) - ((0x04 + arg2) + 0x20) < 0x40);
        require((arg2 + 0x20) > 0xffffffffffffffff);
        require(!(((0x04 + arg2) + 0x20) + (arg2 + 0x20) + 0x1f) < (((0x04 + arg2) + 0x20) + (arg2)));
        require((arg2 + 0x20) + (arg2 + 0x20) > 0xffffffffffffffff);
        var_a = var_a;
        require(arg1 - var_a);
        require(((0x04 + arg2) + 0x20) + (arg2) - ((0x04 + arg2) + 0x20) < 0x20);
        var_a = var_a;
        require(arg1 - var_a);
        require(((0x04 + arg2) + 0x20) + (arg2) - ((0x04 + arg2) + 0x20) < 0x20);
        var_a = var_a;
        require(arg1 - var_a);
        require(((0x04 + arg2) + 0x20) + (arg2) - ((0x04 + arg2) + 0x20) < 0x20);
        var_a = var_a;
        require(arg1 - var_a);
        require(((0x04 + arg2) + 0x20) + (arg2) - ((0x04 + arg2) + 0x20) < 0x20);
        var_a = var_a;
        require(!arg1 == var_a);
        require(!arg1 == var_a);
        require(!arg1 == var_a);
        require(!arg1 == var_a);
        require(!arg1 == var_a);
        var_a = var_a;
        require(arg1 - var_a);
        require(((0x04 + arg2) + 0x20) + (arg2) - ((0x04 + arg2) + 0x20) < 0x40);
    }
    
    /// @custom:selector    0x0f60e014
    /// @custom:signature   Unresolved_0f60e014(uint256 arg0, address arg1, uint256 arg2, uint256 arg3, uint256 arg4) public view
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    function Unresolved_0f60e014(uint256 arg0, address arg1, uint256 arg2, uint256 arg3, uint256 arg4) public view {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0xa0);
        require(arg1 - (address(arg1)));
        require(arg2 > 0xffffffffffffffff);
        require(arg2 > 0xffffffffffffffff);
        require(arg3 > 0xffffffffffffffff);
        require(arg3 > 0xffffffffffffffff);
        require(arg4 > 0xffffffffffffffff);
        require(arg4 > 0xffffffffffffffff);
        var_a = var_a;
        var_a = var_a;
        require(((var_g + 0xa0) < var_g) | ((var_g + 0xa0) > 0xffffffffffffffff));
        uint256 var_g = var_g + 0xa0;
        require(arg2 > 0xffffffffffffffff);
        require(((var_g + (uint248((0x20 + (0x1f + (arg2))) + 0x1f))) < var_g) | ((var_g + (uint248((0x20 + (0x1f + (arg2))) + 0x1f))) > 0xffffffffffffffff));
    }
    
    /// @custom:selector    0xd5859f7d
    /// @custom:signature   lastAttestationSequence(address arg0) public view returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function lastAttestationSequence(address arg0) public view returns (uint256) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20);
        require(arg0 - (address(arg0)));
        address var_a = address(arg0);
        return storage_map_a[var_a];
    }
    
    /// @custom:selector    0x195fb285
    /// @custom:signature   Unresolved_195fb285(uint256 arg0) public view
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_195fb285(uint256 arg0) public view {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x40);
        require(arg0 > 0xffffffffffffffff);
        require(arg0 > 0xffffffffffffffff);
        require(!store_k, CustomError_5c863113());
        var_a = var_a;
        var_a = var_a;
        var_a = var_a;
        require(((var_g + 0xa0) < var_g) | ((var_g + 0xa0) > 0xffffffffffffffff), CustomError_5c863113());
        require(arg0 > 0xffffffffffffffff, CustomError_5c863113());
    }
    
    /// @custom:selector    0xec5c18e2
    /// @custom:signature   getVaultGovernanceSnapshot(uint8 arg0, uint64 arg1) public payable returns (uint256)
    /// @param              arg0 ["bool", "uint8", "bytes1", "int8"]
    /// @param              arg1 ["uint64", "bytes8", "int64"]
    function getVaultGovernanceSnapshot(uint8 arg0, uint64 arg1) public payable returns (uint256) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x40);
        require(arg0 - (bytes1(arg0)));
        require(arg1 - (uint64(arg1)));
        require(((var_a + 0xc0) > 0xffffffffffffffff) | ((var_a + 0xc0) < var_a));
        uint256 var_a = var_a + 0xc0;
        require(msg.data.length > 0xffffffffffffffff);
        require(((var_a + (uint248((0x20 + (0x1f + msg.data.length)) + 0x1f))) < var_a) | ((var_a + (uint248((0x20 + (0x1f + msg.data.length)) + 0x1f))) > 0xffffffffffffffff));
        (bool success, bytes memory ret0) = address(0x18a141656a01f5d78e4ef0f3fd474ba99abb9582).Unresolved_(var_m); // delegatecall
        require(!ret0.length, CustomError_5a836a5f());
        require(!address(0x18a141656a01f5d78e4ef0f3fd474ba99abb9582).code.length, CustomError_5a836a5f());
        return ;
        return ;
    }
    
    /// @custom:selector    0x8c64ea4a
    /// @custom:signature   vaults(uint256 arg0) public view returns (bytes memory)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function vaults(uint256 arg0) public view returns (bytes memory) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20);
        require(!arg0 < store_l);
        require(((var_b + 0xa0) > 0xffffffffffffffff) | ((var_b + 0xa0) < var_b));
        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        uint256 var_b = var_b + 0xa0;
        return abi.encodePacked(bytes1(storage_map_n[arg0 * 0x03]), uint64(storage_map_n[arg0 * 0x03] >> 0x08), storage_map_o[(arg0 * 0x03) + keccak256(var_a)], uint64(var_b.length), bytes1(var_u), bytes1(var_v), bytes1(var_w), bytes1(var_x));
    }
    
    /// @custom:selector    0x1bfacbec
    /// @custom:signature   getRootManager() public payable returns (uint256)
    function getRootManager() public payable returns (uint256) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        require(((var_a + 0x60) > 0xffffffffffffffff) | ((var_a + 0x60) < var_a));
        uint256 var_a = var_a + 0x60;
        require(msg.data.length > 0xffffffffffffffff);
        require(((var_a + (uint248((0x20 + (0x1f + msg.data.length)) + 0x1f))) < var_a) | ((var_a + (uint248((0x20 + (0x1f + msg.data.length)) + 0x1f))) > 0xffffffffffffffff));
        (bool success, bytes memory ret0) = address(0x18a141656a01f5d78e4ef0f3fd474ba99abb9582).Unresolved_(var_j); // delegatecall
        require(!ret0.length, CustomError_5a836a5f());
        require(!address(0x18a141656a01f5d78e4ef0f3fd474ba99abb9582).code.length, CustomError_5a836a5f());
        return ;
        return ;
    }
    
    /// @custom:selector    0x66c21078
    /// @custom:signature   Unresolved_66c21078(address arg0, address arg1, uint256 arg2) public pure
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    function Unresolved_66c21078(address arg0, address arg1, uint256 arg2) public pure {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x60);
        require(arg0 - (address(arg0)));
        require(arg1 - (address(arg1)));
        require(arg2 > 0xffffffffffffffff);
        require(arg2 > 0xffffffffffffffff);
        require(arg2 > 0xffffffffffffffff);
        require(((var_c + (uint248((0x20 + (0x1f + (arg2))) + 0x1f))) < var_c) | ((var_c + (uint248((0x20 + (0x1f + (arg2))) + 0x1f))) > 0xffffffffffffffff));
    }
    
    /// @custom:selector    0x7ad3d820
    /// @custom:signature   executeDelayChange(bytes32 arg0, bytes32 arg1, uint64 arg2, uint64 arg3, address[] arg4, bytes[] arg5) public view
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint64", "bytes8", "int64"]
    /// @param              arg3 ["uint64", "bytes8", "int64"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    /// @param              arg5 ["uint256", "bytes32", "int256"]
    function executeDelayChange(bytes32 arg0, bytes32 arg1, uint64 arg2, uint64 arg3, address[] arg4, bytes[] arg5) public view {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0xc0);
        require(arg2 - (uint64(arg2)));
        require(arg3 - (uint64(arg3)));
        require(arg4 > 0xffffffffffffffff);
        require(arg4 > 0xffffffffffffffff);
        require(arg5 > 0xffffffffffffffff);
        require(arg5 > 0xffffffffffffffff);
        var_a = var_a;
        require(!arg1 == var_a);
        require(!arg1 == var_a);
        require(!arg1 == var_a);
        require(!arg1 == var_a);
        require(!arg1 == var_a);
        require(!arg1 == var_a);
        require(!arg1 == var_a);
        require(!arg1 == var_a);
        require(!arg1 == var_a);
        require(arg1 == var_a);
        var_a = var_a;
        require(((var_g + 0xa0) < var_g) | ((var_g + 0xa0) > 0xffffffffffffffff));
        uint256 var_g = var_g + 0xa0;
        require(((var_g + 0x40) > 0xffffffffffffffff) | ((var_g + 0x40) < var_g));
    }
    
    /// @custom:selector    0xda2d69e2
    /// @custom:signature   vetoOperation(bytes32 arg0, address[] arg1, bytes[] arg2) public pure
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    function vetoOperation(bytes32 arg0, address[] arg1, bytes[] arg2) public pure {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x60);
        require(arg1 > 0xffffffffffffffff);
        require(arg1 > 0xffffffffffffffff);
        require(arg2 > 0xffffffffffffffff);
        require(arg2 > 0xffffffffffffffff);
        require(((var_a + 0x40) > 0xffffffffffffffff) | ((var_a + 0x40) < var_a));
    }
    
    /// @custom:selector    0xe28d4906
    /// @custom:signature   operators(uint256 arg0) public view returns (address)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function operators(uint256 arg0) public view returns (address) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20);
        require(!arg0 < store_g);
        require(!arg0 < store_g);
        var_a = 0x05;
        return address(storage_map_j[var_a] >> 0);
    }
    
    /// @custom:selector    0x496452c4
    /// @custom:signature   Unresolved_496452c4(address arg0, uint256 arg1, uint256 arg2) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    /// @param              arg5 ["uint256", "bytes32", "int256"]
    function Unresolved_496452c4(address arg0, uint256 arg1, uint256 arg2) public payable {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0xc0);
        require(arg0 - (address(arg0)));
        require(arg4 > 0xffffffffffffffff);
        require(arg4 > 0xffffffffffffffff);
        require(arg5 > 0xffffffffffffffff);
        require(arg5 > 0xffffffffffffffff);
        require(!address(arg0).code.length, CustomError_55299b49());
        (bool success, bytes memory ret0) = address(arg0).proxiableUUID(); // staticcall
        var_a = var_a;
        require(var_a - 0, CustomError_55299b49());
        var_a = var_a;
        var_a = var_a;
        require(((var_g + 0xa0) < var_g) | ((var_g + 0xa0) > 0xffffffffffffffff), CustomError_55299b49());
        if (0x20 > ret0.length) {
        }
    }
    
    /// @custom:selector    0x49ee8b45
    /// @custom:signature   Unresolved_49ee8b45(uint256 arg0, uint256 arg1, uint32 arg2, uint256 arg3, uint256 arg4) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint32", "bytes4", "int32"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    function Unresolved_49ee8b45(uint256 arg0, uint256 arg1, uint32 arg2, uint256 arg3, uint256 arg4) public payable {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0xa0);
        require(arg0 > 0xffffffffffffffff);
        require(arg0 > 0xffffffffffffffff);
        require(arg1 > 0xffffffffffffffff);
        require(arg1 > 0xffffffffffffffff);
        require(arg2 - (uint32(arg2)));
        require(arg4 > 0xffffffffffffffff);
        require(arg4 > 0xffffffffffffffff);
        var_b = 0xa0;
        require(((var_g + (uint248((((0x1f + (arg4)) + ((0x1f + (arg1)) + ((0x1f + (arg0)) + (var_g + 0xc4) + 0x20) + 0x20) + 0x20) - var_g) + 0x1f))) < var_g) | ((var_g + (uint248((((0x1f + (arg4)) + ((0x1f + (arg1)) + ((0x1f + (arg0)) + (var_g + 0xc4) + 0x20) + 0x20) + 0x20) - var_g) + 0x1f))) > 0xffffffffffffffff));
        (bool success, bytes memory ret0) = address(0xe130237dfd245a0cfdf03d22308fbe90663ca746).Unresolved_e21f2865(var_b); // delegatecall
        require(!ret0.length, CustomError_5a836a5f());
        require(!address(0xe130237dfd245a0cfdf03d22308fbe90663ca746).code.length, CustomError_5a836a5f());
        var_g = (var_g + ret0.length) + 0x20;
        require(((var_g + var_g.length) - var_g) < 0x40);
        require(var_s - (address(var_s)));
    }
    
    /// @custom:selector    0x5a91e1d4
    /// @custom:signature   isSecurityCouncil(address arg0) public view returns (bool)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function isSecurityCouncil(address arg0) public view returns (bool) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20);
        require(arg0 - (address(arg0)));
        address var_a = address(arg0);
        return !(!bytes1(storage_map_a[var_a]));
    }
    
    /// @custom:selector    0xf698da25
    /// @custom:signature   domainSeparator() public view returns (uint256)
    function domainSeparator() public view returns (uint256) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        require(!store_k, CustomError_5c863113());
        var_a = var_a;
        var_a = var_a;
        var_a = var_a;
        require(((var_g + 0xa0) < var_g) | ((var_g + 0xa0) > 0xffffffffffffffff), CustomError_5c863113());
        return keccak256(var_j);
    }
    
    /// @custom:selector    0x150ca7e1
    /// @custom:signature   Unresolved_150ca7e1(address arg0, uint256 arg1, uint256 arg2) public view
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    function Unresolved_150ca7e1(address arg0, uint256 arg1, uint256 arg2) public view {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x60);
        require(arg0 - (address(arg0)));
        require(arg1 > 0xffffffffffffffff);
        require(arg1 > 0xffffffffffffffff);
        require(arg2 > 0xffffffffffffffff);
        require(arg2 > 0xffffffffffffffff);
        require(arg1 > 0xffffffffffffffff, CustomError_76c6c93a());
        require(((var_c + (uint248((0x20 + (0x1f + (arg1))) + 0x1f))) < var_c) | ((var_c + (uint248((0x20 + (0x1f + (arg1))) + 0x1f))) > 0xffffffffffffffff), CustomError_76c6c93a());
        address var_a = address(msg.sender);
        require(!(bytes1(storage_map_a[var_a])), CustomError_76c6c93a());
    }
    
    /// @custom:selector    0x5abba59b
    /// @custom:signature   Unresolved_5abba59b(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    function Unresolved_5abba59b(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3) public payable {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20);
        require(arg0 > 0xffffffffffffffff);
        require(((msg.data.length - arg0) + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc) < 0x05e0, CustomError_8b8df4cc());
        store_r = 0x03;
        require(store_r, CustomError_8b8df4cc());
        require(!(address(this).code.length < ((store_r >> 0x01) == 0x01)), CustomError_8b8df4cc());
        require(!(arg0), CustomError_8b8df4cc());
        require(store_k, CustomError_8b8df4cc());
        store_k = (arg0);
        require(arg0 + (msg.data[arg0 + 0x24]) > 0xffffffffffffffff);
        require(arg0 + (msg.data[arg0 + 0x44]) > 0xffffffffffffffff);
        require(arg0 + (msg.data[arg0 + 0x44]) - (arg0 + (msg.data[arg0 + 0x24])), CustomError_2d0825c1());
        require(0 < (arg0 + (msg.data[arg0 + 0x24])));
        require(arg0 + (msg.data[arg0 + 0x24]) > 0xffffffffffffffff);
        require(!0 < (arg0 + (msg.data[arg0 + 0x24])));
        require((0 + (0x20 + (arg0 + (msg.data[arg0 + 0x24])))) - (address(0 + (0x20 + (arg0 + (msg.data[arg0 + 0x24]))))));
        require(arg0 + (msg.data[arg0 + 0x44]) > 0xffffffffffffffff);
        require(!0 < (arg0 + (msg.data[arg0 + 0x44])));
        require((0x20 + (arg0 + (msg.data[arg0 + 0x44]))) + ((0x20 + (arg0 + (msg.data[arg0 + 0x44]))) + 0) > 0xffffffffffffffff);
        require((0x20 + (arg0 + (msg.data[arg0 + 0x44]))) + ((0x20 + (arg0 + (msg.data[arg0 + 0x44]))) + 0) > 0xffffffffffffffff, CustomError_42a86221());
        require(((var_c + (uint248((0x20 + (0x1f + ((0x20 + (arg0 + (msg.data[arg0 + 0x44]))) + ((0x20 + (arg0 + (msg.data[arg0 + 0x44]))) + 0)))) + 0x1f))) < var_c) | ((var_c + (uint248((0x20 + (0x1f + ((0x20 + (arg0 + (msg.data[arg0 + 0x44]))) + ((0x20 + (arg0 + (msg.data[arg0 + 0x44]))) + 0)))) + 0x1f))) > 0xffffffffffffffff), CustomError_42a86221());
        uint256 var_c = var_c + (uint248((0x20 + (0x1f + ((0x20 + (arg0 + (msg.data[arg0 + 0x44]))) + ((0x20 + (arg0 + (msg.data[arg0 + 0x44]))) + 0)))) + 0x1f));
        var_e = msg.data[68:68];
        uint256 var_a = address(0 + (0x20 + (arg0 + (msg.data[arg0 + 0x24]))));
        require(bytes1(storage_map_a[var_a]), CustomError_42a86221());
        var_a = address(0 + (0x20 + (arg0 + (msg.data[arg0 + 0x24]))));
        require(!(bytes1(storage_map_a[var_a])), CustomError_f58e21d4());
        require(((storage_map_a[var_a] >> 0x01) < 0x20) == (bytes1(storage_map_a[var_a])), CustomError_f58e21d4());
        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        require(storage_map_a[var_a] >> 0x01, CustomError_f58e21d4());
        if (var_c.length == 0x40) {
            require(var_c.length == 0x40, CustomError_ffc44e88());
            require(!(address(keccak256(var_e)) == (address(0 + (0x20 + (arg0 + (msg.data[arg0 + 0x24])))))), CustomError_ffc44e88());
            store_g = store_g + 0x01;
            require(!(store_g < 0x010000000000000000), CustomError_ffc44e88());
            var_a = 0x05;
            storage_map_s[var_a] = (address(0 + (0x20 + (arg0 + (msg.data[arg0 + 0x24])))) << 0) | (uint96(storage_map_s[var_a]));
            var_a = address(0 + (0x20 + (arg0 + (msg.data[arg0 + 0x24]))));
            storage_map_a[var_a] = 0x01 | (uint248(storage_map_a[var_a]));
            require(!(store_g < store_g), CustomError_ffc44e88());
            var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
            require(var_c.length > 0xffffffffffffffff, CustomError_ffc44e88());
            require(!(bytes1(storage_map_a[var_a])), CustomError_ffc44e88());
            var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
            require(((storage_map_a[var_a] >> 0x01) < 0x20) == (bytes1(storage_map_a[var_a])), CustomError_ffc44e88());
            var_a = keccak256(var_a);
            require((storage_map_a[var_a] >> 0x01) > 0x1f, CustomError_ffc44e88());
            require(var_c.length < 0x20, CustomError_ffc44e88());
            require(keccak256(var_a) + ((var_c.length + 0x1f) >> 0x05) < (((0x1f + (storage_map_a[var_a] >> 0x01)) >> 0x05) + keccak256(var_a)), CustomError_ffc44e88());
            require(0x01 == (var_c.length > 0x1f), CustomError_ffc44e88());
            var_a = var_a;
            require(0 < (uint248(var_c.length)), CustomError_ffc44e88());
            storage_map_a[var_a] = (~(0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff >> (bytes1(var_c.length << 0x03)))) & (var_h);
            storage_map_a[var_a] = (var_c.length << 0x01) + 0x01;
            require(uint248(var_c.length) < var_c.length, CustomError_ffc44e88());
        }
        require(!(!msg.data[arg0 + 0x64]), CustomError_9a3f64e4());
        require(store_g < (msg.data[arg0 + 0x64]), CustomError_9a3f64e4());
        require(!(msg.data[arg0 + 0x64]), CustomError_9a3f64e4());
        require(!(arg0), CustomError_8b8df4cc());
        require(store_k, CustomError_8b8df4cc());
    }
    
    /// @custom:selector    0x4018ae0d
    /// @custom:signature   upgradeOpType() public view returns (uint256)
    function upgradeOpType() public view returns (uint256) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        var_a = var_a;
        var_a = var_a;
        if (((var_g + 0xa0) < var_g) | ((var_g + 0xa0) > 0xffffffffffffffff)) {
            return keccak256(var_j);
        }
    }
    
    /// @custom:selector    0x7876fa3f
    /// @custom:signature   adminUpdateStrategies(uint256 arg0, uint64 arg1) public view returns (address)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint64", "bytes8", "int64"]
    function adminUpdateStrategies(uint256 arg0, uint64 arg1) public view returns (address) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x40);
        require(arg1 - (uint64(arg1)));
        var_a = uint64(arg1);
        return address(storage_map_a[var_a]);
    }
    
    /// @custom:selector    0x871b6a85
    /// @custom:signature   scheduleDelayChange(bytes32 arg0, uint64 arg1, uint64 arg2, uint256 arg3, uint256 arg4, address[] arg5, bytes[] arg6) public view
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint64", "bytes8", "int64"]
    /// @param              arg2 ["uint64", "bytes8", "int64"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    /// @param              arg5 ["uint256", "bytes32", "int256"]
    /// @param              arg6 ["uint256", "bytes32", "int256"]
    function scheduleDelayChange(bytes32 arg0, uint64 arg1, uint64 arg2, uint256 arg3, uint256 arg4, address[] arg5, bytes[] arg6) public view {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0xe0);
        require(arg1 - (uint64(arg1)));
        require(arg2 - (uint64(arg2)));
        require(arg5 > 0xffffffffffffffff);
        require(arg5 > 0xffffffffffffffff);
        require(arg6 > 0xffffffffffffffff);
        require(arg6 > 0xffffffffffffffff);
        var_a = var_a;
        require(!arg0 == var_a);
        require(!arg0 == var_a);
        require(!arg0 == var_a);
        require(!arg0 == var_a);
        require(!arg0 == var_a);
        require(!arg0 == var_a);
        require(!arg0 == var_a);
        require(!arg0 == var_a);
        require(!arg0 == var_a);
        require(arg0 == var_a);
        var_a = var_a;
        require(((var_g + 0xa0) < var_g) | ((var_g + 0xa0) > 0xffffffffffffffff));
        uint256 var_g = var_g + 0xa0;
        require(((var_g + 0x40) > 0xffffffffffffffff) | ((var_g + 0x40) < var_g));
    }
    
    /// @custom:selector    0x7dbca57f
    /// @custom:signature   syncVaultGovernanceSnapshot(uint8 arg0, uint64 arg1) public payable returns (uint256)
    /// @param              arg0 ["bool", "uint8", "bytes1", "int8"]
    /// @param              arg1 ["uint64", "bytes8", "int64"]
    function syncVaultGovernanceSnapshot(uint8 arg0, uint64 arg1) public payable returns (uint256) {
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x40);
        require(arg0 - (bytes1(arg0)));
        require(arg1 - (uint64(arg1)));
        require(msg.data.length > 0xffffffffffffffff);
        require(((var_c + (uint248((0x20 + (0x1f + msg.data.length)) + 0x1f))) < var_c) | ((var_c + (uint248((0x20 + (0x1f + msg.data.length)) + 0x1f))) > 0xffffffffffffffff));
        (bool success, bytes memory ret0) = address(0x18a141656a01f5d78e4ef0f3fd474ba99abb9582).Unresolved_(var_g); // delegatecall
        require(!ret0.length, CustomError_5a836a5f());
        require(!address(0x18a141656a01f5d78e4ef0f3fd474ba99abb9582).code.length, CustomError_5a836a5f());
        return ;
        return ;
    }
    
    /// @custom:selector    0xa0b9af43
    /// @custom:signature   getChildManager(uint8 arg0, uint64 arg1) public payable returns (uint256)
    /// @param              arg0 ["bool", "uint8", "bytes1", "int8"]
    /// @param              arg1 ["uint64", "bytes8", "int64"]
    function getChildManager(uint8 arg0, uint64 arg1) public payable returns (uint256) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x40);
        require(arg0 - (bytes1(arg0)));
        require(arg1 - (uint64(arg1)));
        require(msg.data.length > 0xffffffffffffffff);
        require(((var_c + (uint248((0x20 + (0x1f + msg.data.length)) + 0x1f))) < var_c) | ((var_c + (uint248((0x20 + (0x1f + msg.data.length)) + 0x1f))) > 0xffffffffffffffff));
        (bool success, bytes memory ret0) = address(0x18a141656a01f5d78e4ef0f3fd474ba99abb9582).Unresolved_(var_g); // delegatecall
        require(!ret0.length, CustomError_5a836a5f());
        require(!address(0x18a141656a01f5d78e4ef0f3fd474ba99abb9582).code.length, CustomError_5a836a5f());
        return ;
        return ;
    }
    
    /// @custom:selector    0x2b30cd81
    /// @custom:signature   delayBounds(bytes32 arg0) public view
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function delayBounds(bytes32 arg0) public view {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20);
        require(((var_a + 0x60) > 0xffffffffffffffff) | ((var_a + 0x60) < var_a));
        uint256 var_a = var_a + 0x60;
        var_b = var_b;
        require(!arg0 == var_b);
        require(!arg0 == var_b);
        require(!arg0 == var_b);
        require(!arg0 == var_b);
        require(!arg0 == var_b);
        require(!arg0 == var_b);
        require(!arg0 == var_b);
        require(!arg0 == var_b);
        require(!arg0 == var_b);
        require(arg0 == var_b);
        var_b = var_b;
        require(((var_a + 0xa0) < var_a) | ((var_a + 0xa0) > 0xffffffffffffffff));
        var_a = var_a + 0xa0;
        require(((var_a + 0x60) > 0xffffffffffffffff) | ((var_a + 0x60) < var_a));
    }
    
    /// @custom:selector    0x9fd7285c
    /// @custom:signature   getVaults(uint16 arg0, uint16 arg1) public payable returns (uint256)
    /// @param              arg0 ["uint16", "bytes2", "int16"]
    /// @param              arg1 ["uint16", "bytes2", "int16"]
    function getVaults(uint16 arg0, uint16 arg1) public payable returns (uint256) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x40);
        require(arg0 - (uint16(arg0)));
        require(arg1 - (uint16(arg1)));
        require(msg.data.length > 0xffffffffffffffff);
        require(((var_c + (uint248((0x20 + (0x1f + msg.data.length)) + 0x1f))) < var_c) | ((var_c + (uint248((0x20 + (0x1f + msg.data.length)) + 0x1f))) > 0xffffffffffffffff));
        (bool success, bytes memory ret0) = address(0x18a141656a01f5d78e4ef0f3fd474ba99abb9582).Unresolved_(var_g); // delegatecall
        require(!ret0.length, CustomError_5a836a5f());
        require(!address(0x18a141656a01f5d78e4ef0f3fd474ba99abb9582).code.length, CustomError_5a836a5f());
        return ;
        return ;
    }
    
    /// @custom:selector    0xa8322bfd
    /// @custom:signature   getVault(uint8 arg0, uint64 arg1) public payable returns (uint256)
    /// @param              arg0 ["bool", "uint8", "bytes1", "int8"]
    /// @param              arg1 ["uint64", "bytes8", "int64"]
    function getVault(uint8 arg0, uint64 arg1) public payable returns (uint256) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x40);
        require(arg0 - (bytes1(arg0)));
        require(arg1 - (uint64(arg1)));
        require(((var_a + 0x80) < var_a) | ((var_a + 0x80) > 0xffffffffffffffff));
        uint256 var_a = var_a + 0x80;
        require(((var_a + 0xa0) > 0xffffffffffffffff) | ((var_a + 0xa0) < var_a));
        var_a = var_a + 0xa0;
        require(msg.data.length > 0xffffffffffffffff);
        require(((var_a + (uint248((0x20 + (0x1f + msg.data.length)) + 0x1f))) < var_a) | ((var_a + (uint248((0x20 + (0x1f + msg.data.length)) + 0x1f))) > 0xffffffffffffffff));
        (bool success, bytes memory ret0) = address(0x18a141656a01f5d78e4ef0f3fd474ba99abb9582).Unresolved_(var_p); // delegatecall
        require(!ret0.length, CustomError_5a836a5f());
        require(!address(0x18a141656a01f5d78e4ef0f3fd474ba99abb9582).code.length, CustomError_5a836a5f());
        return ;
        return ;
    }
    
    /// @custom:selector    0xdea305ef
    /// @custom:signature   getChildManagers() public payable returns (uint256)
    function getChildManagers() public payable returns (uint256) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        require(msg.data.length > 0xffffffffffffffff);
        require(((var_c + (uint248((0x20 + (0x1f + msg.data.length)) + 0x1f))) < var_c) | ((var_c + (uint248((0x20 + (0x1f + msg.data.length)) + 0x1f))) > 0xffffffffffffffff));
        (bool success, bytes memory ret0) = address(0x18a141656a01f5d78e4ef0f3fd474ba99abb9582).Unresolved_(var_g); // delegatecall
        require(!ret0.length, CustomError_5a836a5f());
        require(!address(0x18a141656a01f5d78e4ef0f3fd474ba99abb9582).code.length, CustomError_5a836a5f());
        return ;
        return ;
    }
    
    /// @custom:selector    0x1ac4d079
    /// @custom:signature   operatorToAttestedKey(address arg0) public view returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function operatorToAttestedKey(address arg0) public view returns (uint256) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20);
        require(arg0 - (address(arg0)));
        address var_a = address(arg0);
        return storage_map_a[var_a];
    }
    
    /// @custom:selector    0xe735e495
    /// @custom:signature   getGovernanceSnapshot() public payable returns (uint256)
    function getGovernanceSnapshot() public payable returns (uint256) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        require(((var_a + 0xc0) > 0xffffffffffffffff) | ((var_a + 0xc0) < var_a));
        uint256 var_a = var_a + 0xc0;
        require(msg.data.length > 0xffffffffffffffff);
        require(((var_a + (uint248((0x20 + (0x1f + msg.data.length)) + 0x1f))) < var_a) | ((var_a + (uint248((0x20 + (0x1f + msg.data.length)) + 0x1f))) > 0xffffffffffffffff));
        (bool success, bytes memory ret0) = address(0x18a141656a01f5d78e4ef0f3fd474ba99abb9582).Unresolved_(var_m); // delegatecall
        require(!ret0.length, CustomError_5a836a5f());
        require(!address(0x18a141656a01f5d78e4ef0f3fd474ba99abb9582).code.length, CustomError_5a836a5f());
        return ;
        return ;
    }
}
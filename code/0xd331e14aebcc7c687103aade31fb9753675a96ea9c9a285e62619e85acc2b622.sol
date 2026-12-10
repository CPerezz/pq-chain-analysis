// heimdall 0.9.2 decompile of 0xb0cb6e71dce856b0f5eb6e9cabfb1ede8d2049df, runtime code at block 26,590,000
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
    uint256 public constant proxiableUUID = e07c8dba;
    uint256 public constant entryPoint = 383729706848401342124629491441490834404733931529;
    bytes public constant UPGRADE_INTERFACE_VERSION = 0xBytes([53, 46, 48, 46, 48]);
    
    mapping(bytes32 => bytes32) storage_map_g;
    mapping(bytes32 => bytes32) storage_map_e;
    uint64 store_a;
    bytes32 store_c;
    mapping(bytes32 => bytes32) storage_map_b;
    bytes32 store_f;
    mapping(bytes32 => bytes32) storage_map_d;
    
    event PolicyUpdated(address, address);
    event Upgraded(address);
    event Initialized(uint64);
    error CustomError_00000000();
    event ERC7913ThresholdSet(uint64);
    
    /// @custom:selector    0x3be13fa3
    /// @custom:signature   Unresolved_3be13fa3(uint256 arg0, uint256 arg1, address arg2) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_3be13fa3(uint256 arg0, uint256 arg1, address arg2) public payable {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x60);
        require(arg0 > 0xffffffffffffffff);
        require(!(arg0 + 0x23) < msg.data.length);
        require(arg0 > 0xffffffffffffffff);
        require(((var_c + (uint248((0x20 + (arg0 << 0x05)) + 0x1f))) > 0xffffffffffffffff) | ((var_c + (uint248((0x20 + (arg0 << 0x05)) + 0x1f))) < var_c));
        uint256 var_c = var_c + (uint248((0x20 + (arg0 << 0x05)) + 0x1f));
        require((arg0 + 0x24) + (arg0 << 0x05) > msg.data.length);
        require((arg0 + 0x24) < ((arg0 + 0x24) + (arg0 << 0x05)));
        require(msg.data[arg0 + 0x24] > 0xffffffffffffffff);
        require(!((arg0 + 0x24) + (msg.data[arg0 + 0x24]) + 0x1f) < msg.data.length);
        require(msg.data[(arg0 + 0x24) + (msg.data[arg0 + 0x24])] > 0xffffffffffffffff);
        require(((var_c + (uint248((0x20 + (0x1f + (msg.data[(arg0 + 0x24) + (msg.data[arg0 + 0x24])]))) + 0x1f))) > 0xffffffffffffffff) | ((var_c + (uint248((0x20 + (0x1f + (msg.data[(arg0 + 0x24) + (msg.data[arg0 + 0x24])]))) + 0x1f))) < var_c));
        require(((arg0 + 0x24) + (msg.data[arg0 + 0x24]) + 0x20) + (msg.data[(arg0 + 0x24) + (msg.data[arg0 + 0x24])]) > msg.data.length);
        require(arg1 - (uint64(arg1)));
        require(arg2 - (address(arg2)));
        require(!(uint64(store_a)), CustomError_0c41dd6c());
        require(0x01 == (uint64(store_a)), CustomError_0c41dd6c());
        require(!(!uint64(store_a)), CustomError_0c41dd6c());
        require(address(this).code.length, CustomError_0c41dd6c());
        store_a = (uint192(store_a)) | 0x01;
        require(!(bytes1(store_a >> 0x40)), CustomError_0c41dd6c());
        require(!(bytes1(store_a >> 0x40)), CustomError_0c41dd6c());
        require(!(bytes1(store_a >> 0x40)), CustomError_0c41dd6c());
        require(!(bytes1(store_a >> 0x40)), CustomError_0c41dd6c());
        require(var_f == 0x14, CustomError_0c41dd6c());
        require(bytes1(store_a >> 0x40), CustomError_0c41dd6c());
        require(var_f > 0x13, CustomError_0c41dd6c());
        require(var_f < 0x14, CustomError_0c41dd6c());
        require(!(address(var_g >> 0x60).code.length), CustomError_0c41dd6c());
        require(!(var_f > 0x13), CustomError_0c41dd6c());
        require(!(uint64(arg1)), CustomError_8249d757());
        store_a = (uint192(store_a)) | (uint64(arg1));
        require(store_a < (uint64(store_a)), CustomError_8249d757());
        emit ERC7913ThresholdSet(uint64(arg1));
        require(address(arg2) == address(this), CustomError_447d2d0b());
        require(!(!address(arg2)), CustomError_447d2d0b());
        var_b = 0x01ffc9a700000000000000000000000000000000000000000000000000000000;
        (bool success, bytes memory ret0) = address(arg2).{ gas: 0x7530 }Unresolved_01ffc9a7(var_b); // staticcall
        require(0, CustomError_447d2d0b());
        var_b = 0x4f6fea2900000000000000000000000000000000000000000000000000000000;
        (bool success, bytes memory ret0) = address(arg2).{ gas: 0x7530 }Unresolved_01ffc9a7(var_b); // staticcall
        store_a = (address(arg2)) | (uint96(store_a));
        emit PolicyUpdated(address(store_a), address(arg2));
        require(!(bytes1(store_a >> 0x40)), CustomError_447d2d0b());
        var_a = var_a;
        store_a = uint248(store_a);
        emit Initialized(0x01);
        require(!((ret0.length > 0x1f) & (var_a)), CustomError_447d2d0b());
        var_a = 0x01ffc9a700000000000000000000000000000000000000000000000000000000;
        var_b = 0xffffffff00000000000000000000000000000000000000000000000000000000;
        (bool success, bytes memory ret0) = address(arg2).{ gas: 0x7530 }Unresolved_01ffc9a7(var_b); // staticcall
        if (!(ret0.length > 0x1f) & (var_a)) {
        }
        store_a = (uint248(store_a)) | 0x010000000000000000;
        require(!(bytes1(store_a >> 0x40)), CustomError_d7e6bcf8());
        require(!(bytes1(store_a >> 0x40)), CustomError_d7e6bcf8());
        require(!(bytes1(store_a >> 0x40)), CustomError_d7e6bcf8());
        require(!(!uint64(store_a)), CustomError_f92ee8a9());
    }
    
    /// @custom:selector    0x1626ba7e
    /// @custom:signature   Unresolved_1626ba7e(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3) public view returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg18446744073709551615 ["uint256", "bytes32", "int256"]
    function Unresolved_1626ba7e(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3) public view returns (uint256) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x40);
        require(arg1 > 0xffffffffffffffff);
        require(arg1 > 0xffffffffffffffff);
        require(!arg1);
        require(arg1 < 0x40);
        require(!(arg1 + 0x20) > (arg1 + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0));
        require((arg1 + 0x20) > (arg1 + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0));
        require(0);
        require(uint64(store_a));
        require(!0 < (uint64(store_a)));
        require(0 < (uint64(store_a)));
        return 0xffffffff00000000000000000000000000000000000000000000000000000000;
        return 0x1626ba7e00000000000000000000000000000000000000000000000000000000;
        require(0 < 0);
        require(!0 < 0);
        require(!msg.data[0] < ((msg.data.length - 0) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe1));
        require(msg.data[0 + msg.data[0]] > 0xffffffffffffffff);
        require((0x20 + (0 + msg.data[0])) > (msg.data.length - (msg.data[0 + msg.data[0]])));
        require(msg.data[0 + msg.data[0]] > 0xffffffffffffffff);
        require(((var_d + (uint248((0x20 + (0x1f + (msg.data[0 + msg.data[0]]))) + 0x1f))) > 0xffffffffffffffff) | ((var_d + (uint248((0x20 + (0x1f + (msg.data[0 + msg.data[0]]))) + 0x1f))) < var_d));
        require((0x20 + (0 + msg.data[0])) + (msg.data[0 + msg.data[0]]) > msg.data.length);
        var_a = var_a;
        require(!storage_map_b[var_g]);
        require(!0);
        return 0x1626ba7e00000000000000000000000000000000000000000000000000000000;
        return 0xffffffff00000000000000000000000000000000000000000000000000000000;
        if (0 > 0xffffffffffffffff) {
            if (uint64(store_a)) {
            }
            require(0 > 0xffffffffffffffff);
            require(!((arg1 + 0x20) + (arg1 + 0x20)) > 0xffffffffffffffff);
            require(!((arg1 + 0x20) + (arg1 + 0x20)) > 0xffffffffffffffff);
            require(!((arg1 + 0x20) + (arg1 + 0x20)) > 0xffffffffffffffff);
            require((arg1 + 0x20) + (arg1 + 0x20) > 0xffffffffffffffff);
            require(0x01);
        }
    }
    
    /// @custom:selector    0x4f1ef286
    /// @custom:signature   Unresolved_4f1ef286(address arg0, uint256 arg1) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_4f1ef286(address arg0, uint256 arg1) public payable {
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x40);
        require(arg0 - (address(arg0)));
        require(arg1 > 0xffffffffffffffff);
        require(arg1 > 0xffffffffffffffff, CustomError_e07c8dba());
        require(((var_c + (uint248((0x20 + (0x1f + (arg1))) + 0x1f))) > 0xffffffffffffffff) | ((var_c + (uint248((0x20 + (0x1f + (arg1))) + 0x1f))) < var_c), CustomError_e07c8dba());
        uint256 var_c = var_c + (uint248((0x20 + (0x1f + (arg1))) + 0x1f));
        require(!(0xb0cb6e71dce856b0f5eb6e9cabfb1ede8d2049df == address(this)), CustomError_e07c8dba());
        require(0xb0cb6e71dce856b0f5eb6e9cabfb1ede8d2049df == address(this), CustomError_e07c8dba());
        require(!(msg.sender == address(this)), CustomError_4c9c8ce3());
        require(!(0x433709009b8330fda32311df1c2afa402ed8d009 == msg.sender), CustomError_4c9c8ce3());
        (bool success, bytes memory ret0) = address(arg0).proxiableUUID(); // staticcall
        var_a = var_a;
        require(0 - var_a, CustomError_4c9c8ce3());
        require(!address(arg0).code.length, CustomError_4c9c8ce3());
        store_a = (address(arg0)) | (uint96(store_a));
        emit Upgraded(address(arg0));
        require(!var_c.length, CustomError_d6bda275());
        (bool success, bytes memory ret0) = address(arg0).Unresolved_(var_g); // delegatecall
        require(!ret0.length, CustomError_d6bda275());
        var_c = (var_c + ret0.length) + 0x20;
        if (ret0.length) {
        }
        require(msg.value, CustomError_b398979f());
        require(0x20 > ret0.length);
        require(((var_c + 0x20) > 0xffffffffffffffff) | ((var_c + 0x20) < var_c));
        var_c = var_c + 0x20;
        require(((var_c + 0x20) - var_c) < 0x20);
        require(!(msg.sender == address(this)), CustomError_7cf8632b());
        require(!(address(store_a) == 0xb0cb6e71dce856b0f5eb6e9cabfb1ede8d2049df), CustomError_e07c8dba());
    }
    
    /// @custom:selector    0x01ffc9a7
    /// @custom:signature   supportsInterface(bytes4 arg0) public view returns (bool)
    /// @param              arg0 ["uint32", "bytes4", "int32"]
    function supportsInterface(bytes4 arg0) public view returns (bool) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20);
        require(arg0 - (uint32(arg0)));
        require(!(uint32(arg0)) == 0x4f6fea2900000000000000000000000000000000000000000000000000000000);
        require(uint32(arg0) == 0x4f6fea2900000000000000000000000000000000000000000000000000000000);
        return !(!uint64(store_a));
        require(!(uint32(arg0)) == 0x19822f7c00000000000000000000000000000000000000000000000000000000);
        return !(!(uint32(arg0)) == 0x19822f7c00000000000000000000000000000000000000000000000000000000);
        return !(!0x01ffc9a700000000000000000000000000000000000000000000000000000000 == (uint32(arg0)));
    }
    
    /// @custom:selector    0x3e1b0812
    /// @custom:signature   getNonce(uint192 arg0) public payable returns (uint256)
    /// @param              arg0 ["uint192", "bytes24", "int192"]
    function getNonce(uint192 arg0) public payable returns (uint256) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20);
        require(arg0 - (uint192(arg0)));
        address var_b = address(this);
        (bool success, bytes memory ret0) = address(0x433709009b8330fda32311df1c2afa402ed8d009).Unresolved_35567e1a(var_b); // staticcall
        return 0;
        require(0x20 > ret0.length);
        require(((var_d + 0x20) > 0xffffffffffffffff) | ((var_d + 0x20) < var_d));
        uint256 var_d = var_d + 0x20;
        require(((var_d + 0x20) - var_d) < 0x20);
        return var_d.length;
    }
    
    /// @custom:selector    0xd087d288
    /// @custom:signature   getNonce() public payable returns (uint256)
    function getNonce() public payable returns (uint256) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        address var_b = address(this);
        (bool success, bytes memory ret0) = address(0x433709009b8330fda32311df1c2afa402ed8d009).Unresolved_35567e1a(var_b); // staticcall
        return 0;
        require(0x20 > ret0.length);
        require(((var_d + 0x20) > 0xffffffffffffffff) | ((var_d + 0x20) < var_d));
        uint256 var_d = var_d + 0x20;
        require(((var_d + 0x20) - var_d) < 0x20);
        return var_d.length;
    }
    
    /// @custom:selector    0x17c4de35
    /// @custom:signature   setThreshold(uint64 arg0) public payable
    /// @param              arg0 ["uint64", "bytes8", "int64"]
    function setThreshold(uint64 arg0) public payable {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20);
        require(arg0 - (uint64(arg0)));
        require(!(msg.sender == address(this)), CustomError_8249d757());
        require(!(0x433709009b8330fda32311df1c2afa402ed8d009 == msg.sender), CustomError_8249d757());
        require(!(uint64(arg0)), CustomError_8249d757());
        store_a = (uint192(store_a)) | (uint64(arg0));
        require(store_a < (uint64(store_a)), CustomError_8249d757());
        emit ERC7913ThresholdSet(uint64(arg0));
        require(!(msg.sender == address(this)), CustomError_7cf8632b());
    }
    
    /// @custom:selector    0x7d4163d3
    /// @custom:signature   setPolicy(address arg0) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function setPolicy(address arg0) public payable {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20);
        require(arg0 - (address(arg0)));
        require(!(msg.sender == address(this)), CustomError_447d2d0b());
        require(!(0x433709009b8330fda32311df1c2afa402ed8d009 == msg.sender), CustomError_447d2d0b());
        require(address(arg0) == address(this), CustomError_447d2d0b());
        require(!(!address(arg0)), CustomError_447d2d0b());
        var_b = 0x01ffc9a700000000000000000000000000000000000000000000000000000000;
        (bool success, bytes memory ret0) = address(arg0).{ gas: 0x7530 }Unresolved_01ffc9a7(var_b); // staticcall
        require(0, CustomError_447d2d0b());
        var_b = 0x4f6fea2900000000000000000000000000000000000000000000000000000000;
        (bool success, bytes memory ret0) = address(arg0).{ gas: 0x7530 }Unresolved_01ffc9a7(var_b); // staticcall
        var_a = var_a;
        store_a = (address(arg0)) | (uint96(store_a));
        emit PolicyUpdated(address(store_a), address(arg0));
        require(!((ret0.length > 0x1f) & (var_a)), CustomError_447d2d0b());
        store_a = (address(arg0)) | (uint96(store_a));
        emit PolicyUpdated(address(store_a), address(arg0));
        var_a = 0x01ffc9a700000000000000000000000000000000000000000000000000000000;
        var_b = 0xffffffff00000000000000000000000000000000000000000000000000000000;
        (bool success, bytes memory ret0) = address(arg0).{ gas: 0x7530 }Unresolved_01ffc9a7(var_b); // staticcall
        if (!(ret0.length > 0x1f) & (var_a)) {
        }
        require(!(msg.sender == address(this)), CustomError_7cf8632b());
    }
    
    /// @custom:selector    0xb715be81
    /// @custom:signature   getSignerCount() public view returns (uint256)
    function getSignerCount() public view returns (uint256) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        return store_a;
    }
    
    /// @custom:selector    0x42cde4e8
    /// @custom:signature   threshold() public view returns (uint64)
    function threshold() public view returns (uint64) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        return uint64(store_a);
    }
    
    /// @custom:selector    0x4f6fea29
    /// @custom:signature   Unresolved_4f6fea29(address arg0, uint256 arg1) public payable returns (address)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_4f6fea29(address arg0, uint256 arg1) public payable returns (address) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x40);
        require(arg0 - (address(arg0)));
        require(arg1 > 0xffffffffffffffff);
        require(arg1 > 0xffffffffffffffff);
        require(!address(store_a));
        address var_c = address(arg0);
        (bool success, bytes memory ret0) = address(store_a).Unresolved_4f6fea29(var_c); // staticcall
        require(0);
        require(!0);
        require(0xffffffffffffffffffffffff0000000000000000000000000000000000000001);
        return address(this);
        return 0;
        return 0;
        require(0x01);
        require(!0x01);
        return 0;
        require(0x20 > ret0.length);
        require(((var_h + 0x20) > 0xffffffffffffffff) | ((var_h + 0x20) < var_h));
        uint256 var_h = var_h + 0x20;
        require(((var_h + 0x20) - var_h) < 0x20);
        require(var_h.length - (address(var_h.length)));
        require(0x01);
        require(!0x01);
        return 0;
        return address(this);
    }
    
    /// @custom:selector    0x96d4110b
    /// @custom:signature   Unresolved_96d4110b(uint256 arg0, uint256 arg1) public view
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_96d4110b(uint256 arg0, uint256 arg1) public view {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20);
        require(arg0 > 0xffffffffffffffff);
        require(arg0 > 0xffffffffffffffff);
        require(!msg.sender == address(this));
        require(!0x433709009b8330fda32311df1c2afa402ed8d009 == msg.sender);
        require(arg0 > 0xffffffffffffffff);
        require(((var_c + (uint248((0x20 + (arg0 << 0x05)) + 0x1f))) > 0xffffffffffffffff) | ((var_c + (uint248((0x20 + (arg0 << 0x05)) + 0x1f))) < var_c));
        uint256 var_c = var_c + (uint248((0x20 + (arg0 << 0x05)) + 0x1f));
        require(((0x04 + arg0) + 0x20) < (((0x04 + arg0) + 0x20) + (arg0 << 0x05)));
        require((arg0 + 0x20) > 0xffffffffffffffff);
        require((arg0 + 0x20) + (arg0 + 0x20) > 0xffffffffffffffff);
        require(((var_c + (uint248((0x20 + (0x1f + ((arg0 + 0x20) + (arg0 + 0x20)))) + 0x1f))) > 0xffffffffffffffff) | ((var_c + (uint248((0x20 + (0x1f + ((arg0 + 0x20) + (arg0 + 0x20)))) + 0x1f))) < var_c));
        require(var_f == 0x14, CustomError_0c41dd6c());
        require(bytes1(store_a >> 0x40), CustomError_0c41dd6c());
        require(var_f > 0x13, CustomError_0c41dd6c());
        require(var_f < 0x14, CustomError_0c41dd6c());
        require(!(address(var_g >> 0x60).code.length), CustomError_0c41dd6c());
        require(!(var_f > 0x13), CustomError_0c41dd6c());
        require(!(msg.sender == address(this)), CustomError_7cf8632b());
    }
    
    /// @custom:selector    0x43b98665
    /// @custom:signature   Unresolved_43b98665(uint256 arg0) public view returns (bool)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_43b98665(uint256 arg0) public view returns (bool) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20);
        require(arg0 > 0xffffffffffffffff);
        require(arg0 > 0xffffffffffffffff);
        require(((var_c + (uint248((0x20 + (0x1f + (arg0))) + 0x1f))) > 0xffffffffffffffff) | ((var_c + (uint248((0x20 + (0x1f + (arg0))) + 0x1f))) < var_c));
        var_a = var_a;
        return storage_map_b[var_g];
    }
    
    /// @custom:selector    0xce1e4626
    /// @custom:signature   getPolicy() public view returns (address)
    function getPolicy() public view returns (address) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        return address(store_a);
    }
    
    /// @custom:selector    0xa8bef9cc
    /// @custom:signature   Unresolved_a8bef9cc(uint256 arg0, uint64 arg1) public view
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint64", "bytes8", "int64"]
    function Unresolved_a8bef9cc(uint256 arg0, uint64 arg1) public view {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x40);
        require(arg0 > 0xffffffffffffffff);
        require(arg0 > 0xffffffffffffffff);
        require(arg1 - (uint64(arg1)));
        require(!(msg.sender == address(this)), CustomError_7cf8632b());
        require(!(0x433709009b8330fda32311df1c2afa402ed8d009 == msg.sender), CustomError_7cf8632b());
        require(arg0 > 0xffffffffffffffff, CustomError_7cf8632b());
        require(((var_c + (uint248((0x20 + (arg0 << 0x05)) + 0x1f))) > 0xffffffffffffffff) | ((var_c + (uint248((0x20 + (arg0 << 0x05)) + 0x1f))) < var_c), CustomError_7cf8632b());
        uint256 var_c = var_c + (uint248((0x20 + (arg0 << 0x05)) + 0x1f));
        require(arg0 > 0xffffffffffffffff, CustomError_7cf8632b());
        require((store_a ^ ((0xffffffffffffffff ^ store_a) * (0xffffffffffffffff < store_a))) - ((store_a ^ ((0xffffffffffffffff ^ store_a) * (0xffffffffffffffff < store_a))) ^ ((store_a ^ ((0xffffffffffffffff ^ store_a) * (0xffffffffffffffff < store_a))) * (!store_a == ((0xffffffffffffffff ^ store_a) * (0xffffffffffffffff < store_a))))) > 0xffffffffffffffff, CustomError_7cf8632b());
        require(((var_c + (uint248((0x20 + ((store_a ^ ((0xffffffffffffffff ^ store_a) * (0xffffffffffffffff < store_a))) - ((store_a ^ ((0xffffffffffffffff ^ store_a) * (0xffffffffffffffff < store_a))) ^ ((store_a ^ ((0xffffffffffffffff ^ store_a) * (0xffffffffffffffff < store_a))) * (!store_a == ((0xffffffffffffffff ^ store_a) * (0xffffffffffffffff < store_a))))) << 0x05)) + 0x1f))) > 0xffffffffffffffff) | ((var_c + (uint248((0x20 + ((store_a ^ ((0xffffffffffffffff ^ store_a) * (0xffffffffffffffff < store_a))) - ((store_a ^ ((0xffffffffffffffff ^ store_a) * (0xffffffffffffffff < store_a))) ^ ((store_a ^ ((0xffffffffffffffff ^ store_a) * (0xffffffffffffffff < store_a))) * (!store_a == ((0xffffffffffffffff ^ store_a) * (0xffffffffffffffff < store_a))))) << 0x05)) + 0x1f))) < var_c), CustomError_7cf8632b());
        var_c = var_c + (uint248((0x20 + ((store_a ^ ((0xffffffffffffffff ^ store_a) * (0xffffffffffffffff < store_a))) - ((store_a ^ ((0xffffffffffffffff ^ store_a) * (0xffffffffffffffff < store_a))) ^ ((store_a ^ ((0xffffffffffffffff ^ store_a) * (0xffffffffffffffff < store_a))) * (!store_a == ((0xffffffffffffffff ^ store_a) * (0xffffffffffffffff < store_a))))) << 0x05)) + 0x1f));
        require((store_a ^ ((0xffffffffffffffff ^ store_a) * (0xffffffffffffffff < store_a))) - ((store_a ^ ((0xffffffffffffffff ^ store_a) * (0xffffffffffffffff < store_a))) ^ ((store_a ^ ((0xffffffffffffffff ^ store_a) * (0xffffffffffffffff < store_a))) * (!store_a == ((0xffffffffffffffff ^ store_a) * (0xffffffffffffffff < store_a))))) > 0xffffffffffffffff, CustomError_7cf8632b());
        require(0 < ((0x20 + ((store_a ^ ((0xffffffffffffffff ^ store_a) * (0xffffffffffffffff < store_a))) - ((store_a ^ ((0xffffffffffffffff ^ store_a) * (0xffffffffffffffff < store_a))) ^ ((store_a ^ ((0xffffffffffffffff ^ store_a) * (0xffffffffffffffff < store_a))) * (!store_a == ((0xffffffffffffffff ^ store_a) * (0xffffffffffffffff < store_a))))) << 0x05)) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0), CustomError_7cf8632b());
        require(0 < ((store_a ^ ((0xffffffffffffffff ^ store_a) * (0xffffffffffffffff < store_a))) - ((store_a ^ ((0xffffffffffffffff ^ store_a) * (0xffffffffffffffff < store_a))) ^ ((store_a ^ ((0xffffffffffffffff ^ store_a) * (0xffffffffffffffff < store_a))) * (!store_a == ((0xffffffffffffffff ^ store_a) * (0xffffffffffffffff < store_a)))))), CustomError_7cf8632b());
        require(!(bytes1(store_c)), CustomError_7cf8632b());
        require(((store_c >> 0x01) < 0x20) == (bytes1(store_c)), CustomError_7cf8632b());
        require(!(bytes1(store_c)), CustomError_7cf8632b());
        require(0x01 == (bytes1(store_c)), CustomError_7cf8632b());
        require(0 < (store_c >> 0x01), CustomError_7cf8632b());
        require(((var_c + (uint248((((var_c + 0) + 0x20) - var_c) + 0x1f))) > 0xffffffffffffffff) | ((var_c + (uint248((((var_c + 0) + 0x20) - var_c) + 0x1f))) < var_c), CustomError_7cf8632b());
        var_c = var_c + (uint248((((var_c + 0) + 0x20) - var_c) + 0x1f));
        require(((var_c + (uint248((0 - var_c) + 0x1f))) > 0xffffffffffffffff) | ((var_c + (uint248((0 - var_c) + 0x1f))) < var_c), CustomError_7cf8632b());
        require(!(msg.sender == address(this)), CustomError_7cf8632b());
    }
    
    /// @custom:selector    0x7cc2046b
    /// @custom:signature   Unresolved_7cc2046b(uint256 arg0, uint256 arg1) public view
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_7cc2046b(uint256 arg0, uint256 arg1) public view {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20);
        require(arg0 > 0xffffffffffffffff);
        require(arg0 > 0xffffffffffffffff);
        require(!msg.sender == address(this));
        require(!0x433709009b8330fda32311df1c2afa402ed8d009 == msg.sender);
        require(arg0 > 0xffffffffffffffff);
        require(((var_c + (uint248((0x20 + (arg0 << 0x05)) + 0x1f))) > 0xffffffffffffffff) | ((var_c + (uint248((0x20 + (arg0 << 0x05)) + 0x1f))) < var_c));
        uint256 var_c = var_c + (uint248((0x20 + (arg0 << 0x05)) + 0x1f));
        require(((0x04 + arg0) + 0x20) < (((0x04 + arg0) + 0x20) + (arg0 << 0x05)));
        require((arg0 + 0x20) > 0xffffffffffffffff);
        require((arg0 + 0x20) + (arg0 + 0x20) > 0xffffffffffffffff);
        require(((var_c + (uint248((0x20 + (0x1f + ((arg0 + 0x20) + (arg0 + 0x20)))) + 0x1f))) > 0xffffffffffffffff) | ((var_c + (uint248((0x20 + (0x1f + ((arg0 + 0x20) + (arg0 + 0x20)))) + 0x1f))) < var_c));
        var_a = var_a;
        if (!storage_map_d[var_f]) {
            require(!storage_map_d[var_f], CustomError_b3a2e4cb());
            require((storage_map_d[var_f] + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff) > storage_map_d[var_f], CustomError_b3a2e4cb());
            require((store_a + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff) > store_a, CustomError_b3a2e4cb());
            require((storage_map_d[var_f] + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff) - (store_a + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff), CustomError_b3a2e4cb());
            var_a = var_a;
            require(!((store_a + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff) < store_a), CustomError_b3a2e4cb());
            require(!(bytes1(storage_map_e[var_a])), CustomError_b3a2e4cb());
            var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
            require(((storage_map_e[var_a] >> 0x01) < 0x20) == (bytes1(storage_map_e[var_a])), CustomError_b3a2e4cb());
            require(!(bytes1(storage_map_e[var_a])), CustomError_b3a2e4cb());
            uint256 var_a = keccak256(var_a) + (store_a + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff);
            require(0x01 == (bytes1(storage_map_e[var_a])), CustomError_b3a2e4cb());
        }
        require(!store_a, CustomError_b3a2e4cb());
        require(!0, CustomError_b3a2e4cb());
        require(store_a < (uint64(store_a)), CustomError_8249d757());
        require(!(msg.sender == address(this)), CustomError_7cf8632b());
    }
    
    /// @custom:selector    0x95fcd041
    /// @custom:signature   getSigners(uint64 arg0, uint64 arg1) public view returns (bytes memory)
    /// @param              arg0 ["uint64", "bytes8", "int64"]
    /// @param              arg1 ["uint64", "bytes8", "int64"]
    function getSigners(uint64 arg0, uint64 arg1) public view returns (bytes memory) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x40);
        require(arg0 - (uint64(arg0)));
        require(arg1 - (uint64(arg1)));
        require(((uint64(arg1) ^ store_a) * (uint64(arg1) < store_a) ^ store_a) - (((uint64(arg1) ^ store_a) * (uint64(arg1) < store_a) ^ store_a) ^ (uint64(arg0) ^ ((uint64(arg1) ^ store_a) * (uint64(arg1) < store_a) ^ store_a) * (uint64(arg0) < ((uint64(arg1) ^ store_a) * (uint64(arg1) < store_a) ^ store_a)))) > 0xffffffffffffffff);
        require(((var_c + (uint248((0x20 + (((uint64(arg1) ^ store_a) * (uint64(arg1) < store_a) ^ store_a) - (((uint64(arg1) ^ store_a) * (uint64(arg1) < store_a) ^ store_a) ^ (uint64(arg0) ^ ((uint64(arg1) ^ store_a) * (uint64(arg1) < store_a) ^ store_a) * (uint64(arg0) < ((uint64(arg1) ^ store_a) * (uint64(arg1) < store_a) ^ store_a)))) << 0x05)) + 0x1f))) > 0xffffffffffffffff) | ((var_c + (uint248((0x20 + (((uint64(arg1) ^ store_a) * (uint64(arg1) < store_a) ^ store_a) - (((uint64(arg1) ^ store_a) * (uint64(arg1) < store_a) ^ store_a) ^ (uint64(arg0) ^ ((uint64(arg1) ^ store_a) * (uint64(arg1) < store_a) ^ store_a) * (uint64(arg0) < ((uint64(arg1) ^ store_a) * (uint64(arg1) < store_a) ^ store_a)))) << 0x05)) + 0x1f))) < var_c));
        uint64 var_c = var_c + (uint248((0x20 + (((uint64(arg1) ^ store_a) * (uint64(arg1) < store_a) ^ store_a) - (((uint64(arg1) ^ store_a) * (uint64(arg1) < store_a) ^ store_a) ^ (uint64(arg0) ^ ((uint64(arg1) ^ store_a) * (uint64(arg1) < store_a) ^ store_a) * (uint64(arg0) < ((uint64(arg1) ^ store_a) * (uint64(arg1) < store_a) ^ store_a)))) << 0x05)) + 0x1f));
        require(((uint64(arg1) ^ store_a) * (uint64(arg1) < store_a) ^ store_a) - (((uint64(arg1) ^ store_a) * (uint64(arg1) < store_a) ^ store_a) ^ (uint64(arg0) ^ ((uint64(arg1) ^ store_a) * (uint64(arg1) < store_a) ^ store_a) * (uint64(arg0) < ((uint64(arg1) ^ store_a) * (uint64(arg1) < store_a) ^ store_a)))) > 0xffffffffffffffff);
        require(0 < ((0x20 + (((uint64(arg1) ^ store_a) * (uint64(arg1) < store_a) ^ store_a) - (((uint64(arg1) ^ store_a) * (uint64(arg1) < store_a) ^ store_a) ^ (uint64(arg0) ^ ((uint64(arg1) ^ store_a) * (uint64(arg1) < store_a) ^ store_a) * (uint64(arg0) < ((uint64(arg1) ^ store_a) * (uint64(arg1) < store_a) ^ store_a)))) << 0x05)) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0));
        require(0 < (((uint64(arg1) ^ store_a) * (uint64(arg1) < store_a) ^ store_a) - (((uint64(arg1) ^ store_a) * (uint64(arg1) < store_a) ^ store_a) ^ (uint64(arg0) ^ ((uint64(arg1) ^ store_a) * (uint64(arg1) < store_a) ^ store_a) * (uint64(arg0) < ((uint64(arg1) ^ store_a) * (uint64(arg1) < store_a) ^ store_a))))));
        require(!bytes1(store_f));
        require(((store_f >> 0x01) < 0x20) == (bytes1(store_f)));
        require(!bytes1(store_f));
        require(0x01 == (bytes1(store_f)));
        require(0 < (store_f >> 0x01));
        require(((var_c + (uint248((((var_c + 0) + 0x20) - var_c) + 0x1f))) > 0xffffffffffffffff) | ((var_c + (uint248((((var_c + 0) + 0x20) - var_c) + 0x1f))) < var_c));
        var_c = var_c + (uint248((((var_c + 0) + 0x20) - var_c) + 0x1f));
        require(((var_c + (uint248((0 - var_c) + 0x1f))) > 0xffffffffffffffff) | ((var_c + (uint248((0 - var_c) + 0x1f))) < var_c));
        return abi.encodePacked(0x20, var_c.length);
    }
    
    /// @custom:selector    0x19822f7c
    /// @custom:signature   Unresolved_19822f7c(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3, uint256 arg4, uint256 arg5) public payable returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg8 ["uint256", "bytes32", "int256"]
    /// @param              arg18446744073709551615 ["uint256", "bytes32", "int256"]
    function Unresolved_19822f7c(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3, uint256 arg4, uint256 arg5) public payable returns (uint256) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x60);
        require(arg0 > 0xffffffffffffffff);
        require(((msg.data.length - arg0) + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc) < 0x0120);
        require(msg.sender - 0x433709009b8330fda32311df1c2afa402ed8d009);
        require(arg0 + (msg.data[arg0 + 0x0104]) > 0xffffffffffffffff);
        require(!address(store_a));
        require(arg0 + (arg0 + 0x60) > 0xffffffffffffffff);
        address var_c = address(this);
        (bool success, bytes memory ret0) = address(store_a).Unresolved_4f6fea29(var_c); // staticcall
        require(0 == 0xffffffffffffffffffffffffffffffffffffffff);
        require(!(arg0) + (msg.data[arg0 + 0x0104]));
        require(arg0 + (msg.data[arg0 + 0x0104]) < 0x40);
        require(!(0x20 + (arg0 + (msg.data[arg0 + 0x0104]))) > (arg0 + (msg.data[arg0 + 0x0104]) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0));
        require((0x20 + (arg0 + (msg.data[arg0 + 0x0104]))) > (arg0 + (msg.data[arg0 + 0x0104]) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0));
        require(0);
        require(uint64(store_a));
        require(!0 < (uint64(store_a)));
        require(0 < (uint64(store_a)));
        require(arg2);
        require(((var_h + 0x20) > 0xffffffffffffffff) | ((var_h + 0x20) < var_h));
        (bool success, bytes memory ret0) = address(msg.sender).transfer(arg2);
        return 0x01;
        return 0x01;
        require(arg2);
        return 0;
        require(0 < 0);
        require(!0 < 0);
        require(!msg.data[0] < ((msg.data.length - 0) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe1));
        require(msg.data[0 + msg.data[0]] > 0xffffffffffffffff);
        if ((0x20 + (0 + msg.data[0])) > (msg.data.length - (msg.data[0 + msg.data[0]]))) {
            require((0x20 + (0 + msg.data[0])) > (msg.data.length - (msg.data[0 + msg.data[0]])));
            require(msg.data[0 + msg.data[0]] > 0xffffffffffffffff);
            var_h = var_h + (uint248((0x20 + (0x1f + (msg.data[0 + msg.data[0]]))) + 0x1f));
            require(((var_h + (uint248((0x20 + (0x1f + (msg.data[0 + msg.data[0]]))) + 0x1f))) > 0xffffffffffffffff) | ((var_h + (uint248((0x20 + (0x1f + (msg.data[0 + msg.data[0]]))) + 0x1f))) < var_h));
            var_a = var_a;
            require((0x20 + (0 + msg.data[0])) + (msg.data[0 + msg.data[0]]) > msg.data.length);
            require(!storage_map_g[var_l]);
        }
        if (0 > 0xffffffffffffffff) {
            if (uint64(store_a)) {
            }
            if (!((0x20 + (arg0 + (msg.data[arg0 + 0x0104]))) + (0x20 + (arg0 + (msg.data[arg0 + 0x0104])))) > 0xffffffffffffffff) {
                require(0 > 0xffffffffffffffff);
                require(!((0x20 + (arg0 + (msg.data[arg0 + 0x0104]))) + (0x20 + (arg0 + (msg.data[arg0 + 0x0104])))) > 0xffffffffffffffff);
                require(!((0x20 + (arg0 + (msg.data[arg0 + 0x0104]))) + (0x20 + (arg0 + (msg.data[arg0 + 0x0104])))) > 0xffffffffffffffff);
                require(!((0x20 + (arg0 + (msg.data[arg0 + 0x0104]))) + (0x20 + (arg0 + (msg.data[arg0 + 0x0104])))) > 0xffffffffffffffff);
                require((0x20 + (arg0 + (msg.data[arg0 + 0x0104]))) + (0x20 + (arg0 + (msg.data[arg0 + 0x0104]))) > 0xffffffffffffffff);
            }
            require(0x01);
            require(!0);
            require(address(0).code.length);
            require(arg0 + (msg.data[arg0 + 0x0104]) - 0x41);
            require(((0x20 + (arg0 + (msg.data[arg0 + 0x0104]))) + 0x20) > 0x7fffffffffffffffffffffffffffffff5d576e7357a4501ddfe92f46681b20a0);
            require(!0x03 < 0x04);
        }
        address var_a = ecrecover(arg1, bytes1((0x20 + (arg0 + (msg.data[arg0 + 0x0104]))) + 0x40), (0x20 + (arg0 + (msg.data[arg0 + 0x0104]))), ((0x20 + (arg0 + (msg.data[arg0 + 0x0104]))) + 0x20));
        require(!var_o);
        if (!address(var_a)) {
        }
        if (0x20 > ret0.length) {
        }
    }
    
    /// @custom:selector    0x2c7fa495
    /// @custom:signature   Unresolved_2c7fa495(uint256 arg0, uint256 arg1, uint64 arg2) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint64", "bytes8", "int64"]
    function Unresolved_2c7fa495(uint256 arg0, uint256 arg1, uint64 arg2) public payable {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x60);
        require(arg0 > 0xffffffffffffffff);
        require(arg0 > 0xffffffffffffffff);
        require(arg1 > 0xffffffffffffffff);
        require(arg1 > 0xffffffffffffffff);
        require(arg2 - (uint64(arg2)));
        require(!msg.sender == address(this));
        require(!0x433709009b8330fda32311df1c2afa402ed8d009 == msg.sender);
        require(arg0 > 0xffffffffffffffff);
        require(((var_c + (uint248((0x20 + (arg0 << 0x05)) + 0x1f))) > 0xffffffffffffffff) | ((var_c + (uint248((0x20 + (arg0 << 0x05)) + 0x1f))) < var_c));
        uint256 var_c = var_c + (uint248((0x20 + (arg0 << 0x05)) + 0x1f));
        require(((0x04 + arg0) + 0x20) < (((0x04 + arg0) + 0x20) + (arg0 << 0x05)));
        require((arg0 + 0x20) > 0xffffffffffffffff);
        require((arg0 + 0x20) + (arg0 + 0x20) > 0xffffffffffffffff);
        require(((var_c + (uint248((0x20 + (0x1f + ((arg0 + 0x20) + (arg0 + 0x20)))) + 0x1f))) > 0xffffffffffffffff) | ((var_c + (uint248((0x20 + (0x1f + ((arg0 + 0x20) + (arg0 + 0x20)))) + 0x1f))) < var_c));
        require(var_f == 0x14, CustomError_0c41dd6c());
        require(bytes1(store_a >> 0x40), CustomError_0c41dd6c());
        require(var_f > 0x13, CustomError_0c41dd6c());
        require(var_f < 0x14, CustomError_0c41dd6c());
        require(!(address(var_g >> 0x60).code.length), CustomError_0c41dd6c());
        require(!(var_f > 0x13), CustomError_0c41dd6c());
        require(!(uint64(arg2)), CustomError_8249d757());
        store_a = (uint192(store_a)) | (uint64(arg2));
        require(store_a < (uint64(store_a)), CustomError_8249d757());
        require(!(msg.sender == address(this)), CustomError_7cf8632b());
    }
}
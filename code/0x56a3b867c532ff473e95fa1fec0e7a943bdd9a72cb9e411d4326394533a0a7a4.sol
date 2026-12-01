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
    uint256 public constant unresolved_593af9df = 928609455600311509673034919785164310178607615114;
    uint256 public constant vaultFacet = 903352636480945507994169921736728346205935409002;
    
    uint64 store_n; // storage slot: 0x03
    bytes32 store_l; // storage slot: 0x04
    bytes store_c; // storage slot: 0x05
    bytes store_b; // storage slot: 0x08
    address store_e; // storage slot: 0x09
    bytes store_f; // storage slot: 0x0b
    bytes32 automataVerifiera; // storage slot: 0x0e
    address public automataVerifier; // storage slot: 0x0f
    address public unresolved_bcb89c8a; // storage slot: 0x10
    address store_j; // storage slot: 0x11
    uint8 store_h; // storage slot: 0x11
    uint64 store_x; // storage slot: 0x12
    bytes32 store_v; // storage slot: 0x18
    address store_o; // storage slot: 0x19
    bytes32 store_p; // storage slot: 0x19
    uint256 store_r; // storage slot: 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffbf601132
    address store_q; // storage slot: var_a
    bytes store_z; // storage slot: arg0 * 0x03 + keccak256(0x12) + 0x01
    uint8 store_y; // storage slot: arg0 * 0x03 + keccak256(0x12) + 0x02
    
    mapping(uint256 => bytes32) storage_map_k; // storage slot: 0x01
    mapping(address => bytes32) storage_map_g; // storage slot: 0x06
    mapping(address => bytes) storage_map_d; // storage slot: 0x07
    mapping(address => uint8) storage_map_s; // storage slot: 0x0a
    mapping(address => bytes32) storage_map_i; // storage slot: 0x0c
    mapping(address => bytes32) storage_map_w; // storage slot: 0x0d
    mapping(uint256 => mapping(uint64 => address)) public unresolved_7876fa3f; // storage slot: 0x13
    mapping(uint256 => uint8) storage_map_m; // storage slot: 0x14
    
    error InvalidPublicKey(address);
    event Event_bc7cd75a();
    
    /// @custom:selector    0x4dd0a0c9
    /// @custom:signature   committeeThreshold() public view returns (uint256)
    function committeeThreshold() public view returns (uint256) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0);
        return store_b;
    }
    
    /// @custom:selector    0xfe5e8240
    /// @custom:signature   getCommitteeConfig() public view returns (bytes memory)
    function getCommitteeConfig() public view returns (bytes memory) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0);
        if (!(var_c + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & var_c + 0x20 - var_c + 0x1f) < var_c | var_c + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & var_c + 0x20 - var_c + 0x1f) > 0xffffffffffffffff)) {
            uint256 var_c = var_c + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & var_c + 0x20 - var_c + 0x1f);
            if (var_e <= 0xffffffffffffffff && !(var_c + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x20 + (var_e << 0x05) + 0x1f) < var_c | var_c + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x20 + (var_e << 0x05) + 0x1f) > 0xffffffffffffffff)) {
                uint256 var_c = var_c + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x20 + (var_e << 0x05) + 0x1f);
                if (var_e <= 0xffffffffffffffff) {
                    if (0 < var_e) {
                        if (0 < var_e && (storage_map_d[address(var_g)] >> 0x01 < 0x20 != (storage_map_d[address(var_g)] & 0x01) && (0x01 == (storage_map_d[address(var_g)] & 0x01) && !(var_c + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x20 + var_c - var_c + 0x1f) < var_c | var_c + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x20 + var_c - var_c + 0x1f) > 0xffffffffffffffff)))) {
                            uint256 var_c = var_c + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x20 + var_c - var_c + 0x1f);
                        }
                    } else {
                        if (0 >= var_e) {
                            return abi.encodePacked(0x80, var_c + 0x80 + 0x20 - var_c, store_b, var_e, var_e, var_e);
                        }
                    }
                }
            }
        }
    }
    
    /// @custom:selector    0xe735e495
    /// @custom:signature   getGovernanceSnapshot() public payable returns (uint256)
    function getGovernanceSnapshot() public payable returns (uint256) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0);
        if (!(var_a + 0xc0 > 0xffffffffffffffff | var_a + 0xc0 < var_a)) {
            uint256 var_a = var_a + 0xc0;
            if (msg.data.length <= 0xffffffffffffffff && !(var_a + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + msg.data.length) + 0x1f) < var_a | var_a + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + msg.data.length) + 0x1f) > 0xffffffffffffffff)) {
                uint256 var_a = var_a + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + msg.data.length) + 0x1f);
                (bool success, bytes memory ret0) = address(0x9e3bbbb2759d06dcdd728c1e216f8495f468976a).Unresolved_(memory[0x20 + var_a:0x20 + var_a + var_m]); // delegatecall
                require(success);
                if (!ret0.length) {
                    require(address(0x9e3bbbb2759d06dcdd728c1e216f8495f468976a).code.length, CustomError_5a836a5f());
                }
                return ;
            }
        }
    }
    
    /// @custom:selector    0x0ef240a0
    /// @custom:signature   getSecurityCouncil() public view returns (string memory)
    function getSecurityCouncil() public view returns (string memory) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0);
        if (!(var_c + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & var_c + 0x20 - var_c + 0x1f) < var_c | var_c + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & var_c + 0x20 - var_c + 0x1f) > 0xffffffffffffffff)) {
            return abi.encodePacked(0x40, store_f, var_g);
        }
    }
    
    /// @custom:selector    0x9fd7285c
    /// @custom:signature   getVaults(uint16 arg0, uint16 arg1) public payable returns (uint256)
    /// @param              arg0 ["uint16", "bytes2", "int16"]
    /// @param              arg1 ["uint16", "bytes2", "int16"]
    function getVaults(uint16 arg0, uint16 arg1) public payable returns (uint256) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x40);
        require(!(arg0 - arg0));
        require(!(arg1 - arg1));
        if (msg.data.length <= 0xffffffffffffffff && !(var_c + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + msg.data.length) + 0x1f) < var_c | var_c + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + msg.data.length) + 0x1f) > 0xffffffffffffffff)) {
            uint256 var_c = var_c + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + msg.data.length) + 0x1f);
            (bool success, bytes memory ret0) = address(0x9e3bbbb2759d06dcdd728c1e216f8495f468976a).Unresolved_(memory[0x20 + var_c:0x20 + var_c + var_g]); // delegatecall
            require(success);
            if (!ret0.length) {
                require(address(0x9e3bbbb2759d06dcdd728c1e216f8495f468976a).code.length, CustomError_5a836a5f());
            }
            return ;
        }
    }
    
    /// @custom:selector    0x6d70f7ae
    /// @custom:signature   isOperator(address arg0) public view returns (bool)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function isOperator(address arg0) public view returns (bool) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x20);
        require(!(arg0 - arg0));
        var_c = storage_map_g[arg0].field_0;
        return var_c;
    }
    
    /// @custom:selector    0x8782f5e5
    /// @custom:signature   managerRole() public view returns (bool)
    function managerRole() public view returns (bool) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0);
        if (0x02 > store_h) {
            return store_h;
        }
    }
    
    /// @custom:selector    0xe28d4906
    /// @custom:signature   operators(uint256 arg0) public view returns (address)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function operators(uint256 arg0) public view returns (address) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x20);
        require(arg0 < store_c);
        if (arg0 < store_c) {
            var_c = store_c[arg0].field_0;
            return var_c;
        }
    }
    
    /// @custom:selector    0x1ac4d079
    /// @custom:signature   operatorToAttestedKey(address arg0) public view returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function operatorToAttestedKey(address arg0) public view returns (uint256) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x20);
        require(!(arg0 - arg0));
        var_c = storage_map_i[arg0];
        return var_c;
    }
    
    /// @custom:selector    0x28c1f99b
    /// @custom:signature   registryContract() public view returns (address)
    function registryContract() public view returns (address) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0);
        return store_j;
    }
    
    /// @custom:selector    0x0666a232
    /// @custom:signature   Unresolved_0666a232(uint256 arg0) public view returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_0666a232(uint256 arg0) public view returns (uint256) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x20);
        var_c = storage_map_k[arg0];
        return var_c;
    }
    
    /// @custom:selector    0x0f60e014
    /// @custom:signature   Unresolved_0f60e014(uint256 arg0, address arg1, uint256 arg2, uint256 arg3, uint256 arg4) public view
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    function Unresolved_0f60e014(uint256 arg0, address arg1, uint256 arg2, uint256 arg3, uint256 arg4) public view {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0xa0);
        require(!(arg1 - arg1));
        require(arg2 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg2] <= 0xffffffffffffffff);
        require(arg3 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg3] <= 0xffffffffffffffff);
        require((msg.data[0x04 + arg3] << 0x05) + (0x04 + arg3) + 0x20 <= msg.data.length);
        require(arg4 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg4] <= 0xffffffffffffffff);
        require((msg.data[0x04 + arg4] << 0x05) + (0x04 + arg4) + 0x20 <= msg.data.length);
        uint256 var_a = var_a;
        uint256 var_a = var_a;
        if (!(var_g + 0xa0 < var_g | var_g + 0xa0 > 0xffffffffffffffff)) {
            uint256 var_g = var_g + 0xa0;
            if (msg.data[0x04 + arg2] <= 0xffffffffffffffff && !(var_g + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + msg.data[0x04 + arg2]) + 0x1f) < var_g | var_g + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + msg.data[0x04 + arg2]) + 0x1f) > 0xffffffffffffffff)) {
                require(0x04 + arg2 + 0x20 + msg.data[0x04 + arg2] > msg.data.length);
            }
        }
    }
    
    /// @custom:selector    0x150ca7e1
    /// @custom:signature   Unresolved_150ca7e1(address arg0, uint256 arg1, uint256 arg2) public view
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    function Unresolved_150ca7e1(address arg0, uint256 arg1, uint256 arg2) public view {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x60);
        require(!(arg0 - arg0));
        require(arg1 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg1] <= 0xffffffffffffffff);
        require(arg2 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg2] <= 0xffffffffffffffff);
        if (msg.data[0x04 + arg1] <= 0xffffffffffffffff && !(var_c + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + msg.data[0x04 + arg1]) + 0x1f) < var_c | var_c + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + msg.data[0x04 + arg1]) + 0x1f) > 0xffffffffffffffff)) {
            uint256 var_d = msg.data[0x04 + arg1];
            require(0x04 + arg1 + 0x20 + msg.data[0x04 + arg1] > msg.data.length, CustomError_76c6c93a());
        }
    }
    
    /// @custom:selector    0x195fb285
    /// @custom:signature   Unresolved_195fb285(uint256 arg0) public view
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_195fb285(uint256 arg0) public view {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x40);
        require(arg0 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg0] <= 0xffffffffffffffff);
        require(store_l, CustomError_5c863113());
        uint256 var_a = var_a;
        uint256 var_a = var_a;
        uint256 var_a = var_a;
    }
    
    /// @custom:selector    0x23e3fdb2
    /// @custom:signature   Unresolved_23e3fdb2(uint256 arg0) public view returns (bool)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_23e3fdb2(uint256 arg0) public view returns (bool) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x20);
        if (0x02 > storage_map_m[arg0].field_0) {
            var_d = storage_map_m[arg0].field_0;
            return var_d;
        }
    }
    
    /// @custom:selector    0x244244e5
    /// @custom:signature   Unresolved_244244e5() public view returns (bytes memory)
    function Unresolved_244244e5() public view returns (bytes memory) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0);
        return abi.encodePacked(store_n, store_n);
    }
    
    /// @custom:selector    0x2b30cd81
    /// @custom:signature   Unresolved_2b30cd81(uint256 arg0) public view
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_2b30cd81(uint256 arg0) public view {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x20);
        if (!(var_a + 0x60 > 0xffffffffffffffff | var_a + 0x60 < var_a)) {
            uint256 var_a = var_a + 0x60;
            uint256 var_b = var_b;
        }
    }
    
    /// @custom:selector    0x33a30680
    /// @custom:signature   Unresolved_33a30680(uint256 arg0) public view returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_33a30680(uint256 arg0) public view returns (uint256) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x20);
        uint256 var_a = var_a;
        if (arg0 == var_a) {
            uint256 var_a = var_a;
            if (!(var_g + 0xa0 < var_g | var_g + 0xa0 > 0xffffffffffffffff)) {
                uint256 var_g = var_g + 0xa0;
                return keccak256(memory[var_g + 0x20:var_g + 0x20 + var_j]);
            }
        } else {
            return arg0;
        }
    }
    
    /// @custom:selector    0x4178bf52
    /// @custom:signature   Unresolved_4178bf52(uint256 arg0, uint32 arg1, uint256 arg2, uint256 arg3) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint32", "bytes4", "int32"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    function Unresolved_4178bf52(uint256 arg0, uint32 arg1, uint256 arg2, uint256 arg3) public payable {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x80);
        require(arg0 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg0] <= 0xffffffffffffffff);
        require(!(arg1 - arg1));
        require(arg3 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg3] <= 0xffffffffffffffff);
        uint256 var_c = msg.data[0x04 + arg0];
        uint256 var_f = msg.data[0x04 + arg3];
        if (!(var_d + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + msg.data[0x04 + arg3]) + ((0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + msg.data[0x04 + arg0]) + (var_d + 0xa4) + 0x20) + 0x20 - var_d + 0x1f) < var_d | var_d + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + msg.data[0x04 + arg3]) + ((0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + msg.data[0x04 + arg0]) + (var_d + 0xa4) + 0x20) + 0x20 - var_d + 0x1f) > 0xffffffffffffffff)) {
            (bool success, bytes memory ret0) = address(0xa2a849c2f220ee41b725d8077286b807a8e74c8a).Unresolved_852038b8(0x80); // delegatecall
            require(success);
            require(address(0xa2a849c2f220ee41b725d8077286b807a8e74c8a).code.length, CustomError_5a836a5f());
            uint256 var_d = var_d + ret0.length + 0x20;
            require(var_d + var_p - var_d >= 0x40);
            require(var_q - address(var_q));
        }
    }
    
    /// @custom:selector    0x496452c4
    /// @custom:signature   Unresolved_496452c4(address arg0, uint256 arg1, uint256 arg2) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    /// @param              arg5 ["uint256", "bytes32", "int256"]
    function Unresolved_496452c4(address arg0, uint256 arg1, uint256 arg2) public payable {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0xc0);
        require(!(arg0 - arg0));
        require(arg4 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg4] <= 0xffffffffffffffff);
        require((msg.data[0x04 + arg4] << 0x05) + (0x04 + arg4) + 0x20 <= msg.data.length);
        require(arg5 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg5] <= 0xffffffffffffffff);
        require((msg.data[0x04 + arg5] << 0x05) + (0x04 + arg5) + 0x20 <= msg.data.length);
        require(arg0.code.length, CustomError_55299b49());
        (bool success, bytes memory ret0) = address(arg0).proxiableUUID(); // staticcall
        if (!success) {
            require(success, CustomError_55299b49());
            uint256 var_a = var_a;
            require(!var_a, CustomError_55299b49());
            uint256 var_a = var_a;
            uint256 var_a = var_a;
        }
    }
    
    /// @custom:selector    0x4f1ef286
    /// @custom:signature   Unresolved_4f1ef286(address arg0, uint256 arg1) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_4f1ef286(address arg0, uint256 arg1) public payable {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x40);
        require(!(arg0 - arg0));
        require(arg1 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg1] <= 0xffffffffffffffff);
        require(0xfdfc25e2986d7f246fddfdd641b51238c44c4658 != address(this), CustomError_9f03a026());
        require(store_o, CustomError_c8ab00cf());
        require(arg0 == store_o, CustomError_c8ab00cf());
        store_p = 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_p;
        uint256 var_a = var_a;
        (bool success, bytes memory ret0) = address(arg0).Unresolved_(memory[0x1d:0x1d + 0x04]); // staticcall
        require(!(var_c - var_a), CustomError_55299b49());
        emit Event_bc7cd75a(arg0);
        store_q = arg0;
        if (msg.data[0x04 + arg1]) {
            (bool success, bytes memory ret0) = address(arg0).Unresolved_(memory[var_d:var_d + msg.data[0x04 + arg1]]); // delegatecall
            require(success);
        }
    }
    
    /// @custom:selector    0x516715fe
    /// @custom:signature   Unresolved_516715fe(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    function Unresolved_516715fe(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3) public payable {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x20);
        require(arg0 <= 0xffffffffffffffff);
        require(msg.data.length - arg0 + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc >= 0x0580);
        store_r = 0x03;
        if (store_r) {
            require(address(this).code.length < (store_r >> 0x01 == 0x01), CustomError_f92ee8a9());
            require(msg.data[0x04 + arg0], CustomError_bfd8df42());
            require(!store_l, CustomError_8b8df4cc());
            store_l = msg.data[0x04 + arg0];
            require(msg.data[arg0 + 0x24] < msg.data.length - (0x04 + arg0) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe1);
            require(msg.data[0x04 + arg0 + msg.data[arg0 + 0x24]] <= 0xffffffffffffffff);
            require(0x20 + (0x04 + arg0 + msg.data[arg0 + 0x24]) <= msg.data.length - (msg.data[0x04 + arg0 + msg.data[arg0 + 0x24]] << 0x05));
            require(msg.data[arg0 + 0x44] < msg.data.length - (0x04 + arg0) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe1);
            require(msg.data[0x04 + arg0 + msg.data[arg0 + 0x44]] <= 0xffffffffffffffff);
            require(0x20 + (0x04 + arg0 + msg.data[arg0 + 0x44]) <= msg.data.length - (msg.data[0x04 + arg0 + msg.data[arg0 + 0x44]] << 0x05));
            require(!(msg.data[0x04 + arg0 + msg.data[arg0 + 0x44]] - msg.data[0x04 + arg0 + msg.data[arg0 + 0x24]]), CustomError_2d0825c1());
            require(0 < msg.data[0x04 + arg0 + msg.data[arg0 + 0x24]], CustomError_9a3f64e4());
            require(msg.data[arg0 + 0x24] < msg.data.length - (0x04 + arg0) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe1);
            require(msg.data[0x04 + arg0 + msg.data[arg0 + 0x24]] <= 0xffffffffffffffff);
            require(0x20 + (0x04 + arg0 + msg.data[arg0 + 0x24]) <= msg.data.length - (msg.data[0x04 + arg0 + msg.data[arg0 + 0x24]] << 0x05));
            if (0 < msg.data[0x04 + arg0 + msg.data[arg0 + 0x24]]) {
                require(!(msg.data[0x20 + (0x04 + arg0 + msg.data[arg0 + 0x24])] - address(msg.data[0x20 + (0x04 + arg0 + msg.data[arg0 + 0x24])])));
                require(msg.data[arg0 + 0x44] < msg.data.length - (0x04 + arg0) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe1);
                require(msg.data[0x04 + arg0 + msg.data[arg0 + 0x44]] <= 0xffffffffffffffff);
                require(0x20 + (0x04 + arg0 + msg.data[arg0 + 0x44]) <= msg.data.length - (msg.data[0x04 + arg0 + msg.data[arg0 + 0x44]] << 0x05));
                if (0 < msg.data[0x04 + arg0 + msg.data[arg0 + 0x44]]) {
                    require(msg.data[0x20 + (0x04 + arg0 + msg.data[arg0 + 0x44])] < msg.data.length - (0x20 + (0x04 + arg0 + msg.data[arg0 + 0x44])) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe1);
                    require(msg.data[0x20 + (0x04 + arg0 + msg.data[arg0 + 0x44]) + msg.data[0x20 + (0x04 + arg0 + msg.data[arg0 + 0x44])]] <= 0xffffffffffffffff);
                    require(0x20 + (0x20 + (0x04 + arg0 + msg.data[arg0 + 0x44]) + msg.data[0x20 + (0x04 + arg0 + msg.data[arg0 + 0x44])]) <= msg.data.length - msg.data[0x20 + (0x04 + arg0 + msg.data[arg0 + 0x44]) + msg.data[0x20 + (0x04 + arg0 + msg.data[arg0 + 0x44])]]);
                    if (msg.data[0x20 + (0x04 + arg0 + msg.data[arg0 + 0x44]) + msg.data[0x20 + (0x04 + arg0 + msg.data[arg0 + 0x44])]] <= 0xffffffffffffffff && !(var_c + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + msg.data[0x20 + (0x04 + arg0 + msg.data[arg0 + 0x44]) + msg.data[0x20 + (0x04 + arg0 + msg.data[arg0 + 0x44])]]) + 0x1f) < var_c | var_c + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + msg.data[0x20 + (0x04 + arg0 + msg.data[arg0 + 0x44]) + msg.data[0x20 + (0x04 + arg0 + msg.data[arg0 + 0x44])]]) + 0x1f) > 0xffffffffffffffff)) {
                        uint256 var_c = var_c + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + msg.data[0x20 + (0x04 + arg0 + msg.data[arg0 + 0x44]) + msg.data[0x20 + (0x04 + arg0 + msg.data[arg0 + 0x44])]]) + 0x1f);
                        uint256 var_e = msg.data[0x20 + (0x20 + (0x04 + arg0 + msg.data[arg0 + 0x44]) + msg.data[0x20 + (0x04 + arg0 + msg.data[arg0 + 0x44])]):0x20 + (0x20 + (0x04 + arg0 + msg.data[arg0 + 0x44]) + msg.data[0x20 + (0x04 + arg0 + msg.data[arg0 + 0x44])]) + msg.data[0x20 + (0x04 + arg0 + msg.data[arg0 + 0x44]) + msg.data[0x20 + (0x04 + arg0 + msg.data[arg0 + 0x44])]]];
                        require(!storage_map_g[address(msg.data[0x20 + (0x04 + arg0 + msg.data[arg0 + 0x24])])].field_0, CustomError_42a86221());
                        if (storage_map_d[address(msg.data[0x20 + (0x04 + arg0 + msg.data[arg0 + 0x24])])] >> 0x01 < 0x20 != (storage_map_d[address(msg.data[0x20 + (0x04 + arg0 + msg.data[arg0 + 0x24])])] & 0x01)) {
                            require(!(storage_map_d[address(msg.data[0x20 + (0x04 + arg0 + msg.data[arg0 + 0x24])])] >> 0x01), CustomError_f58e21d4());
                            require(address(keccak256(memory[var_c + 0x20:var_c + 0x20 + var_h])) == address(msg.data[0x20 + (0x04 + arg0 + msg.data[arg0 + 0x24])]), CustomError_ffc44e88());
                            if (store_c < 0x010000000000000000) {
                                store_c += 0x01;
                                if (store_c < store_c) {
                                    store_c[store_c] = address(msg.data[0x20 + (0x04 + arg0 + msg.data[arg0 + 0x24])]) | store_c[store_c] & 0xffffffffffffffffffffffff0000000000000000000000000000000000000000;
                                    storage_map_g[address(msg.data[0x20 + (0x04 + arg0 + msg.data[arg0 + 0x24])])] = 0x01 | 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00 & storage_map_g[address(msg.data[0x20 + (0x04 + arg0 + msg.data[arg0 + 0x24])])];
                                    if (var_h <= 0xffffffffffffffff && (storage_map_d[address(msg.data[0x20 + (0x04 + arg0 + msg.data[arg0 + 0x24])])] >> 0x01 < 0x20 != (storage_map_d[address(msg.data[0x20 + (0x04 + arg0 + msg.data[arg0 + 0x24])])] & 0x01) && 0x01 == (var_h > 0x1f))) {
                                        storage_map_d[address(msg.data[0x20 + (0x04 + arg0 + msg.data[arg0 + 0x24])])][0] = ~(type(uint256).max >> (var_h << 0x03 & 0xf8)) & var_e;
                                        storage_map_d[address(msg.data[0x20 + (0x04 + arg0 + msg.data[arg0 + 0x24])])] = (var_h << 0x01) + 0x01;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        } else {
            if (!msg.data[0x04 + arg0]) {
                revert CustomError_bfd8df42();
            } else {
                revert CustomError_8b8df4cc();
            }
        }
    }
    
    /// @custom:selector    0x5350e725
    /// @custom:signature   Unresolved_5350e725(uint256 arg0, address arg1, address arg2, uint256 arg3, uint256 arg4) public pure
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg2 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    function Unresolved_5350e725(uint256 arg0, address arg1, address arg2, uint256 arg3, uint256 arg4) public pure {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0xa0);
        require(!(arg1 - arg1));
        require(!(arg2 - arg2));
        require(arg3 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg3] <= 0xffffffffffffffff);
        require((msg.data[0x04 + arg3] << 0x05) + (0x04 + arg3) + 0x20 <= msg.data.length);
        require(arg4 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg4] <= 0xffffffffffffffff);
        require((msg.data[0x04 + arg4] << 0x05) + (0x04 + arg4) + 0x20 <= msg.data.length);
        uint256 var_a = var_a;
    }
    
    /// @custom:selector    0x5a91e1d4
    /// @custom:signature   Unresolved_5a91e1d4(address arg0) public view returns (bool)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_5a91e1d4(address arg0) public view returns (bool) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x20);
        require(!(arg0 - arg0));
        var_c = storage_map_s[arg0].field_0;
        return var_c;
    }
    
    /// @custom:selector    0x66c21078
    /// @custom:signature   Unresolved_66c21078(address arg0, address arg1, uint256 arg2) public pure
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    function Unresolved_66c21078(address arg0, address arg1, uint256 arg2) public pure {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x60);
        require(!(arg0 - arg0));
        require(!(arg1 - arg1));
        require(arg2 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg2] <= 0xffffffffffffffff);
        if (msg.data[0x04 + arg2] <= 0xffffffffffffffff && !(var_c + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + msg.data[0x04 + arg2]) + 0x1f) < var_c | var_c + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + msg.data[0x04 + arg2]) + 0x1f) > 0xffffffffffffffff)) {
            require(0x04 + arg2 + 0x20 + msg.data[0x04 + arg2] > msg.data.length);
        }
    }
    
    /// @custom:selector    0x7ad3d820
    /// @custom:signature   Unresolved_7ad3d820(uint256 arg0, uint256 arg1, uint64 arg2, uint64 arg3, uint256 arg4, uint256 arg5) public view
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint64", "bytes8", "int64"]
    /// @param              arg3 ["uint64", "bytes8", "int64"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    /// @param              arg5 ["uint256", "bytes32", "int256"]
    function Unresolved_7ad3d820(uint256 arg0, uint256 arg1, uint64 arg2, uint64 arg3, uint256 arg4, uint256 arg5) public view {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0xc0);
        require(!(arg2 - arg2));
        require(!(arg3 - arg3));
        require(arg4 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg4] <= 0xffffffffffffffff);
        require((msg.data[0x04 + arg4] << 0x05) + (0x04 + arg4) + 0x20 <= msg.data.length);
        require(arg5 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg5] <= 0xffffffffffffffff);
        require((msg.data[0x04 + arg5] << 0x05) + (0x04 + arg5) + 0x20 <= msg.data.length);
        uint256 var_a = var_a;
    }
    
    /// @custom:selector    0x7dbca57f
    /// @custom:signature   Unresolved_7dbca57f(bool arg0, uint64 arg1) public payable returns (uint256)
    /// @param              arg0 ["bool", "uint8", "bytes1", "int8"]
    /// @param              arg1 ["uint64", "bytes8", "int64"]
    function Unresolved_7dbca57f(bool arg0, uint64 arg1) public payable returns (uint256) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x40);
        require(!(arg0 - uint8(arg0)));
        require(!(arg1 - arg1));
        if (msg.data.length <= 0xffffffffffffffff && !(var_c + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + msg.data.length) + 0x1f) < var_c | var_c + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + msg.data.length) + 0x1f) > 0xffffffffffffffff)) {
            uint256 var_c = var_c + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + msg.data.length) + 0x1f);
            (bool success, bytes memory ret0) = address(0x9e3bbbb2759d06dcdd728c1e216f8495f468976a).Unresolved_(memory[0x20 + var_c:0x20 + var_c + var_g]); // delegatecall
            require(success);
            if (!ret0.length) {
                require(address(0x9e3bbbb2759d06dcdd728c1e216f8495f468976a).code.length, CustomError_5a836a5f());
            }
            return ;
        }
    }
    
    /// @custom:selector    0x871b6a85
    /// @custom:signature   Unresolved_871b6a85(uint256 arg0, uint64 arg1, uint64 arg2, uint256 arg3, uint256 arg4, uint256 arg5, uint256 arg6) public view
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint64", "bytes8", "int64"]
    /// @param              arg2 ["uint64", "bytes8", "int64"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    /// @param              arg5 ["uint256", "bytes32", "int256"]
    /// @param              arg6 ["uint256", "bytes32", "int256"]
    function Unresolved_871b6a85(uint256 arg0, uint64 arg1, uint64 arg2, uint256 arg3, uint256 arg4, uint256 arg5, uint256 arg6) public view {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0xe0);
        require(!(arg1 - arg1));
        require(!(arg2 - arg2));
        require(arg5 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg5] <= 0xffffffffffffffff);
        require((msg.data[0x04 + arg5] << 0x05) + (0x04 + arg5) + 0x20 <= msg.data.length);
        require(arg6 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg6] <= 0xffffffffffffffff);
        require((msg.data[0x04 + arg6] << 0x05) + (0x04 + arg6) + 0x20 <= msg.data.length);
        uint256 var_a = var_a;
    }
    
    /// @custom:selector    0x9886de0f
    /// @custom:signature   Unresolved_9886de0f(bool arg0, uint64 arg1, uint256 arg2) public pure returns (uint256)
    /// @param              arg0 ["bool", "uint8", "bytes1", "int8"]
    /// @param              arg1 ["uint64", "bytes8", "int64"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    function Unresolved_9886de0f(bool arg0, uint64 arg1, uint256 arg2) public pure returns (uint256) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x60);
        require(!(arg0 - uint8(arg0)));
        require(!(arg1 - arg1));
        if (!(var_e + 0x80 < var_e | var_e + 0x80 > 0xffffffffffffffff)) {
            uint256 var_e = var_e + 0x80;
            var_h = keccak256(memory[var_e + 0x20:var_e + 0x20 + var_i]);
            return var_h;
        }
    }
    
    /// @custom:selector    0xa0b9af43
    /// @custom:signature   Unresolved_a0b9af43(bool arg0, uint64 arg1) public payable returns (uint256)
    /// @param              arg0 ["bool", "uint8", "bytes1", "int8"]
    /// @param              arg1 ["uint64", "bytes8", "int64"]
    function Unresolved_a0b9af43(bool arg0, uint64 arg1) public payable returns (uint256) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x40);
        require(!(arg0 - uint8(arg0)));
        require(!(arg1 - arg1));
        if (msg.data.length <= 0xffffffffffffffff && !(var_c + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + msg.data.length) + 0x1f) < var_c | var_c + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + msg.data.length) + 0x1f) > 0xffffffffffffffff)) {
            uint256 var_c = var_c + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + msg.data.length) + 0x1f);
            (bool success, bytes memory ret0) = address(0x9e3bbbb2759d06dcdd728c1e216f8495f468976a).Unresolved_(memory[0x20 + var_c:0x20 + var_c + var_g]); // delegatecall
            require(success);
            if (!ret0.length) {
                require(address(0x9e3bbbb2759d06dcdd728c1e216f8495f468976a).code.length, CustomError_5a836a5f());
            }
            return ;
        }
    }
    
    /// @custom:selector    0xa8322bfd
    /// @custom:signature   Unresolved_a8322bfd(bool arg0, uint64 arg1) public payable returns (uint256)
    /// @param              arg0 ["bool", "uint8", "bytes1", "int8"]
    /// @param              arg1 ["uint64", "bytes8", "int64"]
    function Unresolved_a8322bfd(bool arg0, uint64 arg1) public payable returns (uint256) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x40);
        require(!(arg0 - uint8(arg0)));
        require(!(arg1 - arg1));
        if (!(var_a + 0x80 < var_a | var_a + 0x80 > 0xffffffffffffffff)) {
            uint256 var_a = var_a + 0x80;
            if (!(var_a + 0xa0 > 0xffffffffffffffff | var_a + 0xa0 < var_a)) {
                uint256 var_a = var_a + 0xa0;
                if (msg.data.length <= 0xffffffffffffffff && !(var_a + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + msg.data.length) + 0x1f) < var_a | var_a + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + msg.data.length) + 0x1f) > 0xffffffffffffffff)) {
                    uint256 var_a = var_a + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + msg.data.length) + 0x1f);
                    (bool success, bytes memory ret0) = address(0x9e3bbbb2759d06dcdd728c1e216f8495f468976a).Unresolved_(memory[0x20 + var_a:0x20 + var_a + var_p]); // delegatecall
                    require(success);
                    if (!ret0.length) {
                        require(address(0x9e3bbbb2759d06dcdd728c1e216f8495f468976a).code.length, CustomError_5a836a5f());
                    }
                    return ;
                }
            }
        }
    }
    
    /// @custom:selector    0xb3b0a18f
    /// @custom:signature   Unresolved_b3b0a18f() public view returns (uint256)
    function Unresolved_b3b0a18f() public view returns (uint256) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0);
        return store_f;
    }
    
    /// @custom:selector    0xbec80fc6
    /// @custom:signature   Unresolved_bec80fc6(uint256 arg0, address arg1, address arg2, uint256 arg3, uint256 arg4, uint256 arg5) public pure
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg2 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    /// @param              arg5 ["uint256", "bytes32", "int256"]
    function Unresolved_bec80fc6(uint256 arg0, address arg1, address arg2, uint256 arg3, uint256 arg4, uint256 arg5) public pure {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0xc0);
        require(!(arg1 - arg1));
        require(!(arg2 - arg2));
        require(arg3 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg3] <= 0xffffffffffffffff);
        require(arg4 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg4] <= 0xffffffffffffffff);
        require((msg.data[0x04 + arg4] << 0x05) + (0x04 + arg4) + 0x20 <= msg.data.length);
        require(arg5 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg5] <= 0xffffffffffffffff);
        require((msg.data[0x04 + arg5] << 0x05) + (0x04 + arg5) + 0x20 <= msg.data.length);
        uint256 var_a = var_a;
    }
    
    /// @custom:selector    0xccf3b18a
    /// @custom:signature   Unresolved_ccf3b18a() public view returns (uint256)
    function Unresolved_ccf3b18a() public view returns (uint256) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0);
        return store_v;
    }
    
    /// @custom:selector    0xd5859f7d
    /// @custom:signature   Unresolved_d5859f7d(address arg0) public view returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_d5859f7d(address arg0) public view returns (uint256) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x20);
        require(!(arg0 - arg0));
        var_c = storage_map_w[arg0];
        return var_c;
    }
    
    /// @custom:selector    0xda2d69e2
    /// @custom:signature   Unresolved_da2d69e2(uint256 arg0, uint256 arg1, uint256 arg2) public pure
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    function Unresolved_da2d69e2(uint256 arg0, uint256 arg1, uint256 arg2) public pure {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x60);
        require(arg1 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg1] <= 0xffffffffffffffff);
        require((msg.data[0x04 + arg1] << 0x05) + (0x04 + arg1) + 0x20 <= msg.data.length);
        require(arg2 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg2] <= 0xffffffffffffffff);
        require((msg.data[0x04 + arg2] << 0x05) + (0x04 + arg2) + 0x20 <= msg.data.length);
    }
    
    /// @custom:selector    0xdd8ed530
    /// @custom:signature   Unresolved_dd8ed530(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3, uint256 arg4) public view
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    /// @param              arg5 ["uint256", "bytes32", "int256"]
    function Unresolved_dd8ed530(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3, uint256 arg4) public view {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0xc0);
        require(arg1 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg1] <= 0xffffffffffffffff);
        require(arg4 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg4] <= 0xffffffffffffffff);
        require((msg.data[0x04 + arg4] << 0x05) + (0x04 + arg4) + 0x20 <= msg.data.length);
        require(arg5 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg5] <= 0xffffffffffffffff);
        require((msg.data[0x04 + arg5] << 0x05) + (0x04 + arg5) + 0x20 <= msg.data.length);
        uint256 var_a = var_a;
        if (!(var_g + 0xa0 < var_g | var_g + 0xa0 > 0xffffffffffffffff)) {
            uint256 var_g = var_g + 0xa0;
            uint256 var_a = var_a;
            if (arg0 - var_a) {
                uint256 var_a = var_a;
                if (arg0 - var_a) {
                    uint256 var_a = var_a;
                    if (arg0 - var_a) {
                        uint256 var_a = var_a;
                        if (arg0 - var_a) {
                            uint256 var_a = var_a;
                            if (arg0 - var_a) {
                                uint256 var_a = var_a;
                                if (arg0 - var_a) {
                                    uint256 var_a = var_a;
                                    if (arg0 - var_a) {
                                        uint256 var_a = var_a;
                                        if (arg0 - var_a) {
                                            uint256 var_a = var_a;
                                            require(!(arg0 - var_a), CustomError_ab601898());
                                            require(0x04 + arg1 + 0x20 + msg.data[0x04 + arg1] - (0x04 + arg1 + 0x20) < 0x40);
                                        } else {
                                            require(0x04 + arg1 + 0x20 + msg.data[0x04 + arg1] - (0x04 + arg1 + 0x20) < 0x20);
                                        }
                                    } else {
                                        require(0x04 + arg1 + 0x20 + msg.data[0x04 + arg1] - (0x04 + arg1 + 0x20) < 0x20);
                                    }
                                } else {
                                    require(0x04 + arg1 + 0x20 + msg.data[0x04 + arg1] - (0x04 + arg1 + 0x20) < 0x20);
                                }
                            } else {
                                require(0x04 + arg1 + 0x20 + msg.data[0x04 + arg1] - (0x04 + arg1 + 0x20) < 0x20);
                            }
                        } else {
                            require(0x04 + arg1 + 0x20 + msg.data[0x04 + arg1] - (0x04 + arg1 + 0x20) >= 0x40);
                            require(msg.data[0x04 + arg1 + 0x20] <= 0xffffffffffffffff);
                            require(0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20] + 0x1f < 0x04 + arg1 + 0x20 + msg.data[0x04 + arg1]);
                        }
                    } else {
                        require(0x04 + arg1 + 0x20 + msg.data[0x04 + arg1] - (0x04 + arg1 + 0x20) >= 0x20);
                        require(msg.data[0x04 + arg1 + 0x20], CustomError_9a3f64e4());
                        require(store_c >= msg.data[0x04 + arg1 + 0x20], CustomError_9a3f64e4());
                    }
                } else {
                    require(0x04 + arg1 + 0x20 + msg.data[0x04 + arg1] - (0x04 + arg1 + 0x20) < 0x20);
                }
            } else {
                require(0x04 + arg1 + 0x20 + msg.data[0x04 + arg1] - (0x04 + arg1 + 0x20) >= 0x40);
                require(!(msg.data[0x04 + arg1 + 0x20] - address(msg.data[0x04 + arg1 + 0x20])));
                require(msg.data[0x04 + arg1 + 0x20 + 0x20] <= 0xffffffffffffffff);
                require(0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20 + 0x20] + 0x1f < 0x04 + arg1 + 0x20 + msg.data[0x04 + arg1]);
                if (msg.data[0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20 + 0x20]] <= 0xffffffffffffffff && !(var_g + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + msg.data[0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20 + 0x20]]) + 0x1f) < var_g | var_g + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + msg.data[0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20 + 0x20]]) + 0x1f) > 0xffffffffffffffff)) {
                    uint256 var_i = msg.data[0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20 + 0x20]];
                    require(0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20 + 0x20] + 0x20 + msg.data[0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20 + 0x20]] <= 0x04 + arg1 + 0x20 + msg.data[0x04 + arg1]);
                    require(!storage_map_g[address(msg.data[0x04 + arg1 + 0x20])].field_0, CustomError_42a86221());
                    if (storage_map_d[address(msg.data[0x04 + arg1 + 0x20])] >> 0x01 < 0x20 != (storage_map_d[address(msg.data[0x04 + arg1 + 0x20])] & 0x01)) {
                        if (storage_map_d[address(msg.data[0x04 + arg1 + 0x20])] >> 0x01) {
                            revert CustomError_f58e21d4();
                        } else {
                            revert CustomError_ffc44e88();
                        }
                    }
                }
            }
        }
    }
    
    /// @custom:selector    0xdea305ef
    /// @custom:signature   Unresolved_dea305ef() public payable returns (uint256)
    function Unresolved_dea305ef() public payable returns (uint256) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0);
        if (msg.data.length <= 0xffffffffffffffff && !(var_c + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + msg.data.length) + 0x1f) < var_c | var_c + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + msg.data.length) + 0x1f) > 0xffffffffffffffff)) {
            uint256 var_c = var_c + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + msg.data.length) + 0x1f);
            (bool success, bytes memory ret0) = address(0x9e3bbbb2759d06dcdd728c1e216f8495f468976a).Unresolved_(memory[0x20 + var_c:0x20 + var_c + var_g]); // delegatecall
            require(success);
            if (!ret0.length) {
                require(address(0x9e3bbbb2759d06dcdd728c1e216f8495f468976a).code.length, CustomError_5a836a5f());
            }
            return ;
        }
    }
    
    /// @custom:selector    0xe6a6072a
    /// @custom:signature   Unresolved_e6a6072a(uint256 arg0) public view returns (address)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_e6a6072a(uint256 arg0) public view returns (address) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x20);
        require(arg0 < store_e);
        if (arg0 < store_e) {
            var_c = store_e[arg0].field_0;
            return var_c;
        }
    }
    
    /// @custom:selector    0xe77d2d97
    /// @custom:signature   Unresolved_e77d2d97(address arg0) public view returns (bytes memory)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_e77d2d97(address arg0) public view returns (bytes memory) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x20);
        require(!(arg0 - arg0));
        if (storage_map_d[arg0] >> 0x01 < 0x20 != (storage_map_d[arg0] & 0x01) && (0x01 == (storage_map_d[arg0] & 0x01) && !(var_e + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & var_e + 0x20 - var_e + 0x1f) < var_e | var_e + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & var_e + 0x20 - var_e + 0x1f) > 0xffffffffffffffff))) {
            return abi.encodePacked(0x20, var_h);
        }
    }
    
    /// @custom:selector    0xe8e6af55
    /// @custom:signature   Unresolved_e8e6af55(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3, uint256 arg4) public view
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    function Unresolved_e8e6af55(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3, uint256 arg4) public view {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0xa0);
        require(arg2 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg2] <= 0xffffffffffffffff);
        require(arg3 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg3] <= 0xffffffffffffffff);
        require((msg.data[0x04 + arg3] << 0x05) + (0x04 + arg3) + 0x20 <= msg.data.length);
        require(arg4 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg4] <= 0xffffffffffffffff);
        require((msg.data[0x04 + arg4] << 0x05) + (0x04 + arg4) + 0x20 <= msg.data.length);
        uint256 var_a = var_a;
        if (!(var_g + 0xa0 < var_g | var_g + 0xa0 > 0xffffffffffffffff)) {
            uint256 var_g = var_g + 0xa0;
            uint256 var_a = var_a;
            if (arg1 - var_a) {
                uint256 var_a = var_a;
                if (arg1 - var_a) {
                    uint256 var_a = var_a;
                    if (arg1 - var_a) {
                        uint256 var_a = var_a;
                        if (arg1 - var_a) {
                            uint256 var_a = var_a;
                            if (arg1 - var_a) {
                                uint256 var_a = var_a;
                                if (arg1 - var_a) {
                                    uint256 var_a = var_a;
                                    if (arg1 - var_a) {
                                        uint256 var_a = var_a;
                                        if (arg1 - var_a) {
                                            uint256 var_a = var_a;
                                            require(!(arg1 - var_a), CustomError_ab601898());
                                            require(0x04 + arg2 + 0x20 + msg.data[0x04 + arg2] - (0x04 + arg2 + 0x20) < 0x40);
                                        } else {
                                            require(0x04 + arg2 + 0x20 + msg.data[0x04 + arg2] - (0x04 + arg2 + 0x20) < 0x20);
                                        }
                                    } else {
                                        require(0x04 + arg2 + 0x20 + msg.data[0x04 + arg2] - (0x04 + arg2 + 0x20) < 0x20);
                                    }
                                } else {
                                    require(0x04 + arg2 + 0x20 + msg.data[0x04 + arg2] - (0x04 + arg2 + 0x20) < 0x20);
                                }
                            } else {
                                require(0x04 + arg2 + 0x20 + msg.data[0x04 + arg2] - (0x04 + arg2 + 0x20) < 0x20);
                            }
                        } else {
                            require(0x04 + arg2 + 0x20 + msg.data[0x04 + arg2] - (0x04 + arg2 + 0x20) >= 0x40);
                            require(msg.data[0x04 + arg2 + 0x20] <= 0xffffffffffffffff);
                            require(0x04 + arg2 + 0x20 + msg.data[0x04 + arg2 + 0x20] + 0x1f < 0x04 + arg2 + 0x20 + msg.data[0x04 + arg2]);
                        }
                    } else {
                        require(0x04 + arg2 + 0x20 + msg.data[0x04 + arg2] - (0x04 + arg2 + 0x20) < 0x20, CustomError_9a3f64e4());
                    }
                } else {
                    require(0x04 + arg2 + 0x20 + msg.data[0x04 + arg2] - (0x04 + arg2 + 0x20) < 0x20);
                }
            } else {
                require(0x04 + arg2 + 0x20 + msg.data[0x04 + arg2] - (0x04 + arg2 + 0x20) >= 0x40);
                require(!(msg.data[0x04 + arg2 + 0x20] - address(msg.data[0x04 + arg2 + 0x20])));
                require(msg.data[0x04 + arg2 + 0x20 + 0x20] <= 0xffffffffffffffff);
                require(0x04 + arg2 + 0x20 + msg.data[0x04 + arg2 + 0x20 + 0x20] + 0x1f < 0x04 + arg2 + 0x20 + msg.data[0x04 + arg2]);
                if (msg.data[0x04 + arg2 + 0x20 + msg.data[0x04 + arg2 + 0x20 + 0x20]] <= 0xffffffffffffffff && !(var_g + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + msg.data[0x04 + arg2 + 0x20 + msg.data[0x04 + arg2 + 0x20 + 0x20]]) + 0x1f) < var_g | var_g + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + msg.data[0x04 + arg2 + 0x20 + msg.data[0x04 + arg2 + 0x20 + 0x20]]) + 0x1f) > 0xffffffffffffffff)) {
                    uint256 var_i = msg.data[0x04 + arg2 + 0x20 + msg.data[0x04 + arg2 + 0x20 + 0x20]];
                    require(0x04 + arg2 + 0x20 + msg.data[0x04 + arg2 + 0x20 + 0x20] + 0x20 + msg.data[0x04 + arg2 + 0x20 + msg.data[0x04 + arg2 + 0x20 + 0x20]] <= 0x04 + arg2 + 0x20 + msg.data[0x04 + arg2]);
                    require(!storage_map_g[address(msg.data[0x04 + arg2 + 0x20])].field_0, CustomError_42a86221());
                    if (storage_map_d[address(msg.data[0x04 + arg2 + 0x20])] >> 0x01 < 0x20 != (storage_map_d[address(msg.data[0x04 + arg2 + 0x20])] & 0x01)) {
                        if (storage_map_d[address(msg.data[0x04 + arg2 + 0x20])] >> 0x01) {
                            revert CustomError_f58e21d4();
                        } else {
                            revert CustomError_ffc44e88();
                        }
                    }
                }
            }
        }
    }
    
    /// @custom:selector    0xec5c18e2
    /// @custom:signature   Unresolved_ec5c18e2(bool arg0, uint64 arg1) public payable returns (uint256)
    /// @param              arg0 ["bool", "uint8", "bytes1", "int8"]
    /// @param              arg1 ["uint64", "bytes8", "int64"]
    function Unresolved_ec5c18e2(bool arg0, uint64 arg1) public payable returns (uint256) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x40);
        require(!(arg0 - uint8(arg0)));
        require(!(arg1 - arg1));
        if (!(var_a + 0xc0 > 0xffffffffffffffff | var_a + 0xc0 < var_a)) {
            uint256 var_a = var_a + 0xc0;
            if (msg.data.length <= 0xffffffffffffffff && !(var_a + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + msg.data.length) + 0x1f) < var_a | var_a + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + msg.data.length) + 0x1f) > 0xffffffffffffffff)) {
                uint256 var_a = var_a + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + msg.data.length) + 0x1f);
                (bool success, bytes memory ret0) = address(0x9e3bbbb2759d06dcdd728c1e216f8495f468976a).Unresolved_(memory[0x20 + var_a:0x20 + var_a + var_m]); // delegatecall
                require(success);
                if (!ret0.length) {
                    require(address(0x9e3bbbb2759d06dcdd728c1e216f8495f468976a).code.length, CustomError_5a836a5f());
                }
                return ;
            }
        }
    }
    
    /// @custom:selector    0xf698da25
    /// @custom:signature   Unresolved_f698da25() public view returns (uint256)
    function Unresolved_f698da25() public view returns (uint256) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0);
        require(store_l, CustomError_5c863113());
        uint256 var_a = var_a;
        uint256 var_a = var_a;
        uint256 var_a = var_a;
        if (!(var_g + 0xa0 < var_g | var_g + 0xa0 > 0xffffffffffffffff)) {
            uint256 var_g = var_g + 0xa0;
            var_i = keccak256(memory[var_g + 0x20:var_g + 0x20 + var_j]);
            return var_i;
        }
    }
    
    /// @custom:selector    0x8c64ea4a
    /// @custom:signature   vaults(uint256 arg0) public view returns (bytes memory)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function vaults(uint256 arg0) public view returns (bytes memory) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x20);
        require(arg0 < store_x);
        if (!(var_b + 0xa0 > 0xffffffffffffffff | var_b + 0xa0 < var_b)) {
            var_i = store_x[arg0 * 0x03].field_0;
            var_j = store_x[arg0 * 0x03].field_8;
            return abi.encodePacked(var_i, var_j, store_z, uint64(var_m), uint8(var_o), uint8(var_q), uint8(var_s), uint8(var_u));
        }
    }
    
    /// @custom:selector    0x93ea8a7d
    /// @custom:signature   withdrawalQuorum() public view returns (uint256)
    function withdrawalQuorum() public view returns (uint256) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0);
        return automataVerifiera;
    }
}
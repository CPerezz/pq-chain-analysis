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
    uint256 public constant currency0 = 74436002219873528103236706843206133882729197305;
    uint256 public constant currency1 = 1248875146012964071876423320777688075155124985543;
    uint256 public constant hooks = 0;
    uint256 public constant manager = 22154441650658625721468672576359056;
    uint256 public constant poolId = 25272924746855162305751921715496996829964684957169312026549161366664385589657;
    bytes public constant poolKey = 0000000000000000000000000d09d36644a4eb39a72636253fb02e7487caeef9000000000000000000000000dac17f958d2ee523a2206206994597c13d831ec7000000000000000000000000000000000000000000000000000000000000006400000000000000000000000000000000000000000000000000000000000000050000000000000000000000000000000000000000000000000000000000000000;
    uint256 public constant tickSpacing = 5;
    uint256 public constant unresolved_07ed5c82 = 1068033840915865630481293603709950697405699252109;
    uint256 public constant unresolved_a217fddf = 0;
    uint256 public constant unresolved_ddca3f43 = 100;
    uint256 public constant unresolved_f5b541a6 = 68480234572564484000009739288816226232004483193032960564416004514937613957417;
    
    bytes32 store_g; // storage slot: 0x01
    uint8 store_d; // storage slot: 0x01
    
    mapping(uint256 => mapping(address => bytes32)) storage_map_e; // storage slot: 0x00
    mapping(uint256 => bytes32) storage_map_b; // storage slot: 0x02
    mapping(bytes32 => uint256) storage_map_h; // storage slot: 0x04
    mapping(address => uint8) storage_map_f; // storage slot: 0xad3228b676f7d3cd4284a5443f17f1962b36e491b30a40b2405849e597ba5fb5
    mapping(uint256 => uint8) storage_map_a; // storage slot: var_c
    mapping(uint256 => uint8) storage_map_c; // storage slot: var_a
    
    error CustomError_00000000();
    event BotCreated(uint256, address);
    event Event_2f878811();
    event Event_5db9ee0a();
    event Event_62e78cea();
    event Event_f6391f5c();
    event Withdrawn(uint256, address, uint256);
    
    /// @custom:selector    0xb6ed0632
    /// @custom:signature   cancelOrder(uint256 arg0, uint256 arg1) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function cancelOrder(uint256 arg0, uint256 arg1) public payable {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x40);
        (bool success, bytes memory ret0) = address(0xbb144b363585e658aa037829e176b6bf8b6adf8d).Unresolved_6352211e(arg1); // staticcall
        require(success);
        if (!success) {
            require(msg.sender != 0, CustomError_5488a7c0());
            uint256 var_c = var_c;
            require(storage_map_a[var_c].field_0, CustomError_5488a7c0());
            require(storage_map_b[arg0].field_1, CustomError_0a9d39d4());
            require(!storage_map_b[arg0].field_32, CustomError_296af40b());
            require(storage_map_b[arg0].field_5[arg1], CustomError_0a9d39d4());
            if (storage_map_b[arg0].field_5[arg1].field_0 < 0x02 && (storage_map_b[arg0].field_5[arg1].field_0 && (!(11 - 11 < 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffff800000 | 11 - 11 > 0x7fffff) && (storage_map_b[arg0].field_5[arg1] != 0x8000000000000000000000000000000000000000000000000000000000000000 && (storage_map_b[arg0].field_5[arg1].field_0 < 0x02 && !(var_f + 0x80 > 0xffffffffffffffff | var_f + 0x80 < var_f)))))) {
                uint256 var_f = var_f + 0x80;
                if (!(var_f + 0x60 > 0xffffffffffffffff | var_f + 0x60 < var_f)) {
                    uint256 var_f = var_f + 0x60;
                }
            }
        }
    }
    
    /// @custom:selector    0x385b5d46
    /// @custom:signature   closeLimitOrder(uint256 arg0) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function closeLimitOrder(uint256 arg0) public payable {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x20);
        uint256 var_a = var_a;
        require(storage_map_c[var_a].field_0, CustomError_e2517d3f());
        require(storage_map_b[arg0].field_1, CustomError_0a9d39d4());
        require(!storage_map_b[arg0].field_32, CustomError_296af40b());
        if (!(var_h + 0x60 > 0xffffffffffffffff | var_h + 0x60 < var_h)) {
            uint256 var_h = var_h + 0x60;
            var_j = keccak256(memory[var_h + 0x20:var_h + 0x20 + var_k]);
            (bool success, bytes memory ret0) = address(0x04444c5dc75cb358380d2e3de08a90).Unresolved_1e2eaeaf(var_j); // staticcall
            require(success);
            if (!success && storage_map_b[arg0].field_0 < 0x02) {
                require(storage_map_b[arg0].field_0, CustomError_89a62870());
                require(11 >= 11, CustomError_89a62870());
                storage_map_b[arg0] = 0xffffffffffffffffffffffffffffffffffffffffffffffffffffff00ffffffff & storage_map_b[arg0] | 0x0100000000;
            }
        }
    }
    
    /// @custom:selector    0xbc157ac1
    /// @custom:signature   deposit(uint256 arg0, address arg1, uint256 arg2) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    function deposit(uint256 arg0, address arg1, uint256 arg2) public payable {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x60);
        require(!(arg1 - arg1));
        require(!store_d, CustomError_d93c0665());
        (bool success, bytes memory ret0) = address(0xbb144b363585e658aa037829e176b6bf8b6adf8d).Unresolved_6352211e(arg0); // staticcall
        require(success);
        if (!success) {
            require(!(0 - msg.sender), CustomError_9bf7dc12());
            require(arg2, CustomError_1f2a2005());
            require(arg1 == 0x0d09d36644a4eb39a72636253fb02e7487caeef9, CustomError_f5993428());
        }
    }
    
    /// @custom:selector    0x5f0959a8
    /// @custom:signature   getBotBalances(uint256 arg0) public pure
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function getBotBalances(uint256 arg0) public pure {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x20);
    }
    
    /// @custom:selector    0x53061026
    /// @custom:signature   getLimitOrder(uint256 arg0) public view returns (bool)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function getLimitOrder(uint256 arg0) public view returns (bool) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x20);
        require(storage_map_b[arg0].field_1, CustomError_0a9d39d4());
        if (storage_map_b[arg0].field_0 < 0x02) {
            var_d = storage_map_b[arg0].field_0;
            var_e = 11;
            var_f = storage_map_b[arg0].field_32;
            var_g = storage_map_b[arg0].field_2;
            var_h = storage_map_b[arg0].field_3;
            var_i = storage_map_b[arg0].field_4;
            return abi.encodePacked(var_d, var_e, var_f, var_g, var_h, var_i);
        }
    }
    
    /// @custom:selector    0x01ffc9a7
    /// @custom:signature   Unresolved_01ffc9a7(uint32 arg0) public pure returns (bool)
    /// @param              arg0 ["uint32", "bytes4", "int32"]
    function Unresolved_01ffc9a7(uint32 arg0) public pure returns (bool) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x20);
        require(!(arg0 - (arg0 & 0xffffffff00000000000000000000000000000000000000000000000000000000)));
        if ((arg0 & 0xffffffff00000000000000000000000000000000000000000000000000000000) != 0x7965db0b00000000000000000000000000000000000000000000000000000000) {
            return 0x01ffc9a700000000000000000000000000000000000000000000000000000000 == (arg0 & 0xffffffff00000000000000000000000000000000000000000000000000000000);
        } else {
            return (arg0 & 0xffffffff00000000000000000000000000000000000000000000000000000000) == 0x7965db0b00000000000000000000000000000000000000000000000000000000;
        }
    }
    
    /// @custom:selector    0x10318437
    /// @custom:signature   Unresolved_10318437(uint256 arg0, uint256 arg1) public view
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_10318437(uint256 arg0, uint256 arg1) public view {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x40);
        require(arg1 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg1] <= 0xffffffffffffffff);
        require((msg.data[0x04 + arg1] << 0x05) + (0x04 + arg1) + 0x20 <= msg.data.length);
        uint256 var_a = var_a;
        require(storage_map_c[var_a].field_0, CustomError_e2517d3f());
        require(storage_map_b[arg0].field_1, CustomError_0a9d39d4());
        require(storage_map_b[arg0].field_32, CustomError_4f40041a());
        if (0 < msg.data[0x04 + arg1] && 0 < msg.data[0x04 + arg1]) {
            require(storage_map_b[arg0].field_5[msg.data[0x04 + arg1 + 0x20]], CustomError_0a9d39d4());
            require(!storage_map_b[arg0].field_5[msg.data[0x04 + arg1 + 0x20]].field_7[msg.data[0x04 + arg1 + 0x20]].field_0, CustomError_646cf558());
            require(storage_map_b[arg0].field_5[msg.data[0x04 + arg1 + 0x20]].field_7[msg.data[0x04 + arg1 + 0x20]].field_1 > storage_map_b[arg0].field_5[msg.data[0x04 + arg1 + 0x20]].field_7[msg.data[0x04 + arg1 + 0x20]].field_3 * storage_map_b[arg0].field_5[msg.data[0x04 + arg1 + 0x20]].field_7[msg.data[0x04 + arg1 + 0x20]] % type(uint256).max - storage_map_b[arg0].field_5[msg.data[0x04 + arg1 + 0x20]].field_7[msg.data[0x04 + arg1 + 0x20]].field_3 * storage_map_b[arg0].field_5[msg.data[0x04 + arg1 + 0x20]].field_7[msg.data[0x04 + arg1 + 0x20]] - (storage_map_b[arg0].field_5[msg.data[0x04 + arg1 + 0x20]].field_7[msg.data[0x04 + arg1 + 0x20]].field_3 * storage_map_b[arg0].field_5[msg.data[0x04 + arg1 + 0x20]].field_7[msg.data[0x04 + arg1 + 0x20]] % type(uint256).max < storage_map_b[arg0].field_5[msg.data[0x04 + arg1 + 0x20]].field_7[msg.data[0x04 + arg1 + 0x20]].field_3 * storage_map_b[arg0].field_5[msg.data[0x04 + arg1 + 0x20]].field_7[msg.data[0x04 + arg1 + 0x20]]));
        }
    }
    
    /// @custom:selector    0x248a9ca3
    /// @custom:signature   Unresolved_248a9ca3(uint256 arg0) public view returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_248a9ca3(uint256 arg0) public view returns (uint256) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x20);
        var_c = storage_map_e[arg0].field_1;
        return var_c;
    }
    
    /// @custom:selector    0x2f2ff15d
    /// @custom:signature   Unresolved_2f2ff15d(uint256 arg0, address arg1) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_2f2ff15d(uint256 arg0, address arg1) public payable {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x40);
        require(!(arg1 - arg1));
        require(storage_map_e[storage_map_e[arg0].field_1][msg.sender].field_0, CustomError_e2517d3f());
        if (!storage_map_e[arg0][arg1].field_0) {
            storage_map_e[arg0][arg1] = 0x01 | 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00 & storage_map_e[arg0][arg1];
            emit Event_2f878811(arg0, arg1, msg.sender);
        }
    }
    
    /// @custom:selector    0x36568abe
    /// @custom:signature   Unresolved_36568abe(uint256 arg0, address arg1) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_36568abe(uint256 arg0, address arg1) public payable {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x40);
        require(!(arg1 - arg1));
        require(!(arg1 - msg.sender), CustomError_6697b232());
        if (storage_map_e[arg0][arg1].field_0) {
            storage_map_e[arg0][arg1] = 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00 & storage_map_e[arg0][arg1];
            emit Event_f6391f5c(arg0, arg1, msg.sender);
        }
    }
    
    /// @custom:selector    0x3f4ba83a
    /// @custom:signature   Unresolved_3f4ba83a() public payable
    function Unresolved_3f4ba83a() public payable {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0);
        require(storage_map_f[msg.sender].field_0, CustomError_e2517d3f());
        require(store_d, CustomError_8dfc202b());
        store_g = 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00 & store_g;
        emit Event_5db9ee0a(msg.sender);
    }
    
    /// @custom:selector    0x49cb53e9
    /// @custom:signature   Unresolved_49cb53e9(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3, uint256 arg4) public view
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    function Unresolved_49cb53e9(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3, uint256 arg4) public view {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0xa0);
        require(arg0 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg0] <= 0xffffffffffffffff);
        require((msg.data[0x04 + arg0] << 0x05) + (0x04 + arg0) + 0x20 <= msg.data.length);
        require(arg1 < 0x02);
        require(arg2 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg2] <= 0xffffffffffffffff);
        require((msg.data[0x04 + arg2] << 0x05) + (0x04 + arg2) + 0x20 <= msg.data.length);
        require(arg3 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg3] <= 0xffffffffffffffff);
        require((msg.data[0x04 + arg3] << 0x05) + (0x04 + arg3) + 0x20 <= msg.data.length);
        require(!(arg4 - 11));
        require(!store_d, CustomError_d93c0665());
        uint256 var_a = var_a;
        require(storage_map_c[var_a].field_0, CustomError_e2517d3f());
        require(msg.data[0x04 + arg0], CustomError_0a514b99());
        require(msg.data[0x04 + arg0] == msg.data[0x04 + arg2], CustomError_0a514b99());
        if (msg.data[0x04 + arg0] <= 0xffffffffffffffff && !(var_e + (0x20 + (msg.data[0x04 + arg0] << 0x05) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) > 0xffffffffffffffff | var_e + (0x20 + (msg.data[0x04 + arg0] << 0x05) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < var_e)) {
            uint256 var_e = var_e + (0x20 + (msg.data[0x04 + arg0] << 0x05) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
        }
    }
    
    /// @custom:selector    0x50102efe
    /// @custom:signature   Unresolved_50102efe(uint256 arg0, uint256 arg1) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_50102efe(uint256 arg0, uint256 arg1) public payable {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x40);
        require(arg0 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg0] <= 0xffffffffffffffff);
        require((msg.data[0x04 + arg0] << 0x05) + (0x04 + arg0) + 0x20 <= msg.data.length);
        (bool success, bytes memory ret0) = address(0xbb144b363585e658aa037829e176b6bf8b6adf8d).Unresolved_6352211e(arg1); // staticcall
        require(success);
        if (!success) {
            require(msg.sender != 0, CustomError_5488a7c0());
            uint256 var_c = var_c;
            require(storage_map_a[var_c].field_0, CustomError_5488a7c0());
            if (0 < msg.data[0x04 + arg0] && 0 < msg.data[0x04 + arg0]) {
                require(storage_map_b[msg.data[0x04 + arg0 + 0x20]].field_1, CustomError_0a9d39d4());
                require(!storage_map_b[msg.data[0x04 + arg0 + 0x20]].field_32, CustomError_296af40b());
                require(storage_map_b[msg.data[0x04 + arg0 + 0x20]].field_5[arg1], CustomError_0a9d39d4());
                if (storage_map_b[msg.data[0x04 + arg0 + 0x20]].field_5[arg1].field_0 < 0x02 && (storage_map_b[msg.data[0x04 + arg0 + 0x20]].field_5[arg1].field_0 && (!(11 - 11 < 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffff800000 | 11 - 11 > 0x7fffff) && (storage_map_b[msg.data[0x04 + arg0 + 0x20]].field_5[arg1] != 0x8000000000000000000000000000000000000000000000000000000000000000 && (storage_map_b[msg.data[0x04 + arg0 + 0x20]].field_5[arg1].field_0 < 0x02 && !(var_f + 0x80 > 0xffffffffffffffff | var_f + 0x80 < var_f)))))) {
                    uint256 var_f = var_f + 0x80;
                    if (!(var_f + 0x60 > 0xffffffffffffffff | var_f + 0x60 < var_f)) {
                        uint256 var_f = var_f + 0x60;
                    }
                }
            }
        }
    }
    
    /// @custom:selector    0x5c975abb
    /// @custom:signature   Unresolved_5c975abb() public view returns (bool)
    function Unresolved_5c975abb() public view returns (bool) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0);
        return store_d;
    }
    
    /// @custom:selector    0x5f55836b
    /// @custom:signature   Unresolved_5f55836b(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3) public view
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    function Unresolved_5f55836b(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3) public view {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0xa0);
        require(arg1 < 0x02);
        require(!store_d, CustomError_d93c0665());
        uint256 var_a = var_a;
        require(storage_map_c[var_a].field_0, CustomError_e2517d3f());
        require(arg2, CustomError_1f2a2005());
        if (!(var_h + 0x60 > 0xffffffffffffffff | var_h + 0x60 < var_h)) {
            uint256 var_h = var_h + 0x60;
            require(storage_map_h[keccak256(memory[var_h + 0x20:var_h + 0x20 + var_i])] >= arg2, CustomError_ad3a8b9e());
        }
    }
    
    /// @custom:selector    0x7ace9e23
    /// @custom:signature   Unresolved_7ace9e23(uint256 arg0, uint256 arg1) public view returns (bool)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_7ace9e23(uint256 arg0, uint256 arg1) public view returns (bool) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x40);
        require(storage_map_b[arg0].field_1, CustomError_0a9d39d4());
        require(storage_map_b[arg0].field_5[arg1], CustomError_0a9d39d4());
        if (storage_map_b[arg0].field_5[arg1].field_7[arg1].field_6[arg1].field_8[arg1].field_9[arg1].field_0 < 0x02) {
            var_d = storage_map_b[arg0].field_5[arg1].field_7[arg1].field_6[arg1].field_8[arg1].field_9[arg1].field_0;
            var_e = 11;
            var_h = storage_map_b[arg0].field_5[arg1].field_7[arg1].field_6[arg1].field_8[arg1].field_9[arg1];
            return abi.encodePacked(var_h.field_0, var_e, var_h.field_32, var_h.field_0, var_h, var_h, var_h);
        }
    }
    
    /// @custom:selector    0x7d197ffc
    /// @custom:signature   Unresolved_7d197ffc(uint256 arg0, uint256 arg1, address arg2, uint256 arg3) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    function Unresolved_7d197ffc(uint256 arg0, uint256 arg1, address arg2, uint256 arg3) public payable {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x80);
        require(arg1 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg1] <= 0xffffffffffffffff);
        require(!(arg2 - arg2));
        require(!store_d, CustomError_d93c0665());
        (bool success, bytes memory ret0) = address(0xbb144b363585e658aa037829e176b6bf8b6adf8d).Unresolved_4f558e79(arg0); // staticcall
        require(success);
        if (success) {
            if (!(var_d + 0x20 > 0xffffffffffffffff | var_d + 0x20 < var_d)) {
                uint256 var_d = var_d + 0x20;
                require(var_d + 0x20 - var_d >= 0x20);
                require(var_f - var_f, CustomError_d20d6c3b());
            }
        } else {
            if (!(var_d + 0xc0 > 0xffffffffffffffff | var_d + 0xc0 < var_d)) {
                uint256 var_d = var_d + 0xc0;
                if (msg.data[0x04 + arg1] <= 0xffffffffffffffff && !(var_d + (0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + msg.data[0x04 + arg1]) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) > 0xffffffffffffffff | var_d + (0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + msg.data[0x04 + arg1]) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < var_d)) {
                    uint256 var_m = msg.data[0x04 + arg1];
                    uint256 var_n = msg.data[0x04 + arg1 + 0x20:0x04 + arg1 + 0x20 + var_m];
                    if (var_p > 0x7fffffffffffffffffffffffffffffff5d576e7357a4501ddfe92f46681b20a0) {
                        if (0x04 > 0x03) {
                            if (0x04 > 0x03) {
                                if (0x04 > 0x03) {
                                    require(0x04 <= 0x03, CustomError_d78bce0c());
                                    revert CustomError_fce698f7();
                                }
                                revert CustomError_f645eedf();
                            }
                            uint256 var_a = var_a;
                            require(storage_map_c[var_a].field_0, CustomError_8baa579f());
                            require(arg3, CustomError_1f2a2005());
                            require(arg2 == 0x0d09d36644a4eb39a72636253fb02e7487caeef9, CustomError_f5993428());
                            require(address(0xbb144b363585e658aa037829e176b6bf8b6adf8d).code.length);
                            (bool success, bytes memory ret0) = address(0xbb144b363585e658aa037829e176b6bf8b6adf8d).Unresolved_94bf804d(arg0); // call
                            require(success);
                        }
                    } else {
                        var_o = keccak256(memory[0:0x3c]);
                        require(memory[0x20]);
                    }
                }
            }
            revert CustomError_d20d6c3b();
        }
    }
    
    /// @custom:selector    0x8456cb59
    /// @custom:signature   Unresolved_8456cb59() public payable
    function Unresolved_8456cb59() public payable {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0);
        require(storage_map_f[msg.sender].field_0, CustomError_e2517d3f());
        require(!store_d, CustomError_d93c0665());
        store_g = store_g & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00 | 0x01;
        emit Event_62e78cea(msg.sender);
    }
    
    /// @custom:selector    0x91d14854
    /// @custom:signature   Unresolved_91d14854(uint256 arg0, address arg1) public view returns (bool)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_91d14854(uint256 arg0, address arg1) public view returns (bool) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x40);
        require(!(arg1 - arg1));
        var_c = storage_map_e[arg0][arg1].field_0;
        return var_c;
    }
    
    /// @custom:selector    0x91dd7346
    /// @custom:signature   Unresolved_91dd7346(uint256 arg0, uint256 arg1, uint256 arg2) public view
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    function Unresolved_91dd7346(uint256 arg0, uint256 arg1, uint256 arg2) public view {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x20);
        require(arg0 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg0] <= 0xffffffffffffffff);
        require(!(msg.sender - 0x04444c5dc75cb358380d2e3de08a90), CustomError_c0fc8a8a());
        require(0x04 + arg0 + 0x20 + msg.data[0x04 + arg0] - (0x04 + arg0 + 0x20) >= 0x40);
        require(msg.data[0x04 + arg0 + 0x20] < 0x04);
        require(msg.data[0x04 + arg0 + 0x20 + 0x20] <= 0xffffffffffffffff);
        require(0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20 + 0x20] + 0x1f < 0x04 + arg0 + 0x20 + msg.data[0x04 + arg0]);
        if (msg.data[0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20 + 0x20]] <= 0xffffffffffffffff && !(var_c + (0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + msg.data[0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20 + 0x20]]) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) > 0xffffffffffffffff | var_c + (0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + msg.data[0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20 + 0x20]]) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < var_c)) {
            uint256 var_c = var_c + (0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + var_d) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
            uint256 var_d = msg.data[0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20 + 0x20]];
            require(0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20 + 0x20] + 0x20 + msg.data[0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20 + 0x20]] <= 0x04 + arg0 + 0x20 + msg.data[0x04 + arg0]);
            uint256 var_e = msg.data[0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20 + 0x20] + 0x20:0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20 + 0x20] + 0x20 + var_d];
            if (0x04 > msg.data[0x04 + arg0 + 0x20]) {
                if (msg.data[0x04 + arg0 + 0x20]) {
                    if (0x04 > msg.data[0x04 + arg0 + 0x20]) {
                        if (msg.data[0x04 + arg0 + 0x20] - 0x01) {
                            if (0x04 > msg.data[0x04 + arg0 + 0x20]) {
                                if (msg.data[0x04 + arg0 + 0x20] - 0x02) {
                                    if (0x04 > msg.data[0x04 + arg0 + 0x20]) {
                                        require(!(msg.data[0x04 + arg0 + 0x20] - 0x03), CustomError_6e50bcf7());
                                        require(var_c + var_g - var_c >= 0xc0);
                                        if (!(var_c + 0x60 > 0xffffffffffffffff | var_c + 0x60 < var_c)) {
                                            uint256 var_c = var_c + 0x60;
                                            require(var_c + var_g + 0x20 - (var_c + 0x60) >= 0x80);
                                            if (!(var_c + 0x80 > 0xffffffffffffffff | var_c + 0x80 < var_c)) {
                                                uint256 var_c = var_c + 0x80;
                                                require(var_j - 11);
                                            }
                                        }
                                    }
                                } else {
                                    require(var_c + var_g - var_c >= 0xa0);
                                    if (!(var_c + 0x40 > 0xffffffffffffffff | var_c + 0x40 < var_c)) {
                                        uint256 var_c = var_c + 0x40;
                                        require(var_c + var_g + 0x20 - (var_c + 0x40) >= 0x80);
                                        if (!(var_c + 0x80 > 0xffffffffffffffff | var_c + 0x80 < var_c)) {
                                            uint256 var_c = var_c + 0x80;
                                            require(var_i - 11);
                                        }
                                    }
                                }
                            }
                        } else {
                            require(var_c + var_g - var_c >= 0x20);
                            require(var_e <= 0xffffffffffffffff);
                            require(var_c + var_g - (var_c + var_e) >= 0x0140);
                            if (!(var_c + 0xe0 > 0xffffffffffffffff | var_c + 0xe0 < var_c)) {
                                uint256 var_c = var_c + 0xe0;
                                require(var_k <= 0xffffffffffffffff);
                                require(var_c + var_e + var_k + 0x20 + 0x1f < var_c + var_g + 0x20);
                            }
                        }
                    }
                } else {
                    require(var_c + var_g - var_c >= 0xa0);
                    if (!(var_c + 0xa0 > 0xffffffffffffffff | var_c + 0xa0 < var_c)) {
                        require(!(var_j - var_j));
                    }
                }
            }
        }
    }
    
    /// @custom:selector    0xa20e49e3
    /// @custom:signature   Unresolved_a20e49e3(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3) public view
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    function Unresolved_a20e49e3(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3) public view {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0xa0);
        require(arg1 < 0x02);
        require(!(arg3 - 11));
        require(!store_d, CustomError_d93c0665());
        uint256 var_a = var_a;
        require(storage_map_c[var_a].field_0, CustomError_e2517d3f());
        if (!(var_e + 0x40 > 0xffffffffffffffff | var_e + 0x40 < var_e)) {
            uint256 var_e = var_e + 0x40;
        }
    }
    
    /// @custom:selector    0xd547741f
    /// @custom:signature   Unresolved_d547741f(uint256 arg0, address arg1) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_d547741f(uint256 arg0, address arg1) public payable {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x40);
        require(!(arg1 - arg1));
        require(storage_map_e[storage_map_e[arg0].field_1][msg.sender].field_0, CustomError_e2517d3f());
        if (storage_map_e[arg0][arg1].field_0) {
            storage_map_e[arg0][arg1] = 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00 & storage_map_e[arg0][arg1];
            emit Event_f6391f5c(arg0, arg1, msg.sender);
        }
    }
    
    /// @custom:selector    0xdd290154
    /// @custom:signature   Unresolved_dd290154(uint256 arg0, uint256 arg1) public view
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_dd290154(uint256 arg0, uint256 arg1) public view {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x40);
        uint256 var_a = var_a;
        require(storage_map_c[var_a].field_0, CustomError_e2517d3f());
        require(storage_map_b[arg0].field_1, CustomError_0a9d39d4());
        require(storage_map_b[arg0].field_32, CustomError_4f40041a());
        require(storage_map_b[arg0].field_5[arg1], CustomError_0a9d39d4());
        require(!storage_map_b[arg0].field_5[arg1].field_7[arg1].field_0, CustomError_646cf558());
        require(storage_map_b[arg0].field_5[arg1].field_7[arg1].field_1 > storage_map_b[arg0].field_5[arg1].field_7[arg1].field_3 * storage_map_b[arg0].field_5[arg1].field_7[arg1] % type(uint256).max - storage_map_b[arg0].field_5[arg1].field_7[arg1].field_3 * storage_map_b[arg0].field_5[arg1].field_7[arg1] - (storage_map_b[arg0].field_5[arg1].field_7[arg1].field_3 * storage_map_b[arg0].field_5[arg1].field_7[arg1] % type(uint256).max < storage_map_b[arg0].field_5[arg1].field_7[arg1].field_3 * storage_map_b[arg0].field_5[arg1].field_7[arg1]));
    }
    
    /// @custom:selector    0xe0172ac9
    /// @custom:signature   Unresolved_e0172ac9(uint256 arg0, uint256 arg1) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_e0172ac9(uint256 arg0, uint256 arg1) public payable {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x40);
        require(arg1 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg1] <= 0xffffffffffffffff);
        require(!store_d, CustomError_d93c0665());
        (bool success, bytes memory ret0) = address(0xbb144b363585e658aa037829e176b6bf8b6adf8d).Unresolved_4f558e79(arg0); // staticcall
        require(success);
        if (success) {
            if (!(var_d + 0x20 > 0xffffffffffffffff | var_d + 0x20 < var_d)) {
                uint256 var_d = var_d + 0x20;
                require(var_d + 0x20 - var_d >= 0x20);
                require(var_f - var_f, CustomError_d20d6c3b());
            }
        } else {
            if (!(var_d + 0xc0 > 0xffffffffffffffff | var_d + 0xc0 < var_d)) {
                uint256 var_d = var_d + 0xc0;
                if (msg.data[0x04 + arg1] <= 0xffffffffffffffff && !(var_d + (0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + msg.data[0x04 + arg1]) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) > 0xffffffffffffffff | var_d + (0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + msg.data[0x04 + arg1]) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < var_d)) {
                    uint256 var_m = msg.data[0x04 + arg1];
                    uint256 var_n = msg.data[0x04 + arg1 + 0x20:0x04 + arg1 + 0x20 + var_m];
                    if (var_p > 0x7fffffffffffffffffffffffffffffff5d576e7357a4501ddfe92f46681b20a0) {
                        if (0x04 > 0x03) {
                            if (0x04 > 0x03) {
                                if (0x04 > 0x03) {
                                    require(0x04 <= 0x03, CustomError_d78bce0c());
                                    revert CustomError_fce698f7();
                                }
                                revert CustomError_f645eedf();
                            }
                            uint256 var_a = var_a;
                            require(storage_map_c[var_a].field_0, CustomError_8baa579f());
                            require(address(0xbb144b363585e658aa037829e176b6bf8b6adf8d).code.length);
                            (bool success, bytes memory ret0) = address(0xbb144b363585e658aa037829e176b6bf8b6adf8d).Unresolved_94bf804d(arg0); // call
                            require(success);
                            emit BotCreated(arg0, msg.sender);
                        }
                    } else {
                        var_o = keccak256(memory[0:0x3c]);
                        require(memory[0x20]);
                    }
                }
            }
            revert CustomError_d20d6c3b();
        }
    }
    
    /// @custom:selector    0xe63697c8
    /// @custom:signature   withdraw(uint256 arg0, address arg1, uint256 arg2) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    function withdraw(uint256 arg0, address arg1, uint256 arg2) public payable {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x60);
        require(!(arg1 - arg1));
        (bool success, bytes memory ret0) = address(0xbb144b363585e658aa037829e176b6bf8b6adf8d).Unresolved_6352211e(arg0); // staticcall
        require(success);
        if (!success) {
            require(!(0 - msg.sender), CustomError_9bf7dc12());
            require(arg2, CustomError_1f2a2005());
            require(arg1 == 0x0d09d36644a4eb39a72636253fb02e7487caeef9, CustomError_f5993428());
            if (!(var_f + 0x60 > 0xffffffffffffffff | var_f + 0x60 < var_f)) {
                uint256 var_f = var_f + 0x60;
                require(storage_map_h[keccak256(memory[var_f + 0x20:var_f + 0x20 + var_h])] >= arg2, CustomError_ad3a8b9e());
                if (storage_map_h[keccak256(memory[var_f + 0x20:var_f + 0x20 + var_h])] - arg2 <= storage_map_h[keccak256(memory[var_f + 0x20:var_f + 0x20 + var_h])]) {
                    storage_map_h[0x4e487b7100000000000000000000000000000000000000000000000000000000] -= arg2;
                    if (!(var_f + 0x80 > 0xffffffffffffffff | var_f + 0x80 < var_f)) {
                        (bool success, bytes memory ret0) = address(arg1).Unresolved_a9059cbb(msg.sender); // call
                        require(success);
                        if (ret0.length) {
                            require(0x01 == 0x4e487b7100000000000000000000000000000000000000000000000000000000, CustomError_5274afe7());
                        } else {
                            require(arg1.code.length, CustomError_5274afe7());
                        }
                        emit Withdrawn(arg0, arg1, arg2);
                    }
                }
            }
        }
    }
}
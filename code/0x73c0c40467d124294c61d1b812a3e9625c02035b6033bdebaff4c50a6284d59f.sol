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
    uint256 public constant unresolved_a217fddf = 0;
    uint256 public constant unresolved_cfdbf254 = 128;
    uint256 public constant unresolved_e63ab1e9 = 46064591742365316646970276594743220339571119322154097890182397547851832722986;
    
    bytes store_i; // storage slot: 0x00
    address store_b; // storage slot: 0x01
    bytes32 store_h; // storage slot: 0x01
    uint32 public BATCH_SIZE; // storage slot: 0x01
    bytes32 store_v; // storage slot: var_m
    uint256 store_c; // storage slot: var_e
    uint256 store_q; // storage slot: var_d
    uint64 store_e; // storage slot: var_a
    uint8 store_g; // storage slot: var_a
    uint8 store_m; // storage slot: var_a
    
    mapping(address => bytes32) storage_map_j; // storage slot: 0x02
    mapping(uint256 => bytes32) storage_map_n; // storage slot: 0x03
    mapping(uint256 => uint256) public unresolved_9dedff1f; // storage slot: 0x04
    mapping(uint256 => uint8) storage_map_k; // storage slot: 0x05
    mapping(bytes32 => uint64) storage_map_r; // storage slot: 0x06
    mapping(uint256 => bytes32) storage_map_l; // storage slot: 0x07
    mapping(uint256 => bytes) storage_map_o; // storage slot: 0x08
    mapping(uint256 => bytes32) storage_map_s; // storage slot: 0x09
    mapping(address => uint8) storage_map_p; // storage slot: 0x475b312747b0505dfd322c59063ca43b615bb2e6d10fdf52fb58877bbcde4011
    mapping(address => uint8) storage_map_t; // storage slot: 0x75442b0a96088b5456bc4ed01394c96a4feec0f883c9494257d76b96ab1c9b6b
    mapping(address => uint8) storage_map_u; // storage slot: 0xb7db2dd08fcb62d0c9e08c51941cae53c267786a0b75803fb7960902fc8ef97d
    mapping(uint256 => mapping(address => bytes32)) store_f; // storage slot: var_a
    
    error CustomError_00000000();
    event AllocatorUpdated(address, bool);
    event Event_2ad655e4();
    event Event_2f878811();
    event Event_5011ee4d();
    event Event_5db9ee0a();
    event Event_62e78cea();
    event Event_766c49c1();
    event Event_9d4ff7c3();
    event Event_c7f505b2();
    event Event_f6391f5c();
    
    /// @custom:selector    0x42ef5fbb
    /// @custom:signature   depositNative(bytes32 arg0) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function depositNative(bytes32 arg0) public {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x20);
        (bool success, bytes memory ret0) = address(store_b).Unresolved_a0ef1e1b(arg0); // staticcall
        require(success);
        if (success) {
            if (!(var_d + 0x20 > 0xffffffffffffffff | var_d + 0x20 < var_d)) {
                uint256 var_d = var_d + 0x20;
                require(var_d + 0x20 - var_d >= 0x20);
                require(var_g - var_g, CustomError_fde2d82c());
            }
        } else {
            require(0, CustomError_fde2d82c());
            require(store_c != 0x02, CustomError_3ee5aeb5());
            store_c = 0x02;
            require(msg.value, CustomError_1f2a2005());
            if (unresolved_9dedff1f[arg0] <= unresolved_9dedff1f[arg0] + msg.value) {
                unresolved_9dedff1f[arg0] += msg.value;
                emit Event_9d4ff7c3(arg0, msg.sender, msg.value);
                store_c = 0x01;
            }
        }
    }
    
    /// @custom:selector    0xf8a2334c
    /// @custom:signature   initialize(address arg0, address arg1, address arg2, address arg3, uint32 arg4) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg2 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg3 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg4 ["uint32", "bytes4", "int32"]
    function initialize(address arg0, address arg1, address arg2, address arg3, uint32 arg4) public payable {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0xa0);
        require(!(arg0 - arg0));
        require(!(arg1 - arg1));
        require(!(arg2 - arg2));
        require(!(arg3 - arg3));
        require(!(arg4 - arg4));
        require(store_e, CustomError_f92ee8a9());
        require(!address(this).code.length, CustomError_f92ee8a9());
        store_f = store_f & 0xffffffffffffffffffffffffffffffffffffffffffffffff0000000000000000 | 0x01;
        if (!store_g) {
            store_f = store_f & 0xffffffffffffffffffffffffffffffffffffffffffffff00ffffffffffffffff | 0x010000000000000000;
            revert CustomError_d7e6bcf8();
        } else {
            require(store_g, CustomError_d7e6bcf8());
            require(store_g, CustomError_d7e6bcf8());
            require(store_g, CustomError_d7e6bcf8());
            require(arg0, CustomError_d92e233d());
            if (!(var_c + 0x40 > 0xffffffffffffffff | var_c + 0x40 < var_c)) {
                uint256 var_c = var_c + 0x40;
                if (!(var_c + 0x40 > 0xffffffffffffffff | var_c + 0x40 < var_c)) {
                    uint256 var_c = var_c + 0x40;
                    require(store_g, CustomError_d7e6bcf8());
                    require(store_g, CustomError_d7e6bcf8());
                    if (var_i <= 0xffffffffffffffff && (store_f >> 0x01 < 0x20 != (store_f & 0x01) && 0x01 == (var_i > 0x1f))) {
                        store_f = (var_i << 0x01) + 0x01;
                        if (var_i <= 0xffffffffffffffff && (store_f >> 0x01 < 0x20 != (store_f & 0x01) && 0x01 == (var_i > 0x1f))) {
                            store_f = (var_i << 0x01) + 0x01;
                            require(arg3, CustomError_d92e233d());
                            require(arg4, CustomError_eba287c8());
                            require(arg4 <= 0x80, CustomError_eba287c8());
                            store_h = store_h & 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 | arg3;
                            store_h = 0xffffffff0000000000000000000000000000000000000000 & arg4 << 0xa0 | 0xffffffffffffffff00000000ffffffffffffffffffffffffffffffffffffffff & store_h;
                            if (!(var_c + 0x80 > 0xffffffffffffffff | var_c + 0x80 < var_c)) {
                                uint256 var_c = var_c + 0x80;
                                store_i = keccak256(memory[var_c + 0x20:var_c + 0x20 + var_i]);
                                storage_map_j[arg2] = 0x01 | 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00 & storage_map_j[arg2];
                                emit AllocatorUpdated(arg2, 0x01);
                                if (!store_g) {
                                    store_f = store_f & 0xffffffffffffffffffffffffffffffffffffffffffffff00ffffffffffffffff;
                                    emit Event_c7f505b2(0x01);
                                }
                            }
                        }
                    }
                }
            }
        }
    }
    
    /// @custom:selector    0x4dedf20e
    /// @custom:signature   isAllocator(address arg0) public view returns (bool)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function isAllocator(address arg0) public view returns (bool) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x20);
        require(!(arg0 - arg0));
        var_c = storage_map_j[arg0].field_0;
        return var_c;
    }
    
    /// @custom:selector    0xf859ffa0
    /// @custom:signature   isOrderFilled(bytes32 arg0) public view returns (bool)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function isOrderFilled(bytes32 arg0) public view returns (bool) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x20);
        var_c = storage_map_k[arg0].field_0;
        return var_c;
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
    
    /// @custom:selector    0x025d452a
    /// @custom:signature   Unresolved_025d452a(uint256 arg0) public view returns (bytes memory)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_025d452a(uint256 arg0) public view returns (bytes memory) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x20);
        if (!(var_a + 0xc0 > 0xffffffffffffffff | var_a + 0xc0 < var_a)) {
            uint256 var_a = var_a + 0xc0;
            if (!(var_a + 0xc0 > 0xffffffffffffffff | var_a + 0xc0 < var_a)) {
                var_k = storage_map_l[arg0];
                require(storage_map_l[arg0].field_3.field_224.field_0, CustomError_5864df96());
                return abi.encodePacked(var_r, var_t, var_v, address(var_x), uint64(var_z), uint32(var_ab));
            }
        }
    }
    
    /// @custom:selector    0x04cf862f
    /// @custom:signature   Unresolved_04cf862f(uint256 arg0, address arg1, uint256 arg2, uint256 arg3, uint256 arg4, address arg5, uint256 arg6, uint64 arg7, uint256 arg8) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    /// @param              arg5 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg6 ["uint256", "bytes32", "int256"]
    /// @param              arg7 ["uint64", "bytes8", "int64"]
    /// @param              arg8 ["uint256", "bytes32", "int256"]
    function Unresolved_04cf862f(uint256 arg0, address arg1, uint256 arg2, uint256 arg3, uint256 arg4, address arg5, uint256 arg6, uint64 arg7, uint256 arg8) public payable {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x01e0);
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x0120);
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffedc + msg.data.length >= 0x40);
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe9c + msg.data.length >= 0x40);
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe5c + msg.data.length >= 0x40);
        require(!store_m, CustomError_d93c0665());
        require(store_f != 0x02, CustomError_3ee5aeb5());
        store_f = 0x02;
        require(arg0, CustomError_d6f31aa2());
        require(!(arg1 - arg1));
        require(arg1, CustomError_d92e233d());
        require(arg3, CustomError_c809464a());
        require(arg6, CustomError_1f2a2005());
        require(arg2, CustomError_08f23e1a());
        require(!(arg2 >> 0xa0), CustomError_08f23e1a());
        require(!storage_map_k[arg0].field_0, CustomError_10fda3e1());
        require(!(arg7 - arg7));
        require(storage_map_n[arg8].field_0, CustomError_2ad064e8());
        require(!(arg1 - arg1));
        require(!(arg5 - arg5));
        require(!(arg7 - arg7));
        if (!(var_o + 0x0160 > 0xffffffffffffffff | var_o + 0x0160 < var_o)) {
            uint256 var_o = var_o + 0x0160;
        }
    }
    
    /// @custom:selector    0x1dc5f4b8
    /// @custom:signature   Unresolved_1dc5f4b8() public view returns (address)
    function Unresolved_1dc5f4b8() public view returns (address) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0);
        return store_b;
    }
    
    /// @custom:selector    0x248a9ca3
    /// @custom:signature   Unresolved_248a9ca3(uint256 arg0) public view returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_248a9ca3(uint256 arg0) public view returns (uint256) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x20);
        uint256 var_a = var_a;
        var_c = store_f[var_a].field_1;
        return var_c;
    }
    
    /// @custom:selector    0x276a3f5d
    /// @custom:signature   Unresolved_276a3f5d(uint256 arg0) public view returns (bytes memory)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_276a3f5d(uint256 arg0) public view returns (bytes memory) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x20);
        if (!(var_a + 0xe0 > 0xffffffffffffffff | var_a + 0xe0 < var_a)) {
            uint256 var_a = var_a + 0xe0;
            if (!(var_a + 0xc0 > 0xffffffffffffffff | var_a + 0xc0 < var_a)) {
                uint256 var_a = var_a + 0xc0;
                var_l = storage_map_l[arg0];
                require(uint32(var_r), CustomError_5864df96());
                require(storage_map_o[arg0], CustomError_5e3b781f());
                if (!(var_a + 0xe0 > 0xffffffffffffffff | var_a + 0xe0 < var_a)) {
                    return abi.encodePacked(var_u, var_y, address(var_ag), var_w, uint64(var_aa), uint32(var_r), var_al);
                }
            }
        }
    }
    
    /// @custom:selector    0x2d6bde5a
    /// @custom:signature   Unresolved_2d6bde5a() public view returns (uint256)
    function Unresolved_2d6bde5a() public view returns (uint256) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0);
        return store_i;
    }
    
    /// @custom:selector    0x2f2ff15d
    /// @custom:signature   Unresolved_2f2ff15d(uint256 arg0, address arg1) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_2f2ff15d(uint256 arg0, address arg1) public payable {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x40);
        require(!(arg1 - arg1));
        uint256 var_a = var_a;
        uint256 var_a = var_a;
        require(store_f[msg.sender][msg.sender].field_0, CustomError_e2517d3f());
        uint256 var_a = var_a;
        if (!store_f[arg1][arg1].field_0) {
            uint256 var_a = var_a;
            store_f[arg1][arg1] = 0x01 | 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00 & store_f[arg1][arg1];
            emit Event_2f878811(arg0, arg1, msg.sender);
        }
    }
    
    /// @custom:selector    0x360a4f42
    /// @custom:signature   Unresolved_360a4f42(uint256 arg0, uint64 arg1, uint256 arg2, address arg3, uint256 arg4, uint256 arg5, uint256 arg6) public pure returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint64", "bytes8", "int64"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    /// @param              arg5 ["uint256", "bytes32", "int256"]
    /// @param              arg6 ["uint256", "bytes32", "int256"]
    function Unresolved_360a4f42(uint256 arg0, uint64 arg1, uint256 arg2, address arg3, uint256 arg4, uint256 arg5, uint256 arg6) public pure returns (uint256) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0xe0);
        require(0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffdc + msg.data.length >= 0xc0);
        if (!(var_a + 0xc0 > 0xffffffffffffffff | var_a + 0xc0 < var_a)) {
            uint256 var_a = var_a + 0xc0;
            require(!(arg1 - arg1));
            require(!(arg3 - arg3));
            if (!(var_a + 0x0100 > 0xffffffffffffffff | var_a + 0x0100 < var_a)) {
                uint256 var_a = var_a + 0x0100;
                var_y = keccak256(memory[var_a + 0x20:var_a + 0x20 + var_m]);
                return var_y;
            }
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
        uint256 var_a = var_a;
        if (store_f[arg1][arg1].field_0) {
            uint256 var_a = var_a;
            store_f[arg1][arg1] = 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00 & store_f[arg1][arg1];
            emit Event_f6391f5c(arg0, arg1, msg.sender);
        }
    }
    
    /// @custom:selector    0x3f4ba83a
    /// @custom:signature   Unresolved_3f4ba83a() public payable
    function Unresolved_3f4ba83a() public payable {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0);
        require(storage_map_p[msg.sender].field_0, CustomError_e2517d3f());
        require(store_m, CustomError_8dfc202b());
        store_f = 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00 & store_f;
        emit Event_5db9ee0a(msg.sender);
    }
    
    /// @custom:selector    0x49cb8394
    /// @custom:signature   Unresolved_49cb8394(uint256 arg0, uint256 arg1, address arg2, uint256 arg3, uint64 arg4, uint32 arg5, uint256 arg6) public pure returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["uint64", "bytes8", "int64"]
    /// @param              arg5 ["uint32", "bytes4", "int32"]
    /// @param              arg6 ["uint256", "bytes32", "int256"]
    function Unresolved_49cb8394(uint256 arg0, uint256 arg1, address arg2, uint256 arg3, uint64 arg4, uint32 arg5, uint256 arg6) public pure returns (uint256) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0xe0);
        if (!(var_a + 0xe0 > 0xffffffffffffffff | var_a + 0xe0 < var_a)) {
            uint256 var_a = var_a + 0xe0;
            require(!(arg2 - arg2));
            require(!(arg4 - arg4));
            require(!(arg5 - arg5));
            if (!(var_a + 0xc0 > 0xffffffffffffffff | var_a + 0xc0 < var_a)) {
                uint256 var_a = var_a + 0xc0;
                var_y = keccak256(memory[var_a + 0x20:var_a + 0x20 + var_m]);
                return var_y;
            }
        }
    }
    
    /// @custom:selector    0x4e6c90bf
    /// @custom:signature   Unresolved_4e6c90bf(uint256 arg0, uint256 arg1) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_4e6c90bf(uint256 arg0, uint256 arg1) public payable {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x40);
        require(arg1 <= 0xffffffffffffffff);
        require(arg1 + 0x23 < msg.data.length);
        require(msg.data[0x04 + arg1] <= 0xffffffffffffffff);
        require(arg1 + (msg.data[0x04 + arg1] << 0x05) + 0x24 <= msg.data.length);
        require(storage_map_l[arg0].field_3.field_224, CustomError_5864df96());
        var_e = storage_map_l[arg0].field_1;
        (bool success, bytes memory ret0) = address(store_b).Unresolved_b5efec56(var_e); // staticcall
        require(success);
        if (!success) {
            require(0, CustomError_84746fd3());
            require(store_f != 0x02, CustomError_3ee5aeb5());
            store_f = 0x02;
            require(!storage_map_o[arg0], CustomError_8cf7a248());
            require(!(msg.data[0x04 + arg1] - (storage_map_l[arg0].field_3 >> 0xe0)), CustomError_93432c24());
            if (0 >= msg.data[0x04 + arg1]) {
                require(!(0 - storage_map_l[arg0].field_2), CustomError_46b0a4f6());
            }
        }
    }
    
    /// @custom:selector    0x4fe3dd14
    /// @custom:signature   Unresolved_4fe3dd14(uint256 arg0, uint256 arg1, address arg2) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_4fe3dd14(uint256 arg0, uint256 arg1, address arg2) public payable {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x60);
        require(!(arg2 - arg2));
        (bool success, bytes memory ret0) = address(store_b).Unresolved_b5efec56(arg0); // staticcall
        require(success);
        if (!success) {
            require(0, CustomError_84746fd3());
            require(store_q != 0x02, CustomError_3ee5aeb5());
            store_q = 0x02;
            if (!(var_k + 0xa0 > 0xffffffffffffffff | var_k + 0xa0 < var_k)) {
                uint256 var_k = var_k + 0xa0;
                if (storage_map_r[keccak256(memory[var_k + 0x20:var_k + 0x20 + var_l])].field_0.field_0 - storage_map_r[keccak256(memory[var_k + 0x20:var_k + 0x20 + var_l])].field_64.field_0 <= 0xffffffffffffffff) {
                    require(uint64(storage_map_r[keccak256(memory[var_k + 0x20:var_k + 0x20 + var_l])].field_0.field_0 - storage_map_r[keccak256(memory[var_k + 0x20:var_k + 0x20 + var_l])].field_64.field_0), CustomError_8d52075d());
                    if (!(var_k + 0xc0 > 0xffffffffffffffff | var_k + 0xc0 < var_k)) {
                        var_r = storage_map_r[0x4e487b7100000000000000000000000000000000000000000000000000000000].field_64.field_0;
                    }
                }
            }
        }
    }
    
    /// @custom:selector    0x5c975abb
    /// @custom:signature   Unresolved_5c975abb() public view returns (bool)
    function Unresolved_5c975abb() public view returns (bool) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0);
        return store_m;
    }
    
    /// @custom:selector    0x63107a92
    /// @custom:signature   Unresolved_63107a92(uint256 arg0) public view returns (bool)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_63107a92(uint256 arg0) public view returns (bool) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x20);
        var_c = storage_map_n[arg0].field_0;
        return var_c;
    }
    
    /// @custom:selector    0x7c51d1ec
    /// @custom:signature   Unresolved_7c51d1ec(uint256 arg0) public view returns (address)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_7c51d1ec(uint256 arg0) public view returns (address) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x20);
        var_c = storage_map_s[arg0].field_0;
        return var_c;
    }
    
    /// @custom:selector    0x8456cb59
    /// @custom:signature   Unresolved_8456cb59() public payable
    function Unresolved_8456cb59() public payable {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0);
        require(storage_map_t[msg.sender].field_0, CustomError_e2517d3f());
        require(!store_m, CustomError_d93c0665());
        store_f = store_f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00 | 0x01;
        emit Event_62e78cea(msg.sender);
    }
    
    /// @custom:selector    0x84b0196e
    /// @custom:signature   Unresolved_84b0196e() public view returns (uint256)
    function Unresolved_84b0196e() public view returns (uint256) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0);
        if (store_f >> 0x01 < 0x20 != (store_f & 0x01) && !(var_d + (var_d + 0x20 - var_d + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) > 0xffffffffffffffff | var_d + (var_d + 0x20 - var_d + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < var_d)) {
            uint256 var_d = var_d + (var_d + 0x20 - var_d + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
            if (store_f >> 0x01 < 0x20 != (store_f & 0x01) && !(var_d + (var_d + 0x20 - var_d + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) > 0xffffffffffffffff | var_d + (var_d + 0x20 - var_d + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < var_d)) {
                uint256 var_d = var_d + (var_d + 0x20 - var_d + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
                if (!(var_d + 0x20 > 0xffffffffffffffff | var_d + 0x20 < var_d)) {
                    uint256 var_d = var_d + 0x20;
                    return abi.encodePacked(0x0f00000000000000000000000000000000000000000000000000000000000000, 0xe0, (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + var_k) + (var_d + 0xe0) + 0x20 - var_d, block.chainid, address(this), 0, (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + var_k) + ((0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + var_k) + (var_d + 0xe0) + 0x20) + 0x20 - var_d, var_k, var_k, var_k);
                }
            }
        }
    }
    
    /// @custom:selector    0x8cfb78bc
    /// @custom:signature   Unresolved_8cfb78bc(uint256 arg0) public pure
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_8cfb78bc(uint256 arg0) public pure {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x20);
    }
    
    /// @custom:selector    0x91d14854
    /// @custom:signature   Unresolved_91d14854(uint256 arg0, address arg1) public view returns (bool)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_91d14854(uint256 arg0, address arg1) public view returns (bool) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x40);
        require(!(arg1 - arg1));
        uint256 var_a = var_a;
        var_c = store_f[arg1][arg1].field_0;
        return var_c;
    }
    
    /// @custom:selector    0x920cc8ed
    /// @custom:signature   Unresolved_920cc8ed(uint256 arg0, address arg1) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_920cc8ed(uint256 arg0, address arg1) public payable {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x40);
        require(!(arg1 - arg1));
        require(storage_map_u[msg.sender].field_0, CustomError_e2517d3f());
        require(arg1, CustomError_d92e233d());
        require(arg1.code.length, CustomError_b5cf5b8f());
        (bool success, bytes memory ret0) = address(arg1).destinationDomain(); // staticcall
        require(success);
        if (success) {
            if (!(var_f + 0x20 > 0xffffffffffffffff | var_f + 0x20 < var_f)) {
                uint256 var_f = var_f + 0x20;
                require(var_f + 0x20 - var_f >= 0x20);
                require(!(var_g - arg0), CustomError_41145ac5());
                storage_map_s[arg0] = arg1 | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & storage_map_s[arg0];
                emit Event_5011ee4d(arg0, arg1);
            }
        } else {
            require(!(0 - arg0), CustomError_41145ac5());
            storage_map_s[arg0] = arg1 | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & storage_map_s[arg0];
            emit Event_5011ee4d(arg0, arg1);
        }
    }
    
    /// @custom:selector    0x95f4d9fe
    /// @custom:signature   Unresolved_95f4d9fe(uint256 arg0) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_95f4d9fe(uint256 arg0) public payable {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x20);
        require(store_f != 0x02, CustomError_3ee5aeb5());
        store_f = 0x02;
        if (!(var_b + 0xe0 > 0xffffffffffffffff | var_b + 0xe0 < var_b)) {
            uint256 var_b = var_b + 0xe0;
            if (!(var_b + 0xc0 > 0xffffffffffffffff | var_b + 0xc0 < var_b)) {
                uint256 var_b = var_b + 0xc0;
                var_l = storage_map_l[arg0];
                require(uint32(var_r), CustomError_5864df96());
                require(storage_map_o[arg0], CustomError_5e3b781f());
                require(var_b + 0xe0 > 0xffffffffffffffff | var_b + 0xe0 < var_b, CustomError_b3a0b6ef());
            }
        }
    }
    
    /// @custom:selector    0x96c15d09
    /// @custom:signature   Unresolved_96c15d09(address arg0, uint256 arg1) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_96c15d09(address arg0, uint256 arg1) public payable {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x40);
        require(!(arg0 - arg0));
        require(!(arg1 - arg1));
        require(storage_map_u[msg.sender].field_0, CustomError_e2517d3f());
        require(arg0, CustomError_d92e233d());
        storage_map_j[arg0] = uint8(arg1) | storage_map_j[arg0] & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00;
        emit AllocatorUpdated(arg0, arg1);
    }
    
    /// @custom:selector    0xc7a9cbdf
    /// @custom:signature   Unresolved_c7a9cbdf(uint256 arg0, uint256 arg1) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_c7a9cbdf(uint256 arg0, uint256 arg1) public payable {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x40);
        require(!(arg1 - arg1));
        require(storage_map_u[msg.sender].field_0, CustomError_e2517d3f());
        require(arg0, CustomError_41145ac5());
        storage_map_n[arg0] = uint8(arg1) | storage_map_n[arg0] & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00;
        emit Event_766c49c1(arg0, arg1);
    }
    
    /// @custom:selector    0xcadbab81
    /// @custom:signature   Unresolved_cadbab81(uint256 arg0, address arg1, uint256 arg2, uint256 arg3, uint256 arg4, address arg5, uint256 arg6, uint64 arg7, uint256 arg8) public view
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    /// @param              arg5 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg6 ["uint256", "bytes32", "int256"]
    /// @param              arg7 ["uint64", "bytes8", "int64"]
    /// @param              arg8 ["uint256", "bytes32", "int256"]
    function Unresolved_cadbab81(uint256 arg0, address arg1, uint256 arg2, uint256 arg3, uint256 arg4, address arg5, uint256 arg6, uint64 arg7, uint256 arg8) public view {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x0120);
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x0120);
        require(!(arg1 - arg1));
        require(!(arg5 - arg5));
        require(!(arg7 - arg7));
        if (!(var_l + 0x0160 > 0xffffffffffffffff | var_l + 0x0160 < var_l)) {
            uint256 var_l = var_l + 0x0160;
        }
    }
    
    /// @custom:selector    0xd547741f
    /// @custom:signature   Unresolved_d547741f(uint256 arg0, address arg1) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_d547741f(uint256 arg0, address arg1) public payable {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x40);
        require(!(arg1 - arg1));
        uint256 var_a = var_a;
        uint256 var_a = var_a;
        require(store_f[msg.sender][msg.sender].field_0, CustomError_e2517d3f());
        uint256 var_a = var_a;
        if (store_f[arg1][arg1].field_0) {
            uint256 var_a = var_a;
            store_f[arg1][arg1] = 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00 & store_f[arg1][arg1];
            emit Event_f6391f5c(arg0, arg1, msg.sender);
        }
    }
    
    /// @custom:selector    0xec337b91
    /// @custom:signature   Unresolved_ec337b91(uint256 arg0, uint256 arg1, address arg2) public pure returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_ec337b91(uint256 arg0, uint256 arg1, address arg2) public pure returns (uint256) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x60);
        require(!(arg2 - arg2));
        if (!(var_f + 0xa0 > 0xffffffffffffffff | var_f + 0xa0 < var_f)) {
            uint256 var_f = var_f + 0xa0;
            var_i = keccak256(memory[var_f + 0x20:var_f + 0x20 + var_j]);
            return var_i;
        }
    }
    
    /// @custom:selector    0x300275b8
    /// @custom:signature   withdrawNative(bytes32 arg0, address arg1, uint256 arg2) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    function withdrawNative(bytes32 arg0, address arg1, uint256 arg2) public payable {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x60);
        require(!(arg1 - arg1));
        (bool success, bytes memory ret0) = address(store_b).Unresolved_a0ef1e1b(arg0); // staticcall
        require(success);
        if (!success) {
            require(0, CustomError_fde2d82c());
            require(store_q != 0x02, CustomError_3ee5aeb5());
            store_q = 0x02;
            require(arg1, CustomError_d92e233d());
            require(arg2, CustomError_1f2a2005());
            require(unresolved_9dedff1f[arg0] >= arg2, CustomError_e0d50b6f());
            if (unresolved_9dedff1f[arg0] - arg2 <= unresolved_9dedff1f[arg0]) {
                unresolved_9dedff1f[arg0] -= arg2;
                payable(address(arg1)).transfer(arg2);
                if (!ret0.length) {
                    require(success, CustomError_a5b05eec());
                    emit Event_2ad655e4(arg0, msg.sender, arg1, arg2);
                    store_q = 0x01;
                }
            }
        }
    }
}
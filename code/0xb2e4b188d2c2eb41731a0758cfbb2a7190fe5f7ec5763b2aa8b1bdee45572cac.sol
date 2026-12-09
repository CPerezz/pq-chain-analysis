// heimdall 0.9.2 decompile of 0xc1a58c5a4a2a2fa0c9b939d49df0ba1ae6119cad, runtime code read at block 26590000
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
    uint256 public constant ACTION_TYPEHASH = 9789942200124473614316904474420363150753152845257654011544741161672220899964;
    uint256 public constant PHONE = 1263677681030852100382752873328172609542938431145;
    uint256 public constant salt = 1916142332148996569347770084137568279486990325671929297898095396714384041756;
    uint256 public constant THRESHOLD = 2;
    uint256 public constant unresolved_4c910da5 = 87946081339173346392369514687831989609604381515253595608053085054827217710559;
    uint256 public constant unresolved_8397eafd = 109392698460996750917346627143213901428805161850017476917782302355297599517899;
    uint256 public constant unresolved_c3cd0005 = 16594572987687165584869608767271574481001951930;
    uint256 public constant unresolved_ff19784e = 86400;
    
    uint256 public unresolved_093010e7; // storage slot: 0x00
    uint256 public unresolved_05fc80a5; // storage slot: 0x01
    address store_o; // storage slot: 0x02
    address store_f; // storage slot: 0x07
    bytes32 store_c; // storage slot: 0x07
    uint256 public unresolved_900cf0cf; // storage slot: 0x08
    uint256 store_a; // storage slot: 0x11
    
    mapping(address => uint8) storage_map_b; // storage slot: 0x05
    mapping(address => uint8) storage_map_e; // storage slot: 0x06
    mapping(uint256 => bytes32) storage_map_g; // storage slot: 0x09
    mapping(bytes32 => uint8) storage_map_m; // storage slot: 0x0a
    mapping(address => uint256) public unresolved_d87c3380; // storage slot: 0x0b
    mapping(address => bytes32) storage_map_h; // storage slot: 0x0c
    mapping(address => uint256) public unresolved_84feb6eb; // storage slot: 0x0d
    mapping(address => bytes32) storage_map_n; // storage slot: 0x10
    
    error OwnersOnly();
    event AgentRevoked(address, address);
    event Event_9985e74f();
    event Event_a89e5d30();
    event Event_d8e7d941();
    event Frozen(address, uint256);
    
    /// @custom:selector    0x901b4301
    /// @custom:signature   evacuate(address arg0) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function evacuate(address arg0) public {
        require(true);
        require(0x01 == store_a, CustomError_0f2e5b6c());
        store_a = 0x02;
        require(storage_map_b[msg.sender].field_0, CustomError_3d693ada());
        require(0 - arg0.code.length, CustomError_851f69d0());
        uint256 var_d = 0x24 + (var_e - var_e);
        uint256 var_e = var_e + 0x44;
        (bool success, bytes memory ret0) = address(arg0).Unresolved_(memory[var_e:var_e + (var_e + var_i - var_e)]); // staticcall
        require(success, CustomError_851f69d0());
        require(0x80 + var_j - 0x80 >= 0x20);
        if (0 - var_d) {
            emit Event_a89e5d30(arg0, var_d, msg.sender);
            if (arg0) {
                require(0 - arg0.code.length, CustomError_851f69d0());
                require(0x02e8205b00daa07d611e4cc554a053d67bcab2ba - address(this), CustomError_55cfbc4f());
                require(0 - arg0.code.length, CustomError_851f69d0());
                uint256 var_e = var_e + 0x44;
                (bool success, bytes memory ret0) = address(arg0).Unresolved_(memory[var_e:var_e + (var_e + var_i - var_e)]); // staticcall
                require(success, CustomError_851f69d0());
                require(0x80 + var_j - 0x80 >= 0x20);
                require(0 - arg0.code.length, CustomError_851f69d0());
                uint256 var_e = var_e + 0x44;
                (bool success, bytes memory ret0) = address(arg0).Unresolved_(memory[var_e:var_e + (var_e + var_i - var_e)]); // staticcall
                require(success, CustomError_851f69d0());
                require(0x80 + var_j - 0x80 >= 0x20);
                uint256 var_e = var_e + 0x64;
                payable(address(arg0)).transfer(0);
                require(success, CustomError_81063e51());
                require(0 - arg0.code.length, CustomError_851f69d0());
                uint256 var_e = var_e + 0x44;
                (bool success, bytes memory ret0) = address(arg0).Unresolved_00000000(var_y); // staticcall
                require(success, CustomError_851f69d0());
                require(0x80 + var_j - 0x80 >= 0x20);
                if (var_d - var_d <= var_d) {
                    require(var_d - var_d == var_d, CustomError_81063e51());
                    require(0 - arg0.code.length, CustomError_851f69d0());
                    uint256 var_e = var_e + 0x44;
                    (bool success, bytes memory ret0) = address(arg0).Unresolved_(memory[var_e:var_e + (var_e + var_i - var_e)]); // staticcall
                    require(ret0.length == 0, CustomError_851f69d0());
                    require(!success, CustomError_851f69d0());
                    require(success, CustomError_851f69d0());
                    require(0x80 + var_j - 0x80 >= 0x20);
                    if (var_d - var_d <= var_d) {
                        require(var_d - var_d == var_d, CustomError_81063e51());
                        store_a = 0x01;
                    }
                }
            } else {
                payable(address(0x02e8205b00daa07d611e4cc554a053d67bcab2ba)).transfer(var_d);
                require(success, CustomError_81063e51());
                store_a = 0x01;
            }
        } else {
            store_a = 0x01;
        }
    }
    
    /// @custom:selector    0x62a5af3b
    /// @custom:signature   freeze() public
    function freeze() public {
        require(storage_map_b[msg.sender].field_0, CustomError_3d693ada());
        if (!uint8(store_c / 0x010000000000000000000000000000000000000000)) {
            store_c = 0x010000000000000000000000000000000000000000 | 0xffffffffffffffffffffff00ffffffffffffffffffffffffffffffffffffffff & store_c;
            if (unresolved_900cf0cf - type(uint256).max) {
                unresolved_900cf0cf += 0x01;
                emit Frozen(msg.sender, unresolved_900cf0cf);
            }
        }
    }
    
    /// @custom:selector    0x054f7d9c
    /// @custom:signature   frozen() public view returns (bool)
    function frozen() public view returns (bool) {
        return uint8(store_c / 0x010000000000000000000000000000000000000000);
    }
    
    /// @custom:selector    0xba03a75f
    /// @custom:signature   isSentinel(address arg0) public view returns (bool)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function isSentinel(address arg0) public view returns (bool) {
        require(true);
        return storage_map_e[arg0].field_0;
    }
    
    /// @custom:selector    0xaced1661
    /// @custom:signature   keeper() public view returns (address)
    function keeper() public view returns (address) {
        return store_f;
    }
    
    /// @custom:selector    0x94d0d3a6
    /// @custom:signature   nonceUsed(uint256 arg0) public view returns (bool)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function nonceUsed(uint256 arg0) public view returns (bool) {
        return storage_map_g[arg0].field_0;
    }
    
    /// @custom:selector    0xfdc28c8c
    /// @custom:signature   renew(address arg0) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function renew(address arg0) public {
        require(true);
        require(msg.sender == store_f, CustomError_3d693ada());
        require(!storage_map_h[arg0].field_0, CustomError_486fcee2());
        if (block.timestamp <= 0x015180 + block.timestamp) {
            unresolved_d87c3380[arg0] = 0x015180 + block.timestamp;
            if (block.timestamp <= 0x015180 + block.timestamp) {
                emit Event_9985e74f(arg0, 0x015180 + block.timestamp);
            }
        }
    }
    
    /// @custom:selector    0x7da6ac0d
    /// @custom:signature   revokeAgent(address arg0) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function revokeAgent(address arg0) public {
        require(true);
        require(storage_map_b[msg.sender].field_0, CustomError_3d693ada());
        storage_map_h[arg0] = 0x01 | 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00 & storage_map_h[arg0];
        unresolved_d87c3380[arg0] = 0;
        if (unresolved_84feb6eb[arg0] - type(uint256).max) {
            unresolved_84feb6eb[arg0] += 0x01;
            emit AgentRevoked(arg0, msg.sender);
        }
    }
    
    /// @custom:selector    0x013df204
    /// @custom:signature   Unresolved_013df204(uint256 arg0, address arg1, uint256 arg2, uint256 arg3, uint256 arg4, uint256 arg5, uint256 arg6) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    /// @param              arg6 ["uint256", "bytes32", "int256"]
    /// @param              arg7 ["uint256", "bytes32", "int256"]
    /// @param              arg8 ["uint256", "bytes32", "int256"]
    /// @param              arg9 ["uint256", "bytes32", "int256"]
    function Unresolved_013df204(uint256 arg0, address arg1, uint256 arg2, uint256 arg3, uint256 arg4, uint256 arg5, uint256 arg6) public {
        require(arg9 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg9] <= 0xffffffffffffffff);
        require(0x01 == store_a, CustomError_0f2e5b6c());
        store_a = 0x02;
        require(0x20 >= 0x20);
        require(arg0 < 0x0a);
        if (arg0 <= 0x09) {
            if (arg0 - 0x01) {
                if (arg0 <= 0x09) {
                    if (arg0 - 0x02) {
                        if (arg0 <= 0x09) {
                            if (arg0 - 0x03) {
                                if (arg0 <= 0x09) {
                                    if (arg0 - 0x04) {
                                        if (arg0 <= 0x09) {
                                            if (arg0 - 0x05) {
                                                if (arg0 <= 0x09) {
                                                    if (arg0 - 0x06) {
                                                        if (arg0 <= 0x09) {
                                                            if (arg0 - 0x07) {
                                                                if (arg0 <= 0x09) {
                                                                    if (arg0 - 0x08) {
                                                                        if (arg0 <= 0x09 && !(arg0 - 0x09)) {
                                                                            require(0x20 >= 0x20);
                                                                        }
                                                                    } else {
                                                                        require(0x20 >= 0x20);
                                                                    }
                                                                }
                                                            } else {
                                                                require(0x20 >= 0x20);
                                                            }
                                                        }
                                                    } else {
                                                        require(0x20 >= 0x20);
                                                    }
                                                }
                                            } else {
                                                require(0x20 >= 0x20);
                                            }
                                        }
                                    } else {
                                        require(0x20 >= 0x20);
                                    }
                                }
                            } else {
                                require(0x20 >= 0x20);
                            }
                        }
                    } else {
                        require(0x20 >= 0x20);
                    }
                }
            } else {
                require(0x20 >= 0x20);
                require(true);
                if (arg2 == 0) {
                    if (arg0 <= 0x09 && (arg0 == 0x02 && arg0 == 0x02)) {
                        require(arg0 == 0x02, CustomError_55cfbc4f());
                        require(arg0 == 0x02, CustomError_55cfbc4f());
                        if (block.timestamp <= arg8) {
                            revert CustomError_1f6d5aef();
                        } else {
                            revert CustomError_203d82d8();
                        }
                    }
                } else {
                    require(0x20 >= 0x20);
                }
            }
        }
    }
    
    /// @custom:selector    0x28e95426
    /// @custom:signature   Unresolved_28e95426(address arg0) public view returns (bool)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_28e95426(address arg0) public view returns (bool) {
        require(true);
        return storage_map_h[arg0].field_0;
    }
    
    /// @custom:selector    0x2f54bf6e
    /// @custom:signature   Unresolved_2f54bf6e(address arg0) public view returns (bool)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_2f54bf6e(address arg0) public view returns (bool) {
        require(true);
        return storage_map_b[arg0].field_0;
    }
    
    /// @custom:selector    0x4fce9e91
    /// @custom:signature   Unresolved_4fce9e91(uint256 arg0, address arg1, address arg2, address arg3, uint256 arg4, uint256 arg5, uint256 arg6, uint256 arg7, uint256 arg8) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg2 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg3 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    /// @param              arg5 ["uint256", "bytes32", "int256"]
    /// @param              arg6 ["uint256", "bytes32", "int256"]
    /// @param              arg7 ["uint256", "bytes32", "int256"]
    /// @param              arg8 ["uint256", "bytes32", "int256"]
    function Unresolved_4fce9e91(uint256 arg0, address arg1, address arg2, address arg3, uint256 arg4, uint256 arg5, uint256 arg6, uint256 arg7, uint256 arg8) public {
        require(arg6 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg6] <= 0xffffffffffffffff);
        require(0x01 == store_a, CustomError_0f2e5b6c());
        store_a = 0x02;
        require(block.timestamp <= arg5, CustomError_203d82d8());
        require(0x20 >= 0x20);
        require(arg0 < 0x05);
        if (arg0 <= 0x04) {
            require(0x20 >= 0x20);
            require(true);
            require(0x20 >= 0x20);
            require(true);
            require(0x20 >= 0x20);
            require(true);
            uint256 var_i = 0xe0 + (0x20 + var_i);
            if (block.chainid == 0x01) {
                uint256 var_i = 0x62 + var_i;
                require(!storage_map_m[keccak256(memory[0x20 + var_i:0x20 + var_i + var_m])].field_0, CustomError_1f6d5aef());
                if (0 - msg.data[0x04 + arg6]) {
                    require(msg.data[0x04 + arg6] == 0x41, CustomError_5cd5d233());
                    require(msg.data[0x04 + arg6 + 0x20 + 0x20] > 0x7fffffffffffffffffffffffffffffff5d576e7357a4501ddfe92f46681b20a0, CustomError_5cd5d233());
                    require(msg.data[0x04 + arg6 + 0x20 + 0x20] <= 0x7fffffffffffffffffffffffffffffff5d576e7357a4501ddfe92f46681b20a0, CustomError_5cd5d233());
                    uint256 var_i = var_i + 0x20;
                } else {
                    uint256 var_i = 0x20 + (0x20 + var_i);
                    bytes var_m = sha256(uint8(msg.data[0x04 + arg6 + 0x20 + 0x40]));
                }
                revert();
            } else {
                uint256 var_i = 0xc0 + var_i;
                uint256 var_i = 0x62 + var_i;
                require(!storage_map_m[keccak256(memory[0x20 + var_i:0x20 + var_i + var_m])].field_0, CustomError_1f6d5aef());
                if (0 - msg.data[0x04 + arg6]) {
                    require(msg.data[0x04 + arg6] == 0x41, CustomError_5cd5d233());
                    require(msg.data[0x04 + arg6 + 0x20 + 0x20] > 0x7fffffffffffffffffffffffffffffff5d576e7357a4501ddfe92f46681b20a0, CustomError_5cd5d233());
                    require(msg.data[0x04 + arg6 + 0x20 + 0x20] <= 0x7fffffffffffffffffffffffffffffff5d576e7357a4501ddfe92f46681b20a0, CustomError_5cd5d233());
                    uint256 var_i = var_i + 0x20;
                    require(memory[0x20]);
                    if (address(var_ai)) {
                        revert CustomError_30cd7471();
                    } else {
                        revert CustomError_5cd5d233();
                    }
                } else {
                    bytes var_m = sha256(uint8(msg.data[0x04 + arg6 + 0x20 + 0x40]));
                    require(memory[0x20]);
                    uint256 var_i = var_i + (ret0.length + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
                    require(var_i + ret0.length - var_i >= 0x20);
                    uint256 var_i = 0xc0 + var_i;
                    (bool success, bytes memory ret0) = address(0x0100).Unresolved_(memory[var_i:var_i + (0xc0 + var_i + var_m - var_i)]); // staticcall
                    require(ret0.length != 0, CustomError_5cd5d233());
                }
            }
        }
    }
    
    /// @custom:selector    0x554ef704
    /// @custom:signature   Unresolved_554ef704(address arg0) public view returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_554ef704(address arg0) public view returns (uint256) {
        require(true);
        return storage_map_n[arg0];
    }
    
    /// @custom:selector    0x61772d77
    /// @custom:signature   Unresolved_61772d77(bool arg0, address arg1, address arg2, address arg3, uint256 arg4, uint256 arg5) public view returns (uint256)
    /// @param              arg0 ["bool", "uint8", "bytes1", "int8"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg2 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg3 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    /// @param              arg5 ["uint256", "bytes32", "int256"]
    function Unresolved_61772d77(bool arg0, address arg1, address arg2, address arg3, uint256 arg4, uint256 arg5) public view returns (uint256) {
        require(0x20 >= 0x20);
        require(arg0 < 0x05);
        if (arg0 <= 0x04) {
            require(0x20 >= 0x20);
            require(true);
            require(0x20 >= 0x20);
            require(true);
            require(0x20 >= 0x20);
            require(true);
            uint256 var_i = 0xe0 + (0x20 + var_i);
            if (block.chainid != 0x01) {
                uint256 var_i = 0xc0 + var_i;
            }
            uint256 var_i = 0x62 + var_i;
            return keccak256(memory[0x20 + var_i:0x20 + var_i + var_m]);
        }
    }
    
    /// @custom:selector    0x61c507e4
    /// @custom:signature   Unresolved_61c507e4(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3) public view returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    function Unresolved_61c507e4(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3) public view returns (uint256) {
        uint256 var_g = 0xc0 + var_g;
        if (block.chainid != 0x01) {
            uint256 var_g = 0xc0 + var_g;
        }
        uint256 var_g = 0x62 + var_g;
        return keccak256(memory[0x20 + var_g:0x20 + var_g + var_k]);
    }
    
    /// @custom:selector    0x7ecdecd3
    /// @custom:signature   Unresolved_7ecdecd3(uint256 arg0) public view returns (bool)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_7ecdecd3(uint256 arg0) public view returns (bool) {
        return storage_map_m[arg0].field_0;
    }
    
    /// @custom:selector    0x8dff5f0b
    /// @custom:signature   Unresolved_8dff5f0b(bool arg0, address arg1, address arg2, address arg3, uint256 arg4, uint256 arg5, uint256 arg6, uint256 arg7, uint256 arg8) public view returns (uint256)
    /// @param              arg0 ["bool", "uint8", "bytes1", "int8"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg2 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg3 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    /// @param              arg5 ["uint256", "bytes32", "int256"]
    /// @param              arg6 ["uint256", "bytes32", "int256"]
    /// @param              arg7 ["uint256", "bytes32", "int256"]
    /// @param              arg8 ["uint256", "bytes32", "int256"]
    function Unresolved_8dff5f0b(bool arg0, address arg1, address arg2, address arg3, uint256 arg4, uint256 arg5, uint256 arg6, uint256 arg7, uint256 arg8) public view returns (uint256) {
        require(0x20 >= 0x20);
        require(arg0 < 0x0a);
        if (arg0 <= 0x09) {
            require(0x20 >= 0x20);
            require(true);
            require(0x20 >= 0x20);
            require(true);
            require(0x20 >= 0x20);
            require(true);
            uint256 var_l = 0x0140 + (0x20 + var_l);
            if (block.chainid != 0x01) {
                uint256 var_l = 0xc0 + var_l;
            }
            uint256 var_l = 0x62 + var_l;
            return keccak256(memory[0x20 + var_l:0x20 + var_l + var_p]);
        }
    }
    
    /// @custom:selector    0x9c96467c
    /// @custom:signature   Unresolved_9c96467c(address arg0) public pure
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_9c96467c(address arg0) public pure {
        require(true);
    }
    
    /// @custom:selector    0xaffe39c1
    /// @custom:signature   Unresolved_affe39c1() public view returns (bytes memory)
    function Unresolved_affe39c1() public view returns (bytes memory) {
        return ;
    }
    
    /// @custom:selector    0xb3d76188
    /// @custom:signature   Unresolved_b3d76188(address arg0) public pure
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_b3d76188(address arg0) public pure {
        require(true);
    }
    
    /// @custom:selector    0xbb781e6c
    /// @custom:signature   Unresolved_bb781e6c(address arg0) public pure
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_bb781e6c(address arg0) public pure {
        require(true);
    }
    
    /// @custom:selector    0xbe6ce2ab
    /// @custom:signature   Unresolved_be6ce2ab(address arg0) public pure
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_be6ce2ab(address arg0) public pure {
        require(true);
    }
    
    /// @custom:selector    0xddcb08cf
    /// @custom:signature   Unresolved_ddcb08cf(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3, uint256 arg4, uint256 arg5, uint256 arg6) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    /// @param              arg5 ["uint256", "bytes32", "int256"]
    /// @param              arg6 ["uint256", "bytes32", "int256"]
    function Unresolved_ddcb08cf(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3, uint256 arg4, uint256 arg5, uint256 arg6) public {
        require(arg6 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg6] <= 0xffffffffffffffff);
        require(arg0, CustomError_55cfbc4f());
        require(block.timestamp <= arg3, CustomError_203d82d8());
        require(!storage_map_g[arg2].field_0, CustomError_1f6d5aef());
        storage_map_g[arg2] = 0x01 | 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00 & storage_map_g[arg2];
        uint256 var_i = 0xc0 + var_i;
        if (block.chainid == 0x01) {
            if (msg.data[0x04 + arg6]) {
                if (!(msg.data[0x04 + arg6] % 0x41)) {
                    revert CustomError_a45fb11d();
                } else {
                    revert CustomError_5cd5d233();
                }
            } else {
                uint256 var_i = 0x20 + (0x20 + var_i);
                bytes var_m = sha256();
                revert();
            }
        } else {
            uint256 var_i = 0xc0 + var_i;
            if (msg.data[0x04 + arg6]) {
                require(!(msg.data[0x04 + arg6] % 0x41), CustomError_5cd5d233());
                require(msg.data[0x04 + arg6] / 0x41 >= 0x02, CustomError_a45fb11d());
                if (0 >= msg.data[0x04 + arg6] / 0x41) {
                    unresolved_093010e7 = arg0;
                    unresolved_05fc80a5 = arg1;
                    emit Event_d8e7d941(arg0, arg1, !msg.data[0x04 + arg6]);
                } else {
                    if (true | !0x41 && (0x01 <= 0x01 && true | !0x41)) {
                        require(0 <= 0x41);
                        require(0x41 <= msg.data[0x04 + arg6]);
                        require(msg.data[0x04 + arg6 + 0x20 + 0x20] > 0x7fffffffffffffffffffffffffffffff5d576e7357a4501ddfe92f46681b20a0, CustomError_5cd5d233());
                        require(msg.data[0x04 + arg6 + 0x20 + 0x20] <= 0x7fffffffffffffffffffffffffffffff5d576e7357a4501ddfe92f46681b20a0, CustomError_5cd5d233());
                        uint256 var_i = var_i + 0x20;
                        var_ab = keccak256(memory[0x20 + var_i:0x20 + var_i + var_m]);
                        require(memory[0x20]);
                        require(address(var_ag), CustomError_5cd5d233());
                        if (address(var_ag) > 0) {
                            revert CustomError_30cd7471();
                        } else {
                            revert CustomError_acb109fe();
                        }
                        revert CustomError_5cd5d233();
                    }
                }
            } else {
                bytes var_m = sha256(uint8(msg.data[0x04 + arg6 + 0x20 + 0x40]));
                require(memory[0x20]);
                uint256 var_i = var_i + (ret0.length + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
                require(var_i + ret0.length - var_i >= 0x20);
                uint256 var_i = 0xc0 + var_i;
                (bool success, bytes memory ret0) = address(0x0100).Unresolved_(memory[var_i:var_i + (0xc0 + var_i + var_m - var_i)]); // staticcall
                if (ret0.length == 0) {
                    if (!success) {
                        require(success, CustomError_5cd5d233());
                    } else {
                        require(0x20 == var_ap, CustomError_5cd5d233());
                    }
                    unresolved_093010e7 = arg0;
                    unresolved_05fc80a5 = arg1;
                    emit Event_d8e7d941(arg0, arg1, !msg.data[0x04 + arg6]);
                }
            }
        }
    }
    
    /// @custom:selector    0xf05e131d
    /// @custom:signature   Unresolved_f05e131d(uint256 arg0, address arg1, uint256 arg2, uint256 arg3, uint256 arg4, uint256 arg5, uint256 arg6, uint256 arg7) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    /// @param              arg6 ["uint256", "bytes32", "int256"]
    /// @param              arg7 ["uint256", "bytes32", "int256"]
    /// @param              arg8 ["uint256", "bytes32", "int256"]
    /// @param              arg9 ["uint256", "bytes32", "int256"]
    /// @param              arg10 ["uint256", "bytes32", "int256"]
    function Unresolved_f05e131d(uint256 arg0, address arg1, uint256 arg2, uint256 arg3, uint256 arg4, uint256 arg5, uint256 arg6, uint256 arg7) public {
        require(0x01 == store_a, CustomError_0f2e5b6c());
        store_a = 0x02;
        require(0x20 >= 0x20);
        require(arg0 < 0x0a);
        if (arg0 <= 0x09) {
            require(arg0 - 0x07, CustomError_e50f9b37());
            require(0x20 >= 0x20);
            require(arg0 < 0x0a);
            if (arg0 <= 0x09) {
                if (arg0 - 0x01) {
                    if (arg0 <= 0x09) {
                        if (arg0 - 0x02) {
                            if (arg0 <= 0x09) {
                                if (arg0 - 0x03) {
                                    if (arg0 <= 0x09) {
                                        if (arg0 - 0x04) {
                                            if (arg0 <= 0x09) {
                                                if (arg0 - 0x05) {
                                                    if (arg0 <= 0x09) {
                                                        if (arg0 - 0x06) {
                                                            if (arg0 <= 0x09) {
                                                                if (arg0 - 0x07) {
                                                                    if (arg0 <= 0x09) {
                                                                        if (arg0 - 0x08) {
                                                                            if (arg0 <= 0x09 && !(arg0 - 0x09)) {
                                                                                require(0x20 >= 0x20);
                                                                            }
                                                                        } else {
                                                                            require(0x20 >= 0x20);
                                                                        }
                                                                    }
                                                                } else {
                                                                    require(0x20 >= 0x20);
                                                                }
                                                            }
                                                        } else {
                                                            require(0x20 >= 0x20);
                                                        }
                                                    }
                                                } else {
                                                    require(0x20 >= 0x20);
                                                }
                                            }
                                        } else {
                                            require(0x20 >= 0x20);
                                        }
                                    }
                                } else {
                                    require(0x20 >= 0x20);
                                }
                            }
                        } else {
                            require(0x20 >= 0x20);
                        }
                    }
                } else {
                    require(0x20 >= 0x20);
                    require(true);
                    if (arg2 == 0) {
                        if (arg0 <= 0x09 && (arg0 == 0x02 && arg0 == 0x02)) {
                            require(arg0 == 0x02, CustomError_55cfbc4f());
                            require(arg0 == 0x02, CustomError_55cfbc4f());
                            if (block.timestamp <= arg8) {
                                revert CustomError_1f6d5aef();
                            } else {
                                revert CustomError_203d82d8();
                            }
                        }
                    } else {
                        require(0x20 >= 0x20);
                    }
                }
            }
        }
    }
    
    /// @custom:selector    0xf292959e
    /// @custom:signature   Unresolved_f292959e(address arg0) public view returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_f292959e(address arg0) public view returns (uint256) {
        require(true);
        if (block.timestamp - storage_map_n[arg0].field_2 <= block.timestamp && (storage_map_n[arg0] == storage_map_n[arg0] * (block.timestamp - storage_map_n[arg0].field_2) / (block.timestamp - storage_map_n[arg0].field_2) | !(block.timestamp - storage_map_n[arg0].field_2) && storage_map_n[arg0].field_1 <= storage_map_n[arg0] * (block.timestamp - storage_map_n[arg0].field_2) / 0x015180 + storage_map_n[arg0].field_1)) {
            if (storage_map_n[arg0] * (block.timestamp - storage_map_n[arg0].field_2) / 0x015180 + storage_map_n[arg0].field_1 > storage_map_n[arg0]) {
                return storage_map_n[arg0];
            } else {
                return storage_map_n[arg0] * (block.timestamp - storage_map_n[arg0].field_2) / 0x015180 + storage_map_n[arg0].field_1;
            }
        }
    }
    
    /// @custom:selector    0xf698da25
    /// @custom:signature   Unresolved_f698da25() public view returns (uint256)
    function Unresolved_f698da25() public view returns (uint256) {
        if (block.chainid == 0x01) {
            return 0xa9920b86419760b3ad2152a04895c0de1b6dd1d0953b56e55de05e60f86350ce;
        } else {
            uint256 var_g = 0xc0 + var_g;
            return keccak256(memory[0x20 + var_g:0x20 + var_g + var_i]);
        }
    }
}
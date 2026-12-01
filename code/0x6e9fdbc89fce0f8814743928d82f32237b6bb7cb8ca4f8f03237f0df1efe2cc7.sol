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
    bytes32 store_e; // storage slot: 0x00
    uint8 store_d; // storage slot: 0x00
    
    mapping(address => bytes32) storage_map_a; // storage slot: 0x01
    mapping(bytes32 => mapping(address => uint256)) storage_map_b; // storage slot: 0x02
    mapping(address => bytes) storage_map_c; // storage slot: 0x03
    
    event Consumption(bytes32, address);
    event Error(bytes32);
    event Event_00477067();
    event Event_9c8e7d83();
    event Event_bece3b94();
    
    /// @custom:selector    0x4a96712e
    /// @custom:signature   confirm(bytes32 arg0, address arg1, uint256 arg2, uint8 arg3, bytes32 arg4, bytes32 arg5) public returns (bool)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["bool", "uint8", "bytes1", "int8"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    /// @param              arg5 ["uint256", "bytes32", "int256"]
    function confirm(bytes32 arg0, address arg1, uint256 arg2, uint8 arg3, bytes32 arg4, bytes32 arg5) public returns (bool) {
        if (!msg.value) {
            uint256 var_f = var_f + 0x20;
            if (memory[(memory[0x40] + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0)]) {
                storage_map_b[storage_map_a[address(var_k)].field_0][arg1] = arg2;
                if (address(var_k)) {
                    if (storage_map_a[address(var_k)].field_0) {
                        if (arg0 != storage_map_c[arg1]) {
                            if (arg0 != storage_map_c[arg1]) {
                                if (arg0 == storage_map_c[arg1]) {
                                    storage_map_a[address(var_k)].field_1 = 0x0100 * uint248(uint248(storage_map_a[address(var_k)].field_1 / 0x0100) | storage_map_a[address(var_k)].field_0) | uint8(uint8(var_m) | storage_map_a[address(var_k)].field_1 & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00);
                                } else {
                                    storage_map_c[arg1] = arg0;
                                    storage_map_a[address(var_k)].field_1 = storage_map_a[address(var_k)].field_0 * 0x0100 | uint8(uint8(var_m) | 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00 & storage_map_a[address(var_k)].field_1);
                                }
                                emit Event_bece3b94(arg0, arg1, address(var_k), storage_map_a[address(var_k)].field_1.field_0);
                                return true;
                            } else {
                                emit Error(0x416c726561647920636f6e6669726d6564000000000000000000000000000000);
                                return false;
                            }
                        } else {
                            emit Error(0x416c726561647920636f6e6669726d6564000000000000000000000000000000);
                            return false;
                        }
                    } else {
                        emit Error(0x5369676e6174757265206279206e6f6e2d6f7261636c65000000000000000000);
                        return false;
                    }
                } else {
                    return false;
                }
            }
        }
    }
    
    /// @custom:selector    0x3d6ea8b2
    /// @custom:signature   confirmMany(bytes32[] arg0, address[] arg1, uint256[] arg2, uint8[] arg3, bytes32[] arg4, bytes32[] arg5) public returns (bool)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    /// @param              arg5 ["uint256", "bytes32", "int256"]
    function confirmMany(bytes32[] arg0, address[] arg1, uint256[] arg2, uint8[] arg3, bytes32[] arg4, bytes32[] arg5) public returns (bool) {
        if (!msg.value) {
            uint256 var_c = msg.data[0x20 + (0x04 + arg0):0x20 + (0x04 + arg0) + 0x20 * msg.data[0x04 + arg0]];
            uint256 var_a = 0x20 + (0x20 * msg.data[0x04 + arg5] + var_a);
            if (0 >= var_j) {
                return true;
            } else {
                if (0 < var_j && (0 < var_j && (0 < var_j && (0 < var_j && (0 < var_j && 0 < var_j))))) {
                    uint256 var_a = var_a + 0x20;
                    if (memory[(memory[0x40] + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0)]) {
                        storage_map_b[storage_map_a[address(var_t)].field_0][address(var_c)] = var_c;
                        if (var_c != storage_map_c[address(var_c)]) {
                            if (var_c != storage_map_c[address(var_c)]) {
                                storage_map_c[address(var_c)] = var_c;
                                storage_map_a[address(var_t)].field_1 = storage_map_a[address(var_t)].field_0 * 0x0100 | uint8(uint8(var_j) | 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00 & storage_map_a[address(var_t)].field_1);
                                emit Event_bece3b94(var_c, address(var_c), address(var_t), storage_map_a[address(var_t)].field_1.field_0);
                            } else {
                                emit Error(0x416c726561647920636f6e6669726d6564000000000000000000000000000000);
                            }
                            return false;
                        }
                    }
                }
            }
        }
    }
    
    /// @custom:selector    0x809b296d
    /// @custom:signature   consumeOperation(bytes32 arg0, uint256 arg1) public returns (bool)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function consumeOperation(bytes32 arg0, uint256 arg1) public returns (bool) {
        if (!msg.value) {
            if (0 >= arg1) {
                storage_map_c[msg.sender] = 0x01;
                emit Consumption(arg0, msg.sender);
                return true;
            } else {
                emit Error(0x4e6f7420656e6f75676820636f6e6669726d6174696f6e730000000000000000);
                return false;
            }
        }
    }
    
    /// @custom:selector    0xdceb3e7d
    /// @custom:signature   getConfirmations(bytes32 arg0, address arg1) public view returns (bool)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    function getConfirmations(bytes32 arg0, address arg1) public view returns (bool) {
        if (!msg.value) {
            if (arg0 == storage_map_c[arg1]) {
                return storage_map_c[arg1].field_1.field_0.field_0;
            } else {
                return false;
            }
        }
    }
    
    /// @custom:selector    0xc0887991
    /// @custom:signature   getOperation(address arg0) public view returns (bytes memory)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function getOperation(address arg0) public view returns (bytes memory) {
        if (!msg.value) {
            return abi.encodePacked(storage_map_c[arg0], storage_map_c[arg0].field_1.field_0.field_0);
        }
    }
    
    /// @custom:selector    0xf9ebdc8b
    /// @custom:signature   isConfirmed(bytes32 arg0, address arg1, address arg2) public view returns (bool)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg2 ["address", "uint160", "bytes20", "int160"]
    function isConfirmed(bytes32 arg0, address arg1, address arg2) public view returns (bool) {
        if (!msg.value) {
            if (arg0 != storage_map_c[arg1]) {
                return arg0 == storage_map_c[arg1];
            } else {
                return uint248(storage_map_c[arg1] & storage_map_c[arg1].field_1 / 0x0100) > 0;
            }
        }
    }
    
    /// @custom:selector    0xa97e5c93
    /// @custom:signature   isOracle(address arg0) public view returns (bool)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function isOracle(address arg0) public view returns (bool) {
        if (!msg.value) {
            return storage_map_a[arg0].field_0;
        }
    }
    
    /// @custom:selector    0x76f70900
    /// @custom:signature   oraclesCount() public view returns (bool)
    function oraclesCount() public view returns (bool) {
        if (!msg.value) {
            return store_d;
        }
    }
    
    /// @custom:selector    0x4d414a3f
    /// @custom:signature   Unresolved_4d414a3f(uint256 arg0, bool arg1, uint256 arg2, uint256 arg3) public returns (bool)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["bool", "uint8", "bytes1", "int8"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    function Unresolved_4d414a3f(uint256 arg0, bool arg1, uint256 arg2, uint256 arg3) public returns (bool) {
        if (!msg.value) {
            if (storage_map_c[address(this)].field_1.field_0.field_0 >= store_d) {
                storage_map_c[address(this)] = 0x01;
                emit Consumption(keccak256(memory[var_a:var_a + (var_a + msg.data.length - var_a)]), address(this));
                return false;
            } else {
                emit Error(0x4e6f7420656e6f75676820636f6e6669726d6174696f6e730000000000000000);
                if (!0) {
                    return false;
                } else {
                    uint256 var_a = var_a + 0x20;
                    if (memory[(memory[0x40] + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0)]) {
                        storage_map_b[storage_map_a[address(var_l)].field_0][address(this)] = arg0;
                        if (uint248(store_e / 0x0100)) {
                            if (!storage_map_a[address(var_l)].field_0) {
                                if (address(var_l)) {
                                    storage_map_a[address(var_l)] = uint248(store_e / 0x0100) | 0xff00000000000000000000000000000000000000000000000000000000000000 & storage_map_a[address(var_l)];
                                    store_e = 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00 & (store_d | 0x0100 * uint248(uint248(store_e / 0x0100) * 0x02)) | uint8(0x01 + uint8(store_d | 0x0100 * uint248(uint248(store_e / 0x0100) * 0x02)));
                                    emit Event_00477067(address(var_l));
                                    return true;
                                } else {
                                    return false;
                                }
                            } else {
                                emit Error(0x416c726561647920616464656400000000000000000000000000000000000000);
                                return false;
                            }
                        } else {
                            emit Error(0x4f7261636c6573206c696d697420726561636865640000000000000000000000);
                            return false;
                        }
                    }
                }
            }
        }
    }
    
    /// @custom:selector    0x51a64cff
    /// @custom:signature   Unresolved_51a64cff(uint256 arg0, bool arg1, uint256 arg2, uint256 arg3) public returns (bool)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["bool", "uint8", "bytes1", "int8"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    function Unresolved_51a64cff(uint256 arg0, bool arg1, uint256 arg2, uint256 arg3) public returns (bool) {
        if (!msg.value) {
            uint256 var_d = var_d + 0x20;
            if (memory[(memory[0x40] + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0)]) {
                storage_map_b[storage_map_a[address(var_j)].field_0][address(this)] = arg0;
                if (storage_map_a[msg.sender].field_0) {
                    if (!storage_map_a[address(var_j)].field_0) {
                        storage_map_a[address(var_j)] = 0xff00000000000000000000000000000000000000000000000000000000000000 & storage_map_a[address(var_j)] | storage_map_a[address(var_j)].field_0;
                        storage_map_a[address(var_j)] = 0xff00000000000000000000000000000000000000000000000000000000000000 & storage_map_a[address(var_j)];
                        emit Event_9c8e7d83(msg.sender);
                        emit Event_00477067(address(var_j));
                        return true;
                    } else {
                        emit Error(0x416c726561647920616e206f7261636c65000000000000000000000000000000);
                        return false;
                    }
                } else {
                    emit Error(0x4e6f7420616e206f7261636c6500000000000000000000000000000000000000);
                    return false;
                }
            }
        }
    }
    
    /// @custom:selector    0x71533a45
    /// @custom:signature   Unresolved_71533a45(address arg0) public view returns (uint248)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_71533a45(address arg0) public view returns (uint248) {
        if (!msg.value) {
            return storage_map_a[arg0].field_0.field_0;
        }
    }
    
    /// @custom:selector    0x92fc9251
    /// @custom:signature   Unresolved_92fc9251(uint256 arg0, address arg1) public view returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_92fc9251(uint256 arg0, address arg1) public view returns (uint256) {
        if (!msg.value) {
            return storage_map_b[arg0][arg1];
        }
    }
    
    /// @custom:selector    0x9c6caa70
    /// @custom:signature   Unresolved_9c6caa70() public view returns (uint248)
    function Unresolved_9c6caa70() public view returns (uint248) {
        if (!msg.value) {
            return uint248(store_e / 0x0100);
        }
    }
    
    /// @custom:selector    0xa7ff39bd
    /// @custom:signature   Unresolved_a7ff39bd(address arg0, uint256 arg1, bool arg2, uint256 arg3, uint256 arg4) public returns (bool)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["bool", "uint8", "bytes1", "int8"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    function Unresolved_a7ff39bd(address arg0, uint256 arg1, bool arg2, uint256 arg3, uint256 arg4) public returns (bool) {
        if (!msg.value) {
            if (storage_map_c[address(this)].field_1.field_0.field_0 >= uint8(store_d + type(uint256).max)) {
                storage_map_c[address(this)] = 0x01;
                emit Consumption(keccak256(memory[var_a:var_a + (var_a + msg.data.length - var_a)]), address(this));
                if (!0x01) {
                    return false;
                } else {
                    uint256 var_a = var_a + 0x20;
                    if (memory[(memory[0x40] + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0)]) {
                        storage_map_b[storage_map_a[address(var_l)].field_0][address(this)] = arg1;
                        if (storage_map_a[arg0].field_0) {
                            if (!storage_map_a[address(var_l)].field_0) {
                                storage_map_a[address(var_l)] = 0xff00000000000000000000000000000000000000000000000000000000000000 & storage_map_a[address(var_l)] | storage_map_a[address(var_l)].field_0;
                                storage_map_a[address(var_l)] = 0xff00000000000000000000000000000000000000000000000000000000000000 & storage_map_a[address(var_l)];
                                emit Event_9c8e7d83(arg0);
                                emit Event_00477067(address(var_l));
                                return true;
                            } else {
                                emit Error(0x416c726561647920616e206f7261636c65000000000000000000000000000000);
                                return false;
                            }
                        } else {
                            emit Error(0x4e6f7420616e206f7261636c6500000000000000000000000000000000000000);
                            return false;
                        }
                    }
                }
            } else {
                emit Error(0x4e6f7420656e6f75676820636f6e6669726d6174696f6e730000000000000000);
                return false;
            }
        }
    }
    
    /// @custom:selector    0xdc9fbea2
    /// @custom:signature   Unresolved_dc9fbea2(uint256 arg0, address arg1) public returns (bool)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_dc9fbea2(uint256 arg0, address arg1) public returns (bool) {
        if (!msg.value) {
            if (storage_map_a[msg.sender].field_0) {
                if (arg0 != storage_map_c[arg1]) {
                    if (arg0 != storage_map_c[arg1]) {
                        if (arg0 == storage_map_c[arg1]) {
                            storage_map_a[msg.sender].field_1 = 0x0100 * uint248(uint248(storage_map_a[msg.sender].field_1 / 0x0100) | storage_map_a[msg.sender].field_0) | uint8(uint8(var_f) | storage_map_a[msg.sender].field_1 & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00);
                        } else {
                            storage_map_c[arg1] = arg0;
                            storage_map_a[msg.sender].field_1 = storage_map_a[msg.sender].field_0 * 0x0100 | uint8(uint8(var_f) | 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00 & storage_map_a[msg.sender].field_1);
                        }
                        emit Event_bece3b94(arg0, arg1, msg.sender, storage_map_a[msg.sender].field_1.field_0);
                        return true;
                    } else {
                        emit Error(0x416c726561647920636f6e6669726d6564000000000000000000000000000000);
                        return false;
                    }
                } else {
                    emit Error(0x416c726561647920636f6e6669726d6564000000000000000000000000000000);
                    return false;
                }
            } else {
                emit Error(0x5369676e6174757265206279206e6f6e2d6f7261636c65000000000000000000);
                return false;
            }
        }
    }
}
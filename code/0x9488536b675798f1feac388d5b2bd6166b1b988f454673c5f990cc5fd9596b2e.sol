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
    uint256 public constant CUSTOM_STORAGE_ROOT = 45796612852752504061424105507636704528473001728082746730129388143851577723648;
    uint256 public constant IMPLEMENTATION = 313008716232685074868319029034482909840053275661;
    string public constant namespaceAndVersion = 0xBytes([83, 109, 97, 114, 116, 87, 97, 108, 108, 101, 116, 46, 69, 82, 67, 55, 50, 48, 49, 46, 67, 117, 115, 116, 111, 109, 83, 116, 111, 114, 97, 103, 101]);
    uint256 public constant proxiableUUID = 9f03a026;
    uint256 public constant unresolved_b0d691fe = 150797238586684342137401109178576904242;
    
    uint256 store_r; // storage slot: 0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc
    bytes32 store_q; // storage slot: 0xf0c57e16840df040f15088dc2f81fe391c3923bec73e23a9662efc9c229c6a00
    uint64 store_p; // storage slot: 0xf0c57e16840df040f15088dc2f81fe391c3923bec73e23a9662efc9c229c6a00
    bytes store_a; // storage slot: ~keccak256(memory[0:0x24])
    bytes store_j; // storage slot: 0x01 + keccak256(memory[0:0x24])
    bytes store_k; // storage slot: 0x02 + keccak256(memory[0:0x24])
    bytes32 store_f; // storage slot: keccak256(memory[0:0x24]) + 0x01
    bytes32 store_l; // storage slot: arg0 + keccak256(memory[0:0x24])
    bytes32 store_m; // storage slot: keccak256(memory[0:0x24]) + (storage_map_b[arg0] - 0x01)
    bytes32 store_n; // storage slot: keccak256(memory[0:0x24]) + ((store_a >> 0x01) - 0x01)
    uint256 store_e; // storage slot: (store_a >> 0x01) + keccak256(memory[0:0x24])
    uint256 store_g; // storage slot: keccak256(memory[0:0x24]) + 0x02
    uint256 store_h; // storage slot: 0x03 + keccak256(memory[0:0x24])
    
    mapping(uint256 => bytes32) storage_map_c; // storage slot: 0x653ff6dcbda533c3c7d8ffb646da3e510d0de40f237170c4da3f874472aecb01
    mapping(uint256 => uint256) storage_map_d; // storage slot: 0x653ff6dcbda533c3c7d8ffb646da3e510d0de40f237170c4da3f874472aecb02
    mapping(uint192 => bytes32) storage_map_i; // storage slot: 0x653ff6dcbda533c3c7d8ffb646da3e510d0de40f237170c4da3f874472aecb03
    mapping(address => bytes32) storage_map_o; // storage slot: 0xfbcd105708ec59f8c906916d7982ccfdec8e4968f4e2160be8d0079133243149
    mapping(uint256 => bytes) storage_map_b; // storage slot: keccak256(memory[0:0x24])
    
    error CustomError_00000000();
    event Event_bc7cd75a();
    event Event_c7f505b2();
    event NonceConsumed(uint192, uint64);
    event OwnerAdded(bytes32, address, uint256);
    event OwnerRemoved(bytes32, address);
    event OwnerUpdated(bytes32, address, uint256);
    event TransferFromNative(address, address, address, uint256);
    event WalletInitialized();
    
    /// @custom:selector    0x7935e145
    /// @custom:signature   addOwner(bytes32 arg0, address arg1, uint256 arg2) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    function addOwner(bytes32 arg0, address arg1, uint256 arg2) public {
        require(true);
        require(address(this) == msg.sender, CustomError_a575ba1c());
        require(arg0 - 0xfbb67fda52d4bfb8bf, CustomError_f5a267f1());
        if (arg0) {
            require(store_a, CustomError_8d09a73e());
            require(!storage_map_b[arg0], CustomError_8d09a73e());
            uint256 var_f = 0x34 + var_f;
            require(arg0 - keccak256(memory[0x20 + var_f:0x20 + var_f + var_g]), CustomError_c954459d());
            require(0x01 == arg1, CustomError_5b4cda16());
            require(0x01 == arg1, CustomError_5b4cda16());
            storage_map_c[arg0] = var_i | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & storage_map_c[arg0];
            storage_map_d[arg0] = arg2;
            require(arg0 - 0xfbb67fda52d4bfb8bf, CustomError_f5a267f1());
            if (arg0) {
                if (store_a) {
                    if (!storage_map_b[arg0]) {
                        store_e = arg0;
                        storage_map_b[arg0] = 0x01 + (store_a >> 0x01);
                        store_a = 0x01 | 0x01 + (store_a >> 0x01) << 0x01;
                    }
                } else {
                    if (storage_map_b) {
                        if (storage_map_b - arg0) {
                            if (store_f) {
                                if (store_f - arg0) {
                                    if (store_g) {
                                        if (store_g - arg0) {
                                            storage_map_b[storage_map_b] = 0x01;
                                            storage_map_b[store_f] = 0x02;
                                            storage_map_b[store_g] = 0x03;
                                            if (!storage_map_b[arg0]) {
                                                store_h = arg0;
                                                storage_map_b[arg0] = 0x04;
                                                store_a = 0x09;
                                            }
                                        }
                                    } else {
                                        store_g = arg0;
                                    }
                                }
                            } else {
                                store_f = arg0;
                            }
                        }
                    } else {
                        storage_map_b = arg0;
                    }
                }
            } else {
                if (storage_map_b) {
                    if (storage_map_b - 0xfbb67fda52d4bfb8bf) {
                        if (store_f) {
                            if (store_f - 0xfbb67fda52d4bfb8bf && !store_g) {
                                store_g = 0xfbb67fda52d4bfb8bf;
                            }
                        } else {
                            store_f = 0xfbb67fda52d4bfb8bf;
                        }
                    }
                } else {
                    storage_map_b = 0xfbb67fda52d4bfb8bf;
                }
            }
            emit OwnerAdded(arg0, arg1, arg2);
        }
    }
    
    /// @custom:selector    0xa05b775f
    /// @custom:signature   getExpiration(uint256 arg0) public pure returns (uint40)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function getExpiration(uint256 arg0) public pure returns (uint40) {
        return uint40(arg0 >> 0xa0);
    }
    
    /// @custom:selector    0xfdfdca0f
    /// @custom:signature   getImmutableFactory() public view returns (uint256)
    function getImmutableFactory() public view returns (uint256) {
        address var_b = address(this).code[0x1d:0x1d + (0xffff * (0 < 0xffff) + 0x20)];
        uint256 var_a = var_a + 0x40 + 0xffff * (0 < 0xffff);
        if (!(0x20 - var_b)) {
            require(0x20 + var_a + var_b - (0x20 + var_a) >= 0x20);
            require(var_f == address(var_f));
        }
        return ;
    }
    
    /// @custom:selector    0x3e1b0812
    /// @custom:signature   getNonce(uint192 arg0) public view returns (uint64)
    /// @param              arg0 ["uint192", "bytes24", "int192"]
    function getNonce(uint192 arg0) public view returns (uint64) {
        require(true);
        return storage_map_i[arg0].field_0.field_0;
    }
    
    /// @custom:selector    0xda2f8895
    /// @custom:signature   getOwnerKeys() public view returns (bytes memory)
    function getOwnerKeys() public view returns (bytes memory) {
        return abi.encodePacked(0x20, var_g);
    }
    
    /// @custom:selector    0xe7449fcd
    /// @custom:signature   getOwnerSettings(bytes32 arg0) public view returns (bool)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function getOwnerSettings(bytes32 arg0) public view returns (bool) {
        if (0 - storage_map_d[arg0]) {
            if (!storage_map_d[arg0].field_160) {
                return abi.encodePacked(storage_map_d[arg0].field_0.field_0, storage_map_d[arg0].field_0, storage_map_d[arg0].field_160, 0x01 == storage_map_d[arg0].field_200, storage_map_d[arg0].field_160);
            } else {
                return abi.encodePacked(storage_map_d[arg0].field_0.field_0, storage_map_d[arg0].field_0, storage_map_d[arg0].field_160, 0x01 == storage_map_d[arg0].field_200, storage_map_d[arg0].field_160 < block.timestamp);
            }
        } else {
            return abi.encodePacked(storage_map_d[arg0].field_0.field_0, 0, 0, 0, 0);
        }
    }
    
    /// @custom:selector    0x4911df19
    /// @custom:signature   getVerifiedValidator(bytes32 arg0) public view returns (address)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function getVerifiedValidator(bytes32 arg0) public view returns (address) {
        uint256 var_c = 0x34 + var_c;
        if (arg0 - keccak256(memory[0x20 + var_c:0x20 + var_c + var_d])) {
            if (!storage_map_c[arg0].field_0) {
                return storage_map_c[arg0].field_0.field_0;
            } else {
                if (!storage_map_d[arg0].field_160) {
                    if (!storage_map_d[arg0].field_160) {
                        return storage_map_d[arg0].field_0.field_0;
                    } else {
                        return 0;
                    }
                } else {
                    if (storage_map_d[arg0].field_160 >= block.timestamp) {
                        return storage_map_d[arg0].field_0.field_0;
                    } else {
                        return 0;
                    }
                }
            }
        } else {
            return 0x01;
        }
    }
    
    /// @custom:selector    0x6575f6aa
    /// @custom:signature   hashTypedData(bytes32 arg0) public view returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function hashTypedData(bytes32 arg0) public view returns (uint256) {
        return keccak256(memory[0x18:0x18 + 0x42]);
    }
    
    /// @custom:selector    0xfca7a691
    /// @custom:signature   hashTypedDataSansChainId(bytes32 arg0) public pure returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function hashTypedDataSansChainId(bytes32 arg0) public pure returns (uint256) {
        uint256 var_a = 0x40 + var_a;
        var_a = keccak256(memory[var_a + 0x20:var_a + 0x20 + var_h]);
        return keccak256(memory[0x1e:0x1e + 0x42]);
    }
    
    /// @custom:selector    0x9fde78ae
    /// @custom:signature   hasOwner(bytes32 arg0) public view returns (bool)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function hasOwner(bytes32 arg0) public view returns (bool) {
        require(arg0 - 0xfbb67fda52d4bfb8bf, CustomError_f5a267f1());
        if (arg0) {
            if (store_a) {
                return storage_map_b[arg0];
            } else {
                if (arg0 == storage_map_b) {
                    return true;
                } else {
                    if (arg0 == store_f) {
                        return true;
                    } else {
                        if (arg0 == store_g) {
                            return true;
                        } else {
                            return false;
                        }
                    }
                }
            }
        } else {
            if (store_a) {
                return storage_map_b[0xfbb67fda52d4bfb8bf];
            } else {
                if (0xfbb67fda52d4bfb8bf == storage_map_b) {
                    return true;
                } else {
                    if (0xfbb67fda52d4bfb8bf == store_f) {
                        return true;
                    } else {
                        if (0xfbb67fda52d4bfb8bf == store_g) {
                            return true;
                        } else {
                            return false;
                        }
                    }
                }
            }
        }
    }
    
    /// @custom:selector    0x1f6dc437
    /// @custom:signature   isAdmin(uint256 arg0) public pure returns (bool)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function isAdmin(uint256 arg0) public pure returns (bool) {
        return 0x01 == uint8(arg0 >> 0xc8);
    }
    
    /// @custom:selector    0x57e191af
    /// @custom:signature   isSettingsExpired(uint256 arg0) public view returns (bool)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function isSettingsExpired(uint256 arg0) public view returns (bool) {
        if (!uint40(arg0 >> 0xa0)) {
            return uint40(arg0 >> 0xa0);
        } else {
            return uint40(arg0 >> 0xa0) < block.timestamp;
        }
    }
    
    /// @custom:selector    0x24359879
    /// @custom:signature   ownerAt(uint256 arg0) public view returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function ownerAt(uint256 arg0) public view returns (uint256) {
        if (store_a) {
            require(arg0 < store_a >> 0x01, CustomError_4e23d035());
        } else {
            require(arg0 < 0x03, CustomError_4e23d035());
        }
        return (store_l != 0xfbb67fda52d4bfb8bf) * store_l;
    }
    
    /// @custom:selector    0x0db02622
    /// @custom:signature   ownerCount() public view returns (uint256)
    function ownerCount() public view returns (uint256) {
        if (store_a) {
            return store_a >> 0x01;
        } else {
            if (!storage_map_b) {
                return 0;
            } else {
                if (!store_f) {
                    return 0x01;
                } else {
                    if (!store_g) {
                        return 0x02;
                    } else {
                        return 0x03;
                    }
                }
            }
        }
    }
    
    /// @custom:selector    0xfccc3146
    /// @custom:signature   removeOwner(bytes32 arg0) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function removeOwner(bytes32 arg0) public {
        require(address(this) == msg.sender, CustomError_a575ba1c());
        require(arg0 - 0xfbb67fda52d4bfb8bf, CustomError_f5a267f1());
        if (arg0) {
            require(store_a, CustomError_580e542f());
            require(storage_map_b[arg0], CustomError_580e542f());
            emit OwnerRemoved(arg0, storage_map_c[arg0].field_0);
            storage_map_c[arg0] = 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & storage_map_c[arg0];
            storage_map_d[arg0] = 0;
            require(arg0 - 0xfbb67fda52d4bfb8bf, CustomError_f5a267f1());
            if (arg0) {
                if (store_a) {
                    if (storage_map_b[arg0]) {
                        if (storage_map_b[arg0] - 0x01 == (store_a >> 0x01) - 0x01) {
                            store_a = (store_a >> 0x01) - 0x01 << 0x01 | 0x01;
                            storage_map_b[arg0] = 0;
                        } else {
                            store_m = store_n;
                            storage_map_b[store_n] = storage_map_b[store_n];
                            store_a = (store_a >> 0x01) - 0x01 << 0x01 | 0x01;
                            storage_map_b[store_n] = 0;
                        }
                    }
                } else {
                    if (storage_map_b - arg0) {
                        if (store_f - arg0) {
                            if (!(store_g - arg0)) {
                                store_g = 0;
                            }
                        } else {
                            store_f = store_g;
                            store_g = 0;
                        }
                    } else {
                        storage_map_b = store_f;
                        store_f = store_g;
                        store_g = 0;
                    }
                }
            } else {
                if (storage_map_b - 0xfbb67fda52d4bfb8bf) {
                    if (store_f - 0xfbb67fda52d4bfb8bf) {
                        if (!(store_g - 0xfbb67fda52d4bfb8bf)) {
                            store_g = 0;
                        }
                    } else {
                        store_f = store_g;
                        store_g = 0;
                    }
                } else {
                    storage_map_b = store_f;
                    store_f = store_g;
                    store_g = 0;
                }
            }
        }
    }
    
    /// @custom:selector    0x9659291c
    /// @custom:signature   transferFromNative(address arg0, uint256 arg1) public returns (bool)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function transferFromNative(address arg0, uint256 arg1) public returns (bool) {
        require(true);
        if (0 - arg1) {
            require(storage_map_o[msg.sender] >= arg1, CustomError_c98f1814());
            if (storage_map_o[msg.sender] >= type(uint256).max) {
                payable(address(arg0)).transfer(arg1);
                require(success, CustomError_b06a467a());
                emit TransferFromNative(address(this), msg.sender, arg0, arg1);
                return true;
            }
        } else {
            return true;
        }
    }
    
    /// @custom:selector    0x01ffc9a7
    /// @custom:signature   Unresolved_01ffc9a7(uint32 arg0) public pure returns (bool)
    /// @param              arg0 ["uint32", "bytes4", "int32"]
    function Unresolved_01ffc9a7(uint32 arg0) public pure returns (bool) {
        require(arg0 == (arg0 & 0xffffffff00000000000000000000000000000000000000000000000000000000));
        if ((arg0 & 0xffffffff00000000000000000000000000000000000000000000000000000000) == 0x150b7a0200000000000000000000000000000000000000000000000000000000) {
            return (arg0 & 0xffffffff00000000000000000000000000000000000000000000000000000000) == 0x150b7a0200000000000000000000000000000000000000000000000000000000;
        } else {
            return (arg0 & 0xffffffff00000000000000000000000000000000000000000000000000000000) == 0x01ffc9a700000000000000000000000000000000000000000000000000000000;
        }
    }
    
    /// @custom:selector    0x1626ba7e
    /// @custom:signature   Unresolved_1626ba7e(uint256 arg0, uint256 arg1) public returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_1626ba7e(uint256 arg0, uint256 arg1) public returns (uint256) {
        require(arg1 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg1] <= 0xffffffffffffffff);
        if (block.chainid == 0x01 & address(this) == 0x36d3cbd83961868398d056efbf50f5ce15528c0d) {
            uint256 var_e = msg.data[0x04 + arg1];
            if (var_h <= 0x7fffffffffffffffffffffffffffffff5d576e7357a4501ddfe92f46681b20a0) {
                uint256 var_d = var_d + 0x20;
                require(memory[0x20]);
            } else {
                if (0 - address(this)) {
                    if (msg.data[0x04 + arg1] <= 0x26) {
                        return 0xffffffff00000000000000000000000000000000000000000000000000000000;
                    } else {
                        require(0 <= 0x20);
                        require(0x20 <= msg.data[0x04 + arg1]);
                    }
                } else {
                    return 0x1626ba7e00000000000000000000000000000000000000000000000000000000;
                }
            }
        } else {
            uint256 var_e = msg.data[0x04 + arg1];
        }
    }
    
    /// @custom:selector    0x19822f7c
    /// @custom:signature   Unresolved_19822f7c(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3) public returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg8 ["uint256", "bytes32", "int256"]
    function Unresolved_19822f7c(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3) public returns (uint256) {
        require(arg0 <= 0xffffffffffffffff);
        require(0x71727de22e5e9d8baf0edac6f37da032 == msg.sender, CustomError_d663742a());
        payable(address(msg.sender)).transfer(arg2);
        require(msg.data[0x04 + arg0 + 0x0100] < msg.data.length - (0x04 + arg0) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe1);
        require(msg.data[0x04 + arg0 + msg.data[0x04 + arg0 + 0x0100]] <= 0xffffffffffffffff);
        require(0x20 + (0x04 + arg0 + msg.data[0x04 + arg0 + 0x0100]) <= msg.data.length - msg.data[0x04 + arg0 + msg.data[0x04 + arg0 + 0x0100]]);
        if (msg.data[0x04 + arg0 + msg.data[0x04 + arg0 + 0x0100]] >= 0x26) {
            require(msg.data[0x04 + arg0 + 0x0100] < msg.data.length - (0x04 + arg0) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe1);
            require(msg.data[0x04 + arg0 + msg.data[0x04 + arg0 + 0x0100]] <= 0xffffffffffffffff);
            require(0x20 + (0x04 + arg0 + msg.data[0x04 + arg0 + 0x0100]) <= msg.data.length - msg.data[0x04 + arg0 + msg.data[0x04 + arg0 + 0x0100]]);
            require(0 <= 0x20);
            require(0x20 <= msg.data[0x04 + arg0 + msg.data[0x04 + arg0 + 0x0100]]);
        } else {
            return 0x01000000000000000000000000;
        }
    }
    
    /// @custom:selector    0x3f707e6b
    /// @custom:signature   Unresolved_3f707e6b(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    function Unresolved_3f707e6b(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3) public {
        require(arg0 <= 0xffffffffffffffff);
        require(msg.data.length > 0x04 + arg0 + 0x1f);
        require(msg.data[0x04 + arg0] <= 0xffffffffffffffff);
        uint256 var_c = 0x34 + var_c;
        uint256 var_c = 0x34 + var_c;
        if (keccak256(memory[0x20 + var_c:0x20 + var_c + var_f]) - keccak256(memory[0x20 + var_c:0x20 + var_c + var_f])) {
            if (storage_map_d[keccak256(memory[0x20 + var_c:0x20 + var_c + var_f])].field_160) {
                require(storage_map_d[keccak256(memory[0x20 + var_c:0x20 + var_c + var_f])].field_0.field_0, CustomError_cbd9d2e0());
                uint256 var_c = 0x34 + var_c;
                uint256 var_c = 0x34 + var_c;
                if (0 < msg.data[0x04 + arg0] && 0 < msg.data[0x04 + arg0]) {
                    require(msg.data[0x20 + (0x04 + arg0)] < msg.data.length - (0x20 + (0x04 + arg0)) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffa1);
                    require(msg.data[0x20 + (0x04 + arg0)] + (0x20 + (0x04 + arg0)) + 0x20 - (msg.data[0x20 + (0x04 + arg0)] + (0x20 + (0x04 + arg0))) >= 0x20);
                }
                if (!storage_map_d[keccak256(memory[0x20 + var_c:0x20 + var_c + var_f])].field_0) {
                    if (0 < msg.data[0x04 + arg0] && 0 < msg.data[0x04 + arg0]) {
                        require(msg.data[0x20 + (0x04 + arg0)] < msg.data.length - (0x20 + (0x04 + arg0)) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffa1);
                        require(msg.data[0x20 + (0x04 + arg0)] + (0x20 + (0x04 + arg0)) + 0x20 - (msg.data[0x20 + (0x04 + arg0)] + (0x20 + (0x04 + arg0))) >= 0x20);
                    }
                } else {
                    if (0 >= msg.data[0x04 + arg0]) {
                        (bool success, bytes memory ret0) = address(storage_map_d[keccak256(memory[0x20 + var_c:0x20 + var_c + var_f])].field_0).Unresolved_affbb225(0x40); // call
                        require(success);
                        uint256 var_c = var_c + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & ret0.length + 0x1f);
                        require(var_c + ret0.length - var_c >= 0x20);
                        require(var_f <= 0xffffffffffffffff);
                        require(var_c + ret0.length > var_c + var_f + 0x1f);
                        if (var_r <= 0xffffffffffffffff && !(var_c + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + var_r) + 0x1f) < var_c | var_c + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + var_r) + 0x1f) > 0xffffffffffffffff)) {
                            uint256 var_c = var_c + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + var_r) + 0x1f);
                            require(var_c + var_f + var_r + 0x20 <= var_c + ret0.length);
                            if (0 >= msg.data[0x04 + arg0]) {
                                if (storage_map_d[keccak256(memory[0x20 + var_c:0x20 + var_c + var_f])].field_0) {
                                    require(storage_map_d[keccak256(memory[0x20 + var_c:0x20 + var_c + var_f])].field_0.field_0.code.length);
                                    (bool success, bytes memory ret0) = address(storage_map_d[keccak256(memory[0x20 + var_c:0x20 + var_c + var_f])].field_0).Unresolved_d243719d(0x40); // call
                                    require(success);
                                }
                            } else {
                                if (0 < msg.data[0x04 + arg0]) {
                                    require(msg.data[0x20 + (0x04 + arg0)] < msg.data.length - (0x20 + (0x04 + arg0)) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffa1);
                                    require(msg.data[0x20 + (0x04 + arg0)] + (0x20 + (0x04 + arg0)) + 0x20 - (msg.data[0x20 + (0x04 + arg0)] + (0x20 + (0x04 + arg0))) >= 0x20);
                                }
                            }
                        }
                    } else {
                        require(msg.data[0x20 + (0x04 + arg0)] < msg.data.length - (0x20 + (0x04 + arg0)) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffa1);
                        require(msg.data[0x20 + (0x04 + arg0) + msg.data[0x20 + (0x04 + arg0)]] == address(msg.data[0x20 + (0x04 + arg0) + msg.data[0x20 + (0x04 + arg0)]]));
                        require(msg.data[0x20 + (0x04 + arg0) + msg.data[0x20 + (0x04 + arg0)] + 0x40] < 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe1 + (msg.data.length - (0x20 + (0x04 + arg0) + msg.data[0x20 + (0x04 + arg0)])));
                        require(msg.data[msg.data[0x20 + (0x04 + arg0) + msg.data[0x20 + (0x04 + arg0)] + 0x40] + (0x20 + (0x04 + arg0) + msg.data[0x20 + (0x04 + arg0)])] <= 0xffffffffffffffff);
                        require(msg.data[0x20 + (0x04 + arg0) + msg.data[0x20 + (0x04 + arg0)] + 0x40] + (0x20 + (0x04 + arg0) + msg.data[0x20 + (0x04 + arg0)]) + 0x20 <= msg.data.length - msg.data[msg.data[0x20 + (0x04 + arg0) + msg.data[0x20 + (0x04 + arg0)] + 0x40] + (0x20 + (0x04 + arg0) + msg.data[0x20 + (0x04 + arg0)])]);
                    }
                }
            }
        } else {
            uint256 var_j = var_c - var_c - 0x20;
            uint256 var_c = 0x34 + var_c;
            if (0 < msg.data[0x04 + arg0] && 0 < msg.data[0x04 + arg0]) {
                require(msg.data[0x20 + (0x04 + arg0)] < msg.data.length - (0x20 + (0x04 + arg0)) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffa1);
                require(msg.data[0x20 + (0x04 + arg0)] + (0x20 + (0x04 + arg0)) + 0x20 - (msg.data[0x20 + (0x04 + arg0)] + (0x20 + (0x04 + arg0))) >= 0x20);
            }
            revert CustomError_cbd9d2e0();
        }
    }
    
    /// @custom:selector    0x466e5483
    /// @custom:signature   Unresolved_466e5483(uint256 arg0, uint256 arg1, address arg2) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_466e5483(uint256 arg0, uint256 arg1, address arg2) public {
        require(arg0 <= 0xffffffffffffffff);
        require(msg.data.length > 0x04 + arg0 + 0x1f);
        require(msg.data[0x04 + arg0] <= 0xffffffffffffffff);
        if (store_p) {
            if (0x01 != store_p) {
                require(!store_p, CustomError_f92ee8a9());
                store_q = 0x01 | 0xffffffffffffffffffffffffffffffffffffffffffffffff0000000000000000 & store_q;
            } else {
                require(store_p, CustomError_f92ee8a9());
                require(!address(this).code.length, CustomError_f92ee8a9());
                store_q = 0x01 | 0xffffffffffffffffffffffffffffffffffffffffffffffff0000000000000000 & store_q;
                address var_c = address(this).code[0x1d:0x1d + (0xffff * (0 < 0xffff) + 0x20)];
                uint256 var_b = var_b + 0x40 + 0xffff * (0 < 0xffff);
                require(0x20 + var_b + var_c - (0x20 + var_b) >= 0x20);
                require(var_e == address(var_e));
                require(msg.sender == address(var_e), CustomError_e6fbfd66());
                if (0 >= msg.data[0x04 + arg0]) {
                    emit WalletInitialized();
                    if (!uint8(store_q / 0x010000000000000000)) {
                        store_q = 0xffffffffffffffffffffffffffffffffffffffffffffff00ffffffffffffffff & store_q;
                        emit Event_c7f505b2();
                    }
                } else {
                    if (0 < msg.data[0x04 + arg0] && 0 < msg.data[0x04 + arg0]) {
                        require(0x20 + (0x20 + (0x04 + arg0)) + 0x20 - (0x20 + (0x20 + (0x04 + arg0))) >= 0x20);
                        require(msg.data[0x20 + (0x20 + (0x04 + arg0))] == address(msg.data[0x20 + (0x20 + (0x04 + arg0))]));
                        require(msg.data[0x20 + (0x04 + arg0)] - 0xfbb67fda52d4bfb8bf, CustomError_f5a267f1());
                        if (msg.data[0x20 + (0x04 + arg0)]) {
                            require(store_a, CustomError_8d09a73e());
                            require(!storage_map_b[msg.data[0x20 + (0x04 + arg0)]], CustomError_8d09a73e());
                            uint256 var_b = 0x34 + var_b;
                            require(msg.data[0x20 + (0x04 + arg0)] - keccak256(memory[0x20 + var_b:0x20 + var_b + var_c]), CustomError_0());
                            require(0x01 == address(msg.data[0x20 + (0x20 + (0x04 + arg0))]), CustomError_0());
                            require(0x01 == address(msg.data[0x20 + (0x20 + (0x04 + arg0))]), CustomError_0());
                            storage_map_c[msg.data[0x20 + (0x04 + arg0)]] = address(msg.data[0x20 + (0x20 + (0x04 + arg0))]) | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & storage_map_c[msg.data[0x20 + (0x04 + arg0)]];
                            storage_map_d[msg.data[0x20 + (0x04 + arg0)]] = 0;
                            require(msg.data[0x20 + (0x04 + arg0)] - 0xfbb67fda52d4bfb8bf, CustomError_f5a267f1());
                            if (msg.data[0x20 + (0x04 + arg0)] && !store_a) {
                                storage_map_b[storage_map_b] = 0x01;
                                storage_map_b[store_f] = 0x02;
                                storage_map_b[store_g] = 0x03;
                            }
                        }
                    }
                }
            }
        }
    }
    
    /// @custom:selector    0x4f1ef286
    /// @custom:signature   Unresolved_4f1ef286(address arg0, uint256 arg1) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_4f1ef286(address arg0, uint256 arg1) public payable {
        require(true);
        require(arg1 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg1] <= 0xffffffffffffffff);
        require(0x36d3cbd83961868398d056efbf50f5ce15528c0d - address(this), CustomError_9f03a026());
        require(address(this) == msg.sender, CustomError_a575ba1c());
        (bool success, bytes memory ret0) = address(arg0 << 0x60 >> 0x60).Unresolved_(memory[0x1d:0x1d + 0x04]); // staticcall
        require(var_c == 0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc, CustomError_55299b49());
        emit Event_bc7cd75a(arg0 << 0x60 >> 0x60);
        store_r = arg0 << 0x60 >> 0x60;
        if (msg.data[0x04 + arg1]) {
            (bool success, bytes memory ret0) = address(arg0 << 0x60 >> 0x60).Unresolved_(memory[var_d:var_d + msg.data[0x04 + arg1]]); // delegatecall
            require(success);
        }
    }
    
    /// @custom:selector    0x7089813f
    /// @custom:signature   Unresolved_7089813f(uint256 arg0, uint40 arg1, address arg2) public pure returns (uint40)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint40", "bytes5", "int40"]
    /// @param              arg2 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_7089813f(uint256 arg0, uint40 arg1, address arg2) public pure returns (uint40) {
        require(true);
        require(true);
        if (arg0) {
            return 0x0100000000000000000000000000000000000000000000000000 | arg1 << 0xa0 | arg2;
        } else {
            return arg1 << 0xa0 | arg2;
        }
    }
    
    /// @custom:selector    0x8388464e
    /// @custom:signature   Unresolved_8388464e(address arg0) public pure returns (address)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_8388464e(address arg0) public pure returns (address) {
        return arg0;
    }
    
    /// @custom:selector    0x84b0196e
    /// @custom:signature   Unresolved_84b0196e() public view returns (uint256)
    function Unresolved_84b0196e() public view returns (uint256) {
        uint256 var_a = 0x40 + var_a;
        return abi.encodePacked(0x0f00000000000000000000000000000000000000000000000000000000000000, 0xe0, 0x20 + ((0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + var_i) + (var_a + 0xe0)) - var_a, block.chainid, address(this), 0, 0x20 + ((0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + var_i) + (0x20 + ((0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + var_i) + (var_a + 0xe0)))) - var_a, var_i, var_i, var_s);
    }
    
    /// @custom:selector    0x850aaf62
    /// @custom:signature   Unresolved_850aaf62(address arg0, uint256 arg1) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_850aaf62(address arg0, uint256 arg1) public {
        require(true);
        require(arg1 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg1] <= 0xffffffffffffffff);
        uint256 var_b = msg.data[0x04 + arg1 + 0x20:0x04 + arg1 + 0x20 + msg.data[0x04 + arg1]];
        (bool success, bytes memory ret0) = address(arg0).Unresolved_(memory[var_a:var_a + (msg.data[0x04 + arg1] + var_a - var_a)]); // delegatecall
        revert CustomError_99410554();
    }
    
    /// @custom:selector    0x8dd7712f
    /// @custom:signature   Unresolved_8dd7712f(uint256 arg0, uint256 arg1, uint256 arg2) public view
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg8 ["uint256", "bytes32", "int256"]
    function Unresolved_8dd7712f(uint256 arg0, uint256 arg1, uint256 arg2) public view {
        require(arg0 <= 0xffffffffffffffff);
        require(0x71727de22e5e9d8baf0edac6f37da032 == msg.sender, CustomError_d663742a());
        require(msg.data[0x04 + arg0 + 0x0100] < msg.data.length - (0x04 + arg0) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe1);
        require(msg.data[0x04 + arg0 + msg.data[0x04 + arg0 + 0x0100]] <= 0xffffffffffffffff);
        require(0x20 + (0x04 + arg0 + msg.data[0x04 + arg0 + 0x0100]) <= msg.data.length - msg.data[0x04 + arg0 + msg.data[0x04 + arg0 + 0x0100]]);
        require(0 <= 0x20);
        require(0x20 <= msg.data[0x04 + arg0 + msg.data[0x04 + arg0 + 0x0100]]);
    }
    
    /// @custom:selector    0xa05bd44e
    /// @custom:signature   Unresolved_a05bd44e(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3, uint256 arg4, uint256 arg5, uint256 arg6, uint256 arg7) public pure returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    /// @param              arg5 ["uint256", "bytes32", "int256"]
    /// @param              arg6 ["uint256", "bytes32", "int256"]
    /// @param              arg7 ["uint256", "bytes32", "int256"]
    function Unresolved_a05bd44e(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3, uint256 arg4, uint256 arg5, uint256 arg6, uint256 arg7) public pure returns (uint256) {
        require(arg0 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg0 + 0x40] < msg.data.length - (0x04 + arg0) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe1);
        require(msg.data[0x04 + arg0 + msg.data[0x04 + arg0 + 0x40]] <= 0xffffffffffffffff);
        require(0x20 + (0x04 + arg0 + msg.data[0x04 + arg0 + 0x40]) <= msg.data.length - msg.data[0x04 + arg0 + msg.data[0x04 + arg0 + 0x40]]);
        require(msg.data[0x04 + arg0 + 0x60] < msg.data.length - (0x04 + arg0) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe1);
        require(msg.data[0x04 + arg0 + msg.data[0x04 + arg0 + 0x60]] <= 0xffffffffffffffff);
        require(0x20 + (0x04 + arg0 + msg.data[0x04 + arg0 + 0x60]) <= msg.data.length - msg.data[0x04 + arg0 + msg.data[0x04 + arg0 + 0x60]]);
        require(msg.data[0x04 + arg0 + 0xe0] < msg.data.length - (0x04 + arg0) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe1);
        require(msg.data[0x04 + arg0 + msg.data[0x04 + arg0 + 0xe0]] <= 0xffffffffffffffff);
        require(0x20 + (0x04 + arg0 + msg.data[0x04 + arg0 + 0xe0]) <= msg.data.length - msg.data[0x04 + arg0 + msg.data[0x04 + arg0 + 0xe0]]);
        uint256 var_b = msg.data[0x20 + (0x04 + arg0 + msg.data[0x04 + arg0 + 0xe0]):0x20 + (0x04 + arg0 + msg.data[0x04 + arg0 + 0xe0]) + msg.data[0x04 + arg0 + msg.data[0x04 + arg0 + 0xe0]]];
        uint256 var_a = var_a + 0x0120;
        uint256 var_a = 0x60 + var_a;
        return keccak256(memory[0x20 + var_a:0x20 + var_a + var_b]);
    }
    
    /// @custom:selector    0xa85a325c
    /// @custom:signature   Unresolved_a85a325c(uint256 arg0, uint256 arg1) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_a85a325c(uint256 arg0, uint256 arg1) public {
        require(arg0 <= 0xffffffffffffffff);
        require(arg1 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg1] <= 0xffffffffffffffff);
        emit NonceConsumed(msg.data[0x20 + (0x04 + arg0)] >> 0x40, uint64(msg.data[0x20 + (0x04 + arg0)]));
        storage_map_i[uint192(msg.data[0x20 + (0x04 + arg0)] >> 0x40)] = storage_map_i[uint192(msg.data[0x20 + (0x04 + arg0)] >> 0x40)] & 0xffffffffffffffffffffffffffffffffffffffffffffffff0000000000000000 | uint64(storage_map_i[uint192(msg.data[0x20 + (0x04 + arg0)] >> 0x40)].field_0 + 0x01);
        require(uint64(msg.data[0x20 + (0x04 + arg0)]) == storage_map_i[uint192(msg.data[0x20 + (0x04 + arg0)] >> 0x40)].field_0, CustomError_b1373a6c());
        require(msg.data[0x04 + arg1] >= 0x26, CustomError_b670f2a3());
        require(0 <= 0x20);
        require(0x20 <= msg.data[0x04 + arg1]);
    }
    
    /// @custom:selector    0xae7dbde1
    /// @custom:signature   Unresolved_ae7dbde1(uint256 arg0, address arg1, address arg2, uint256 arg3) public view returns (bool)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg2 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    function Unresolved_ae7dbde1(uint256 arg0, address arg1, address arg2, uint256 arg3) public view returns (bool) {
        require(arg0 <= 0xffffffffffffffff);
        require(msg.data.length > 0x04 + arg0 + 0x1f);
        require(msg.data[0x04 + arg0] <= 0xffffffffffffffff);
        require(address(this) == msg.sender, CustomError_a575ba1c());
        if (0 >= msg.data[0x04 + arg0]) {
            return true;
        } else {
            if (0 < msg.data[0x04 + arg0]) {
                require(0x20 + (0x04 + arg0) + 0x40 - (0x20 + (0x04 + arg0) + 0x20) >= 0x20);
                require(msg.data[0x20 + (0x04 + arg0) + 0x20] == address(msg.data[0x20 + (0x04 + arg0) + 0x20]));
                require(address(msg.data[0x20 + (0x04 + arg0) + 0x20]), CustomError_5461585f());
                require(0x20 + (0x04 + arg0) + 0x20 - (0x20 + (0x04 + arg0)) >= 0x20);
                require(msg.data[0x20 + (0x04 + arg0)] == address(msg.data[0x20 + (0x04 + arg0)]));
            }
        }
    }
    
    /// @custom:selector    0xb4765db7
    /// @custom:signature   Unresolved_b4765db7(address arg0) public pure
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_b4765db7(address arg0) public pure {
        require(true);
    }
    
    /// @custom:selector    0xea7ee010
    /// @custom:signature   Unresolved_ea7ee010(address arg0) public pure
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_ea7ee010(address arg0) public pure {
        require(true);
    }
    
    /// @custom:selector    0xac4c5fcc
    /// @custom:signature   updateOwner(bytes32 arg0, address arg1, uint256 arg2) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    function updateOwner(bytes32 arg0, address arg1, uint256 arg2) public {
        require(true);
        require(address(this) == msg.sender, CustomError_a575ba1c());
        require(arg0 - 0xfbb67fda52d4bfb8bf, CustomError_f5a267f1());
        if (arg0) {
            require(store_a, CustomError_580e542f());
            require(storage_map_b[arg0], CustomError_580e542f());
            if (0x01 == arg1) {
                require(0x01 == arg1, CustomError_5b4cda16());
            } else {
                require(arg1.code.length, CustomError_5b4cda16());
            }
            storage_map_c[arg0] = arg1 | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & storage_map_c[arg0];
            storage_map_d[arg0] = arg2;
            emit OwnerUpdated(arg0, arg1, arg2);
        }
    }
}
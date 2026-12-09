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
    bytes public constant accountId = 0xBytes([117, 114, 98, 108, 101, 46, 99, 117, 114, 114, 101, 110, 116, 45, 97, 99, 99, 111, 117, 110, 116, 46, 118, 49, 46, 48, 46, 48]);
    uint256 public constant unresolved_b0d691fe = 383729645941358223586800115189053225969362399496;
    
    uint256 store_c; // storage slot: 0x00
    uint256 store_k; // storage slot: 0x02
    bytes32 store_g; // storage slot: 0xdf1833a25c13d59bd18233a4575983f22c30a4937f50287206e29d4f64287de5
    bytes32[] store_i; // storage slot: 0xdf1833a25c13d59bd18233a4575983f22c30a4937f50287206e29d4f64287de6
    address[] store_a; // storage slot: var_a
    address[] store_b; // storage slot: store_a
    bytes32 store_h; // storage slot: var_d
    bytes32 store_l; // storage slot: 0x01 + var_d
    bytes32 store_m; // storage slot: var_h
    bytes32[] store_j; // storage slot: 0x02 + var_d
    
    mapping(address => bytes) storage_map_f; // storage slot: 0x01
    mapping(address => uint256) storage_map_e; // storage slot: 0x03
    mapping(bytes32 => bytes32) storage_map_d; // storage slot: 0x04
    
    error ERC7579CannotDecodeFallbackData();
    event ERC7579TryExecuteFail(uint256, bytes);
    event ModuleUninstalled(uint256, address);
    
    /// @custom:selector    0x3e1b0812
    /// @custom:signature   getNonce(uint192 arg0) public returns (uint256)
    /// @param              arg0 ["uint192", "bytes24", "int192"]
    function getNonce(uint192 arg0) public returns (uint256) {
        require(true);
        (bool success, bytes memory ret0) = address(0x4337084d9e255ff0702461cf8895ce9e3b5ff108).Unresolved_35567e1a(address(this)); // staticcall
        require(success);
        uint256 var_d = var_d + (ret0.length + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
        require(var_d + ret0.length - var_d >= 0x20);
        return var_f;
    }
    
    /// @custom:selector    0xaa388af6
    /// @custom:signature   supportsAsset(address arg0) public returns (bool)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function supportsAsset(address arg0) public returns (bool) {
        require(true);
        if (0 >= store_a) {
            return false;
        } else {
            if (0 < store_a) {
                (bool success, bytes memory ret0) = address(store_a[0].field_0).Unresolved_01ffc9a7{ gas: 0x7530 }(0x01ffc9a700000000000000000000000000000000000000000000000000000000); // staticcall
                (bool success, bytes memory ret0) = address(store_a[0].field_0.field_0).Unresolved_aa388af6(arg0); // staticcall
                if (success) {
                    uint256 var_e = var_e + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & ret0.length + 0x1f);
                    if (var_e + ret0.length - var_e >= 0x20 && 0x01 + store_a[0].field_0 < 0 && 0x01 + store_a[0].field_0 < store_b) {
                        (bool success, bytes memory ret0) = address(store_b[0x01 + store_b[0].field_0].field_0).Unresolved_01ffc9a7{ gas: 0x7530 }(0x01ffc9a700000000000000000000000000000000000000000000000000000000); // staticcall
                        (bool success, bytes memory ret0) = address(store_b[0x01 + store_b[0].field_0].field_0.field_0).Unresolved_aa388af6(0); // staticcall
                        if (!success) {
                            if (address(0x01 + store_b[0].field_0) != 0) {
                                return address(0x01 + store_b[0].field_0) != 0;
                            } else {
                                if (!arg0) {
                                    return !arg0;
                                } else {
                                    return arg0.code.length;
                                }
                            }
                        } else {
                            uint256 var_e = var_e + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & ret0.length + 0x1f);
                            if (var_e + ret0.length - var_e >= 0x20 && 0x01 + store_b[0x01 + store_b[0].field_0].field_0 < 0x01 + store_b[0].field_0 && 0x01 + store_b[0x01 + store_b[0].field_0].field_0 < store_c) {
                                (bool success, bytes memory ret0) = address(store_c[0x01 + store_c[0x01 + store_c[0].field_0].field_0].field_0).Unresolved_01ffc9a7{ gas: 0x7530 }(0x01ffc9a700000000000000000000000000000000000000000000000000000000); // staticcall
                                if (!success) {
                                    if (!success) {
                                        (bool success, bytes memory ret0) = address(store_c[0x01 + store_c[0x01 + store_c[0].field_0].field_0].field_0.field_0).Unresolved_aa388af6(address(0x01ffc9a700000000000000000000000000000000000000000000000000000000)); // staticcall
                                        if (success) {
                                            uint256 var_e = var_e + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & ret0.length + 0x1f);
                                            revert();
                                        }
                                    } else {
                                        (bool success, bytes memory ret0) = address(store_c[0x01 + store_c[0x01 + store_c[0].field_0].field_0].field_0).Unresolved_01ffc9a7{ gas: 0x7530 }(0xffffffff00000000000000000000000000000000000000000000000000000000); // staticcall
                                    }
                                }
                            }
                            revert();
                        }
                    }
                    revert();
                }
            }
        }
    }
    
    /// @custom:selector    0xf2dc691d
    /// @custom:signature   supportsModule(uint256 arg0) public pure returns (bool)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function supportsModule(uint256 arg0) public pure returns (bool) {
        if (arg0 == 0x01) {
            return arg0 == 0x01;
        } else {
            return 0x03 == arg0;
        }
    }
    
    /// @custom:selector    0x01ffc9a7
    /// @custom:signature   Unresolved_01ffc9a7(uint32 arg0) public pure returns (bool)
    /// @param              arg0 ["uint32", "bytes4", "int32"]
    function Unresolved_01ffc9a7(uint32 arg0) public pure returns (bool) {
        require(arg0 == (arg0 & 0xffffffff00000000000000000000000000000000000000000000000000000000));
        if (0x28f1818900000000000000000000000000000000000000000000000000000000 == (arg0 & 0xffffffff00000000000000000000000000000000000000000000000000000000)) {
            return 0x28f1818900000000000000000000000000000000000000000000000000000000 == (arg0 & 0xffffffff00000000000000000000000000000000000000000000000000000000);
        } else {
            return 0x01ffc9a700000000000000000000000000000000000000000000000000000000 == (arg0 & 0xffffffff00000000000000000000000000000000000000000000000000000000);
        }
    }
    
    /// @custom:selector    0x112d3a7d
    /// @custom:signature   Unresolved_112d3a7d(uint256 arg0, address arg1, uint256 arg2) public view returns (bool)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    function Unresolved_112d3a7d(uint256 arg0, address arg1, uint256 arg2) public view returns (bool) {
        require(true);
        require(arg2 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg2] <= 0xffffffffffffffff);
        if (arg0 - 0x01) {
            if (arg0 - 0x02) {
                if (arg0 - 0x03) {
                    return false;
                } else {
                    if (msg.data[0x04 + arg2] <= 0x03) {
                        return msg.data[0x04 + arg2] > 0x03;
                    } else {
                        require(0 <= 0x04);
                        require(0x04 <= msg.data[0x04 + arg2]);
                        if (0x04 >= 0x04) {
                            return storage_map_d[0xffffffff00000000000000000000000000000000000000000000000000000000 & (msg.data[0x04 + arg2 + 0x20] & 0xffffffff00000000000000000000000000000000000000000000000000000000)].field_0 == arg1;
                        } else {
                            return storage_map_d[0xffffffff00000000000000000000000000000000000000000000000000000000 & (0xffffffff00000000000000000000000000000000000000000000000000000000 & (0xffffffff00000000000000000000000000000000000000000000000000000000 & msg.data[0x04 + arg2 + 0x20]))].field_0 == arg1;
                        }
                    }
                }
            } else {
                return storage_map_e[arg1];
            }
        } else {
            return storage_map_f[arg1];
        }
    }
    
    /// @custom:selector    0x1626ba7e
    /// @custom:signature   Unresolved_1626ba7e(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3) public returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    function Unresolved_1626ba7e(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3) public returns (uint256) {
        require(arg1 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg1] <= 0xffffffffffffffff);
        require(0x14 <= msg.data[0x04 + arg1]);
        require(msg.data[0x04 + arg1] <= msg.data[0x04 + arg1]);
        require(0 <= 0x04);
        require(0x04 <= 0);
        (bool success, bytes memory ret0) = address(address((msg.data[0x04 + arg1 + 0x20] & 0xffffffffffffffffffffffffffffffffffffffff000000000000000000000000) >> 0x60)).Unresolved_f551e2ee(msg.sender); // staticcall
        if (!success) {
            if (!success) {
                if (msg.data[0x04 + arg1 + 0x20 + 0x20] <= 0x7fffffffffffffffffffffffffffffff5d576e7357a4501ddfe92f46681b20a0) {
                    require(memory[0x20]);
                } else {
                    if (0 != address(this)) {
                        if (0 != address(this)) {
                            return 0xffffffff00000000000000000000000000000000000000000000000000000000;
                        } else {
                            return 0x1626ba7e00000000000000000000000000000000000000000000000000000000;
                        }
                    } else {
                        if (0x03 <= 0x03) {
                            if (0x03 != 0) {
                                return 0xffffffff00000000000000000000000000000000000000000000000000000000;
                            } else {
                                return 0x1626ba7e00000000000000000000000000000000000000000000000000000000;
                            }
                        }
                    }
                }
                return 0xffffffff00000000000000000000000000000000000000000000000000000000;
            }
        } else {
            uint256 var_h = var_h + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & ret0.length + 0x1f);
            require(var_h + ret0.length - var_h >= 0x20);
            require(var_q == (var_q & 0xffffffff00000000000000000000000000000000000000000000000000000000));
        }
    }
    
    /// @custom:selector    0x19822f7c
    /// @custom:signature   Unresolved_19822f7c(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3, uint256 arg4) public returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg8 ["uint256", "bytes32", "int256"]
    function Unresolved_19822f7c(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3, uint256 arg4) public returns (uint256) {
        require(arg0 <= 0xffffffffffffffff);
        require(msg.sender == 0x4337084d9e255ff0702461cf8895ce9e3b5ff108, CustomError_7cf8632b());
        require(msg.data[0x04 + arg0 + 0x0100] < msg.data.length - (0x04 + arg0) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe1);
        require(msg.data[0x04 + arg0 + msg.data[0x04 + arg0 + 0x0100]] <= 0xffffffffffffffff);
        require(0x20 + (0x04 + arg0 + msg.data[0x04 + arg0 + 0x0100]) <= msg.data.length - msg.data[0x04 + arg0 + msg.data[0x04 + arg0 + 0x0100]]);
        require(0 <= 0x0c, CustomError_3ba97636());
        require(0 <= 0x04);
        require(0x04 <= 0);
        if (storage_map_e[address((0xffffffffffffffffffffffffffffffffffffffff000000000000000000000000 & msg.data[0x04 + arg0 + 0x20]) >> 0x60)]) {
            require(msg.data[0x04 + arg0] == address(msg.data[0x04 + arg0]));
            require(msg.data[0x04 + arg0 + 0x40] < msg.data.length - (0x04 + arg0) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe1);
            require(msg.data[0x04 + arg0 + msg.data[0x04 + arg0 + 0x40]] <= 0xffffffffffffffff);
            require(0x04 + arg0 + msg.data[0x04 + arg0 + 0x40] + 0x20 <= msg.data.length - msg.data[0x04 + arg0 + msg.data[0x04 + arg0 + 0x40]]);
            require(msg.data[0x04 + arg0 + 0x60] < msg.data.length - (0x04 + arg0) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe1);
            require(msg.data[0x04 + arg0 + msg.data[0x04 + arg0 + 0x60]] <= 0xffffffffffffffff);
            require(0x04 + arg0 + msg.data[0x04 + arg0 + 0x60] + 0x20 <= msg.data.length - msg.data[0x04 + arg0 + msg.data[0x04 + arg0 + 0x60]]);
        } else {
            if (msg.data[0x20 + (0x04 + arg0 + msg.data[0x04 + arg0 + 0x0100]) + 0x20] <= 0x7fffffffffffffffffffffffffffffff5d576e7357a4501ddfe92f46681b20a0) {
                require(memory[0x20]);
            } else {
                if (0 != address(this)) {
                    if (0 == address(this)) {
                        if (arg2) {
                            payable(address(msg.sender)).transfer(arg2);
                        }
                        return 0;
                    } else {
                        if (arg2) {
                            payable(address(msg.sender)).transfer(arg2);
                        }
                        return 0x01;
                    }
                }
            }
        }
    }
    
    /// @custom:selector    0x3e1e896a
    /// @custom:signature   Unresolved_3e1e896a(uint32 arg0) public
    /// @param              arg0 ["uint32", "bytes4", "int32"]
    function Unresolved_3e1e896a(uint32 arg0) public {
        require(msg.sender != address(this), CustomError_7cf8632b());
        require(0x4337084d9e255ff0702461cf8895ce9e3b5ff108 == msg.sender, CustomError_7cf8632b());
        if (store_g <= 0xffffffffffffffff && 0 >= store_g) {
            if (0 >= store_g) {
                if (store_h <= 0xffffffffffffffff) {
                    uint256 var_f = msg.data[msg.data.length:msg.data.length + store_h * 0x20];
                    if (0 >= store_h) {
                        if (0 >= store_h) {
                            if (store_i <= 0xffffffffffffffff) {
                                uint256 var_c = 0x40 + var_c;
                                if (0 >= store_i && 0 < store_i && 0 < var_l) {
                                    (bool success, bytes memory ret0) = address(address(this)).Unresolved_112d3a7d(0x03); // staticcall
                                    require(success);
                                    uint256 var_c = var_c + (ret0.length + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
                                    require(var_c + ret0.length - var_c < 0x20, CustomError_f15f8d47());
                                }
                            }
                        } else {
                            if (0 < var_l) {
                                require(0 <= 0x04);
                                require(0x04 <= 0);
                            }
                        }
                    }
                }
            } else {
                if (0 < var_l) {
                    require(0 <= 0x04);
                    require(0x04 <= 0);
                    if (var_l > 0x03) {
                        revert CustomError_60fa2b23();
                    } else {
                        revert CustomError_f15f8d47();
                    }
                }
            }
        }
    }
    
    /// @custom:selector    0x439e2e45
    /// @custom:signature   Unresolved_439e2e45(address arg0) public pure
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_439e2e45(address arg0) public pure {
        require(true);
    }
    
    /// @custom:selector    0x8e03e6cd
    /// @custom:signature   Unresolved_8e03e6cd(address arg0) public pure
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_8e03e6cd(address arg0) public pure {
        require(true);
    }
    
    /// @custom:selector    0x9517e29f
    /// @custom:signature   Unresolved_9517e29f(uint256 arg0, address arg1, uint256 arg2) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    function Unresolved_9517e29f(uint256 arg0, address arg1, uint256 arg2) public {
        require(true);
        require(arg2 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg2] <= 0xffffffffffffffff);
        require(msg.sender != address(this), CustomError_7cf8632b());
        require(0x4337084d9e255ff0702461cf8895ce9e3b5ff108 == msg.sender, CustomError_7cf8632b());
        require(var_f > 0x03, CustomError_f15f8d47());
        if (var_f >= 0x04) {
            require(arg0 == 0x01, CustomError_60fa2b23());
            (bool success, bytes memory ret0) = address(arg1).Unresolved_ecd05961(arg0); // staticcall
            if (success) {
                uint256 var_c = var_c + (ret0.length + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
                if (var_c + ret0.length - var_c >= 0x20) {
                    require(var_f, CustomError_8f89476f());
                    if (arg0 - 0x01) {
                        if (arg0 - 0x02) {
                            require(var_f > 0x03, CustomError_fa298711());
                            if ((var_f ^ (var_f < var_f) * (var_f ^ var_f)) - (var_f ^ (var_f < var_f) * (var_f ^ var_f) ^ (0x04 < (var_f ^ (var_f < var_f) * (var_f ^ var_f))) * (var_f ^ (var_f < var_f) * (var_f ^ var_f) ^ 0x04)) <= (var_f ^ (var_f < var_f) * (var_f ^ var_f)) && (var_f ^ (var_f < var_f) * (var_f ^ var_f)) - (var_f ^ (var_f < var_f) * (var_f ^ var_f) ^ (0x04 < (var_f ^ (var_f < var_f) * (var_f ^ var_f))) * (var_f ^ (var_f < var_f) * (var_f ^ var_f) ^ 0x04)) <= 0xffffffffffffffff) {
                                uint256 var_i = msg.data[msg.data.length:msg.data.length + ((var_f ^ (var_f < var_f) * (var_f ^ var_f)) - (var_f ^ (var_f < var_f) * (var_f ^ var_f) ^ (0x04 < (var_f ^ (var_f < var_f) * (var_f ^ var_f))) * (var_f ^ (var_f < var_f) * (var_f ^ var_f) ^ 0x04)))];
                                require(!storage_map_d[var_i & 0xffffffff00000000000000000000000000000000000000000000000000000000 & 0xffffffff00000000000000000000000000000000000000000000000000000000].field_0, CustomError_95d48a5b());
                                storage_map_d[0xffffffff00000000000000000000000000000000000000000000000000000000 & (var_i & 0xffffffff00000000000000000000000000000000000000000000000000000000)] = arg1 | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & storage_map_d[0xffffffff00000000000000000000000000000000000000000000000000000000 & (var_i & 0xffffffff00000000000000000000000000000000000000000000000000000000)];
                                if (arg1.code.length) {
                                    (bool success, bytes memory ret0) = address(arg1).Unresolved_6d61fe70(0x20); // call
                                }
                                revert();
                            }
                        }
                    } else {
                        if (!storage_map_f[arg1]) {
                            store_c += 0x01;
                            store_c[store_c] = arg1;
                            storage_map_f[arg1] = store_c;
                        }
                        revert CustomError_95d48a5b();
                    }
                }
            }
            revert();
        }
    }
    
    /// @custom:selector    0xa71763a8
    /// @custom:signature   Unresolved_a71763a8(uint256 arg0, address arg1, uint256 arg2) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    function Unresolved_a71763a8(uint256 arg0, address arg1, uint256 arg2) public {
        require(true);
        require(arg2 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg2] <= 0xffffffffffffffff);
        require(msg.sender != address(this), CustomError_7cf8632b());
        require(0x4337084d9e255ff0702461cf8895ce9e3b5ff108 == msg.sender, CustomError_7cf8632b());
        require(var_f > 0x03, CustomError_f15f8d47());
        if (var_f >= 0x04) {
            require(arg0 == 0x01, CustomError_60fa2b23());
            if (arg0 - 0x01) {
                if (arg0 - 0x02) {
                    require(var_f > 0x03, CustomError_fa298711());
                    if ((var_f ^ (var_f < var_f) * (var_f ^ var_f)) - (var_f ^ (var_f < var_f) * (var_f ^ var_f) ^ (0x04 < (var_f ^ (var_f < var_f) * (var_f ^ var_f))) * (var_f ^ (var_f < var_f) * (var_f ^ var_f) ^ 0x04)) <= (var_f ^ (var_f < var_f) * (var_f ^ var_f)) && (var_f ^ (var_f < var_f) * (var_f ^ var_f)) - (var_f ^ (var_f < var_f) * (var_f ^ var_f) ^ (0x04 < (var_f ^ (var_f < var_f) * (var_f ^ var_f))) * (var_f ^ (var_f < var_f) * (var_f ^ var_f) ^ 0x04)) <= 0xffffffffffffffff) {
                        uint256 var_c = var_c + (0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + ((var_f ^ (var_f < var_f) * (var_f ^ var_f)) - (var_f ^ (var_f < var_f) * (var_f ^ var_f) ^ (0x04 < (var_f ^ (var_f < var_f) * (var_f ^ var_f))) * (var_f ^ (var_f < var_f) * (var_f ^ var_f) ^ 0x04)))));
                        uint256 var_g = msg.data[msg.data.length:msg.data.length + ((var_f ^ (var_f < var_f) * (var_f ^ var_f)) - (var_f ^ (var_f < var_f) * (var_f ^ var_f) ^ (0x04 < (var_f ^ (var_f < var_f) * (var_f ^ var_f))) * (var_f ^ (var_f < var_f) * (var_f ^ var_f) ^ 0x04)))];
                        revert CustomError_1343d68d();
                    }
                }
            } else {
                require(storage_map_f[arg1], CustomError_1343d68d());
                if (storage_map_f[arg1] - 0x01 <= storage_map_f[arg1] && (store_c - 0x01 <= store_c && (store_c - 0x01 < store_c && storage_map_f[arg1] - 0x01 < store_c))) {
                    store_c[storage_map_f[arg1] - 0x01] = store_c[store_c - 0x01];
                    storage_map_f[store_c[store_c - 0x01]] = storage_map_f[store_c[store_c - 0x01]];
                    if (store_c) {
                        store_c[store_c - 0x01] = 0;
                        store_c -= 0x01;
                        storage_map_f[arg1] = 0;
                        (bool success, bytes memory ret0) = address(arg1).Unresolved_8a91b0e3(0x20); // call
                        emit ModuleUninstalled(arg0, arg1);
                        revert CustomError_1343d68d();
                    }
                }
            }
        }
    }
    
    /// @custom:selector    0xb8dc491b
    /// @custom:signature   Unresolved_b8dc491b(address arg0) public pure
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_b8dc491b(address arg0) public pure {
        require(true);
    }
    
    /// @custom:selector    0xd03c7914
    /// @custom:signature   Unresolved_d03c7914(uint256 arg0) public pure returns (bool)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_d03c7914(uint256 arg0) public pure returns (bool) {
        require(0 <= 0x1f, CustomError_3ba97636());
        require(0x01 <= 0x1f, CustomError_3ba97636());
        require(0x06 <= 0x1c, CustomError_3ba97636());
        require(0x0a <= 0x0a, CustomError_3ba97636());
        if ((0xff00000000000000000000000000000000000000000000000000000000000000 & arg0 & 0xff00000000000000000000000000000000000000000000000000000000000000) == 0) {
            return (0xff00000000000000000000000000000000000000000000000000000000000000 & arg0 & 0xff00000000000000000000000000000000000000000000000000000000000000) == 0;
        } else {
            if ((0xff00000000000000000000000000000000000000000000000000000000000000 & arg0 & 0xff00000000000000000000000000000000000000000000000000000000000000) != 0x0100000000000000000000000000000000000000000000000000000000000000) {
                return (0xff00000000000000000000000000000000000000000000000000000000000000 & arg0 & 0xff00000000000000000000000000000000000000000000000000000000000000) == 0x0100000000000000000000000000000000000000000000000000000000000000;
            } else {
                if ((0xff00000000000000000000000000000000000000000000000000000000000000 & arg0 << 0x08 & 0xff00000000000000000000000000000000000000000000000000000000000000) == 0) {
                    return (0xff00000000000000000000000000000000000000000000000000000000000000 & arg0 << 0x08 & 0xff00000000000000000000000000000000000000000000000000000000000000) == 0;
                } else {
                    return (0xff00000000000000000000000000000000000000000000000000000000000000 & arg0 << 0x08 & 0xff00000000000000000000000000000000000000000000000000000000000000) == 0x0100000000000000000000000000000000000000000000000000000000000000;
                }
            }
        }
    }
    
    /// @custom:selector    0xd087d288
    /// @custom:signature   Unresolved_d087d288() public returns (uint256)
    function Unresolved_d087d288() public returns (uint256) {
        (bool success, bytes memory ret0) = address(0x4337084d9e255ff0702461cf8895ce9e3b5ff108).Unresolved_35567e1a(address(this)); // staticcall
        require(success);
        uint256 var_d = var_d + (ret0.length + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
        require(var_d + ret0.length - var_d >= 0x20);
        return var_f;
    }
    
    /// @custom:selector    0xd691c964
    /// @custom:signature   Unresolved_d691c964(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3, uint256 arg4) public payable returns (bytes memory)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    function Unresolved_d691c964(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3, uint256 arg4) public payable returns (bytes memory) {
        require(arg1 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg1] <= 0xffffffffffffffff);
        require(storage_map_f[msg.sender], CustomError_1343d68d());
        require(0 <= 0x1f, CustomError_3ba97636());
        require(0x01 <= 0x1f, CustomError_3ba97636());
        require(0x06 <= 0x1c, CustomError_3ba97636());
        require(0x0a <= 0x0a, CustomError_3ba97636());
        if ((0xff00000000000000000000000000000000000000000000000000000000000000 & arg0 & 0xff00000000000000000000000000000000000000000000000000000000000000) != 0) {
            if ((0xff00000000000000000000000000000000000000000000000000000000000000 & arg0 & 0xff00000000000000000000000000000000000000000000000000000000000000) != 0x0100000000000000000000000000000000000000000000000000000000000000) {
                require((0xff00000000000000000000000000000000000000000000000000000000000000 & arg0 & 0xff00000000000000000000000000000000000000000000000000000000000000) == 0xff00000000000000000000000000000000000000000000000000000000000000, CustomError_b1be6a96());
            } else {
                require(msg.data[0x04 + arg1] >= 0x20, CustomError_eb0bcc5d());
                require(0 <= 0x20);
                require(0x20 <= msg.data[0x04 + arg1]);
                require(msg.data[0x04 + arg1 + 0x20] <= msg.data[0x04 + arg1] + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0, CustomError_eb0bcc5d());
                require(msg.data[0x04 + arg1 + 0x20] <= msg.data[0x04 + arg1 + 0x20] + 0x20);
                require(msg.data[0x04 + arg1 + 0x20] + 0x20 <= msg.data[0x04 + arg1]);
                require((type(uint256).max << (0x20 - (msg.data[0x04 + arg1 + 0x20] + 0x20 - msg.data[0x04 + arg1 + 0x20]) << 0x03) & msg.data[msg.data[0x04 + arg1 + 0x20] + (0x04 + arg1 + 0x20)]) <= 0xffffffffffffffff, CustomError_eb0bcc5d());
                if ((type(uint256).max << (0x20 - (msg.data[0x04 + arg1 + 0x20] + 0x20 - msg.data[0x04 + arg1 + 0x20]) << 0x03) & msg.data[msg.data[0x04 + arg1 + 0x20] + (0x04 + arg1 + 0x20)]) <= 0xffffffffffffffff) {
                    if (0 >= (type(uint256).max << (0x20 - (msg.data[0x04 + arg1 + 0x20] + 0x20 - msg.data[0x04 + arg1 + 0x20]) << 0x03) & msg.data[msg.data[0x04 + arg1 + 0x20] + (0x04 + arg1 + 0x20)])) {
                        return abi.encodePacked(0x20, var_h);
                    } else {
                        if (0 < (type(uint256).max << (0x20 - (msg.data[0x04 + arg1 + 0x20] + 0x20 - msg.data[0x04 + arg1 + 0x20]) << 0x03) & msg.data[msg.data[0x04 + arg1 + 0x20] + (0x04 + arg1 + 0x20)])) {
                            require(msg.data[0x20 + (0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20])] < msg.data.length - (0x20 + (0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20])) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffa1);
                            require(msg.data[0x20 + (0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20])] + (0x20 + (0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20])) + 0x20 - (msg.data[0x20 + (0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20])] + (0x20 + (0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20]))) >= 0x20);
                            require(msg.data[msg.data[0x20 + (0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20])] + (0x20 + (0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20]))] == address(msg.data[msg.data[0x20 + (0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20])] + (0x20 + (0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20]))]));
                            if (0 < (type(uint256).max << (0x20 - (msg.data[0x04 + arg1 + 0x20] + 0x20 - msg.data[0x04 + arg1 + 0x20]) << 0x03) & msg.data[msg.data[0x04 + arg1 + 0x20] + (0x04 + arg1 + 0x20)])) {
                                require(msg.data[0x20 + (0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20])] < msg.data.length - (0x20 + (0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20])) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffa1);
                                if (0 < (type(uint256).max << (0x20 - (msg.data[0x04 + arg1 + 0x20] + 0x20 - msg.data[0x04 + arg1 + 0x20]) << 0x03) & msg.data[msg.data[0x04 + arg1 + 0x20] + (0x04 + arg1 + 0x20)])) {
                                    require(msg.data[0x20 + (0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20])] < msg.data.length - (0x20 + (0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20])) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffa1);
                                    require(msg.data[msg.data[0x20 + (0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20])] + (0x20 + (0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20])) + 0x40] < msg.data.length - (msg.data[0x20 + (0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20])] + (0x20 + (0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20]))) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe1);
                                    require(msg.data[msg.data[0x20 + (0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20])] + (0x20 + (0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20])) + msg.data[msg.data[0x20 + (0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20])] + (0x20 + (0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20])) + 0x40]] <= 0xffffffffffffffff);
                                    require(0x20 + (msg.data[0x20 + (0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20])] + (0x20 + (0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20])) + msg.data[msg.data[0x20 + (0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20])] + (0x20 + (0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20])) + 0x40]) <= msg.data.length - msg.data[msg.data[0x20 + (0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20])] + (0x20 + (0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20])) + msg.data[msg.data[0x20 + (0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20])] + (0x20 + (0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20])) + 0x40]]);
                                }
                            }
                        }
                    }
                }
            }
        } else {
            if (msg.data[0x04 + arg1] >= 0x14) {
                require(0x14 <= 0x34);
                require(0x34 <= msg.data[0x04 + arg1]);
                if (0x20 >= 0x20) {
                    require(0x34 <= msg.data[0x04 + arg1]);
                    require(msg.data[0x04 + arg1] <= msg.data[0x04 + arg1]);
                    if (!address((msg.data[0x04 + arg1 + 0x20] & 0xffffffffffffffffffffffffffffffffffffffff000000000000000000000000) >> 0x60)) {
                        payable(address(address(this))).transfer(msg.data[0x14 + (0x04 + arg1 + 0x20)]);
                    } else {
                        payable(address(address((msg.data[0x04 + arg1 + 0x20] & 0xffffffffffffffffffffffffffffffffffffffff000000000000000000000000) >> 0x60))).transfer(msg.data[0x14 + (0x04 + arg1 + 0x20)]);
                    }
                    revert CustomError_23a24085();
                } else {
                    require(0x34 <= msg.data[0x04 + arg1]);
                    require(msg.data[0x04 + arg1] <= msg.data[0x04 + arg1]);
                    if (!address((msg.data[0x04 + arg1 + 0x20] & 0xffffffffffffffffffffffffffffffffffffffff000000000000000000000000) >> 0x60)) {
                        payable(address(address(this))).transfer(msg.data[0x14 + (0x04 + arg1 + 0x20)]);
                        revert CustomError_23a24085();
                    } else {
                        uint256 var_h = msg.data[0x34 + (0x04 + arg1 + 0x20):0x34 + (0x04 + arg1 + 0x20) + (msg.data[0x04 + arg1] - 0x34)];
                        payable(address(address((msg.data[0x04 + arg1 + 0x20] & 0xffffffffffffffffffffffffffffffffffffffff000000000000000000000000) >> 0x60))).transfer(msg.data[0x14 + (0x04 + arg1 + 0x20)]);
                        if (ret0.length == 0) {
                            if ((0xff00000000000000000000000000000000000000000000000000000000000000 & arg0 << 0x08 & 0xff00000000000000000000000000000000000000000000000000000000000000) != 0) {
                                require((0xff00000000000000000000000000000000000000000000000000000000000000 & arg0 << 0x08 & 0xff00000000000000000000000000000000000000000000000000000000000000) == 0x0100000000000000000000000000000000000000000000000000000000000000, CustomError_23a24085());
                                emit ERC7579TryExecuteFail(0, 0x40, var_o);
                            } else {
                                require(var_o, CustomError_d6bda275());
                            }
                        } else {
                            if ((0xff00000000000000000000000000000000000000000000000000000000000000 & arg0 << 0x08 & 0xff00000000000000000000000000000000000000000000000000000000000000) != 0) {
                                require((0xff00000000000000000000000000000000000000000000000000000000000000 & arg0 << 0x08 & 0xff00000000000000000000000000000000000000000000000000000000000000) == 0x0100000000000000000000000000000000000000000000000000000000000000, CustomError_23a24085());
                            } else {
                                require(var_h, CustomError_d6bda275());
                            }
                        }
                    }
                }
            } else {
                require(0x14 <= 0x34);
                require(0x34 <= msg.data[0x04 + arg1]);
                require(0x34 <= msg.data[0x04 + arg1]);
                require(msg.data[0x04 + arg1] <= msg.data[0x04 + arg1]);
            }
        }
    }
    
    /// @custom:selector    0xe9ae5c53
    /// @custom:signature   Unresolved_e9ae5c53(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3, uint256 arg4) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    function Unresolved_e9ae5c53(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3, uint256 arg4) public payable {
        require(arg1 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg1] <= 0xffffffffffffffff);
        require(msg.sender != address(this), CustomError_7cf8632b());
        require(0x4337084d9e255ff0702461cf8895ce9e3b5ff108 == msg.sender, CustomError_7cf8632b());
        require(0 <= 0x1f, CustomError_3ba97636());
        require(0x01 <= 0x1f, CustomError_3ba97636());
        require(0x06 <= 0x1c, CustomError_3ba97636());
        require(0x0a <= 0x0a, CustomError_3ba97636());
        if ((0xff00000000000000000000000000000000000000000000000000000000000000 & arg0 & 0xff00000000000000000000000000000000000000000000000000000000000000) != 0) {
            if ((0xff00000000000000000000000000000000000000000000000000000000000000 & arg0 & 0xff00000000000000000000000000000000000000000000000000000000000000) != 0x0100000000000000000000000000000000000000000000000000000000000000) {
                require((0xff00000000000000000000000000000000000000000000000000000000000000 & arg0 & 0xff00000000000000000000000000000000000000000000000000000000000000) == 0xff00000000000000000000000000000000000000000000000000000000000000, CustomError_b1be6a96());
            } else {
                require(msg.data[0x04 + arg1] >= 0x20, CustomError_eb0bcc5d());
                require(0 <= 0x20);
                require(0x20 <= msg.data[0x04 + arg1]);
                require(msg.data[0x04 + arg1 + 0x20] <= msg.data[0x04 + arg1] + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0, CustomError_eb0bcc5d());
                require(msg.data[0x04 + arg1 + 0x20] <= msg.data[0x04 + arg1 + 0x20] + 0x20);
                require(msg.data[0x04 + arg1 + 0x20] + 0x20 <= msg.data[0x04 + arg1]);
                require((type(uint256).max << (0x20 - (msg.data[0x04 + arg1 + 0x20] + 0x20 - msg.data[0x04 + arg1 + 0x20]) << 0x03) & msg.data[msg.data[0x04 + arg1 + 0x20] + (0x04 + arg1 + 0x20)]) <= 0xffffffffffffffff, CustomError_eb0bcc5d());
                if ((type(uint256).max << (0x20 - (msg.data[0x04 + arg1 + 0x20] + 0x20 - msg.data[0x04 + arg1 + 0x20]) << 0x03) & msg.data[msg.data[0x04 + arg1 + 0x20] + (0x04 + arg1 + 0x20)]) <= 0xffffffffffffffff && 0 < (type(uint256).max << (0x20 - (msg.data[0x04 + arg1 + 0x20] + 0x20 - msg.data[0x04 + arg1 + 0x20]) << 0x03) & msg.data[msg.data[0x04 + arg1 + 0x20] + (0x04 + arg1 + 0x20)]) && 0 < (type(uint256).max << (0x20 - (msg.data[0x04 + arg1 + 0x20] + 0x20 - msg.data[0x04 + arg1 + 0x20]) << 0x03) & msg.data[msg.data[0x04 + arg1 + 0x20] + (0x04 + arg1 + 0x20)])) {
                    require(msg.data[0x20 + (0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20])] < msg.data.length - (0x20 + (0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20])) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffa1);
                    require(msg.data[0x20 + (0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20])] + (0x20 + (0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20])) + 0x20 - (msg.data[0x20 + (0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20])] + (0x20 + (0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20]))) >= 0x20);
                    require(msg.data[msg.data[0x20 + (0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20])] + (0x20 + (0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20]))] == address(msg.data[msg.data[0x20 + (0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20])] + (0x20 + (0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20]))]));
                    if (0 < (type(uint256).max << (0x20 - (msg.data[0x04 + arg1 + 0x20] + 0x20 - msg.data[0x04 + arg1 + 0x20]) << 0x03) & msg.data[msg.data[0x04 + arg1 + 0x20] + (0x04 + arg1 + 0x20)])) {
                        require(msg.data[0x20 + (0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20])] < msg.data.length - (0x20 + (0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20])) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffa1);
                        if (0 < (type(uint256).max << (0x20 - (msg.data[0x04 + arg1 + 0x20] + 0x20 - msg.data[0x04 + arg1 + 0x20]) << 0x03) & msg.data[msg.data[0x04 + arg1 + 0x20] + (0x04 + arg1 + 0x20)])) {
                            require(msg.data[0x20 + (0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20])] < msg.data.length - (0x20 + (0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20])) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffa1);
                            require(msg.data[msg.data[0x20 + (0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20])] + (0x20 + (0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20])) + 0x40] < msg.data.length - (msg.data[0x20 + (0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20])] + (0x20 + (0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20]))) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe1);
                            require(msg.data[msg.data[0x20 + (0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20])] + (0x20 + (0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20])) + msg.data[msg.data[0x20 + (0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20])] + (0x20 + (0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20])) + 0x40]] <= 0xffffffffffffffff);
                            require(0x20 + (msg.data[0x20 + (0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20])] + (0x20 + (0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20])) + msg.data[msg.data[0x20 + (0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20])] + (0x20 + (0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20])) + 0x40]) <= msg.data.length - msg.data[msg.data[0x20 + (0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20])] + (0x20 + (0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20])) + msg.data[msg.data[0x20 + (0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20])] + (0x20 + (0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20])) + 0x40]]);
                        }
                    }
                }
            }
        } else {
            if (msg.data[0x04 + arg1] >= 0x14) {
                require(0x14 <= 0x34);
                require(0x34 <= msg.data[0x04 + arg1]);
                if (0x20 >= 0x20) {
                    require(0x34 <= msg.data[0x04 + arg1]);
                    require(msg.data[0x04 + arg1] <= msg.data[0x04 + arg1]);
                    if (!address((msg.data[0x04 + arg1 + 0x20] & 0xffffffffffffffffffffffffffffffffffffffff000000000000000000000000) >> 0x60)) {
                        payable(address(address(this))).transfer(msg.data[0x14 + (0x04 + arg1 + 0x20)]);
                    } else {
                        payable(address(address((msg.data[0x04 + arg1 + 0x20] & 0xffffffffffffffffffffffffffffffffffffffff000000000000000000000000) >> 0x60))).transfer(msg.data[0x14 + (0x04 + arg1 + 0x20)]);
                    }
                    revert CustomError_23a24085();
                } else {
                    require(0x34 <= msg.data[0x04 + arg1]);
                    require(msg.data[0x04 + arg1] <= msg.data[0x04 + arg1]);
                    if (!address((msg.data[0x04 + arg1 + 0x20] & 0xffffffffffffffffffffffffffffffffffffffff000000000000000000000000) >> 0x60)) {
                        payable(address(address(this))).transfer(msg.data[0x14 + (0x04 + arg1 + 0x20)]);
                        revert CustomError_23a24085();
                    } else {
                        uint256 var_g = msg.data[0x34 + (0x04 + arg1 + 0x20):0x34 + (0x04 + arg1 + 0x20) + (msg.data[0x04 + arg1] - 0x34)];
                        payable(address(address((msg.data[0x04 + arg1 + 0x20] & 0xffffffffffffffffffffffffffffffffffffffff000000000000000000000000) >> 0x60))).transfer(msg.data[0x14 + (0x04 + arg1 + 0x20)]);
                        if (ret0.length == 0) {
                            if ((0xff00000000000000000000000000000000000000000000000000000000000000 & arg0 << 0x08 & 0xff00000000000000000000000000000000000000000000000000000000000000) != 0) {
                                require((0xff00000000000000000000000000000000000000000000000000000000000000 & arg0 << 0x08 & 0xff00000000000000000000000000000000000000000000000000000000000000) == 0x0100000000000000000000000000000000000000000000000000000000000000, CustomError_23a24085());
                                emit ERC7579TryExecuteFail(0, 0x40, var_n);
                            } else {
                                require(var_n, CustomError_d6bda275());
                            }
                        } else {
                            if ((0xff00000000000000000000000000000000000000000000000000000000000000 & arg0 << 0x08 & 0xff00000000000000000000000000000000000000000000000000000000000000) != 0) {
                                require((0xff00000000000000000000000000000000000000000000000000000000000000 & arg0 << 0x08 & 0xff00000000000000000000000000000000000000000000000000000000000000) == 0x0100000000000000000000000000000000000000000000000000000000000000, CustomError_23a24085());
                            } else {
                                require(var_g, CustomError_d6bda275());
                            }
                        }
                    }
                }
            } else {
                require(0x14 <= 0x34);
                require(0x34 <= msg.data[0x04 + arg1]);
                require(0x34 <= msg.data[0x04 + arg1]);
                require(msg.data[0x04 + arg1] <= msg.data[0x04 + arg1]);
            }
        }
    }
    
    /// @custom:selector    0xf7888aec
    /// @custom:signature   Unresolved_f7888aec(address arg0) public pure
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_f7888aec(address arg0) public pure {
        require(true);
    }
}
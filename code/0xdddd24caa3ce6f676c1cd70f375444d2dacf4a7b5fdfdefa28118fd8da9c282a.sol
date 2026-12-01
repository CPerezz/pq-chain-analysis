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
    address public unresolved_65e17c9d; // storage slot: 0x02
    bytes32 store_b; // storage slot: 0x03
    bytes32 store_e; // storage slot: 0x04
    bytes32 store_h; // storage slot: keccak256(memory[0:0x40])
    
    mapping(address => mapping(address => uint256)) public unresolved_f7888aec; // storage slot: 0x00
    mapping(bytes32 => address) storage_map_c; // storage slot: 0x01
    mapping(address => uint256) storage_map_g; // storage slot: var_a
    mapping(uint256 => uint256) storage_map_f; // storage slot: var_co
    
    event Cancel(address, uint256, address, uint256, uint256, uint256, address, uint8, bytes32, bytes32);
    event Event_dcbc1c05();
    event Order(address, uint256, address, uint256, uint256, uint256, address, uint8, bytes32, bytes32);
    event Withdraw(address, address, uint256, uint256);
    
    /// @custom:selector    0x93f0bb51
    /// @custom:signature   order(address arg0, uint256 arg1, address arg2, uint256 arg3, uint256 arg4, uint256 arg5, uint8 arg6, bytes32 arg7, bytes32 arg8) public view
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    /// @param              arg5 ["uint256", "bytes32", "int256"]
    /// @param              arg6 ["bool", "uint8", "bytes1", "int8"]
    /// @param              arg7 ["uint256", "bytes32", "int256"]
    /// @param              arg8 ["uint256", "bytes32", "int256"]
    function order(address arg0, uint256 arg1, address arg2, uint256 arg3, uint256 arg4, uint256 arg5, uint8 arg6, bytes32 arg7, bytes32 arg8) public view {
        if (msg.value <= 0) {
            emit Order(arg0, arg1, arg2, arg3, arg4, arg5, msg.sender, uint8(arg6), arg7, arg8);
        }
    }
    
    /// @custom:selector    0x0a19b14a
    /// @custom:signature   Unresolved_0a19b14a(address arg0, address arg1, address arg2, uint256 arg3, uint256 arg4, uint256 arg5, bool arg6, bool arg7, uint256 arg8, uint256 arg9, uint256 arg10, address arg11) public payable returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg2 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    /// @param              arg5 ["uint256", "bytes32", "int256"]
    /// @param              arg6 ["bool", "uint8", "bytes1", "int8"]
    /// @param              arg7 ["bool", "uint8", "bytes1", "int8"]
    /// @param              arg8 ["uint256", "bytes32", "int256"]
    /// @param              arg9 ["uint256", "bytes32", "int256"]
    /// @param              arg10 ["uint256", "bytes32", "int256"]
    /// @param              arg11 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_0a19b14a(address arg0, address arg1, address arg2, uint256 arg3, uint256 arg4, uint256 arg5, bool arg6, bool arg7, uint256 arg8, uint256 arg9, uint256 arg10, address arg11) public payable returns (uint256) {
        if (msg.value <= 0 && msg.data.length && (msg.value <= 0 && msg.data.length && (msg.value <= 0 && msg.data.length && (msg.value <= 0 && msg.data.length && (msg.value <= 0 && msg.data.length && (msg.value <= 0 && msg.data.length && (msg.value <= 0 && msg.data.length && (msg.value <= 0 && msg.data.length && (msg.value <= 0 && msg.data.length && (msg.value <= 0 && msg.data.length && (msg.value <= 0 && msg.data.length && (msg.value <= 0 && msg.data.length && (msg.value <= 0 && msg.data.length && (msg.value <= 0 && msg.data.length)))))))))))))) {
            if (msg.data[0] / 0x0100000000000000000000000000000000000000000000000000000000 == 0x0a19b14a) {
                if (msg.value <= 0) {
                    bytes var_h = sha256(arg4, arg5, 0x01000000000000000000000000 * arg0);
                    if (!memory[memory[0x40]]) {
                        uint256 var_g = 0x20 + (0x20 + (0x20 + (0x14 + (0x20 + (0x14 + var_g)))));
                    } else {
                        if (memory[(memory[0x40] + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0)] && (address(var_cu) != address(arg6) && (address(var_cu) == address(arg6) && arg10 <= unresolved_f7888aec[arg0][msg.sender]))) {
                            unresolved_f7888aec[arg0][msg.sender] -= arg10;
                        }
                    }
                }
            } else {
                if (0x278b8c0e == msg.data[0] / 0x0100000000000000000000000000000000000000000000000000000000) {
                    if (msg.value <= 0) {
                        bytes var_h = sha256(arg4, arg5, 0x01000000000000000000000000 * arg0);
                        if (!memory[memory[0x40]]) {
                            uint256 var_g = 0x20 + (0x20 + (0x20 + (0x14 + (0x20 + (0x14 + var_g)))));
                        } else {
                            if (memory[(memory[0x40] + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0)] && address(var_cw) == msg.sender) {
                                storage_map_c[var_h] = arg1;
                                emit Cancel(arg4, arg5, 0x01000000000000000000000000 * arg0);
                            }
                        }
                    }
                } else {
                    if (0x2e1a7d4d == msg.data[0] / 0x0100000000000000000000000000000000000000000000000000000000) {
                        if (msg.value <= 0) {
                            uint256 var_co = var_co;
                        }
                    } else {
                        if (0x338b5dea == msg.data[0] / 0x0100000000000000000000000000000000000000000000000000000000) {
                            if (msg.value > 0 && msg.value <= 0) {
                                (bool success, bytes memory ret0) = address(arg0).Unresolved_00000000{ gas: gasleft() - 0x61da, value: 0 }(msg.sender, address(this), arg1); // call
                            }
                        } else {
                            if (0x57786394 == msg.data[0] / 0x0100000000000000000000000000000000000000000000000000000000) {
                                return arg4;
                            } else {
                                if (0x65e17c9d == msg.data[0] / 0x0100000000000000000000000000000000000000000000000000000000) {
                                    return arg4;
                                } else {
                                    if (0x6c86888b == msg.data[0] / 0x0100000000000000000000000000000000000000000000000000000000) {
                                        return arg4;
                                    } else {
                                        if (0x93f0bb51 == msg.data[0] / 0x0100000000000000000000000000000000000000000000000000000000) {
                                            if (msg.value <= 0) {
                                                emit Order(arg4, arg5, 0x01000000000000000000000000 * arg0);
                                            }
                                        } else {
                                            if (0x9e281a98 != msg.data[0] / 0x0100000000000000000000000000000000000000000000000000000000) {
                                                if (0xc281309e == msg.data[0] / 0x0100000000000000000000000000000000000000000000000000000000) {
                                                    return arg4;
                                                } else {
                                                    if (0xd0e30db0 == msg.data[0] / 0x0100000000000000000000000000000000000000000000000000000000) {
                                                        uint256 var_co = var_co;
                                                        if (msg.value + storage_map_f[var_co] >= storage_map_f[var_co]) {
                                                            uint256 var_co = var_co;
                                                            storage_map_f[var_co] += msg.value;
                                                            emit Event_dcbc1c05(arg4, arg5, 0x01000000000000000000000000 * arg0);
                                                        }
                                                    } else {
                                                        if (0xf7888aec == msg.data[0] / 0x0100000000000000000000000000000000000000000000000000000000) {
                                                            return arg4;
                                                        }
                                                    }
                                                }
                                            }
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
    }
    
    /// @custom:selector    0x278b8c0e
    /// @custom:signature   Unresolved_278b8c0e(address arg0, address arg1, address arg2, uint256 arg3, uint256 arg4, uint256 arg5, bool arg6, bool arg7, uint256 arg8, uint256 arg9, uint256 arg10, address arg11) public payable returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg2 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    /// @param              arg5 ["uint256", "bytes32", "int256"]
    /// @param              arg6 ["bool", "uint8", "bytes1", "int8"]
    /// @param              arg7 ["bool", "uint8", "bytes1", "int8"]
    /// @param              arg8 ["uint256", "bytes32", "int256"]
    /// @param              arg9 ["uint256", "bytes32", "int256"]
    /// @param              arg10 ["uint256", "bytes32", "int256"]
    /// @param              arg11 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_278b8c0e(address arg0, address arg1, address arg2, uint256 arg3, uint256 arg4, uint256 arg5, bool arg6, bool arg7, uint256 arg8, uint256 arg9, uint256 arg10, address arg11) public payable returns (uint256) {
        if (msg.value <= 0 && msg.data.length && (msg.value <= 0 && msg.data.length && (msg.value <= 0 && msg.data.length && (msg.value <= 0 && msg.data.length && (msg.value <= 0 && msg.data.length && (msg.value <= 0 && msg.data.length && (msg.value <= 0 && msg.data.length && (msg.value <= 0 && msg.data.length && (msg.value <= 0 && msg.data.length && (msg.value <= 0 && msg.data.length && (msg.value <= 0 && msg.data.length && (msg.value <= 0 && msg.data.length && (msg.value <= 0 && msg.data.length && (msg.value <= 0 && msg.data.length)))))))))))))) {
            if (msg.data[0] / 0x0100000000000000000000000000000000000000000000000000000000 == 0x0a19b14a) {
                if (msg.value <= 0) {
                    bytes var_h = sha256(arg4, arg5, 0x01000000000000000000000000 * arg0);
                    if (!memory[memory[0x40]]) {
                        uint256 var_g = 0x20 + (0x20 + (0x20 + (0x14 + (0x20 + (0x14 + var_g)))));
                    } else {
                        if (memory[(memory[0x40] + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0)] && (address(var_cu) != address(arg6) && (address(var_cu) == address(arg6) && arg10 <= unresolved_f7888aec[arg0][msg.sender]))) {
                            unresolved_f7888aec[arg0][msg.sender] -= arg10;
                        }
                    }
                }
            } else {
                if (0x278b8c0e == msg.data[0] / 0x0100000000000000000000000000000000000000000000000000000000) {
                    if (msg.value <= 0) {
                        bytes var_h = sha256(arg4, arg5, 0x01000000000000000000000000 * arg0);
                        if (address(var_cw) == msg.sender) {
                            storage_map_c[var_h] = arg1;
                            emit Cancel(arg4, arg5, 0x01000000000000000000000000 * arg0);
                        }
                    }
                } else {
                    if (0x2e1a7d4d == msg.data[0] / 0x0100000000000000000000000000000000000000000000000000000000) {
                        if (msg.value <= 0) {
                            uint256 var_co = var_co;
                        }
                    } else {
                        if (0x338b5dea == msg.data[0] / 0x0100000000000000000000000000000000000000000000000000000000) {
                            if (msg.value > 0 && msg.value <= 0) {
                                (bool success, bytes memory ret0) = address(arg0).Unresolved_00000000{ gas: gasleft() - 0x61da, value: 0 }(msg.sender, address(this), arg1); // call
                            }
                        } else {
                            if (0x57786394 == msg.data[0] / 0x0100000000000000000000000000000000000000000000000000000000) {
                                return arg4;
                            } else {
                                if (0x65e17c9d == msg.data[0] / 0x0100000000000000000000000000000000000000000000000000000000) {
                                    return arg4;
                                } else {
                                    if (0x6c86888b == msg.data[0] / 0x0100000000000000000000000000000000000000000000000000000000) {
                                        return arg4;
                                    } else {
                                        if (0x93f0bb51 == msg.data[0] / 0x0100000000000000000000000000000000000000000000000000000000) {
                                            if (msg.value <= 0) {
                                                emit Order(arg4, arg5, 0x01000000000000000000000000 * arg0);
                                            }
                                        } else {
                                            if (0x9e281a98 != msg.data[0] / 0x0100000000000000000000000000000000000000000000000000000000) {
                                                if (0xc281309e == msg.data[0] / 0x0100000000000000000000000000000000000000000000000000000000) {
                                                    return arg4;
                                                } else {
                                                    if (0xf7888aec == msg.data[0] / 0x0100000000000000000000000000000000000000000000000000000000) {
                                                        return arg4;
                                                    }
                                                }
                                            }
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
    }
    
    /// @custom:selector    0x2e1a7d4d
    /// @custom:signature   Unresolved_2e1a7d4d(uint256 arg0) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_2e1a7d4d(uint256 arg0) public payable {
        if (msg.value <= 0) {
            address var_a = var_a;
            if (storage_map_g[var_a] >= arg0) {
                address var_a = var_a;
                if (arg0 <= storage_map_g[var_a]) {
                    address var_a = var_a;
                    storage_map_g[var_a] -= arg0;
                    payable(address(msg.sender)).transfer(arg0);
                    if (success) {
                        address var_a = var_a;
                        emit Withdraw(0, msg.sender, arg0, storage_map_g[var_a]);
                    }
                }
            }
        }
    }
    
    /// @custom:selector    0x338b5dea
    /// @custom:signature   Unresolved_338b5dea(address arg0, address arg1, address arg2, uint256 arg3, uint256 arg4, uint256 arg5, bool arg6, bool arg7, uint256 arg8, uint256 arg9, uint256 arg10, address arg11) public payable returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg2 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    /// @param              arg5 ["uint256", "bytes32", "int256"]
    /// @param              arg6 ["bool", "uint8", "bytes1", "int8"]
    /// @param              arg7 ["bool", "uint8", "bytes1", "int8"]
    /// @param              arg8 ["uint256", "bytes32", "int256"]
    /// @param              arg9 ["uint256", "bytes32", "int256"]
    /// @param              arg10 ["uint256", "bytes32", "int256"]
    /// @param              arg11 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_338b5dea(address arg0, address arg1, address arg2, uint256 arg3, uint256 arg4, uint256 arg5, bool arg6, bool arg7, uint256 arg8, uint256 arg9, uint256 arg10, address arg11) public payable returns (uint256) {
        if (msg.value <= 0 && msg.data.length && (msg.value <= 0 && msg.data.length && (msg.value <= 0 && msg.data.length && (msg.value <= 0 && msg.data.length && (msg.value <= 0 && msg.data.length && (msg.value <= 0 && msg.data.length && (msg.value <= 0 && msg.data.length && (msg.value <= 0 && msg.data.length && (msg.value <= 0 && msg.data.length && (msg.value <= 0 && msg.data.length && (msg.value <= 0 && msg.data.length && (msg.value <= 0 && msg.data.length && (msg.value <= 0 && msg.data.length && msg.value <= 0))))))))))))) {
            bytes var_l = sha256(0x01000000000000000000000000 * arg0);
            if (msg.data.length) {
                if (msg.data[0] / 0x0100000000000000000000000000000000000000000000000000000000 == 0x0a19b14a) {
                    if (msg.value <= 0) {
                        payable(address(0x02)).transfer(0);
                        if (!memory[memory[0x40]]) {
                            uint256 var_e = 0x20 + (0x20 + (0x20 + (0x14 + (0x20 + (0x14 + var_e)))));
                        } else {
                            payable(address(0x01)).transfer(0);
                            if (memory[(memory[0x40] + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0)] && (address(var_cq) != address(arg6) && (address(var_cq) == address(arg6) && arg10 <= unresolved_f7888aec[arg0][msg.sender]))) {
                                unresolved_f7888aec[arg0][msg.sender] -= arg10;
                            }
                        }
                    }
                } else {
                    if (0x278b8c0e == msg.data[0] / 0x0100000000000000000000000000000000000000000000000000000000) {
                        if (msg.value <= 0) {
                            payable(address(0x02)).transfer(0);
                            payable(address(0x01)).transfer(0);
                            if (address(var_cs) == msg.sender) {
                                storage_map_c[var_l] = arg1;
                                emit Cancel();
                            }
                        }
                    } else {
                        if (0x2e1a7d4d == msg.data[0] / 0x0100000000000000000000000000000000000000000000000000000000) {
                            if (msg.value <= 0) {
                                uint256 var_f = var_f;
                            }
                        } else {
                            if (0x338b5dea == msg.data[0] / 0x0100000000000000000000000000000000000000000000000000000000) {
                                if (msg.value > 0 && msg.value <= 0) {
                                    payable(address(arg0)).transfer(0);
                                }
                            } else {
                                if (0x57786394 == msg.data[0] / 0x0100000000000000000000000000000000000000000000000000000000) {
                                    return ;
                                } else {
                                    if (0x65e17c9d == msg.data[0] / 0x0100000000000000000000000000000000000000000000000000000000) {
                                        return ;
                                    } else {
                                        if (0x6c86888b == msg.data[0] / 0x0100000000000000000000000000000000000000000000000000000000) {
                                            return ;
                                        } else {
                                            if (0x93f0bb51 == msg.data[0] / 0x0100000000000000000000000000000000000000000000000000000000) {
                                                if (msg.value <= 0) {
                                                    emit Order();
                                                }
                                            } else {
                                                if (0x9e281a98 != msg.data[0] / 0x0100000000000000000000000000000000000000000000000000000000) {
                                                    if (0xc281309e == msg.data[0] / 0x0100000000000000000000000000000000000000000000000000000000) {
                                                        return ;
                                                    } else {
                                                        if (0xf7888aec == msg.data[0] / 0x0100000000000000000000000000000000000000000000000000000000) {
                                                            return ;
                                                        }
                                                    }
                                                }
                                            }
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
    }
    
    /// @custom:selector    0x57786394
    /// @custom:signature   Unresolved_57786394() public view returns (uint256)
    function Unresolved_57786394() public view returns (uint256) {
        return store_b;
    }
    
    /// @custom:selector    0x6c86888b
    /// @custom:signature   Unresolved_6c86888b(address arg0, address arg1, address arg2, uint256 arg3, uint256 arg4, uint256 arg5, address arg6, bool arg7, uint256 arg8, uint256 arg9, uint256 arg10, address arg11) public payable returns (bool)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg2 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    /// @param              arg5 ["uint256", "bytes32", "int256"]
    /// @param              arg6 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg7 ["bool", "uint8", "bytes1", "int8"]
    /// @param              arg8 ["uint256", "bytes32", "int256"]
    /// @param              arg9 ["uint256", "bytes32", "int256"]
    /// @param              arg10 ["uint256", "bytes32", "int256"]
    /// @param              arg11 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_6c86888b(address arg0, address arg1, address arg2, uint256 arg3, uint256 arg4, uint256 arg5, address arg6, bool arg7, uint256 arg8, uint256 arg9, uint256 arg10, address arg11) public payable returns (bool) {
        if (unresolved_f7888aec[arg0][arg11] < arg10) {
            if (unresolved_f7888aec[arg0][arg11] >= arg10) {
                return true;
            } else {
                return false;
            }
        } else {
            uint256 var_c = 0x01000000000000000000000000 * arg0;
            uint256 var_e = 0x01000000000000000000000000 * arg2;
            if (!memory[memory[0x40]] && msg.data.length && (msg.value <= 0 && msg.data.length && (msg.value <= 0 && msg.data.length && (msg.value <= 0 && msg.data.length && (msg.value <= 0 && msg.data.length && (msg.value <= 0 && msg.data.length && (msg.value <= 0 && msg.data.length && (msg.value <= 0 && msg.data.length && (msg.value <= 0 && msg.data.length && (msg.value <= 0 && msg.data.length && msg.value <= 0)))))))))) {
                bytes var_j = sha256(var_c);
                if (!memory[memory[0x40]]) {
                    uint256 var_i = 0x20 + (0x20 + (0x20 + (0x14 + (0x20 + (0x14 + var_i)))));
                    if (msg.data.length) {
                        if (0x2e1a7d4d == msg.data[0] / 0x0100000000000000000000000000000000000000000000000000000000) {
                            if (msg.value <= 0) {
                                address var_a = var_a;
                            }
                        } else {
                            if (0x338b5dea != msg.data[0] / 0x0100000000000000000000000000000000000000000000000000000000) {
                                if (0x57786394 == msg.data[0] / 0x0100000000000000000000000000000000000000000000000000000000) {
                                    return store_b;
                                } else {
                                    if (0x65e17c9d == msg.data[0] / 0x0100000000000000000000000000000000000000000000000000000000) {
                                        return unresolved_65e17c9d;
                                    } else {
                                        if (0x93f0bb51 == msg.data[0] / 0x0100000000000000000000000000000000000000000000000000000000) {
                                            if (msg.value <= 0) {
                                                emit Order(arg0, arg1, arg2, arg3, arg4, arg5, msg.sender, uint8(arg6), arg7, arg8);
                                            }
                                        } else {
                                            if (0x9e281a98 != msg.data[0] / 0x0100000000000000000000000000000000000000000000000000000000) {
                                                if (0xc281309e == msg.data[0] / 0x0100000000000000000000000000000000000000000000000000000000) {
                                                    return store_e;
                                                } else {
                                                    if (0xf7888aec == msg.data[0] / 0x0100000000000000000000000000000000000000000000000000000000) {
                                                        return unresolved_f7888aec[arg0][arg1];
                                                    }
                                                }
                                            }
                                        }
                                    }
                                }
                            }
                        }
                    }
                } else {
                    if (msg.data.length && msg.value <= 0) {
                        bytes var_j = sha256(var_c);
                        if (!memory[memory[0x40]]) {
                            uint256 var_i = 0x20 + (0x20 + (0x20 + (0x14 + (0x20 + (0x14 + var_i)))));
                            if (msg.data.length) {
                                if (0x2e1a7d4d == msg.data[0] / 0x0100000000000000000000000000000000000000000000000000000000) {
                                    if (msg.value <= 0) {
                                        address var_a = var_a;
                                    }
                                } else {
                                    if (0x338b5dea != msg.data[0] / 0x0100000000000000000000000000000000000000000000000000000000) {
                                        if (0x57786394 == msg.data[0] / 0x0100000000000000000000000000000000000000000000000000000000) {
                                            return ;
                                        } else {
                                            if (0x65e17c9d == msg.data[0] / 0x0100000000000000000000000000000000000000000000000000000000) {
                                                return ;
                                            } else {
                                                if (0x93f0bb51 == msg.data[0] / 0x0100000000000000000000000000000000000000000000000000000000) {
                                                    if (msg.value <= 0) {
                                                        emit Order();
                                                    }
                                                } else {
                                                    if (0x9e281a98 != msg.data[0] / 0x0100000000000000000000000000000000000000000000000000000000) {
                                                        if (0xc281309e == msg.data[0] / 0x0100000000000000000000000000000000000000000000000000000000) {
                                                            return ;
                                                        } else {
                                                            if (0xf7888aec == msg.data[0] / 0x0100000000000000000000000000000000000000000000000000000000) {
                                                                return ;
                                                            }
                                                        }
                                                    }
                                                }
                                            }
                                        }
                                    }
                                }
                            }
                        } else {
                            if (msg.data.length && msg.value <= 0) {
                                payable(address(0x02)).transfer(0);
                                if (!memory[memory[0x40]]) {
                                    uint256 var_i = 0x20 + (0x20 + (0x20 + (0x14 + (0x20 + (0x14 + var_i)))));
                                    if (msg.data.length) {
                                        if (0x2e1a7d4d == msg.data[0] / 0x0100000000000000000000000000000000000000000000000000000000) {
                                            if (msg.value <= 0) {
                                                address var_a = var_a;
                                            }
                                        } else {
                                            if (0x338b5dea != msg.data[0] / 0x0100000000000000000000000000000000000000000000000000000000) {
                                                if (0x57786394 == msg.data[0] / 0x0100000000000000000000000000000000000000000000000000000000) {
                                                    return ;
                                                } else {
                                                    if (0x65e17c9d == msg.data[0] / 0x0100000000000000000000000000000000000000000000000000000000) {
                                                        return ;
                                                    } else {
                                                        if (0x93f0bb51 == msg.data[0] / 0x0100000000000000000000000000000000000000000000000000000000) {
                                                            if (msg.value <= 0) {
                                                                emit Order();
                                                            }
                                                        } else {
                                                            if (0x9e281a98 != msg.data[0] / 0x0100000000000000000000000000000000000000000000000000000000) {
                                                                if (0xc281309e == msg.data[0] / 0x0100000000000000000000000000000000000000000000000000000000) {
                                                                    return ;
                                                                } else {
                                                                    if (0xf7888aec == msg.data[0] / 0x0100000000000000000000000000000000000000000000000000000000) {
                                                                        return ;
                                                                    }
                                                                }
                                                            }
                                                        }
                                                    }
                                                }
                                            }
                                        }
                                    }
                                } else {
                                    payable(address(0x01)).transfer(0);
                                    if (msg.data.length && msg.value <= 0) {
                                        payable(address(0x02)).transfer(0);
                                        if (!memory[memory[0x40]]) {
                                            uint256 var_i = 0x20 + (0x20 + (0x20 + (0x14 + (0x20 + (0x14 + var_i)))));
                                            if (msg.data.length) {
                                                if (0x57786394 == msg.data[0] / 0x0100000000000000000000000000000000000000000000000000000000) {
                                                    return ;
                                                } else {
                                                    if (0x65e17c9d == msg.data[0] / 0x0100000000000000000000000000000000000000000000000000000000) {
                                                        return ;
                                                    } else {
                                                        if (0xc281309e == msg.data[0] / 0x0100000000000000000000000000000000000000000000000000000000) {
                                                            return ;
                                                        } else {
                                                            if (0xf7888aec == msg.data[0] / 0x0100000000000000000000000000000000000000000000000000000000) {
                                                                return ;
                                                            }
                                                        }
                                                    }
                                                }
                                            }
                                        } else {
                                            payable(address(0x01)).transfer(0);
                                            if (!memory[(memory[0x40] + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0)]) {
                                                uint256 var_i = 0xa0 + var_i;
                                                if (msg.data.length) {
                                                    if (0x57786394 == msg.data[0] / 0x0100000000000000000000000000000000000000000000000000000000) {
                                                        return ;
                                                    } else {
                                                        if (0x65e17c9d == msg.data[0] / 0x0100000000000000000000000000000000000000000000000000000000) {
                                                            return ;
                                                        } else {
                                                            if (0xc281309e == msg.data[0] / 0x0100000000000000000000000000000000000000000000000000000000) {
                                                                return ;
                                                            } else {
                                                                if (0xd0e30db0 == msg.data[0] / 0x0100000000000000000000000000000000000000000000000000000000) {
                                                                    address var_a = var_a;
                                                                    if (msg.value + storage_map_g[var_a] >= storage_map_g[var_a]) {
                                                                        address var_a = var_a;
                                                                        storage_map_g[var_a] += msg.value;
                                                                        emit Event_dcbc1c05();
                                                                    }
                                                                } else {
                                                                    if (0xf7888aec == msg.data[0] / 0x0100000000000000000000000000000000000000000000000000000000) {
                                                                        return ;
                                                                    }
                                                                }
                                                            }
                                                        }
                                                    }
                                                }
                                            }
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
    }
    
    /// @custom:selector    0x9e281a98
    /// @custom:signature   Unresolved_9e281a98(address arg0, address arg1, address arg2, uint256 arg3, uint256 arg4, uint256 arg5, bool arg6, bool arg7, uint256 arg8, uint256 arg9, uint256 arg10, address arg11) public payable returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg2 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    /// @param              arg5 ["uint256", "bytes32", "int256"]
    /// @param              arg6 ["bool", "uint8", "bytes1", "int8"]
    /// @param              arg7 ["bool", "uint8", "bytes1", "int8"]
    /// @param              arg8 ["uint256", "bytes32", "int256"]
    /// @param              arg9 ["uint256", "bytes32", "int256"]
    /// @param              arg10 ["uint256", "bytes32", "int256"]
    /// @param              arg11 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_9e281a98(address arg0, address arg1, address arg2, uint256 arg3, uint256 arg4, uint256 arg5, bool arg6, bool arg7, uint256 arg8, uint256 arg9, uint256 arg10, address arg11) public payable returns (uint256) {
        if (msg.value <= 0 && (unresolved_f7888aec[arg0][msg.sender] >= arg1 && arg1 <= unresolved_f7888aec[arg0][msg.sender])) {
            unresolved_f7888aec[arg0][msg.sender] -= arg1;
            if (!arg0.code.length) {
                if (msg.data.length && (msg.value <= 0 && msg.data.length && (msg.value <= 0 && msg.data.length && (msg.value <= 0 && msg.data.length && (msg.value <= 0 && msg.data.length && (msg.value <= 0 && msg.data.length && (msg.value <= 0 && msg.data.length && (msg.value <= 0 && msg.data.length && (msg.value <= 0 && msg.data.length && (msg.value <= 0 && msg.data.length && (msg.value <= 0 && msg.data.length && (msg.value <= 0 && msg.data.length && (msg.value <= 0 && msg.data.length && msg.value <= 0))))))))))))) {
                    bytes var_l = sha256(0x01000000000000000000000000 * arg0);
                    if (msg.data.length) {
                        if (msg.data[0] / 0x0100000000000000000000000000000000000000000000000000000000 == 0x0a19b14a) {
                            if (msg.value <= 0) {
                                payable(address(0x02)).transfer(0);
                                if (!memory[memory[0x40]]) {
                                    uint256 var_f = 0x20 + (0x20 + (0x20 + (0x14 + (0x20 + (0x14 + var_f)))));
                                } else {
                                    payable(address(0x01)).transfer(0);
                                    if (memory[(memory[0x40] + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0)] && (address(var_cq) != address(arg6) && (address(var_cq) == address(arg6) && arg10 <= unresolved_f7888aec[arg0][msg.sender]))) {
                                        unresolved_f7888aec[arg0][msg.sender] -= arg10;
                                    }
                                }
                            }
                        } else {
                            if (0x278b8c0e == msg.data[0] / 0x0100000000000000000000000000000000000000000000000000000000) {
                                if (msg.value <= 0) {
                                    payable(address(0x02)).transfer(0);
                                    payable(address(0x01)).transfer(0);
                                    if (address(var_cr) == msg.sender) {
                                        storage_map_c[var_l] = arg1;
                                        emit Cancel();
                                    }
                                }
                            } else {
                                if (0x2e1a7d4d == msg.data[0] / 0x0100000000000000000000000000000000000000000000000000000000) {
                                    if (msg.value <= 0) {
                                        address var_a = var_a;
                                    }
                                } else {
                                    if (0x338b5dea == msg.data[0] / 0x0100000000000000000000000000000000000000000000000000000000) {
                                        if (msg.value > 0 && msg.value <= 0) {
                                            payable(address(arg0)).transfer(0);
                                        }
                                    } else {
                                        if (0x57786394 == msg.data[0] / 0x0100000000000000000000000000000000000000000000000000000000) {
                                            return ;
                                        } else {
                                            if (0x65e17c9d == msg.data[0] / 0x0100000000000000000000000000000000000000000000000000000000) {
                                                return ;
                                            } else {
                                                if (0x6c86888b == msg.data[0] / 0x0100000000000000000000000000000000000000000000000000000000) {
                                                    return ;
                                                } else {
                                                    if (0x93f0bb51 == msg.data[0] / 0x0100000000000000000000000000000000000000000000000000000000) {
                                                        if (msg.value <= 0) {
                                                            emit Order();
                                                        }
                                                    } else {
                                                        if (0x9e281a98 != msg.data[0] / 0x0100000000000000000000000000000000000000000000000000000000) {
                                                            if (0xc281309e == msg.data[0] / 0x0100000000000000000000000000000000000000000000000000000000) {
                                                                return ;
                                                            } else {
                                                                if (0xf7888aec == msg.data[0] / 0x0100000000000000000000000000000000000000000000000000000000) {
                                                                    return ;
                                                                }
                                                            }
                                                        }
                                                    }
                                                }
                                            }
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            } else {
                (bool success, bytes memory ret0) = address(arg0).Unresolved_a9059cbb{ gas: gasleft() - 0x61da, value: 0 }(msg.sender); // call
                if (var_l) {
                    emit Withdraw(arg0, msg.sender, arg1, unresolved_f7888aec[arg0][msg.sender]);
                }
            }
        }
    }
    
    /// @custom:selector    0xc281309e
    /// @custom:signature   Unresolved_c281309e() public view returns (uint256)
    function Unresolved_c281309e() public view returns (uint256) {
        return store_e;
    }
    
    /// @custom:selector    0xd0e30db0
    /// @custom:signature   Unresolved_d0e30db0() public payable
    function Unresolved_d0e30db0() public payable {
        address var_a = var_a;
        if (msg.value + storage_map_g[var_a] >= storage_map_g[var_a]) {
            address var_a = var_a;
            storage_map_g[var_a] += msg.value;
            emit Event_dcbc1c05(0, msg.sender, msg.value, msg.value + storage_map_g[var_a]);
        }
    }
    
    /// @custom:selector    0xfb6e155f
    /// @custom:signature   Unresolved_fb6e155f(address arg0, address arg1, address arg2, uint256 arg3, uint256 arg4, uint256 arg5, address arg6, bool arg7, uint256 arg8, uint256 arg9, uint256 arg10, address arg11) public payable returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg2 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    /// @param              arg5 ["uint256", "bytes32", "int256"]
    /// @param              arg6 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg7 ["bool", "uint8", "bytes1", "int8"]
    /// @param              arg8 ["uint256", "bytes32", "int256"]
    /// @param              arg9 ["uint256", "bytes32", "int256"]
    /// @param              arg10 ["uint256", "bytes32", "int256"]
    /// @param              arg11 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_fb6e155f(address arg0, address arg1, address arg2, uint256 arg3, uint256 arg4, uint256 arg5, address arg6, bool arg7, uint256 arg8, uint256 arg9, uint256 arg10, address arg11) public payable returns (uint256) {
        uint256 var_a = 0x01000000000000000000000000 * arg0;
        uint256 var_c = 0x01000000000000000000000000 * arg2;
        if (!memory[memory[0x40]]) {
            if (msg.data.length && (msg.value <= 0 && msg.data.length && (msg.value <= 0 && msg.data.length && (msg.value <= 0 && msg.data.length && (msg.value <= 0 && msg.data.length && (msg.value <= 0 && msg.data.length && (msg.value <= 0 && msg.data.length && (msg.value <= 0 && msg.data.length && (msg.value <= 0 && msg.data.length && (msg.value <= 0 && msg.data.length && (msg.value <= 0 && msg.data.length && msg.value <= 0))))))))))) {
                bytes var_h = sha256(var_a);
                if (!memory[memory[0x40]]) {
                    uint256 var_g = 0x20 + (0x20 + (0x20 + (0x14 + (0x20 + (0x14 + var_g)))));
                    if (msg.data.length) {
                        if (0x2e1a7d4d == msg.data[0] / 0x0100000000000000000000000000000000000000000000000000000000) {
                            if (msg.value <= 0) {
                                address var_bw = var_bw;
                            }
                        } else {
                            if (0x338b5dea != msg.data[0] / 0x0100000000000000000000000000000000000000000000000000000000) {
                                if (0x57786394 == msg.data[0] / 0x0100000000000000000000000000000000000000000000000000000000) {
                                    return arg4;
                                } else {
                                    if (0x65e17c9d == msg.data[0] / 0x0100000000000000000000000000000000000000000000000000000000) {
                                        return arg4;
                                    } else {
                                        if (0x93f0bb51 == msg.data[0] / 0x0100000000000000000000000000000000000000000000000000000000) {
                                            if (msg.value <= 0) {
                                                emit Order(arg4, arg5, arg0, arg1, arg2, arg3, arg4, arg5, msg.sender, uint8(arg6));
                                            }
                                        } else {
                                            if (0x9e281a98 != msg.data[0] / 0x0100000000000000000000000000000000000000000000000000000000) {
                                                if (0xc281309e == msg.data[0] / 0x0100000000000000000000000000000000000000000000000000000000) {
                                                    return arg4;
                                                } else {
                                                    if (0xf7888aec == msg.data[0] / 0x0100000000000000000000000000000000000000000000000000000000) {
                                                        return arg4;
                                                    }
                                                }
                                            }
                                        }
                                    }
                                }
                            }
                        }
                    }
                } else {
                    if (msg.data.length && msg.value <= 0) {
                        bytes var_h = sha256(arg4, arg5, store_h, arg1, arg3, arg4);
                        if (!memory[memory[0x40]]) {
                            uint256 var_g = 0x20 + (0x20 + (0x20 + (0x14 + (0x20 + (0x14 + var_g)))));
                            if (msg.data.length) {
                                if (0x2e1a7d4d == msg.data[0] / 0x0100000000000000000000000000000000000000000000000000000000) {
                                    if (msg.value <= 0) {
                                        address var_bw = var_bw;
                                    }
                                } else {
                                    if (0x338b5dea != msg.data[0] / 0x0100000000000000000000000000000000000000000000000000000000) {
                                        if (0x57786394 == msg.data[0] / 0x0100000000000000000000000000000000000000000000000000000000) {
                                            return arg4;
                                        } else {
                                            if (0x65e17c9d == msg.data[0] / 0x0100000000000000000000000000000000000000000000000000000000) {
                                                return arg4;
                                            } else {
                                                if (0x93f0bb51 == msg.data[0] / 0x0100000000000000000000000000000000000000000000000000000000) {
                                                    if (msg.value <= 0) {
                                                        emit Order(arg4, arg5, store_h, arg1, arg3, arg4, arg5, arg0, arg1, arg2);
                                                    }
                                                } else {
                                                    if (0x9e281a98 != msg.data[0] / 0x0100000000000000000000000000000000000000000000000000000000) {
                                                        if (0xc281309e == msg.data[0] / 0x0100000000000000000000000000000000000000000000000000000000) {
                                                            return arg4;
                                                        } else {
                                                            if (0xf7888aec == msg.data[0] / 0x0100000000000000000000000000000000000000000000000000000000) {
                                                                return arg4;
                                                            }
                                                        }
                                                    }
                                                }
                                            }
                                        }
                                    }
                                }
                            }
                        } else {
                            if (msg.data.length && msg.value <= 0) {
                                bytes var_h = sha256(arg4, arg5, store_h, arg1, arg3, arg4);
                                if (!memory[memory[0x40]]) {
                                    uint256 var_g = 0x20 + (0x20 + (0x20 + (0x14 + (0x20 + (0x14 + var_g)))));
                                    if (msg.data.length) {
                                        if (0x2e1a7d4d == msg.data[0] / 0x0100000000000000000000000000000000000000000000000000000000) {
                                            if (msg.value <= 0) {
                                                address var_bw = var_bw;
                                            }
                                        } else {
                                            if (0x338b5dea != msg.data[0] / 0x0100000000000000000000000000000000000000000000000000000000) {
                                                if (0x57786394 == msg.data[0] / 0x0100000000000000000000000000000000000000000000000000000000) {
                                                    return arg4;
                                                } else {
                                                    if (0x65e17c9d == msg.data[0] / 0x0100000000000000000000000000000000000000000000000000000000) {
                                                        return arg4;
                                                    } else {
                                                        if (0x93f0bb51 == msg.data[0] / 0x0100000000000000000000000000000000000000000000000000000000) {
                                                            if (msg.value <= 0) {
                                                                emit Order(arg4, arg5, store_h, arg1, arg3, arg4, arg5, store_h, arg1, arg3);
                                                            }
                                                        } else {
                                                            if (0x9e281a98 != msg.data[0] / 0x0100000000000000000000000000000000000000000000000000000000) {
                                                                if (0xc281309e == msg.data[0] / 0x0100000000000000000000000000000000000000000000000000000000) {
                                                                    return arg4;
                                                                } else {
                                                                    if (0xf7888aec == msg.data[0] / 0x0100000000000000000000000000000000000000000000000000000000) {
                                                                        return arg4;
                                                                    }
                                                                }
                                                            }
                                                        }
                                                    }
                                                }
                                            }
                                        }
                                    }
                                } else {
                                    if (msg.data.length) {
                                        if (msg.data[0] / 0x0100000000000000000000000000000000000000000000000000000000 == 0x0a19b14a) {
                                            if (msg.value <= 0) {
                                                bytes var_h = sha256(arg4, arg5, store_h, arg1, arg3, arg4);
                                                if (!memory[memory[0x40]]) {
                                                    uint256 var_g = 0x20 + (0x20 + (0x20 + (0x14 + (0x20 + (0x14 + var_g)))));
                                                } else {
                                                    if (memory[(memory[0x40] + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0)] && (address(var_ds) != arg6 && (address(var_ds) == arg6 && arg10 <= unresolved_f7888aec[arg0][msg.sender]))) {
                                                        unresolved_f7888aec[arg0][msg.sender] -= arg10;
                                                    }
                                                }
                                            }
                                        } else {
                                            if (0x278b8c0e == msg.data[0] / 0x0100000000000000000000000000000000000000000000000000000000) {
                                                if (msg.value <= 0) {
                                                    bytes var_h = sha256(arg4, arg5, store_h, arg1, arg3, arg4);
                                                    uint256 var_g = 0x20 + var_g;
                                                    if (address(var_dt) == msg.sender) {
                                                        storage_map_c[var_h] = arg1;
                                                        emit Cancel(arg4, arg5, storage_map_c[var_h], arg1, arg3, arg4, arg5, storage_map_c[var_h], arg1, arg3);
                                                    }
                                                }
                                            } else {
                                                if (0x2e1a7d4d == msg.data[0] / 0x0100000000000000000000000000000000000000000000000000000000) {
                                                    if (msg.value <= 0) {
                                                        address var_bw = var_bw;
                                                    }
                                                } else {
                                                    if (0x338b5dea == msg.data[0] / 0x0100000000000000000000000000000000000000000000000000000000) {
                                                        if (msg.value > 0 && msg.value <= 0) {
                                                            (bool success, bytes memory ret0) = address(arg0).Unresolved_00000000{ gas: gasleft() - 0x61da, value: 0 }(msg.sender, address(this), arg1, var_ed); // call
                                                        }
                                                    } else {
                                                        if (0x57786394 == msg.data[0] / 0x0100000000000000000000000000000000000000000000000000000000) {
                                                            return arg4;
                                                        } else {
                                                            if (0x65e17c9d == msg.data[0] / 0x0100000000000000000000000000000000000000000000000000000000) {
                                                                return arg4;
                                                            } else {
                                                                if (0x6c86888b == msg.data[0] / 0x0100000000000000000000000000000000000000000000000000000000) {
                                                                    return arg4;
                                                                } else {
                                                                    if (0x93f0bb51 == msg.data[0] / 0x0100000000000000000000000000000000000000000000000000000000) {
                                                                        if (msg.value <= 0) {
                                                                            emit Order(arg4, arg5, store_h, arg1, arg3, arg4, arg5, store_h, arg1, arg3);
                                                                        }
                                                                    } else {
                                                                        if (0x9e281a98 != msg.data[0] / 0x0100000000000000000000000000000000000000000000000000000000) {
                                                                            if (0xc281309e == msg.data[0] / 0x0100000000000000000000000000000000000000000000000000000000) {
                                                                                return arg4;
                                                                            } else {
                                                                                if (0xf7888aec == msg.data[0] / 0x0100000000000000000000000000000000000000000000000000000000) {
                                                                                    return arg4;
                                                                                }
                                                                            }
                                                                        }
                                                                    }
                                                                }
                                                            }
                                                        }
                                                    }
                                                }
                                            }
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
        } else {
            return 0;
        }
    }
}
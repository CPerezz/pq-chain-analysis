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
    bytes32 store_a; // storage slot: 0x00
    bytes32 store_d; // storage slot: 0x01
    uint8 store_b; // storage slot: 0x01
    uint256 store_c; // storage slot: 0x02
    
    event Event_0909e8f7();
    event Event_6e89d517();
    
    /// @custom:selector    0x2079fb9a
    /// @custom:signature   Unresolved_2079fb9a(uint256 arg0) public view
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_2079fb9a(uint256 arg0) public view {
    }
    
    /// @custom:selector    0x39125215
    /// @custom:signature   Unresolved_39125215(address arg0, uint256 arg1, uint256 arg2, uint256 arg3, uint256 arg4, uint256 arg5) public payable returns (bool)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    /// @param              arg5 ["uint256", "bytes32", "int256"]
    function Unresolved_39125215(address arg0, uint256 arg1, uint256 arg2, uint256 arg3, uint256 arg4, uint256 arg5) public payable returns (bool) {
        uint256 var_b = msg.data[0x04 + arg2];
        uint256 var_d = msg.data[0x04 + arg5];
        if (0 >= store_a && store_b && (0 >= store_a && (arg3 >= block.timestamp && (0 >= store_a && (0 >= 0x0a && 0 >= 0x0a))))) {
            if (!msg.data.length) {
                if (msg.value > 0) {
                    emit Event_6e89d517(msg.data.length, var_d);
                }
            } else {
                if (0x2079fb9a != msg.data[0] / 0x0100000000000000000000000000000000000000000000000000000000) {
                    uint256 var_e = msg.data[0x04 + arg1];
                    if (var_h == 0x41) {
                        address var_h = ecrecover(msg.data[0x04 + arg1], arg0, uint8(var_i), var_j, var_k);
                        if (!memory[memory[0x40]]) {
                            uint256 var_a = 0x20 + (0x20 + (0x20 + (0x20 + var_a)));
                            if (!msg.data.length) {
                                if (msg.value > 0) {
                                    emit Event_6e89d517(msg.sender, msg.value, 0x20 + (0x20 + (0x20 + var_a)) - var_a, msg.data.length);
                                }
                            } else {
                                if (0x2079fb9a != msg.data[0] / 0x0100000000000000000000000000000000000000000000000000000000 && var_h == 0x41) {
                                    address var_h = ecrecover(arg0, uint8(var_i), var_j, var_k);
                                    if (!memory[memory[0x40]]) {
                                        uint256 var_a = 0x20 + (0x20 + (0x20 + (0x20 + var_a)));
                                        if (!msg.data.length) {
                                            if (msg.value > 0) {
                                                emit Event_6e89d517(msg.sender, msg.value, 0x20 + (0x20 + (0x20 + var_a)) - var_a, msg.data.length);
                                            }
                                        } else {
                                            if (0x2079fb9a != msg.data[0] / 0x0100000000000000000000000000000000000000000000000000000000 && var_h == 0x41) {
                                                address var_h = ecrecover(arg0, uint8(var_i), var_j, var_k);
                                                if (!memory[memory[0x40]]) {
                                                    uint256 var_a = 0x20 + (0x20 + (0x20 + (0x20 + var_a)));
                                                    if (!msg.data.length) {
                                                        if (msg.value > 0) {
                                                            emit Event_6e89d517(msg.sender, msg.value, 0x20 + (0x20 + (0x20 + var_a)) - var_a, msg.data.length);
                                                        }
                                                    } else {
                                                        if (0x2079fb9a != msg.data[0] / 0x0100000000000000000000000000000000000000000000000000000000 && var_h == 0x41) {
                                                            address var_h = ecrecover(arg0, uint8(var_i), var_j, var_k);
                                                            if (!memory[memory[0x40]]) {
                                                                uint256 var_a = 0x20 + (0x20 + (0x20 + (0x20 + var_a)));
                                                                if (!msg.data.length) {
                                                                    if (msg.value > 0) {
                                                                        emit Event_6e89d517(msg.sender, msg.value, 0x20 + (0x20 + (0x20 + var_a)) - var_a, msg.data.length);
                                                                    }
                                                                } else {
                                                                    if (0x2079fb9a != msg.data[0] / 0x0100000000000000000000000000000000000000000000000000000000 && var_h == 0x41) {
                                                                        address var_h = ecrecover(arg0, uint8(var_i), var_j, var_k);
                                                                        if (!memory[memory[0x40]]) {
                                                                            uint256 var_a = 0x20 + (0x20 + (0x20 + (0x20 + var_a)));
                                                                            if (!msg.data.length) {
                                                                                if (msg.value > 0) {
                                                                                    emit Event_6e89d517(msg.sender, msg.value, 0x20 + (0x20 + (0x20 + var_a)) - var_a, msg.data.length);
                                                                                }
                                                                            } else {
                                                                                if (0x2079fb9a != msg.data[0] / 0x0100000000000000000000000000000000000000000000000000000000 && var_h == 0x41) {
                                                                                    address var_h = ecrecover(arg0, uint8(var_i), var_j, var_k);
                                                                                    if (!memory[memory[0x40]]) {
                                                                                        uint256 var_a = 0x20 + (0x20 + (0x20 + (0x20 + var_a)));
                                                                                        if (!msg.data.length) {
                                                                                            if (msg.value > 0) {
                                                                                                emit Event_6e89d517(msg.sender, msg.value, 0x20 + (0x20 + (0x20 + var_a)) - var_a, msg.data.length);
                                                                                            }
                                                                                        } else {
                                                                                            if (0x2079fb9a != msg.data[0] / 0x0100000000000000000000000000000000000000000000000000000000 && var_h == 0x41) {
                                                                                                if (!memory[memory[0x40]]) {
                                                                                                    uint256 var_a = 0x20 + (0x20 + (0x20 + (0x20 + var_a)));
                                                                                                    if (!msg.data.length) {
                                                                                                        if (msg.value > 0) {
                                                                                                            emit Event_6e89d517(msg.sender, msg.value, 0x20 + (0x20 + (0x20 + var_a)) - var_a, msg.data.length);
                                                                                                        }
                                                                                                    } else {
                                                                                                        if (0x2079fb9a != msg.data[0] / 0x0100000000000000000000000000000000000000000000000000000000) {
                                                                                                            if (0x7df73e27 == msg.data[0] / 0x0100000000000000000000000000000000000000000000000000000000) {
                                                                                                                return false;
                                                                                                            } else {
                                                                                                                if (0xa0b7967b == msg.data[0] / 0x0100000000000000000000000000000000000000000000000000000000) {
                                                                                                                    return true;
                                                                                                                } else {
                                                                                                                    if (0xa68a76cc == msg.data[0] / 0x0100000000000000000000000000000000000000000000000000000000) {
                                                                                                                        uint256 var_h = this.code[0x0a2c:0x0a2c + 0x01c2];
                                                                                                                        assembly { addr := create(0, var_a, 0x01c2 + var_a - var_a) }
                                                                                                                        return address(240);
                                                                                                                    } else {
                                                                                                                        if (0xabe3219c == msg.data[0] / 0x0100000000000000000000000000000000000000000000000000000000) {
                                                                                                                            return store_b;
                                                                                                                        } else {
                                                                                                                            if (msg.value > 0) {
                                                                                                                                emit Event_6e89d517(msg.sender, msg.value, 0x20 + (0x20 + (0x20 + var_a)) - var_a, msg.data.length);
                                                                                                                            }
                                                                                                                        }
                                                                                                                    }
                                                                                                                }
                                                                                                            }
                                                                                                        }
                                                                                                    }
                                                                                                } else {
                                                                                                    return arg0;
                                                                                                }
                                                                                            }
                                                                                        }
                                                                                    } else {
                                                                                        return arg0;
                                                                                    }
                                                                                }
                                                                            }
                                                                        } else {
                                                                            return var_e;
                                                                        }
                                                                    }
                                                                }
                                                            } else {
                                                                return var_e;
                                                            }
                                                        }
                                                    }
                                                } else {
                                                    return var_e;
                                                }
                                            }
                                        }
                                    } else {
                                        return var_e;
                                    }
                                }
                            }
                        } else {
                            return address(var_h);
                        }
                    }
                }
            }
        }
    }
    
    /// @custom:selector    0x45550a51
    /// @custom:signature   Unresolved_45550a51(address arg0, uint256 arg1, uint256 arg2, uint256 arg3, uint256 arg4, uint256 arg5) public payable returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    /// @param              arg5 ["uint256", "bytes32", "int256"]
    function Unresolved_45550a51(address arg0, uint256 arg1, uint256 arg2, uint256 arg3, uint256 arg4, uint256 arg5) public payable returns (uint256) {
        uint256 var_b = msg.data[0x04 + arg1];
        if (var_d == 0x41) {
            address var_d = ecrecover(arg0, uint8(var_g), var_i, var_k);
            if (!memory[memory[0x40]]) {
                uint256 var_a = 0x20 + (0x20 + (0x20 + (0x20 + var_a)));
                if (!msg.data.length) {
                    if (msg.value > 0) {
                        emit Event_6e89d517(var_q, msg.value, 0x20 + (0x20 + (0x20 + var_a)) - var_a, msg.data.length);
                    }
                } else {
                    if (0x2079fb9a != msg.data[0] / 0x0100000000000000000000000000000000000000000000000000000000 && (0 >= store_a && (0 >= store_a && (arg3 >= block.timestamp && 0 >= store_a)))) {
                        if (!msg.data.length) {
                            if (msg.value > 0) {
                                emit Event_6e89d517(msg.data.length, arg0);
                            }
                        } else {
                            if (0x2079fb9a != msg.data[0] / 0x0100000000000000000000000000000000000000000000000000000000 && (0 >= store_a && (0 >= store_a && (arg3 >= block.timestamp && (0 >= store_a && (0 >= 0x0a && 0 >= 0x0a)))))) {
                                if (!msg.data.length) {
                                    if (msg.value > 0) {
                                        emit Event_6e89d517(msg.data.length, arg0);
                                    }
                                } else {
                                    if (0x2079fb9a != msg.data[0] / 0x0100000000000000000000000000000000000000000000000000000000 && 0x39125215 != msg.data[0] / 0x0100000000000000000000000000000000000000000000000000000000) {
                                        if (0x45550a51 == msg.data[0] / 0x0100000000000000000000000000000000000000000000000000000000) {
                                            if (var_d == 0x41) {
                                                if (!memory[memory[0x40]]) {
                                                    uint256 var_a = 0x20 + (0x20 + (0x20 + (0x20 + var_a)));
                                                    if (!msg.data.length) {
                                                        if (msg.value > 0) {
                                                            emit Event_6e89d517(msg.data.length, msg.value, 0x20 + (0x20 + (0x20 + var_a)) - var_a, msg.data.length, msg.data[0x04 + arg5]);
                                                        }
                                                    } else {
                                                        if (0x2079fb9a != msg.data[0] / 0x0100000000000000000000000000000000000000000000000000000000) {
                                                            if (0xa0b7967b == msg.data[0] / 0x0100000000000000000000000000000000000000000000000000000000) {
                                                                return 0x01;
                                                            } else {
                                                                if (0xa68a76cc == msg.data[0] / 0x0100000000000000000000000000000000000000000000000000000000) {
                                                                    uint256 var_d = this.code[0x0a2c:0x0a2c + 0x01c2];
                                                                    assembly { addr := create(0, var_a, 0x01c2 + var_a - var_a) }
                                                                    return address(240);
                                                                } else {
                                                                    if (0xabe3219c == msg.data[0] / 0x0100000000000000000000000000000000000000000000000000000000) {
                                                                        return store_b;
                                                                    } else {
                                                                        if (msg.value > 0) {
                                                                            emit Event_6e89d517(msg.data.length, msg.value, 0x20 + (0x20 + (0x20 + var_a)) - var_a, msg.data.length, msg.data[0x04 + arg5]);
                                                                        }
                                                                    }
                                                                }
                                                            }
                                                        }
                                                    }
                                                } else {
                                                    return var_k;
                                                }
                                            }
                                        } else {
                                            if (0xa0b7967b == msg.data[0] / 0x0100000000000000000000000000000000000000000000000000000000) {
                                                return 0x01;
                                            } else {
                                                if (0xabe3219c == msg.data[0] / 0x0100000000000000000000000000000000000000000000000000000000) {
                                                    return store_b;
                                                } else {
                                                    if (msg.value > 0) {
                                                        emit Event_6e89d517(msg.data.length, var_k);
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
                return address(var_d);
            }
        }
    }
    
    /// @custom:selector    0x7df73e27
    /// @custom:signature   Unresolved_7df73e27(address arg0) public view returns (bool)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_7df73e27(address arg0) public view returns (bool) {
        if (0 >= store_a) {
            return false;
        }
    }
    
    /// @custom:selector    0x979f1976
    /// @custom:signature   Unresolved_979f1976(address arg0, uint256 arg1, uint256 arg2, uint256 arg3, uint256 arg4, uint256 arg5) public payable returns (bool)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    /// @param              arg5 ["uint256", "bytes32", "int256"]
    function Unresolved_979f1976(address arg0, uint256 arg1, uint256 arg2, uint256 arg3, uint256 arg4, uint256 arg5) public payable returns (bool) {
        if (0 >= store_a) {
            if (!msg.data.length) {
                if (msg.value > 0) {
                    emit Event_6e89d517(msg.data.length);
                }
            } else {
                if (0x2079fb9a != msg.data[0] / 0x0100000000000000000000000000000000000000000000000000000000) {
                    uint256 var_b = msg.data[0x04 + arg2];
                    uint256 var_c = msg.data[0x04 + arg5];
                    if (0 >= store_a && (0 >= store_a && (arg3 >= block.timestamp && 0 >= store_a))) {
                        if (!msg.data.length) {
                            if (msg.value > 0) {
                                emit Event_6e89d517(msg.data.length);
                            }
                        } else {
                            if (0x2079fb9a != msg.data[0] / 0x0100000000000000000000000000000000000000000000000000000000) {
                                uint256 var_b = msg.data[0x04 + arg2];
                                uint256 var_c = msg.data[0x04 + arg5];
                                if (0 >= store_a && (0 >= store_a && (arg3 >= block.timestamp && 0 >= 0x0a))) {
                                    if (0 >= 0x0a) {
                                        if (!msg.data.length) {
                                            if (msg.value > 0) {
                                                emit Event_6e89d517(msg.data.length);
                                            }
                                        } else {
                                            if (0x2079fb9a != msg.data[0] / 0x0100000000000000000000000000000000000000000000000000000000) {
                                                if (0x7df73e27 == msg.data[0] / 0x0100000000000000000000000000000000000000000000000000000000) {
                                                    return false;
                                                } else {
                                                    if (0xabe3219c == msg.data[0] / 0x0100000000000000000000000000000000000000000000000000000000) {
                                                        return store_b;
                                                    } else {
                                                        if (0xfc0f392d == msg.data[0] / 0x0100000000000000000000000000000000000000000000000000000000) {
                                                            store_d = 0x01 | 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00 & store_d;
                                                            emit Event_0909e8f7(msg.sender);
                                                        } else {
                                                            if (msg.value > 0) {
                                                                emit Event_6e89d517(msg.data.length);
                                                            }
                                                        }
                                                    }
                                                }
                                            }
                                        }
                                    } else {
                                        if (arg4 >= store_c) {
                                            if (0 >= 0x0a) {
                                                if (!msg.data.length) {
                                                    if (msg.value > 0) {
                                                        emit Event_6e89d517(msg.data.length);
                                                    }
                                                } else {
                                                    if (0x2079fb9a != msg.data[0] / 0x0100000000000000000000000000000000000000000000000000000000) {
                                                        if (0x7df73e27 == msg.data[0] / 0x0100000000000000000000000000000000000000000000000000000000) {
                                                            return false;
                                                        } else {
                                                            if (0xabe3219c == msg.data[0] / 0x0100000000000000000000000000000000000000000000000000000000) {
                                                                return store_b;
                                                            } else {
                                                                if (0xfc0f392d == msg.data[0] / 0x0100000000000000000000000000000000000000000000000000000000) {
                                                                    store_d = 0x01 | 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00 & store_d;
                                                                    emit Event_0909e8f7(msg.sender);
                                                                } else {
                                                                    if (msg.value > 0) {
                                                                        emit Event_6e89d517(msg.data.length);
                                                                    }
                                                                }
                                                            }
                                                        }
                                                    }
                                                }
                                            } else {
                                                store_c = arg4;
                                                uint256 var_a = 0x01000000000000000000000000 * arg0;
                                                payable(address(0x04)).transfer(0);
                                                if (var_j == 0x41) {
                                                    var_b = keccak256(memory[var_a:var_a + (0x20 + (0x20 + (var_j + (0x20 + (0x14 + var_a)))) - var_a)]);
                                                    uint8 var_c = uint8(var_k);
                                                    address var_j = ecrecover(keccak256(memory[var_l:var_l + (0x20 + (0x20 + (var_j + (0x20 + (0x14 + var_l)))) - var_l)]), uint8(var_k), var_l, var_m);
                                                    uint256 var_a = 0x20 + (0x20 + (0x20 + (0x20 + var_a)));
                                                    if (!msg.data.length) {
                                                        if (msg.value > 0) {
                                                            emit Event_6e89d517(msg.sender, msg.value, 0x20 + (0x20 + (0x20 + var_a)) - var_a, msg.data.length);
                                                        }
                                                    } else {
                                                        if (0x2079fb9a != msg.data[0] / 0x0100000000000000000000000000000000000000000000000000000000 && (0x39125215 != msg.data[0] / 0x0100000000000000000000000000000000000000000000000000000000 && var_j == 0x41)) {
                                                            address var_j = ecrecover(arg0, uint8(var_k), var_l, var_m);
                                                            if (!memory[memory[0x40]]) {
                                                                uint256 var_a = 0x20 + (0x20 + (0x20 + (0x20 + var_a)));
                                                                if (!msg.data.length) {
                                                                    if (msg.value > 0) {
                                                                        emit Event_6e89d517(msg.sender, msg.value, 0x20 + (0x20 + (0x20 + var_a)) - var_a, msg.data.length);
                                                                    }
                                                                } else {
                                                                    if (0x2079fb9a != msg.data[0] / 0x0100000000000000000000000000000000000000000000000000000000 && 0x39125215 != msg.data[0] / 0x0100000000000000000000000000000000000000000000000000000000) {
                                                                        uint256 var_s = msg.data[0x04 + arg1];
                                                                        if (var_j == 0x41) {
                                                                            if (!memory[memory[0x40]]) {
                                                                                uint256 var_a = 0x20 + (0x20 + (0x20 + (0x20 + var_a)));
                                                                                if (!msg.data.length) {
                                                                                    if (msg.value > 0) {
                                                                                        emit Event_6e89d517(msg.sender, msg.value, 0x20 + (0x20 + (0x20 + var_a)) - var_a, msg.data.length);
                                                                                    }
                                                                                } else {
                                                                                    if (0x2079fb9a != msg.data[0] / 0x0100000000000000000000000000000000000000000000000000000000) {
                                                                                        if (0xa0b7967b == msg.data[0] / 0x0100000000000000000000000000000000000000000000000000000000) {
                                                                                            return true;
                                                                                        } else {
                                                                                            if (0xa68a76cc == msg.data[0] / 0x0100000000000000000000000000000000000000000000000000000000) {
                                                                                                uint256 var_j = this.code[0x0a2c:0x0a2c + 0x01c2];
                                                                                                assembly { addr := create(0, var_a, 0x01c2 + var_a - var_a) }
                                                                                                return address(240);
                                                                                            } else {
                                                                                                if (0xabe3219c == msg.data[0] / 0x0100000000000000000000000000000000000000000000000000000000) {
                                                                                                    return store_b;
                                                                                                } else {
                                                                                                    if (msg.value > 0) {
                                                                                                        emit Event_6e89d517(msg.sender, msg.value, 0x20 + (0x20 + (0x20 + var_a)) - var_a, msg.data.length);
                                                                                                    }
                                                                                                }
                                                                                            }
                                                                                        }
                                                                                    }
                                                                                }
                                                                            } else {
                                                                                return arg0;
                                                                            }
                                                                        }
                                                                    }
                                                                }
                                                            } else {
                                                                return address(var_j);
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
    
    /// @custom:selector    0xa0b7967b
    /// @custom:signature   Unresolved_a0b7967b(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3, uint256 arg4, uint256 arg5) public payable returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    /// @param              arg5 ["uint256", "bytes32", "int256"]
    function Unresolved_a0b7967b(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3, uint256 arg4, uint256 arg5) public payable returns (uint256) {
        if (0 >= 0x0a) {
            return 0x01;
        } else {
            if (0 >= 0x0a) {
                if (!msg.data.length) {
                    if (msg.value > 0) {
                        emit Event_6e89d517(msg.data.length);
                    }
                } else {
                    if (0x2079fb9a != msg.data[0] / 0x0100000000000000000000000000000000000000000000000000000000) {
                        uint256 var_c = msg.data[0x04 + arg2];
                        uint256 var_d = msg.data[0x04 + arg5];
                        if (0 >= store_a && (0 >= store_a && (arg3 >= block.timestamp && (0 >= store_a && (0 >= 0x0a && 0 >= 0x0a))))) {
                            if (!msg.data.length) {
                                if (msg.value > 0) {
                                    emit Event_6e89d517(msg.data.length);
                                }
                            } else {
                                if (0x2079fb9a != msg.data[0] / 0x0100000000000000000000000000000000000000000000000000000000) {
                                    if (0x39125215 == msg.data[0] / 0x0100000000000000000000000000000000000000000000000000000000) {
                                        uint256 var_c = msg.data[0x04 + arg2];
                                        uint256 var_d = msg.data[0x04 + arg5];
                                    } else {
                                        uint256 var_c = msg.data[0x04 + arg1];
                                        if (var_g == 0x41) {
                                            address var_g = ecrecover(msg.data[0x04 + arg1], arg0, uint8(var_h), var_i, var_k);
                                            if (!memory[memory[0x40]]) {
                                                uint256 var_b = 0x20 + (0x20 + (0x20 + (0x20 + var_b)));
                                                if (!msg.data.length) {
                                                    if (msg.value > 0) {
                                                        emit Event_6e89d517(msg.sender, msg.value, 0x20 + (0x20 + (0x20 + var_b)) - var_b, msg.data.length);
                                                    }
                                                } else {
                                                    if (0x2079fb9a != msg.data[0] / 0x0100000000000000000000000000000000000000000000000000000000 && (0x39125215 != msg.data[0] / 0x0100000000000000000000000000000000000000000000000000000000 && var_g == 0x41)) {
                                                        address var_g = ecrecover(arg0, uint8(var_h), var_i, var_k);
                                                        if (!memory[memory[0x40]]) {
                                                            uint256 var_b = 0x20 + (0x20 + (0x20 + (0x20 + var_b)));
                                                            if (!msg.data.length) {
                                                                if (msg.value > 0) {
                                                                    emit Event_6e89d517(msg.sender, msg.value, 0x20 + (0x20 + (0x20 + var_b)) - var_b, msg.data.length);
                                                                }
                                                            } else {
                                                                if (0x2079fb9a != msg.data[0] / 0x0100000000000000000000000000000000000000000000000000000000 && (0x39125215 != msg.data[0] / 0x0100000000000000000000000000000000000000000000000000000000 && var_g == 0x41)) {
                                                                    if (!memory[memory[0x40]]) {
                                                                        uint256 var_b = 0x20 + (0x20 + (0x20 + (0x20 + var_b)));
                                                                        if (!msg.data.length) {
                                                                            if (msg.value > 0) {
                                                                                emit Event_6e89d517(msg.sender, msg.value, 0x20 + (0x20 + (0x20 + var_b)) - var_b, msg.data.length);
                                                                            }
                                                                        } else {
                                                                            if (0x2079fb9a != msg.data[0] / 0x0100000000000000000000000000000000000000000000000000000000) {
                                                                                if (0xa0b7967b == msg.data[0] / 0x0100000000000000000000000000000000000000000000000000000000) {
                                                                                    return 0x01;
                                                                                } else {
                                                                                    if (0xa68a76cc == msg.data[0] / 0x0100000000000000000000000000000000000000000000000000000000) {
                                                                                        uint256 var_g = this.code[0x0a2c:0x0a2c + 0x01c2];
                                                                                        assembly { addr := create(0, var_b, 0x01c2 + var_b - var_b) }
                                                                                        return address(240);
                                                                                    } else {
                                                                                        if (0xabe3219c == msg.data[0] / 0x0100000000000000000000000000000000000000000000000000000000) {
                                                                                            return store_b;
                                                                                        } else {
                                                                                            if (msg.value > 0) {
                                                                                                emit Event_6e89d517(msg.sender, msg.value, 0x20 + (0x20 + (0x20 + var_b)) - var_b, msg.data.length);
                                                                                            }
                                                                                        }
                                                                                    }
                                                                                }
                                                                            }
                                                                        }
                                                                    } else {
                                                                        return arg0;
                                                                    }
                                                                }
                                                            }
                                                        } else {
                                                            address var_m = address(var_g);
                                                            return var_m;
                                                        }
                                                    }
                                                }
                                            } else {
                                                return var_m;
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
    
    /// @custom:selector    0xa68a76cc
    /// @custom:signature   Unresolved_a68a76cc() public payable returns (address)
    function Unresolved_a68a76cc() public payable returns (address) {
        if (0 >= store_a) {
            assembly { addr := create(0, var_a, 0x01c2 + var_a - var_a) }
            return address(240);
        }
    }
    
    /// @custom:selector    0xabe3219c
    /// @custom:signature   Unresolved_abe3219c() public view returns (bool)
    function Unresolved_abe3219c() public view returns (bool) {
        return store_b;
    }
    
    /// @custom:selector    0xfc0f392d
    /// @custom:signature   Unresolved_fc0f392d() public payable
    function Unresolved_fc0f392d() public payable {
        if (0 >= store_a) {
            store_d = 0x01 | 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00 & store_d;
            emit Event_0909e8f7(msg.sender);
        }
    }
}
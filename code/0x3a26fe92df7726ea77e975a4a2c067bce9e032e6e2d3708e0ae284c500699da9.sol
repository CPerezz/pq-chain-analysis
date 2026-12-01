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
    bytes32 store_c; // storage slot: 0x03
    bytes32 store_e; // storage slot: 0x04
    bytes32 store_g; // storage slot: keccak256(memory[0:0x40])
    
    mapping(address => mapping(bytes32 => uint256)) storage_map_b; // storage slot: 0x00
    mapping(bytes32 => uint256) storage_map_f; // storage slot: 0x01
    mapping(address => uint256) storage_map_a; // storage slot: var_i
    mapping(address => uint256) storage_map_h; // storage slot: var_a
    mapping(address => uint256) storage_map_i; // storage slot: var_cp
    mapping(address => uint256) storage_map_j; // storage slot: var_bw
    
    event Event_dcbc1c05();
    event Order(address, uint256, address, uint256, uint256, uint256, address, uint8, bytes32, bytes32);
    event Trade(address, uint256, address, uint256, address, address);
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
    /// @custom:signature   Unresolved_0a19b14a(address arg0, address arg1, address arg2, uint256 arg3, uint256 arg4, uint256 arg5, address arg6, bool arg7, uint256 arg8, uint256 arg9, uint256 arg10, address arg11) public payable returns (uint256)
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
    function Unresolved_0a19b14a(address arg0, address arg1, address arg2, uint256 arg3, uint256 arg4, uint256 arg5, address arg6, bool arg7, uint256 arg8, uint256 arg9, uint256 arg10, address arg11) public payable returns (uint256) {
        if (msg.value <= 0 && msg.data.length) {
            if (0x2e1a7d4d == msg.data[0] / 0x0100000000000000000000000000000000000000000000000000000000) {
                if (msg.value <= 0) {
                    address var_i = var_i;
                    if (storage_map_a[var_i] >= arg0) {
                        address var_i = var_i;
                        storage_map_a[var_i] -= arg0;
                        payable(address(msg.sender)).transfer(arg0);
                        if (success) {
                            address var_i = var_i;
                            emit Withdraw(0, msg.sender, arg0, storage_map_a[var_i]);
                        }
                    }
                }
            } else {
                if (msg.value <= 0) {
                    (bool success, bytes memory ret0) = address(arg0).Unresolved_23b872dd{ gas: gasleft() - 0x61da, value: 0 }(msg.sender, address(this), arg1, var_r); // call
                    if (msg.data.length) {
                        if (0x2e1a7d4d == msg.data[0] / 0x0100000000000000000000000000000000000000000000000000000000) {
                            if (msg.value <= 0) {
                                address var_i = var_i;
                                if (storage_map_a[var_i] >= arg0) {
                                    address var_i = var_i;
                                    storage_map_a[var_i] -= arg0;
                                    payable(address(msg.sender)).transfer(arg0);
                                    if (success) {
                                        address var_i = var_i;
                                        emit Withdraw(0, msg.sender, arg0, storage_map_a[var_i]);
                                    }
                                }
                            }
                        } else {
                            if (msg.value <= 0) {
                                (bool success, bytes memory ret0) = address(arg0).Unresolved_23b872dd{ gas: gasleft() - 0x61da, value: 0 }(msg.sender, address(this), arg1, var_y); // call
                                if (msg.data.length) {
                                    if (0x2e1a7d4d == msg.data[0] / 0x0100000000000000000000000000000000000000000000000000000000) {
                                        if (msg.value <= 0) {
                                            address var_i = var_i;
                                            if (storage_map_a[var_i] >= arg0) {
                                                address var_i = var_i;
                                                storage_map_a[var_i] -= arg0;
                                                payable(address(msg.sender)).transfer(arg0);
                                                if (success) {
                                                    address var_i = var_i;
                                                    emit Withdraw(0, msg.sender, arg0, storage_map_a[var_i]);
                                                }
                                            }
                                        }
                                    } else {
                                        if (msg.value <= 0) {
                                            (bool success, bytes memory ret0) = address(arg0).Unresolved_23b872dd{ gas: gasleft() - 0x61da, value: 0 }(msg.sender, address(this), arg1, var_af); // call
                                            if (msg.data.length) {
                                                if (0x2e1a7d4d == msg.data[0] / 0x0100000000000000000000000000000000000000000000000000000000) {
                                                    if (msg.value <= 0) {
                                                        address var_i = var_i;
                                                        if (storage_map_a[var_i] >= arg0) {
                                                            address var_i = var_i;
                                                            storage_map_a[var_i] -= arg0;
                                                            payable(address(msg.sender)).transfer(arg0);
                                                            if (success) {
                                                                address var_i = var_i;
                                                                emit Withdraw(0, msg.sender, arg0, storage_map_a[var_i]);
                                                            }
                                                        }
                                                    }
                                                } else {
                                                    if (msg.value <= 0) {
                                                        (bool success, bytes memory ret0) = address(arg0).Unresolved_23b872dd{ gas: gasleft() - 0x61da, value: 0 }(msg.sender, address(this), arg1, var_am); // call
                                                        if (msg.data.length) {
                                                            if (0x2e1a7d4d == msg.data[0] / 0x0100000000000000000000000000000000000000000000000000000000) {
                                                                if (msg.value <= 0) {
                                                                    address var_i = var_i;
                                                                    if (storage_map_a[var_i] >= arg0) {
                                                                        address var_i = var_i;
                                                                        storage_map_a[var_i] -= arg0;
                                                                        payable(address(msg.sender)).transfer(arg0);
                                                                        if (success) {
                                                                            address var_i = var_i;
                                                                            emit Withdraw(0, msg.sender, arg0, storage_map_a[var_i]);
                                                                        }
                                                                    }
                                                                }
                                                            } else {
                                                                if (msg.value <= 0) {
                                                                    (bool success, bytes memory ret0) = address(arg0).Unresolved_23b872dd{ gas: gasleft() - 0x61da, value: 0 }(msg.sender, address(this), arg1, var_at); // call
                                                                    if (msg.data.length) {
                                                                        if (0x2e1a7d4d == msg.data[0] / 0x0100000000000000000000000000000000000000000000000000000000) {
                                                                            if (msg.value <= 0) {
                                                                                address var_i = var_i;
                                                                                if (storage_map_a[var_i] >= arg0) {
                                                                                    address var_i = var_i;
                                                                                    storage_map_a[var_i] -= arg0;
                                                                                    payable(address(msg.sender)).transfer(arg0);
                                                                                    if (success) {
                                                                                        address var_i = var_i;
                                                                                        emit Withdraw(0, msg.sender, arg0, storage_map_a[var_i]);
                                                                                    }
                                                                                }
                                                                            }
                                                                        } else {
                                                                            if (msg.value <= 0) {
                                                                                (bool success, bytes memory ret0) = address(arg0).Unresolved_23b872dd{ gas: gasleft() - 0x61da, value: 0 }(msg.sender, address(this), arg1, var_ba); // call
                                                                                if (msg.data.length) {
                                                                                    if (0x2e1a7d4d == msg.data[0] / 0x0100000000000000000000000000000000000000000000000000000000) {
                                                                                        if (msg.value <= 0) {
                                                                                            address var_i = var_i;
                                                                                            if (storage_map_a[var_i] >= arg0) {
                                                                                                address var_i = var_i;
                                                                                                storage_map_a[var_i] -= arg0;
                                                                                                payable(address(msg.sender)).transfer(arg0);
                                                                                                if (success) {
                                                                                                    address var_i = var_i;
                                                                                                    emit Withdraw(0, msg.sender, arg0, storage_map_a[var_i]);
                                                                                                }
                                                                                            }
                                                                                        }
                                                                                    } else {
                                                                                        if (msg.value <= 0) {
                                                                                            (bool success, bytes memory ret0) = address(arg0).Unresolved_23b872dd{ gas: gasleft() - 0x61da, value: 0 }(msg.sender, address(this), arg1, var_bh); // call
                                                                                            if (msg.data.length) {
                                                                                                if (0x2e1a7d4d == msg.data[0] / 0x0100000000000000000000000000000000000000000000000000000000) {
                                                                                                    if (msg.value <= 0) {
                                                                                                        address var_i = var_i;
                                                                                                        if (storage_map_a[var_i] >= arg0) {
                                                                                                            address var_i = var_i;
                                                                                                            storage_map_a[var_i] -= arg0;
                                                                                                            payable(address(msg.sender)).transfer(arg0);
                                                                                                            if (success) {
                                                                                                                address var_i = var_i;
                                                                                                                emit Withdraw(0, msg.sender, arg0, storage_map_a[var_i]);
                                                                                                            }
                                                                                                        }
                                                                                                    }
                                                                                                } else {
                                                                                                    if (msg.value <= 0) {
                                                                                                        (bool success, bytes memory ret0) = address(arg0).Unresolved_23b872dd{ gas: gasleft() - 0x61da, value: 0 }(msg.sender, address(this), arg1, var_bo); // call
                                                                                                        if (msg.data.length) {
                                                                                                            if (0x2e1a7d4d == msg.data[0] / 0x0100000000000000000000000000000000000000000000000000000000) {
                                                                                                                if (msg.value <= 0) {
                                                                                                                    address var_i = var_i;
                                                                                                                    if (storage_map_a[var_i] >= arg0) {
                                                                                                                        address var_i = var_i;
                                                                                                                        storage_map_a[var_i] -= arg0;
                                                                                                                        payable(address(msg.sender)).transfer(arg0);
                                                                                                                        if (success) {
                                                                                                                            address var_i = var_i;
                                                                                                                            emit Withdraw(0, msg.sender, arg0, storage_map_a[var_i]);
                                                                                                                        }
                                                                                                                    }
                                                                                                                }
                                                                                                            } else {
                                                                                                                if (msg.value <= 0) {
                                                                                                                    (bool success, bytes memory ret0) = address(arg0).Unresolved_23b872dd{ gas: gasleft() - 0x61da, value: 0 }(msg.sender, address(this), arg1, var_bv); // call
                                                                                                                    if (msg.data.length) {
                                                                                                                        if (0x2e1a7d4d == msg.data[0] / 0x0100000000000000000000000000000000000000000000000000000000) {
                                                                                                                            if (msg.value <= 0) {
                                                                                                                                address var_i = var_i;
                                                                                                                                if (storage_map_a[var_i] >= arg0) {
                                                                                                                                    address var_i = var_i;
                                                                                                                                    storage_map_a[var_i] -= arg0;
                                                                                                                                    payable(address(msg.sender)).transfer(arg0);
                                                                                                                                    if (success) {
                                                                                                                                        address var_i = var_i;
                                                                                                                                        emit Withdraw(0, msg.sender, arg0, storage_map_a[var_i]);
                                                                                                                                    }
                                                                                                                                }
                                                                                                                            }
                                                                                                                        } else {
                                                                                                                            if (msg.value <= 0) {
                                                                                                                                (bool success, bytes memory ret0) = address(arg0).Unresolved_23b872dd{ gas: gasleft() - 0x61da, value: 0 }(msg.sender, address(this), arg1, var_cc); // call
                                                                                                                                if (msg.data.length) {
                                                                                                                                    if (0x2e1a7d4d == msg.data[0] / 0x0100000000000000000000000000000000000000000000000000000000) {
                                                                                                                                        if (msg.value <= 0) {
                                                                                                                                            address var_i = var_i;
                                                                                                                                            if (storage_map_a[var_i] >= arg0) {
                                                                                                                                                address var_i = var_i;
                                                                                                                                                storage_map_a[var_i] -= arg0;
                                                                                                                                                payable(address(msg.sender)).transfer(arg0);
                                                                                                                                                if (success) {
                                                                                                                                                    address var_i = var_i;
                                                                                                                                                    emit Withdraw(0, msg.sender, arg0, storage_map_a[var_i]);
                                                                                                                                                }
                                                                                                                                            }
                                                                                                                                        }
                                                                                                                                    } else {
                                                                                                                                        if (msg.value <= 0) {
                                                                                                                                            (bool success, bytes memory ret0) = address(arg0).Unresolved_23b872dd{ gas: gasleft() - 0x61da, value: 0 }(msg.sender, address(this), arg1, var_cj); // call
                                                                                                                                            if (msg.data.length) {
                                                                                                                                                if (0x2e1a7d4d == msg.data[0] / 0x0100000000000000000000000000000000000000000000000000000000) {
                                                                                                                                                    if (msg.value <= 0) {
                                                                                                                                                        address var_i = var_i;
                                                                                                                                                        if (storage_map_a[var_i] >= arg0) {
                                                                                                                                                            address var_i = var_i;
                                                                                                                                                            storage_map_a[var_i] -= arg0;
                                                                                                                                                            payable(address(msg.sender)).transfer(arg0);
                                                                                                                                                            if (success) {
                                                                                                                                                                address var_i = var_i;
                                                                                                                                                                emit Withdraw(0, msg.sender, arg0, storage_map_a[var_i]);
                                                                                                                                                            }
                                                                                                                                                        }
                                                                                                                                                    }
                                                                                                                                                } else {
                                                                                                                                                    if (msg.value <= 0) {
                                                                                                                                                        (bool success, bytes memory ret0) = address(arg0).Unresolved_23b872dd{ gas: gasleft() - 0x61da, value: 0 }(msg.sender, address(this), arg1, var_cq); // call
                                                                                                                                                        if (msg.data.length) {
                                                                                                                                                            if (0x2e1a7d4d == msg.data[0] / 0x0100000000000000000000000000000000000000000000000000000000) {
                                                                                                                                                                if (msg.value <= 0) {
                                                                                                                                                                    address var_i = var_i;
                                                                                                                                                                    if (storage_map_a[var_i] >= arg0) {
                                                                                                                                                                        address var_i = var_i;
                                                                                                                                                                        storage_map_a[var_i] -= arg0;
                                                                                                                                                                        payable(address(msg.sender)).transfer(arg0);
                                                                                                                                                                        if (success) {
                                                                                                                                                                            address var_i = var_i;
                                                                                                                                                                            emit Withdraw(0, msg.sender, arg0, storage_map_a[var_i]);
                                                                                                                                                                        }
                                                                                                                                                                    }
                                                                                                                                                                }
                                                                                                                                                            } else {
                                                                                                                                                                if (msg.value <= 0) {
                                                                                                                                                                    (bool success, bytes memory ret0) = address(arg0).Unresolved_23b872dd{ gas: gasleft() - 0x61da, value: 0 }(msg.sender, address(this), arg1, var_cx); // call
                                                                                                                                                                    if (msg.data.length) {
                                                                                                                                                                        if (msg.data[0] / 0x0100000000000000000000000000000000000000000000000000000000 == 0x0a19b14a) {
                                                                                                                                                                            if (msg.value <= 0) {
                                                                                                                                                                                address var_h = ecrecover(0x01000000000000000000000000 * arg0, uint8(arg7), arg8, arg9);
                                                                                                                                                                                if (address(var_h) != arg6) {
                                                                                                                                                                                    if (address(var_h) == arg6) {
                                                                                                                                                                                        storage_map_b[arg0][msg.sender] -= arg10;
                                                                                                                                                                                        storage_map_b[arg0][arg6] += arg10 * (0x0de0b6b3a7640000 - store_c) / 0x0de0b6b3a7640000;
                                                                                                                                                                                        storage_map_b[arg0][unresolved_65e17c9d] += arg10 * store_c / 0x0de0b6b3a7640000;
                                                                                                                                                                                        storage_map_b[arg2][arg6] -= arg3 * arg10 / arg1;
                                                                                                                                                                                        storage_map_b[arg2][msg.sender] += (0x0de0b6b3a7640000 - store_e) * arg3 * arg10 / arg1 / 0x0de0b6b3a7640000;
                                                                                                                                                                                        storage_map_b[arg2][unresolved_65e17c9d] += store_e * arg3 * arg10 / arg1 / 0x0de0b6b3a7640000;
                                                                                                                                                                                        storage_map_f[var_h] += arg10;
                                                                                                                                                                                        emit Trade(arg0, arg10, arg2, arg3 * arg10 / arg1, arg6, msg.sender);
                                                                                                                                                                                    }
                                                                                                                                                                                } else {
                                                                                                                                                                                    if (block.number <= arg4) {
                                                                                                                                                                                        storage_map_b[arg0][msg.sender] -= arg10;
                                                                                                                                                                                        storage_map_b[arg0][arg6] += arg10 * (0x0de0b6b3a7640000 - store_c) / 0x0de0b6b3a7640000;
                                                                                                                                                                                        storage_map_b[arg0][unresolved_65e17c9d] += arg10 * store_c / 0x0de0b6b3a7640000;
                                                                                                                                                                                        storage_map_b[arg2][arg6] -= arg3 * arg10 / arg1;
                                                                                                                                                                                        storage_map_b[arg2][msg.sender] += (0x0de0b6b3a7640000 - store_e) * arg3 * arg10 / arg1 / 0x0de0b6b3a7640000;
                                                                                                                                                                                        storage_map_b[arg2][unresolved_65e17c9d] += store_e * arg3 * arg10 / arg1 / 0x0de0b6b3a7640000;
                                                                                                                                                                                        storage_map_f[var_h] += arg10;
                                                                                                                                                                                        emit Trade(arg0, arg10, arg2, arg3 * arg10 / arg1, arg6, msg.sender);
                                                                                                                                                                                    }
                                                                                                                                                                                }
                                                                                                                                                                            }
                                                                                                                                                                        } else {
                                                                                                                                                                            if (0x2e1a7d4d == msg.data[0] / 0x0100000000000000000000000000000000000000000000000000000000) {
                                                                                                                                                                                if (msg.value <= 0) {
                                                                                                                                                                                    address var_i = var_i;
                                                                                                                                                                                    if (storage_map_a[var_i] >= arg0) {
                                                                                                                                                                                        address var_i = var_i;
                                                                                                                                                                                        storage_map_a[var_i] -= arg0;
                                                                                                                                                                                        payable(address(msg.sender)).transfer(arg0);
                                                                                                                                                                                        if (success) {
                                                                                                                                                                                            address var_i = var_i;
                                                                                                                                                                                            emit Withdraw(0, msg.sender, arg0, storage_map_a[var_i]);
                                                                                                                                                                                        }
                                                                                                                                                                                    }
                                                                                                                                                                                }
                                                                                                                                                                            } else {
                                                                                                                                                                                if (0x338b5dea == msg.data[0] / 0x0100000000000000000000000000000000000000000000000000000000) {
                                                                                                                                                                                    if (msg.value > 0 && msg.value <= 0) {
                                                                                                                                                                                        (bool success, bytes memory ret0) = address(arg0).Unresolved_23b872dd{ gas: gasleft() - 0x61da, value: 0 }(msg.sender, address(this), arg1, var_dl); // call
                                                                                                                                                                                        if (success && var_h) {
                                                                                                                                                                                            storage_map_b[arg0][msg.sender] += arg1;
                                                                                                                                                                                            emit Event_dcbc1c05(arg0, msg.sender, arg1, arg1 + storage_map_b[arg0][msg.sender]);
                                                                                                                                                                                        }
                                                                                                                                                                                    }
                                                                                                                                                                                } else {
                                                                                                                                                                                    if (0x57786394 == msg.data[0] / 0x0100000000000000000000000000000000000000000000000000000000) {
                                                                                                                                                                                        return store_c;
                                                                                                                                                                                    } else {
                                                                                                                                                                                        if (0x65e17c9d == msg.data[0] / 0x0100000000000000000000000000000000000000000000000000000000) {
                                                                                                                                                                                            return unresolved_65e17c9d;
                                                                                                                                                                                        } else {
                                                                                                                                                                                            if (0x6c86888b == msg.data[0] / 0x0100000000000000000000000000000000000000000000000000000000) {
                                                                                                                                                                                                if (storage_map_b[arg0][arg11] >= arg10) {
                                                                                                                                                                                                    return 0x01;
                                                                                                                                                                                                } else {
                                                                                                                                                                                                    return 0;
                                                                                                                                                                                                }
                                                                                                                                                                                            } else {
                                                                                                                                                                                                if (0x93f0bb51 == msg.data[0] / 0x0100000000000000000000000000000000000000000000000000000000) {
                                                                                                                                                                                                    if (msg.value <= 0) {
                                                                                                                                                                                                        emit Order(arg0, arg1, arg2, arg3, arg4, arg5, msg.sender, uint8(arg6), arg7, arg8);
                                                                                                                                                                                                    }
                                                                                                                                                                                                } else {
                                                                                                                                                                                                    if (0x9e281a98 == msg.data[0] / 0x0100000000000000000000000000000000000000000000000000000000) {
                                                                                                                                                                                                        if (msg.value > 0 && (msg.value <= 0 && storage_map_b[arg0][msg.sender] >= arg1)) {
                                                                                                                                                                                                            storage_map_b[arg0][msg.sender] -= arg1;
                                                                                                                                                                                                            (bool success, bytes memory ret0) = address(arg0).Unresolved_a9059cbb{ gas: gasleft() - 0x61da, value: 0 }(msg.sender, arg1, arg1); // call
                                                                                                                                                                                                            if (success && var_h) {
                                                                                                                                                                                                                emit Withdraw(arg0, msg.sender, arg1, storage_map_b[arg0][msg.sender]);
                                                                                                                                                                                                            }
                                                                                                                                                                                                        }
                                                                                                                                                                                                    } else {
                                                                                                                                                                                                        if (0xc281309e == msg.data[0] / 0x0100000000000000000000000000000000000000000000000000000000) {
                                                                                                                                                                                                            return store_e;
                                                                                                                                                                                                        } else {
                                                                                                                                                                                                            if (0xd0e30db0 == msg.data[0] / 0x0100000000000000000000000000000000000000000000000000000000) {
                                                                                                                                                                                                                address var_i = var_i;
                                                                                                                                                                                                                storage_map_a[var_i] += msg.value;
                                                                                                                                                                                                                emit Event_dcbc1c05(0, msg.sender, msg.value, msg.value + storage_map_a[var_i]);
                                                                                                                                                                                                            } else {
                                                                                                                                                                                                                if (0xf7888aec == msg.data[0] / 0x0100000000000000000000000000000000000000000000000000000000) {
                                                                                                                                                                                                                    return storage_map_b[arg0][arg1];
                                                                                                                                                                                                                } else {
                                                                                                                                                                                                                    if (0xfb6e155f == msg.data[0] / 0x0100000000000000000000000000000000000000000000000000000000 && memory[memory[0x40]]) {
                                                                                                                                                                                                                        address var_h = ecrecover(0x01000000000000000000000000 * arg0, uint8(arg7), arg8, arg9);
                                                                                                                                                                                                                        if (memory[memory[0x40]]) {
                                                                                                                                                                                                                            if (address(var_h) != arg6) {
                                                                                                                                                                                                                                if (address(var_h) == arg6) {
                                                                                                                                                                                                                                    if (arg1 - storage_map_b[arg2][arg6] >= arg1 * storage_map_b[arg2][arg6] / arg3) {
                                                                                                                                                                                                                                        return arg1 * storage_map_b[arg2][arg6] / arg3;
                                                                                                                                                                                                                                    } else {
                                                                                                                                                                                                                                        return arg1 - storage_map_b[arg2][arg6];
                                                                                                                                                                                                                                    }
                                                                                                                                                                                                                                } else {
                                                                                                                                                                                                                                    return 0;
                                                                                                                                                                                                                                }
                                                                                                                                                                                                                            } else {
                                                                                                                                                                                                                                return 0;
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
    }
    
    /// @custom:selector    0x2e1a7d4d
    /// @custom:signature   Unresolved_2e1a7d4d(uint256 arg0) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_2e1a7d4d(uint256 arg0) public payable {
        if (msg.value <= 0) {
            address var_a = var_a;
            if (storage_map_h[var_a] >= arg0) {
                address var_a = var_a;
                storage_map_h[var_a] -= arg0;
                payable(address(msg.sender)).transfer(arg0);
                if (success) {
                    address var_a = var_a;
                    emit Withdraw(0, msg.sender, arg0, storage_map_h[var_a]);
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
        if (msg.value <= 0) {
            (bool success, bytes memory ret0) = address(arg0).Unresolved_23b872dd{ gas: gasleft() - 0x61da, value: 0 }(msg.sender); // call
            if (msg.data.length && (msg.value <= 0 && msg.data.length && (msg.value <= 0 && msg.data.length && (msg.value <= 0 && msg.data.length && (msg.value <= 0 && msg.data.length && (msg.value <= 0 && msg.data.length && (msg.value <= 0 && msg.data.length && (msg.value <= 0 && msg.data.length && (msg.value <= 0 && msg.data.length && (msg.value <= 0 && msg.data.length && (msg.value <= 0 && msg.data.length && (msg.value <= 0 && msg.data.length && msg.value <= 0)))))))))))) {
                bytes var_l = sha256(0x01000000000000000000000000 * arg0);
                if (msg.data.length && msg.value <= 0) {
                    payable(address(0x02)).transfer(0);
                    if (msg.data.length) {
                        if (msg.data[0] / 0x0100000000000000000000000000000000000000000000000000000000 == 0x0a19b14a) {
                            if (msg.value <= 0) {
                                payable(address(0x02)).transfer(0);
                                if (memory[memory[0x40]]) {
                                    payable(address(0x01)).transfer(0);
                                    if (memory[memory[0x40]]) {
                                        if (address(var_l) != address(arg6)) {
                                            if (address(var_l) == address(arg6)) {
                                                storage_map_b[arg0][msg.sender] -= arg10;
                                                storage_map_b[arg0][address(arg6)] += arg10 * (0x0de0b6b3a7640000 - store_c) / 0x0de0b6b3a7640000;
                                                storage_map_b[arg0][unresolved_65e17c9d] += arg10 * store_c / 0x0de0b6b3a7640000;
                                                storage_map_b[arg2][address(arg6)] -= arg3 * arg10 / arg1;
                                                storage_map_b[arg2][msg.sender] += (0x0de0b6b3a7640000 - store_e) * arg3 * arg10 / arg1 / 0x0de0b6b3a7640000;
                                                storage_map_b[arg2][unresolved_65e17c9d] += store_e * arg3 * arg10 / arg1 / 0x0de0b6b3a7640000;
                                                storage_map_f[var_l] += arg10;
                                                emit Trade();
                                            }
                                        } else {
                                            if (block.number <= arg4) {
                                                storage_map_b[arg0][msg.sender] -= arg10;
                                                storage_map_b[arg0][address(arg6)] += arg10 * (0x0de0b6b3a7640000 - store_c) / 0x0de0b6b3a7640000;
                                                storage_map_b[arg0][unresolved_65e17c9d] += arg10 * store_c / 0x0de0b6b3a7640000;
                                                storage_map_b[arg2][address(arg6)] -= arg3 * arg10 / arg1;
                                                storage_map_b[arg2][msg.sender] += (0x0de0b6b3a7640000 - store_e) * arg3 * arg10 / arg1 / 0x0de0b6b3a7640000;
                                                storage_map_b[arg2][unresolved_65e17c9d] += store_e * arg3 * arg10 / arg1 / 0x0de0b6b3a7640000;
                                                storage_map_f[var_l] += arg10;
                                                emit Trade();
                                            }
                                        }
                                    }
                                }
                            }
                        } else {
                            if (0x2e1a7d4d == msg.data[0] / 0x0100000000000000000000000000000000000000000000000000000000) {
                                if (msg.value <= 0) {
                                    address var_cp = var_cp;
                                    if (storage_map_i[var_cp] >= arg0) {
                                        address var_cp = var_cp;
                                        storage_map_i[var_cp] -= arg0;
                                        payable(address(msg.sender)).transfer(arg0);
                                        if (success) {
                                            address var_cp = var_cp;
                                            emit Withdraw();
                                        }
                                    }
                                }
                            } else {
                                if (0x338b5dea == msg.data[0] / 0x0100000000000000000000000000000000000000000000000000000000) {
                                    if (msg.value > 0 && msg.value <= 0) {
                                        payable(address(arg0)).transfer(0);
                                        if (var_l) {
                                            storage_map_b[arg0][msg.sender] += arg1;
                                            emit Event_dcbc1c05();
                                        }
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
                                                    if (0x9e281a98 == msg.data[0] / 0x0100000000000000000000000000000000000000000000000000000000) {
                                                        if (msg.value > 0 && (msg.value <= 0 && storage_map_b[arg0][msg.sender] >= arg1)) {
                                                            storage_map_b[arg0][msg.sender] -= arg1;
                                                            payable(address(arg0)).transfer(0);
                                                            if (var_l) {
                                                                emit Withdraw();
                                                            }
                                                        }
                                                    } else {
                                                        if (0xc281309e == msg.data[0] / 0x0100000000000000000000000000000000000000000000000000000000) {
                                                            return ;
                                                        } else {
                                                            if (0xd0e30db0 == msg.data[0] / 0x0100000000000000000000000000000000000000000000000000000000) {
                                                                address var_cp = var_cp;
                                                                storage_map_i[var_cp] += msg.value;
                                                                emit Event_dcbc1c05();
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
    
    /// @custom:selector    0x57786394
    /// @custom:signature   Unresolved_57786394() public view returns (uint256)
    function Unresolved_57786394() public view returns (uint256) {
        return store_c;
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
        if (storage_map_b[arg0][arg11] < arg10) {
            if (storage_map_b[arg0][arg11] >= arg10) {
                return true;
            } else {
                return false;
            }
        } else {
            uint256 var_c = 0x01000000000000000000000000 * arg0;
            uint256 var_e = 0x01000000000000000000000000 * arg2;
            if (!memory[memory[0x40]]) {
                if (msg.data.length && (msg.value <= 0 && msg.data.length && (msg.value <= 0 && msg.data.length && (msg.value <= 0 && msg.data.length && (msg.value <= 0 && msg.data.length && (msg.value <= 0 && msg.data.length && (msg.value <= 0 && msg.data.length && (msg.value <= 0 && msg.data.length && (msg.value <= 0 && msg.data.length && (msg.value <= 0 && msg.data.length && msg.value <= 0)))))))))) {
                    bytes var_j = sha256(var_c);
                    if (!memory[memory[0x40]]) {
                        if (msg.data.length) {
                            if (0x2e1a7d4d == msg.data[0] / 0x0100000000000000000000000000000000000000000000000000000000) {
                                if (msg.value <= 0) {
                                    address var_a = var_a;
                                    if (storage_map_h[var_a] >= arg0) {
                                        address var_a = var_a;
                                        storage_map_h[var_a] -= arg0;
                                        payable(address(msg.sender)).transfer(arg0);
                                        if (success) {
                                            address var_a = var_a;
                                            emit Withdraw(0, msg.sender, arg0, storage_map_h[var_a]);
                                        }
                                    }
                                }
                            } else {
                                if (msg.value <= 0) {
                                    (bool success, bytes memory ret0) = address(arg0).Unresolved_23b872dd{ gas: gasleft() - 0x61da, value: 0 }(msg.sender, address(this), arg1, var_bz); // call
                                    if (msg.data.length) {
                                        if (0x2e1a7d4d == msg.data[0] / 0x0100000000000000000000000000000000000000000000000000000000) {
                                            if (msg.value <= 0) {
                                                address var_a = var_a;
                                                if (storage_map_h[var_a] >= arg0) {
                                                    address var_a = var_a;
                                                    storage_map_h[var_a] -= arg0;
                                                    payable(address(msg.sender)).transfer(arg0);
                                                    if (success) {
                                                        address var_a = var_a;
                                                        emit Withdraw(0, msg.sender, arg0, storage_map_h[var_a]);
                                                    }
                                                }
                                            }
                                        } else {
                                            if (msg.value <= 0) {
                                                (bool success, bytes memory ret0) = address(arg0).Unresolved_23b872dd{ gas: gasleft() - 0x61da, value: 0 }(msg.sender, address(this), arg1, var_cg); // call
                                                if (msg.data.length) {
                                                    if (0x2e1a7d4d == msg.data[0] / 0x0100000000000000000000000000000000000000000000000000000000) {
                                                        if (msg.value <= 0) {
                                                            address var_a = var_a;
                                                            if (storage_map_h[var_a] >= arg0) {
                                                                address var_a = var_a;
                                                                storage_map_h[var_a] -= arg0;
                                                                payable(address(msg.sender)).transfer(arg0);
                                                                if (success) {
                                                                    address var_a = var_a;
                                                                    emit Withdraw(msg.sender, address(this), arg1, 0);
                                                                }
                                                            }
                                                        }
                                                    } else {
                                                        if (msg.value > 0 && msg.value <= 0) {
                                                            (bool success, bytes memory ret0) = address(arg0).Unresolved_00000000{ gas: gasleft() - 0x61da, value: 0 }(msg.sender, address(this), arg1, var_cn); // call
                                                            if (!success) {
                                                                if (msg.data.length) {
                                                                    if (0x57786394 == msg.data[0] / 0x0100000000000000000000000000000000000000000000000000000000) {
                                                                        return msg.sender;
                                                                    } else {
                                                                        if (0x65e17c9d == msg.data[0] / 0x0100000000000000000000000000000000000000000000000000000000) {
                                                                            return msg.sender;
                                                                        } else {
                                                                            if (0xc281309e == msg.data[0] / 0x0100000000000000000000000000000000000000000000000000000000) {
                                                                                return msg.sender;
                                                                            } else {
                                                                                if (0xd0e30db0 == msg.data[0] / 0x0100000000000000000000000000000000000000000000000000000000) {
                                                                                    address var_a = var_a;
                                                                                    storage_map_h[var_a] += msg.value;
                                                                                    emit Event_dcbc1c05(msg.sender, address(this), arg1, 0x23b872dd00000000000000000000000000000000000000000000000000000000);
                                                                                } else {
                                                                                    if (0xf7888aec == msg.data[0] / 0x0100000000000000000000000000000000000000000000000000000000) {
                                                                                        return msg.sender;
                                                                                    }
                                                                                }
                                                                            }
                                                                        }
                                                                    }
                                                                }
                                                            } else {
                                                                if (var_j) {
                                                                    storage_map_b[arg0][msg.sender] += arg1;
                                                                    emit Event_dcbc1c05(msg.sender, address(this), arg1, arg0);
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
                        address var_j = ecrecover(var_c, var_cw, arg8, arg9);
                        if (address(var_j) != arg6) {
                            if (address(var_j) == arg6) {
                                storage_map_b[arg0][msg.sender] -= arg10;
                                storage_map_b[arg0][arg6] += arg10 * (0x0de0b6b3a7640000 - store_c) / 0x0de0b6b3a7640000;
                                storage_map_b[arg0][unresolved_65e17c9d] += arg10 * store_c / 0x0de0b6b3a7640000;
                                storage_map_b[arg2][arg6] -= arg3 * arg10 / arg1;
                                storage_map_b[arg2][msg.sender] += (0x0de0b6b3a7640000 - store_e) * arg3 * arg10 / arg1 / 0x0de0b6b3a7640000;
                                storage_map_b[arg2][unresolved_65e17c9d] += store_e * arg3 * arg10 / arg1 / 0x0de0b6b3a7640000;
                                storage_map_f[var_j] += arg10;
                                emit Trade(arg0, arg10, arg2, arg3 * arg10 / arg1, arg6, msg.sender);
                            }
                        } else {
                            if (block.number <= arg4) {
                                storage_map_b[arg0][msg.sender] -= arg10;
                                storage_map_b[arg0][arg6] += arg10 * (0x0de0b6b3a7640000 - store_c) / 0x0de0b6b3a7640000;
                                storage_map_b[arg0][unresolved_65e17c9d] += arg10 * store_c / 0x0de0b6b3a7640000;
                                storage_map_b[arg2][arg6] -= arg3 * arg10 / arg1;
                                storage_map_b[arg2][msg.sender] += (0x0de0b6b3a7640000 - store_e) * arg3 * arg10 / arg1 / 0x0de0b6b3a7640000;
                                storage_map_b[arg2][unresolved_65e17c9d] += store_e * arg3 * arg10 / arg1 / 0x0de0b6b3a7640000;
                                storage_map_f[var_j] += arg10;
                                emit Trade(arg0, arg10, arg2, arg3 * arg10 / arg1, arg6, msg.sender);
                            }
                        }
                    }
                }
            } else {
                address var_j = ecrecover(var_c, uint8(arg7), arg8, arg9);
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
        if (msg.value <= 0 && storage_map_b[arg0][msg.sender] >= arg1) {
            storage_map_b[arg0][msg.sender] -= arg1;
            (bool success, bytes memory ret0) = address(arg0).Unresolved_a9059cbb{ gas: gasleft() - 0x61da, value: 0 }(msg.sender); // call
            if (msg.data.length && (msg.value <= 0 && msg.data.length && (msg.value <= 0 && msg.data.length && (msg.value <= 0 && msg.data.length && (msg.value <= 0 && msg.data.length && (msg.value <= 0 && msg.data.length && (msg.value <= 0 && msg.data.length && (msg.value <= 0 && msg.data.length && (msg.value <= 0 && msg.data.length && (msg.value <= 0 && msg.data.length && (msg.value <= 0 && msg.data.length && (msg.value <= 0 && msg.data.length && msg.value <= 0)))))))))))) {
                bytes var_m = sha256(0x01000000000000000000000000 * arg0);
                if (msg.data.length && msg.value <= 0) {
                    payable(address(0x02)).transfer(0);
                    if (msg.data.length) {
                        if (msg.data[0] / 0x0100000000000000000000000000000000000000000000000000000000 == 0x0a19b14a) {
                            if (msg.value <= 0) {
                                payable(address(0x02)).transfer(0);
                                if (memory[memory[0x40]]) {
                                    payable(address(0x01)).transfer(0);
                                    if (memory[memory[0x40]]) {
                                        if (address(var_m) != address(arg6)) {
                                            if (address(var_m) == address(arg6)) {
                                                storage_map_b[arg0][msg.sender] -= arg10;
                                                storage_map_b[arg0][address(arg6)] += arg10 * (0x0de0b6b3a7640000 - store_c) / 0x0de0b6b3a7640000;
                                                storage_map_b[arg0][unresolved_65e17c9d] += arg10 * store_c / 0x0de0b6b3a7640000;
                                                storage_map_b[arg2][address(arg6)] -= arg3 * arg10 / arg1;
                                                storage_map_b[arg2][msg.sender] += (0x0de0b6b3a7640000 - store_e) * arg3 * arg10 / arg1 / 0x0de0b6b3a7640000;
                                                storage_map_b[arg2][unresolved_65e17c9d] += store_e * arg3 * arg10 / arg1 / 0x0de0b6b3a7640000;
                                                storage_map_f[var_m] += arg10;
                                                emit Trade();
                                            }
                                        } else {
                                            if (block.number <= arg4) {
                                                storage_map_b[arg0][msg.sender] -= arg10;
                                                storage_map_b[arg0][address(arg6)] += arg10 * (0x0de0b6b3a7640000 - store_c) / 0x0de0b6b3a7640000;
                                                storage_map_b[arg0][unresolved_65e17c9d] += arg10 * store_c / 0x0de0b6b3a7640000;
                                                storage_map_b[arg2][address(arg6)] -= arg3 * arg10 / arg1;
                                                storage_map_b[arg2][msg.sender] += (0x0de0b6b3a7640000 - store_e) * arg3 * arg10 / arg1 / 0x0de0b6b3a7640000;
                                                storage_map_b[arg2][unresolved_65e17c9d] += store_e * arg3 * arg10 / arg1 / 0x0de0b6b3a7640000;
                                                storage_map_f[var_m] += arg10;
                                                emit Trade();
                                            }
                                        }
                                    }
                                }
                            }
                        } else {
                            if (0x2e1a7d4d == msg.data[0] / 0x0100000000000000000000000000000000000000000000000000000000) {
                                if (msg.value <= 0) {
                                    address var_a = var_a;
                                    if (storage_map_h[var_a] >= arg0) {
                                        address var_a = var_a;
                                        storage_map_h[var_a] -= arg0;
                                        payable(address(msg.sender)).transfer(arg0);
                                        if (success) {
                                            address var_a = var_a;
                                            emit Withdraw();
                                        }
                                    }
                                }
                            } else {
                                if (0x338b5dea == msg.data[0] / 0x0100000000000000000000000000000000000000000000000000000000) {
                                    if (msg.value > 0 && msg.value <= 0) {
                                        payable(address(arg0)).transfer(0);
                                        if (var_m) {
                                            storage_map_b[arg0][msg.sender] += arg1;
                                            emit Event_dcbc1c05();
                                        }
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
                                                    if (0x9e281a98 == msg.data[0] / 0x0100000000000000000000000000000000000000000000000000000000) {
                                                        if (msg.value > 0 && (msg.value <= 0 && storage_map_b[arg0][msg.sender] >= arg1)) {
                                                            storage_map_b[arg0][msg.sender] -= arg1;
                                                            payable(address(arg0)).transfer(0);
                                                            if (var_m) {
                                                                emit Withdraw();
                                                            }
                                                        }
                                                    } else {
                                                        if (0xc281309e == msg.data[0] / 0x0100000000000000000000000000000000000000000000000000000000) {
                                                            return ;
                                                        } else {
                                                            if (0xd0e30db0 == msg.data[0] / 0x0100000000000000000000000000000000000000000000000000000000) {
                                                                address var_a = var_a;
                                                                storage_map_h[var_a] += msg.value;
                                                                emit Event_dcbc1c05();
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
    
    /// @custom:selector    0xc281309e
    /// @custom:signature   Unresolved_c281309e() public view returns (uint256)
    function Unresolved_c281309e() public view returns (uint256) {
        return store_e;
    }
    
    /// @custom:selector    0xd0e30db0
    /// @custom:signature   Unresolved_d0e30db0() public payable
    function Unresolved_d0e30db0() public payable {
        address var_a = var_a;
        storage_map_h[var_a] += msg.value;
        uint256 var_f = storage_map_h[var_a];
        emit Event_dcbc1c05(0, msg.sender, msg.value, msg.value + var_f);
    }
    
    /// @custom:selector    0xf7888aec
    /// @custom:signature   Unresolved_f7888aec(address arg0, address arg1) public view returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_f7888aec(address arg0, address arg1) public view returns (uint256) {
        var_c = storage_map_b[arg0][arg1];
        return var_c;
    }
    
    /// @custom:selector    0xfb6e155f
    /// @custom:signature   Unresolved_fb6e155f(address arg0, address arg1, address arg2, uint256 arg3, uint256 arg4, uint256 arg5, address arg6, bool arg7, uint256 arg8, uint256 arg9, uint256 arg10) public payable returns (uint256)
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
    function Unresolved_fb6e155f(address arg0, address arg1, address arg2, uint256 arg3, uint256 arg4, uint256 arg5, address arg6, bool arg7, uint256 arg8, uint256 arg9, uint256 arg10) public payable returns (uint256) {
        uint256 var_a = 0x01000000000000000000000000 * arg0;
        uint256 var_c = 0x01000000000000000000000000 * arg2;
        if (!memory[memory[0x40]]) {
            if (msg.data.length && (msg.value <= 0 && msg.data.length && (msg.value <= 0 && msg.data.length && (msg.value <= 0 && msg.data.length && (msg.value <= 0 && msg.data.length && (msg.value <= 0 && msg.data.length && (msg.value <= 0 && msg.data.length && (msg.value <= 0 && msg.data.length && (msg.value <= 0 && msg.data.length && (msg.value <= 0 && msg.data.length && (msg.value <= 0 && msg.data.length && msg.value <= 0))))))))))) {
                bytes var_h = sha256(var_a);
                if (!memory[memory[0x40]]) {
                    if (msg.data.length) {
                        if (0x2e1a7d4d == msg.data[0] / 0x0100000000000000000000000000000000000000000000000000000000) {
                            if (msg.value <= 0) {
                                address var_bw = var_bw;
                                if (storage_map_j[var_bw] >= arg0) {
                                    address var_bw = var_bw;
                                    storage_map_j[var_bw] -= arg0;
                                    payable(address(msg.sender)).transfer(arg0);
                                    if (success) {
                                        address var_bw = var_bw;
                                        emit Withdraw(arg4, arg5, 0, msg.sender);
                                    }
                                }
                            }
                        } else {
                            if (msg.value <= 0) {
                                (bool success, bytes memory ret0) = address(arg0).Unresolved_00000000{ gas: gasleft() - 0x61da, value: 0 }(msg.sender, address(this), arg1, var_cf); // call
                                if (msg.data.length) {
                                    if (0x2e1a7d4d == msg.data[0] / 0x0100000000000000000000000000000000000000000000000000000000) {
                                        if (msg.value <= 0) {
                                            address var_bw = var_bw;
                                            if (storage_map_j[var_bw] >= arg0) {
                                                address var_bw = var_bw;
                                                storage_map_j[var_bw] -= arg0;
                                                payable(address(msg.sender)).transfer(arg0);
                                                if (success) {
                                                    address var_bw = var_bw;
                                                    emit Withdraw(arg4, arg5, 0x23b872dd00000000000000000000000000000000000000000000000000000000, msg.sender);
                                                }
                                            }
                                        }
                                    } else {
                                        if (msg.value <= 0) {
                                            (bool success, bytes memory ret0) = address(arg0).Unresolved_00000000{ gas: gasleft() - 0x61da, value: 0 }(msg.sender, address(this), arg1, var_cm); // call
                                            if (msg.data.length) {
                                                if (0x2e1a7d4d == msg.data[0] / 0x0100000000000000000000000000000000000000000000000000000000) {
                                                    if (msg.value <= 0) {
                                                        address var_bw = var_bw;
                                                        if (storage_map_j[var_bw] >= arg0) {
                                                            address var_bw = var_bw;
                                                            storage_map_j[var_bw] -= arg0;
                                                            payable(address(msg.sender)).transfer(arg0);
                                                            if (success) {
                                                                address var_bw = var_bw;
                                                                emit Withdraw(arg4, arg5, 0x23b872dd00000000000000000000000000000000000000000000000000000000, msg.sender);
                                                            }
                                                        }
                                                    }
                                                } else {
                                                    if (0x338b5dea == msg.data[0] / 0x0100000000000000000000000000000000000000000000000000000000) {
                                                        if (msg.value > 0 && msg.value <= 0) {
                                                            (bool success, bytes memory ret0) = address(arg0).Unresolved_00000000{ gas: gasleft() - 0x61da, value: 0 }(msg.sender, address(this), arg1, var_ct); // call
                                                            if (success && var_h) {
                                                                storage_map_b[arg0][msg.sender] += arg1;
                                                                emit Event_dcbc1c05(arg4, arg5, 0x23b872dd00000000000000000000000000000000000000000000000000000000, msg.sender);
                                                            }
                                                        }
                                                    } else {
                                                        if (0x57786394 == msg.data[0] / 0x0100000000000000000000000000000000000000000000000000000000) {
                                                            return arg4;
                                                        } else {
                                                            if (0x65e17c9d == msg.data[0] / 0x0100000000000000000000000000000000000000000000000000000000) {
                                                                return arg4;
                                                            } else {
                                                                if (0x93f0bb51 == msg.data[0] / 0x0100000000000000000000000000000000000000000000000000000000) {
                                                                    if (msg.value <= 0) {
                                                                        emit Order(arg4, arg5, 0x23b872dd00000000000000000000000000000000000000000000000000000000, msg.sender, arg0, store_g);
                                                                    }
                                                                } else {
                                                                    if (0x9e281a98 == msg.data[0] / 0x0100000000000000000000000000000000000000000000000000000000) {
                                                                        if (msg.value > 0 && (msg.value <= 0 && storage_map_b[arg0][msg.sender] >= arg1)) {
                                                                            storage_map_b[arg0][msg.sender] -= arg1;
                                                                            (bool success, bytes memory ret0) = address(arg0).Unresolved_00000000{ gas: gasleft() - 0x61da, value: 0 }(msg.sender, arg1, arg1); // call
                                                                            if (success && var_h) {
                                                                                emit Withdraw(arg4, arg5, 0x23b872dd00000000000000000000000000000000000000000000000000000000, msg.sender);
                                                                            }
                                                                        }
                                                                    } else {
                                                                        if (0xc281309e == msg.data[0] / 0x0100000000000000000000000000000000000000000000000000000000) {
                                                                            return arg4;
                                                                        } else {
                                                                            if (0xd0e30db0 == msg.data[0] / 0x0100000000000000000000000000000000000000000000000000000000) {
                                                                                address var_bw = var_bw;
                                                                                storage_map_j[var_bw] += msg.value;
                                                                                emit Event_dcbc1c05(arg4, arg5, 0x23b872dd00000000000000000000000000000000000000000000000000000000, msg.sender);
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
                } else {
                    address var_h = ecrecover(var_a, var_df, arg8, arg9);
                    if (address(var_h) != arg6) {
                        if (address(var_h) == arg6) {
                            storage_map_b[arg0][msg.sender] -= arg10;
                            storage_map_b[arg0][arg6] += arg10 * (0x0de0b6b3a7640000 - store_c) / 0x0de0b6b3a7640000;
                            storage_map_b[arg0][unresolved_65e17c9d] += arg10 * store_c / 0x0de0b6b3a7640000;
                            storage_map_b[arg2][arg6] -= arg3 * arg10 / arg1;
                            storage_map_b[arg2][msg.sender] += (0x0de0b6b3a7640000 - store_e) * arg3 * arg10 / arg1 / 0x0de0b6b3a7640000;
                            storage_map_b[arg2][unresolved_65e17c9d] += store_e * arg3 * arg10 / arg1 / 0x0de0b6b3a7640000;
                            storage_map_f[var_h] += arg10;
                            emit Trade(arg0, arg10, arg2, arg3 * arg10 / arg1, arg6, msg.sender);
                        }
                    } else {
                        if (block.number <= arg4) {
                            storage_map_b[arg0][msg.sender] -= arg10;
                            storage_map_b[arg0][arg6] += arg10 * (0x0de0b6b3a7640000 - store_c) / 0x0de0b6b3a7640000;
                            storage_map_b[arg0][unresolved_65e17c9d] += arg10 * store_c / 0x0de0b6b3a7640000;
                            storage_map_b[arg2][arg6] -= arg3 * arg10 / arg1;
                            storage_map_b[arg2][msg.sender] += (0x0de0b6b3a7640000 - store_e) * arg3 * arg10 / arg1 / 0x0de0b6b3a7640000;
                            storage_map_b[arg2][unresolved_65e17c9d] += store_e * arg3 * arg10 / arg1 / 0x0de0b6b3a7640000;
                            storage_map_f[var_h] += arg10;
                            emit Trade(arg0, arg10, arg2, arg3 * arg10 / arg1, arg6, msg.sender);
                        }
                    }
                }
            }
        } else {
            address var_h = ecrecover(var_a, uint8(arg7), arg8, arg9);
            if (address(var_h) != arg6) {
                if (address(var_h) == arg6) {
                    if (arg1 - storage_map_b[arg2][arg6] >= arg1 * storage_map_b[arg2][arg6] / arg3) {
                        return arg1 * storage_map_b[arg2][arg6] / arg3;
                    } else {
                        return arg1 - storage_map_b[arg2][arg6];
                    }
                } else {
                    return 0;
                }
            } else {
                return 0;
            }
        }
    }
}
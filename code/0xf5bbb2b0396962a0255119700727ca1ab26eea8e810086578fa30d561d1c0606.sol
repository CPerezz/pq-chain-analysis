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
    address store_h; // storage slot: 0x00
    bytes32 store_j; // storage slot: 0x00
    bytes32 store_i; // storage slot: 0x01
    uint256[] store_k; // storage slot: 0x02
    address public unresolved_8da5cb5b; // storage slot: 0x05
    bytes32 store_q; // storage slot: 0x05
    uint256 public generatedBytes; // storage slot: 0x06
    uint256 public maxBet; // storage slot: 0x07
    uint256 public unresolved_9619367d; // storage slot: 0x08
    uint256 public oraclizeFee; // storage slot: 0x09
    uint256 public unresolved_a10132ad; // storage slot: 0x0a
    uint256 public incrementFee; // storage slot: 0x0b
    uint256 public incrementDivisor; // storage slot: 0x0c
    uint256 public baseComparable; // storage slot: 0x0d
    
    mapping(uint256 => bytes32) storage_map_m; // storage slot: 0x03
    mapping(uint256 => bytes32) storage_map_n; // storage slot: 0x0e
    mapping(uint256 => uint256) storage_map_o; // storage slot: 0x0f
    
    event Event_e9c90239();
    event newRandomValue(bytes, address, uint256);
    event proofFailed(address, uint256);
    
    /// @custom:selector    0xbf1fe420
    /// @custom:signature   setGasPrice(uint256 arg0) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function setGasPrice(uint256 arg0) public {
        if (!msg.value) {
            require(unresolved_8da5cb5b == msg.sender);
            if (store_h) {
                if (address(0x146500cfd35b22e4a392fe0adc06de1a1368ed48).code.length <= 0) {
                    if (store_h.code.length) {
                        (bool success, bytes memory ret0) = address(store_h).getAddress{ gas: gasleft() - 0x02c6, value: 0 }(); // call
                        if (success) {
                            store_i = address(var_d) | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_i;
                            if (address(address(var_d) | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_i).code.length) {
                                (bool success, bytes memory ret0) = address(address(address(var_d) | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_i)).setCustomGasPrice{ gas: gasleft() - 0x02c6, value: 0 }(arg0); // call
                            }
                        }
                    }
                } else {
                    store_j = 0x146500cfd35b22e4a392fe0adc06de1a1368ed48 | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_j;
                    store_k = 0x01 + (var_d + var_d);
                    if (var_d) {
                        store_k[0] = var_g;
                    }
                }
            }
        }
    }
    
    /// @custom:selector    0x11610c25
    /// @custom:signature   Unresolved_11610c25() public payable
    function Unresolved_11610c25() public payable {
        require(unresolved_8da5cb5b == msg.sender);
        require(msg.value <= maxBet);
        if (store_h && store_h.code.length) {
            (bool success, bytes memory ret0) = address(store_h).getAddress{ gas: gasleft() - 0x02c6, value: 0 }(); // call
            if (success) {
                store_i = address(var_d) | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_i;
                if (address(address(var_d) | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_i).code.length) {
                    (bool success, bytes memory ret0) = address(address(address(var_d) | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_i)).setProofType{ gas: gasleft() - 0x02c6, value: 0 }(0x3000000000000000000000000000000000000000000000000000000000000000); // call
                    if (success) {
                        uint256 var_c = var_c + 0x20;
                        if (0 < var_d) {
                            uint256 var_c = var_c + 0x0420;
                            if (memory.length >= var_c && (store_h && store_h.code.length)) {
                                (bool success, bytes memory ret0) = address(store_h).getAddress{ gas: gasleft() - 0x02c6, value: 0 }(); // call
                                if (success) {
                                    store_i = address(var_d) | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_i;
                                    if (address(address(var_d) | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_i).code.length) {
                                        (bool success, bytes memory ret0) = address(address(address(var_d) | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_i)).randomDS_getSessionPubKeyHash{ gas: gasleft() - 0x02c6, value: 0 }(); // call
                                        if (success) {
                                            uint256 var_c = var_c + 0x60;
                                            uint256 var_c = var_c + 0x20;
                                            if (store_h && store_h.code.length) {
                                                (bool success, bytes memory ret0) = address(store_h).getAddress{ gas: gasleft() - 0x02c6, value: 0 }(); // call
                                                if (success) {
                                                    store_i = address(var_d) | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_i;
                                                    if (memory.length < var_c) {
                                                        if (!0x03) {
                                                            if (0 < var_d && (0x01 < var_d && 0x02 < var_d)) {
                                                                uint256 var_c = var_c + 0x20;
                                                                if (store_h) {
                                                                    if (address(0x146500cfd35b22e4a392fe0adc06de1a1368ed48).code.length <= 0) {
                                                                        if (store_h.code.length) {
                                                                            (bool success, bytes memory ret0) = address(store_h).getAddress{ gas: gasleft() - 0x02c6, value: 0 }(); // call
                                                                            if (success) {
                                                                                store_i = address(var_d) | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_i;
                                                                                if (!var_d && address(address(var_d) | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_i).code.length) {
                                                                                    (bool success, bytes memory ret0) = address(address(address(var_d) | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_i)).Unresolved_2ef3accc{ gas: gasleft() - 0x02c6, value: 0 }(0x40, unresolved_a10132ad); // call
                                                                                    if (success && var_ag < 0x20) {
                                                                                        bytes var_d = sha256(type(uint256).max + 0x0100 ** (0x20 - var_ag) & var_d | var_ah & ~(type(uint256).max + 0x0100 ** (0x20 - var_ag)));
                                                                                        if (memory[memory[0x40]]) {
                                                                                            storage_map_m[0] = keccak256(memory[var_c:var_c + (var_ap + (0x20 + (0x08 + var_c + var_al)) - var_c)]);
                                                                                            storage_map_n[0] = msg.sender | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & storage_map_n[0];
                                                                                            storage_map_o[0] = msg.value;
                                                                                        }
                                                                                    }
                                                                                }
                                                                            }
                                                                        }
                                                                    } else {
                                                                        store_j = 0x146500cfd35b22e4a392fe0adc06de1a1368ed48 | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_j;
                                                                        store_k = 0x01 + (var_d + var_d);
                                                                        if (var_d) {
                                                                            store_k[0] = var_az;
                                                                        }
                                                                    }
                                                                }
                                                            }
                                                        } else {
                                                            uint256 var_c = var_c + 0x20;
                                                        }
                                                    }
                                                }
                                            }
                                        }
                                    }
                                }
                            }
                        }
                        revert();
                    }
                }
            }
        }
    }
    
    /// @custom:selector    0x27dc297e
    /// @custom:signature   Unresolved_27dc297e(uint256 arg0, uint256 arg1) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_27dc297e(uint256 arg0, uint256 arg1) public {
        if (!msg.value) {
            uint256 var_a = 0x20 + (var_a + 0x20 * ((msg.data[arg1 + 0x04] + 0x1f) / 0x20));
            uint256 var_c = msg.data[0x24 + arg1:0x24 + arg1 + msg.data[arg1 + 0x04]];
            if (memory.length < var_a && store_h) {
                if (address(0x146500cfd35b22e4a392fe0adc06de1a1368ed48).code.length <= 0) {
                    if (store_h.code.length) {
                        (bool success, bytes memory ret0) = address(store_h).getAddress{ gas: gasleft() - 0x02c6, value: 0 }(); // call
                        if (success) {
                            store_i = address(var_g) | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_i;
                            if (address(address(var_g) | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_i).code.length) {
                                (bool success, bytes memory ret0) = address(address(address(var_g) | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_i)).cbAddress{ gas: gasleft() - 0x02c6, value: 0 }(); // call
                                if (success) {
                                    require(msg.sender == address(var_g));
                                    if (0 < var_g && (0x01 < var_g && 0x02 < var_g)) {
                                        if ((0x0100000000000000000000000000000000000000000000000000000000000000 * (var_j / 0x0100000000000000000000000000000000000000000000000000000000000000) & 0xff00000000000000000000000000000000000000000000000000000000000000) == 0x0100000000000000000000000000000000000000000000000000000000000000) {
                                            if (0x45 < var_g) {
                                                uint256 var_a = var_a + 0x20;
                                                require(var_r >= 0x20);
                                            }
                                        } else {
                                            if (var_g) {
                                                emit newRandomValue(0x60, storage_map_n[arg0].field_0, storage_map_n[arg0], var_g, ~(0x0100 ** (0x20 - (0x1f & var_g)) - 0x01) & var_w);
                                                generatedBytes = keccak256(memory[var_a:var_a + (var_a + var_g - var_a)]) % 0x010000;
                                                if (incrementDivisor) {
                                                    if (generatedBytes < baseComparable) {
                                                        emit Event_e9c90239(arg0, generatedBytes, 0x02 * (storage_map_n[arg0] - oraclizeFee - (storage_map_n[arg0] / incrementDivisor - 0x03) * incrementFee));
                                                    }
                                                    storage_map_n[arg0] = 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & storage_map_n[arg0];
                                                    storage_map_o[arg0] = 0;
                                                }
                                            } else {
                                                emit proofFailed(storage_map_n[arg0].field_0, storage_map_n[arg0]);
                                                storage_map_n[arg0] = 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & storage_map_n[arg0];
                                                storage_map_o[arg0] = 0;
                                            }
                                        }
                                    }
                                }
                            }
                        }
                    }
                } else {
                    store_j = 0x146500cfd35b22e4a392fe0adc06de1a1368ed48 | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_j;
                    store_k = 0x01 + (var_g + var_g);
                    if (var_g) {
                        store_k[0] = var_c;
                    }
                }
            }
        }
    }
    
    /// @custom:selector    0x38bbfa50
    /// @custom:signature   Unresolved_38bbfa50(uint256 arg0, uint256 arg1, uint256 arg2) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    function Unresolved_38bbfa50(uint256 arg0, uint256 arg1, uint256 arg2) public {
        if (!msg.value) {
            uint256 var_c = msg.data[0x20 + (0x04 + arg2):0x20 + (0x04 + arg2) + msg.data[0x04 + arg2]];
            if (store_h) {
                if (address(0x146500cfd35b22e4a392fe0adc06de1a1368ed48).code.length <= 0) {
                    if (store_h.code.length) {
                        (bool success, bytes memory ret0) = address(store_h).getAddress{ gas: gasleft() - 0x02c6, value: 0 }(); // call
                        if (success) {
                            store_i = address(var_g) | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_i;
                            if (address(address(var_g) | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_i).code.length) {
                                (bool success, bytes memory ret0) = address(address(address(var_g) | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_i)).cbAddress{ gas: gasleft() - 0x02c6, value: 0 }(); // call
                                if (success) {
                                    require(msg.sender == address(var_g));
                                    if (0 < var_g && (0x01 < var_g && 0x02 < var_g)) {
                                        if ((0x0100000000000000000000000000000000000000000000000000000000000000 * (var_j / 0x0100000000000000000000000000000000000000000000000000000000000000) & 0xff00000000000000000000000000000000000000000000000000000000000000) == 0x0100000000000000000000000000000000000000000000000000000000000000) {
                                            if (0x45 < var_g) {
                                                uint256 var_a = var_a + 0x20;
                                                require(var_g >= 0x20);
                                            }
                                        } else {
                                            if (var_g) {
                                                emit newRandomValue(0x60, storage_map_n[arg0].field_0, storage_map_n[arg0], var_g, ~(0x0100 ** (0x20 - (0x1f & var_g)) - 0x01) & var_v);
                                                generatedBytes = keccak256(memory[var_a:var_a + (var_a + var_g - var_a)]) % 0x010000;
                                                if (incrementDivisor) {
                                                    if (generatedBytes < baseComparable) {
                                                        emit Event_e9c90239(arg0, generatedBytes, 0x02 * (storage_map_n[arg0] - oraclizeFee - (storage_map_n[arg0] / incrementDivisor - 0x03) * incrementFee));
                                                    }
                                                    storage_map_n[arg0] = 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & storage_map_n[arg0];
                                                    storage_map_o[arg0] = 0;
                                                }
                                            } else {
                                                emit proofFailed(storage_map_n[arg0].field_0, storage_map_n[arg0]);
                                                storage_map_n[arg0] = 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & storage_map_n[arg0];
                                                storage_map_o[arg0] = 0;
                                            }
                                        }
                                    }
                                }
                            }
                        }
                    }
                } else {
                    store_j = 0x146500cfd35b22e4a392fe0adc06de1a1368ed48 | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_j;
                    store_k = 0x01 + (var_g + var_g);
                    if (var_g) {
                        store_k[0] = var_c;
                    }
                }
            }
        }
    }
    
    /// @custom:selector    0x24ce2562
    /// @custom:signature   updateGameSpecifics(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    function updateGameSpecifics(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3) public {
        if (!msg.value) {
            require(unresolved_8da5cb5b == msg.sender);
            unresolved_a10132ad = arg0;
            oraclizeFee = arg1;
            incrementFee = arg2;
            incrementDivisor = arg3;
        }
    }
    
    /// @custom:selector    0xe2e9e6e8
    /// @custom:signature   updateMaxMinComparables(uint256 arg0, uint256 arg1, uint256 arg2) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    function updateMaxMinComparables(uint256 arg0, uint256 arg1, uint256 arg2) public {
        if (!msg.value) {
            require(unresolved_8da5cb5b == msg.sender);
            maxBet = arg0;
            unresolved_9619367d = arg1;
            baseComparable = arg2;
        }
    }
    
    /// @custom:selector    0x880cdc31
    /// @custom:signature   updateOwner(address arg0) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function updateOwner(address arg0) public {
        if (!msg.value) {
            require(unresolved_8da5cb5b == msg.sender);
            store_q = arg0 | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_q;
        }
    }
}
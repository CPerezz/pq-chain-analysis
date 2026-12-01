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
    address store_a; // storage slot: 0x00
    bytes32 store_e; // storage slot: 0x00
    address store_c; // storage slot: 0x01
    bytes32 store_b; // storage slot: 0x01
    bytes32[] store_d; // storage slot: 0x02
    
    mapping(bytes32 => bytes32) storage_map_f; // storage slot: 0x03
    
    event newRandomNumber_bytes(bytes);
    event newRandomNumber_uint(uint256);
    
    /// @custom:selector    0x27dc297e
    /// @custom:signature   Unresolved_27dc297e(uint256 arg0, uint256 arg1) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_27dc297e(uint256 arg0, uint256 arg1) public {
        if (!msg.value) {
            uint256 var_a = 0x20 + (var_a + 0x20 * ((msg.data[arg1 + 0x04] + 0x1f) / 0x20));
            uint256 var_c = msg.data[0x24 + arg1:0x24 + arg1 + msg.data[arg1 + 0x04]];
            if (memory.length < var_a && store_a) {
                if (address(0x146500cfd35b22e4a392fe0adc06de1a1368ed48).code.length <= 0) {
                    if (store_a.code.length) {
                        (bool success, bytes memory ret0) = address(store_a).getAddress{ gas: gasleft() - 0x02c6, value: 0 }(); // call
                        if (success && store_a.code.length) {
                            (bool success, bytes memory ret0) = address(store_a).getAddress{ gas: gasleft() - 0x02c6, value: 0 }(); // call
                            if (success) {
                                store_b = address(var_g) | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_b;
                                if (store_c.code.length) {
                                    (bool success, bytes memory ret0) = address(store_c).cbAddress{ gas: gasleft() - 0x02c6, value: 0 }(); // call
                                    if (success) {
                                        require(msg.sender == address(var_g));
                                        if (0 < var_g && (0x01 < var_g && 0x02 < var_g)) {
                                            if ((0x0100000000000000000000000000000000000000000000000000000000000000 * (var_h / 0x0100000000000000000000000000000000000000000000000000000000000000) & 0xff00000000000000000000000000000000000000000000000000000000000000) == 0x0100000000000000000000000000000000000000000000000000000000000000) {
                                                if (0x45 < var_g) {
                                                    uint256 var_a = var_a + 0x20;
                                                    require(var_q >= 0x20);
                                                }
                                            } else {
                                                if (!0x01) {
                                                    emit newRandomNumber_bytes(0x20 + var_a - var_a, var_g, ~(0x0100 ** (0x20 - (0x1f & var_g)) - 0x01) & var_w);
                                                    emit newRandomNumber_uint(keccak256(memory[var_a:var_a + (var_a + var_g - var_a)]) % 0x0100000000000000);
                                                }
                                            }
                                        }
                                    }
                                }
                            }
                        }
                    }
                } else {
                    store_e = 0x146500cfd35b22e4a392fe0adc06de1a1368ed48 | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_e;
                    store_d = 0x01 + (var_g + var_g);
                    if (var_g) {
                        store_d[0] = var_c;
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
            if (store_a) {
                if (address(0x146500cfd35b22e4a392fe0adc06de1a1368ed48).code.length <= 0) {
                    if (store_a.code.length) {
                        (bool success, bytes memory ret0) = address(store_a).getAddress{ gas: gasleft() - 0x02c6, value: 0 }(); // call
                        if (success && store_a.code.length) {
                            (bool success, bytes memory ret0) = address(store_a).getAddress{ gas: gasleft() - 0x02c6, value: 0 }(); // call
                            if (success) {
                                store_b = address(var_g) | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_b;
                                if (store_c.code.length) {
                                    (bool success, bytes memory ret0) = address(store_c).cbAddress{ gas: gasleft() - 0x02c6, value: 0 }(); // call
                                    if (success) {
                                        require(msg.sender == address(var_g));
                                        if (0 < var_g && (0x01 < var_g && 0x02 < var_g)) {
                                            if ((0x0100000000000000000000000000000000000000000000000000000000000000 * (var_h / 0x0100000000000000000000000000000000000000000000000000000000000000) & 0xff00000000000000000000000000000000000000000000000000000000000000) == 0x0100000000000000000000000000000000000000000000000000000000000000) {
                                                if (0x45 < var_g) {
                                                    uint256 var_a = var_a + 0x20;
                                                    require(var_g >= 0x20);
                                                }
                                            } else {
                                                if (!0x01) {
                                                    emit newRandomNumber_bytes(0x20 + var_a - var_a, var_g, ~(0x0100 ** (0x20 - (0x1f & var_g)) - 0x01) & var_v);
                                                    emit newRandomNumber_uint(keccak256(memory[var_a:var_a + (var_a + var_g - var_a)]) % 0x0100000000000000);
                                                }
                                            }
                                        }
                                    }
                                }
                            }
                        }
                    }
                } else {
                    store_e = 0x146500cfd35b22e4a392fe0adc06de1a1368ed48 | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_e;
                    store_d = 0x01 + (var_g + var_g);
                    if (var_g) {
                        store_d[0] = var_c;
                    }
                }
            }
        }
    }
    
    /// @custom:selector    0xa2e62045
    /// @custom:signature   update() public payable
    function update() public payable {
        uint256 var_a = var_a + 0x20;
        if (0 < var_h) {
            uint256 var_a = var_a + 0x0420;
            if (memory.length >= var_a && (store_a && store_a.code.length)) {
                (bool success, bytes memory ret0) = address(store_a).getAddress{ gas: gasleft() - 0x02c6, value: 0 }(); // call
                if (success && store_a.code.length) {
                    (bool success, bytes memory ret0) = address(store_a).getAddress{ gas: gasleft() - 0x02c6, value: 0 }(); // call
                    if (success) {
                        store_b = address(var_h) | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_b;
                        if (store_c.code.length) {
                            (bool success, bytes memory ret0) = address(store_c).randomDS_getSessionPubKeyHash{ gas: gasleft() - 0x02c6, value: 0 }(); // call
                            if (success) {
                                uint256 var_a = var_a + 0x60;
                                uint256 var_a = var_a + 0x20;
                                if (store_a && store_a.code.length) {
                                    (bool success, bytes memory ret0) = address(store_a).getAddress{ gas: gasleft() - 0x02c6, value: 0 }(); // call
                                    if (success && store_a.code.length) {
                                        (bool success, bytes memory ret0) = address(store_a).getAddress{ gas: gasleft() - 0x02c6, value: 0 }(); // call
                                        if (success) {
                                            store_b = address(var_h) | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_b;
                                            if (memory.length < var_a) {
                                                if (!0x03) {
                                                    if (0 < var_h && (0x01 < var_h && (0x02 < var_h && store_a))) {
                                                        if (address(0x146500cfd35b22e4a392fe0adc06de1a1368ed48).code.length <= 0) {
                                                            if (store_a.code.length) {
                                                                (bool success, bytes memory ret0) = address(store_a).getAddress{ gas: gasleft() - 0x02c6, value: 0 }(); // call
                                                                if (success && store_a.code.length) {
                                                                    (bool success, bytes memory ret0) = address(store_a).getAddress{ gas: gasleft() - 0x02c6, value: 0 }(); // call
                                                                    if (success) {
                                                                        store_b = address(var_h) | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_b;
                                                                        if (!var_h) {
                                                                            if (!(0x1f & var_h)) {
                                                                                if (store_c.code.length) {
                                                                                    (bool success, bytes memory ret0) = address(store_c).Unresolved_2ef3accc{ gas: gasleft() - 0x02c6, value: 0 }(0x40, 0x030d40); // call
                                                                                    if (success) {
                                                                                        uint256 var_a = var_a + 0x20;
                                                                                        uint256 var_a = 0x0420 + var_a;
                                                                                        if (0 >= var_h) {
                                                                                            if (var_h == 0 && !var_aj) {
                                                                                                if (!(0x1f & var_aj)) {
                                                                                                    if (store_c.code.length) {
                                                                                                        payable(address(store_c)).transfer(var_h);
                                                                                                        if (success && var_aj < 0x20) {
                                                                                                            payable(address(0x02)).transfer(0);
                                                                                                            if (memory[memory[0x40]]) {
                                                                                                                storage_map_f[var_h] = keccak256(memory[var_a:var_a + (var_bb + (0x20 + (0x08 + var_a + var_ax)) - var_a)]);
                                                                                                            }
                                                                                                        }
                                                                                                    }
                                                                                                } else {
                                                                                                    if (store_c.code.length) {
                                                                                                        payable(address(store_c)).transfer(var_h);
                                                                                                    }
                                                                                                }
                                                                                            }
                                                                                        } else {
                                                                                            if (0 < var_h && var_bt <= 0x17) {
                                                                                                uint256 var_a = var_a + 0x20;
                                                                                            }
                                                                                        }
                                                                                    }
                                                                                }
                                                                            } else {
                                                                                if (store_c.code.length) {
                                                                                    (bool success, bytes memory ret0) = address(store_c).Unresolved_00000000{ gas: gasleft() - 0x02c6, value: 0 }(0x40, 0x030d40, var_h, ~(0x0100 ** (0x20 - (0x1f & var_h)) - 0x01) & var_by, var_bz); // call
                                                                                }
                                                                            }
                                                                        }
                                                                    }
                                                                }
                                                            }
                                                        } else {
                                                            store_e = 0x146500cfd35b22e4a392fe0adc06de1a1368ed48 | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_e;
                                                            store_d = 0x01 + (var_h + var_h);
                                                            if (var_h) {
                                                                store_d[0] = var_bs;
                                                            }
                                                        }
                                                    }
                                                } else {
                                                    uint256 var_a = var_a + 0x20;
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
        revert();
    }
}
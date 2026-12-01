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
    uint256 public constant MAXIMUM_FEE_PERCENTAGE = 10;
    uint256 public constant ROUND_DATA_COUNT = 2;
    uint256 public constant unresolved_79f645ea = 3;
    uint256 public constant unresolved_ffa1ad74 = 2;
    
    address store_p; // storage slot: 0x00
    bytes32 store_t; // storage slot: 0x00
    address store_r; // storage slot: 0x01
    bytes32 store_q; // storage slot: 0x01
    bytes32[] store_u; // storage slot: 0x02
    address store_a; // storage slot: 0x05
    address store_w; // storage slot: 0x06
    uint256 store_l; // storage slot: 0x07
    bytes32 store_g; // storage slot: 0x08
    uint8 store_m; // storage slot: 0x08
    uint256 store_j; // storage slot: 0x09
    bytes32 store_h; // storage slot: 0x0f
    uint8 store_c; // storage slot: 0x0f
    bytes32 store_e; // storage slot: 0x10
    uint256 public unresolved_3e76018b; // storage slot: 0x11
    bytes32 store_b; // storage slot: 0x12
    uint256 public unresolved_bd3a5208; // storage slot: 0x13
    uint256 public getOraclizeWinnerGasFee; // storage slot: 0x14
    uint256 public unresolved_a9db9ce6; // storage slot: 0x15
    bytes32 store_ad; // storage slot: 0x16
    uint32 public unresolved_d264a878; // storage slot: 0x16
    bytes32 store_aa; // storage slot: 0x03 + (0x04 * store_w + keccak256(0x06))
    bytes32 store_ai; // storage slot: 0x01 + (0x03 * store_ag + keccak256((store_c + 0x01) % 0x02 + 0x09))
    bytes32 store_aj; // storage slot: 0x02 + (0x03 * store_ag + keccak256((store_c + 0x01) % 0x02 + 0x09))
    bytes32 store_v; // storage slot: 0x02 + (0x03 * uint32(uint32(0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff + store_n) / 0x02) + keccak256(store_c + 0x09))
    bytes32 store_x; // storage slot: 0x01 + (0x03 * uint32(uint32(0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff + store_n) / 0x02) + keccak256(0x06))
    bytes32 store_z; // storage slot: 0x02 + (0x04 * store_w + keccak256(0x06))
    bytes32[] store_ag; // storage slot: (store_c + 0x01) % 0x02 + 0x09
    uint256 store_ah; // storage slot: (store_c + 0x01) % 0x02 + 0x0d
    uint256 store_d; // storage slot: store_c + 0x0d
    uint256 store_n; // storage slot: store_c + 0x09
    uint256 store_y; // storage slot: 0x01 + (0x04 * store_w + keccak256(0x06))
    
    mapping(bytes32 => bytes32) storage_map_s; // storage slot: 0x03
    mapping(bytes32 => uint256) storage_map_k; // storage slot: 0x0b
    mapping(address => bytes32) storage_map_ae; // storage slot: 0x0b + store_c
    mapping(address => uint256) storage_map_ak; // storage slot: 0x0b + (store_c + 0x01) % 0x02
    mapping(bytes32 => uint256) storage_map_af; // storage slot: store_c + 0x0b
    
    
    /// @custom:selector    0xa410f4b1
    /// @custom:signature   changeFeePercentage(uint8 arg0) public
    /// @param              arg0 ["bool", "uint8", "bytes1", "int8"]
    function changeFeePercentage(uint8 arg0) public {
        require(store_a);
        require(store_a == msg.sender);
        require(uint8(arg0) <= 0x0a);
        store_b = 0x01000000000000000000000000 | (store_b & 0xffffffffffffffffffffffffffffffffffffffff00ffffffffffffffffffffff | 0x010000000000000000000000 * uint8(arg0)) & 0xffffffffffffffffffffffffffffffffffffff00ffffffffffffffffffffffff;
    }
    
    /// @custom:selector    0xc043c0d9
    /// @custom:signature   changeMaximumPlayers(uint32 arg0) public
    /// @param              arg0 ["uint32", "bytes4", "int32"]
    function changeMaximumPlayers(uint32 arg0) public {
        require(store_a);
        require(store_a == msg.sender);
        store_b = 0x01000000000000000000 | (store_b & 0xffffffffffffffffffffffffffffffffffffffffffffff00000000ffffffffff | 0x010000000000 * arg0) & 0xffffffffffffffffffffffffffffffffffffffffffff00ffffffffffffffffff;
    }
    
    /// @custom:selector    0x90835848
    /// @custom:signature   getCurrentRoundTotal() public view returns (bool)
    function getCurrentRoundTotal() public view returns (bool) {
        if (store_c < 0x02) {
            return store_d;
        }
    }
    
    /// @custom:selector    0x11efbf61
    /// @custom:signature   getFeePercentage() public view returns (bool)
    function getFeePercentage() public view returns (bool) {
        return uint8(store_b / 0x0100000000000000000000);
    }
    
    /// @custom:selector    0x839930ba
    /// @custom:signature   getMinimumBet() public view returns (uint256)
    function getMinimumBet() public view returns (uint256) {
        return store_e;
    }
    
    /// @custom:selector    0x0db1b335
    /// @custom:signature   getNextMaximumPlayers() public view returns (uint32)
    function getNextMaximumPlayers() public view returns (uint32) {
        return uint32(store_b / 0x010000000000);
    }
    
    /// @custom:selector    0x0c2ec050
    /// @custom:signature   isCurrentRoundFinishing() public view returns (bool)
    function isCurrentRoundFinishing() public view returns (bool) {
        return uint8(store_g / 0x010000);
    }
    
    /// @custom:selector    0xb07a3107
    /// @custom:signature   isOraclizeQueued() public view returns (bool)
    function isOraclizeQueued() public view returns (bool) {
        return uint8(store_g / 0x0100);
    }
    
    /// @custom:selector    0x092a5cce
    /// @custom:signature   Unresolved_092a5cce() public
    function Unresolved_092a5cce() public {
        require(store_a);
        require(store_a == msg.sender);
        store_g = 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00ffff & store_g;
        if (0 >= 0x02) {
            store_h = uint8(uint8(0x01 + store_c) % 0x02) | 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00 & store_h;
            store_b = 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00 & store_b;
            store_e = unresolved_3e76018b;
            store_b = store_b & 0xffffffffffffffffffffffffffffffffffffffffffff00ffffffff00000000ff | 0x0100 * uint32((store_b & 0xffffffffffffffffffffffffffffffffffffffffffff00ffffffffffffffffff) / 0x010000000000);
            if (uint8(store_b / 0x01000000000000000000000000)) {
                store_b = store_b & 0xffffffffffffffffffffffffffffffffffffff00ff00ffffffffffffffffffff | uint8((store_b & 0xffffffffffffffffffffffffffffffffffffff00ffffffffffffffffffffffff) / 0x010000000000000000000000) * 0x0100000000000000000000;
            }
            selfdestruct(store_a);
        } else {
            if (0 < 0x02) {
                if (0 >= store_j) {
                    store_j = 0;
                } else {
                    if (0 < store_j && (0 < 0x02 && 0 < 0x02)) {
                        storage_map_k[store_j[0].field_0.field_0] = 0;
                        payable(address(store_j[0].field_0.field_0)).transfer(storage_map_k[store_j[0].field_0.field_0]);
                        require(success);
                    }
                }
            }
        }
    }
    
    /// @custom:selector    0x155dd5ee
    /// @custom:signature   Unresolved_155dd5ee(uint256 arg0) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_155dd5ee(uint256 arg0) public {
        require(store_a);
        require(store_a == msg.sender);
        require(store_l >= arg0);
        store_l -= arg0;
        payable(address(store_a)).transfer(arg0);
        require(success);
    }
    
    /// @custom:selector    0x1c35e7ba
    /// @custom:signature   Unresolved_1c35e7ba() public
    function Unresolved_1c35e7ba() public {
        require(store_a);
        require(store_a == msg.sender);
        require(store_m);
        require(!uint8(store_g / 0x010000));
        if (store_c < 0x02 && store_n > 0) {
            store_g = 0x010000 | 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00ffff & store_g;
            if (getOraclizeWinnerGasFee <= 0) {
                store_h = 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00ff & store_h;
                store_g = 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00 & store_g;
            } else {
                if (store_l < getOraclizeWinnerGasFee * unresolved_a9db9ce6) {
                    store_h = 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00ff & store_h;
                    store_g = 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00 & store_g;
                } else {
                    store_g = 0x0100 | 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00ff & store_g;
                    uint256 var_a = var_a + 0x20;
                    require(0x20 > 0);
                    if (0 < var_h) {
                        uint256 var_a = 0x20 + (var_a + 0x20);
                        if (memory.length >= var_a && store_p) {
                            require(store_p.code.length);
                            (bool success, bytes memory ret0) = address(store_p).getAddress{ gas: gasleft() - 0x02c6, value: 0 }(); // call
                            require(success);
                            require(store_p.code.length);
                            (bool success, bytes memory ret0) = address(store_p).getAddress{ gas: gasleft() - 0x02c6, value: 0 }(); // call
                            require(success);
                            store_q = address(var_h) | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_q;
                            require(store_r.code.length);
                            (bool success, bytes memory ret0) = address(store_r).randomDS_getSessionPubKeyHash{ gas: gasleft() - 0x02c6, value: 0 }(); // call
                            require(success);
                            uint256 var_a = var_a + 0x60;
                            uint256 var_a = var_a + 0x20;
                            if (store_p) {
                                require(store_p.code.length);
                                (bool success, bytes memory ret0) = address(store_p).getAddress{ gas: gasleft() - 0x02c6, value: 0 }(); // call
                                require(success);
                                require(store_p.code.length);
                                (bool success, bytes memory ret0) = address(store_p).getAddress{ gas: gasleft() - 0x02c6, value: 0 }(); // call
                                require(success);
                                store_q = address(var_h) | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_q;
                                if (memory.length < var_a) {
                                    if (!0x03) {
                                        if (0 < var_h && (0x01 < var_h && 0x02 < var_h)) {
                                            uint256 var_a = var_a + 0x20;
                                            if (store_p) {
                                                if (address(0x146500cfd35b22e4a392fe0adc06de1a1368ed48).code.length <= 0) {
                                                    require(store_p.code.length);
                                                    (bool success, bytes memory ret0) = address(store_p).getAddress{ gas: gasleft() - 0x02c6, value: 0 }(); // call
                                                    require(success);
                                                    require(store_p.code.length);
                                                    (bool success, bytes memory ret0) = address(store_p).getAddress{ gas: gasleft() - 0x02c6, value: 0 }(); // call
                                                    require(success);
                                                    store_q = address(var_h) | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_q;
                                                    uint256 var_ac = 0x20 + (0x20 + (0x04 + var_a)) - (0x04 + var_a);
                                                    var_ad = var_h;
                                                    if (0 >= var_h) {
                                                        if (!(0x1f & var_h)) {
                                                            require(store_r.code.length);
                                                            (bool success, bytes memory ret0) = address(store_r).Unresolved_2ef3accc{ gas: gasleft() - 0x02c6, value: 0 }(var_ac, getOraclizeWinnerGasFee); // call
                                                            require(success);
                                                            uint256 var_a = var_a + 0x20;
                                                            if (memory.length < var_a) {
                                                                uint256 var_a = var_a + (0x20 + 0x20 * var_h);
                                                                if (!var_h) {
                                                                    if (memory.length >= var_a) {
                                                                        uint256 var_a = 0x20 + (memory.length + 0x20);
                                                                        if (0x01 <= 0 && 0 >= var_h) {
                                                                            uint256 var_al = 0x20 + (0x20 + (0x20 + (0x20 + (0x04 + var_a)))) - (0x04 + var_a);
                                                                            if (0 >= var_h) {
                                                                                if (!(0x1f & var_h)) {
                                                                                    if (0 >= var_ap) {
                                                                                        if (!(0x1f & var_ap)) {
                                                                                            require(store_r.code.length);
                                                                                            (bool success, bytes memory ret0) = address(store_r).Unresolved_c55c1cb6{ gas: gasleft() - 0x25ee, value: var_h }(0, var_al); // call
                                                                                            require(success);
                                                                                            if (var_aq < 0x20) {
                                                                                                bytes var_h = sha256(var_ar & ~(0x0100 ** (0x20 - var_aq) - 0x01) | var_h & 0x0100 ** (0x20 - var_aq) - 0x01);
                                                                                                require(memory[memory[0x40]]);
                                                                                                storage_map_s[var_h] = keccak256(memory[var_a:var_a + (var_ba + (0x20 + (var_ax + (var_a + 0x08))) - var_a)]);
                                                                                            }
                                                                                        } else {
                                                                                            require(store_r.code.length);
                                                                                            (bool success, bytes memory ret0) = address(store_r).Unresolved_00000000{ gas: gasleft() - 0x25ee, value: var_h }(0, var_al); // call
                                                                                            require(success);
                                                                                        }
                                                                                    }
                                                                                } else {
                                                                                    if (0 < var_ap) {
                                                                                        require(store_r.code.length);
                                                                                        (bool success, bytes memory ret0) = address(store_r).Unresolved_00000000{ gas: gasleft() - 0x25ee, value: var_h }(0, var_al); // call
                                                                                        require(success);
                                                                                    }
                                                                                }
                                                                            }
                                                                        }
                                                                    }
                                                                } else {
                                                                    uint256 var_a = var_a + 0x20;
                                                                }
                                                            }
                                                        } else {
                                                            require(store_r.code.length);
                                                            (bool success, bytes memory ret0) = address(store_r).Unresolved_00000000{ gas: gasleft() - 0x02c6, value: 0 }(var_ac, getOraclizeWinnerGasFee, var_ad, ~(0x0100 ** (0x20 - (0x1f & var_h)) - 0x01) & var_bw, var_bx); // call
                                                            require(success);
                                                        }
                                                    }
                                                } else {
                                                    store_t = 0x146500cfd35b22e4a392fe0adc06de1a1368ed48 | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_t;
                                                    store_u = 0x01 + (var_h + var_h);
                                                    if (var_h) {
                                                        store_u[0] = var_v;
                                                    }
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
    
    /// @custom:selector    0x2014e5d1
    /// @custom:signature   Unresolved_2014e5d1() public view returns (bool)
    function Unresolved_2014e5d1() public view returns (bool) {
        return store_m;
    }
    
    /// @custom:selector    0x27dc297e
    /// @custom:signature   Unresolved_27dc297e(uint256 arg0, uint256 arg1) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_27dc297e(uint256 arg0, uint256 arg1) public {
        uint256 var_a = var_a + (0x20 * ((msg.data[0x04 + arg1] + 0x1f) / 0x20) + 0x20);
        uint256 var_c = msg.data[arg1 + 0x24:arg1 + 0x24 + msg.data[0x04 + arg1]];
        if (memory.length < var_a) {
            require(store_a);
            if (store_p) {
                require(store_p.code.length);
                (bool success, bytes memory ret0) = address(store_p).getAddress{ gas: gasleft() - 0x02c6, value: 0 }(); // call
                require(success);
                require(store_p.code.length);
                (bool success, bytes memory ret0) = address(store_p).getAddress{ gas: gasleft() - 0x02c6, value: 0 }(); // call
                require(success);
                store_q = address(var_g) | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_q;
                require(store_r.code.length);
                (bool success, bytes memory ret0) = address(store_r).cbAddress{ gas: gasleft() - 0x02c6, value: 0 }(); // call
                require(success);
                require(msg.sender == address(var_g));
                store_g = store_g & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00ff;
                if (store_m) {
                    if (uint8(store_g / 0x010000)) {
                        if (0 < var_g && (0x01 < var_g && 0x02 < var_g)) {
                            if ((0x0100000000000000000000000000000000000000000000000000000000000000 * (var_h / 0x0100000000000000000000000000000000000000000000000000000000000000) & 0xff00000000000000000000000000000000000000000000000000000000000000) == 0x0100000000000000000000000000000000000000000000000000000000000000) {
                                if (0x45 < var_g) {
                                    require(var_q >= 0x20);
                                }
                            } else {
                                if (uint8(store_h / 0x0100) >= 0x03) {
                                    store_g = 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00 & store_g;
                                } else {
                                    if (getOraclizeWinnerGasFee <= 0) {
                                        store_h = 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00ff & store_h;
                                        store_g = 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00 & store_g;
                                    } else {
                                        if (store_l < getOraclizeWinnerGasFee * unresolved_a9db9ce6) {
                                            store_h = 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00ff & store_h;
                                            store_g = 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00 & store_g;
                                        } else {
                                            store_g = 0x0100 | 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00ff & store_g;
                                            uint256 var_a = var_a + 0x20;
                                            require(0x20 > 0);
                                            if (0 < var_g) {
                                                uint256 var_a = 0x20 + (var_a + 0x20);
                                                if (memory.length >= var_a && store_p) {
                                                    require(store_p.code.length);
                                                    (bool success, bytes memory ret0) = address(store_p).getAddress{ gas: gasleft() - 0x02c6, value: 0 }(); // call
                                                    require(success);
                                                    require(store_p.code.length);
                                                    (bool success, bytes memory ret0) = address(store_p).getAddress{ gas: gasleft() - 0x02c6, value: 0 }(); // call
                                                    require(success);
                                                    store_q = address(var_g) | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_q;
                                                    require(store_r.code.length);
                                                    (bool success, bytes memory ret0) = address(store_r).randomDS_getSessionPubKeyHash{ gas: gasleft() - 0x02c6, value: 0 }(); // call
                                                    require(success);
                                                    uint256 var_a = var_a + 0x60;
                                                    uint256 var_a = var_a + 0x20;
                                                    if (store_p) {
                                                        require(store_p.code.length);
                                                        (bool success, bytes memory ret0) = address(store_p).getAddress{ gas: gasleft() - 0x02c6, value: 0 }(); // call
                                                        require(success);
                                                        require(store_p.code.length);
                                                        (bool success, bytes memory ret0) = address(store_p).getAddress{ gas: gasleft() - 0x02c6, value: 0 }(); // call
                                                        require(success);
                                                        store_q = address(var_g) | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_q;
                                                        if (memory.length < var_a) {
                                                            if (!0x03) {
                                                                if (0 < var_g && (0x01 < var_g && 0x02 < var_g)) {
                                                                    uint256 var_a = var_a + 0x20;
                                                                    if (store_p) {
                                                                        if (address(0x146500cfd35b22e4a392fe0adc06de1a1368ed48).code.length <= 0) {
                                                                            require(store_p.code.length);
                                                                            (bool success, bytes memory ret0) = address(store_p).getAddress{ gas: gasleft() - 0x02c6, value: 0 }(); // call
                                                                            require(success);
                                                                            require(store_p.code.length);
                                                                            (bool success, bytes memory ret0) = address(store_p).getAddress{ gas: gasleft() - 0x02c6, value: 0 }(); // call
                                                                            require(success);
                                                                            store_q = address(var_g) | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_q;
                                                                            uint256 var_am = 0x20 + (0x20 + (0x04 + var_a)) - (0x04 + var_a);
                                                                            if (0 >= var_g) {
                                                                                if (!(0x1f & var_g)) {
                                                                                    require(store_r.code.length);
                                                                                    (bool success, bytes memory ret0) = address(store_r).Unresolved_2ef3accc{ gas: gasleft() - 0x02c6, value: 0 }(var_am, getOraclizeWinnerGasFee); // call
                                                                                    require(success);
                                                                                    if (var_ao < 0x20) {
                                                                                        bytes var_g = sha256(var_ap & ~(0x0100 ** (0x20 - var_ao) - 0x01) | var_g & 0x0100 ** (0x20 - var_ao) - 0x01);
                                                                                        require(memory[memory[0x40]]);
                                                                                        storage_map_s[0] = keccak256(memory[var_a:var_a + (var_ax + (0x20 + (var_au + (var_a + 0x08))) - var_a)]);
                                                                                    }
                                                                                } else {
                                                                                    require(store_r.code.length);
                                                                                    (bool success, bytes memory ret0) = address(store_r).Unresolved_00000000{ gas: gasleft() - 0x02c6, value: 0 }(var_am, getOraclizeWinnerGasFee); // call
                                                                                    require(success);
                                                                                }
                                                                            }
                                                                        } else {
                                                                            store_t = 0x146500cfd35b22e4a392fe0adc06de1a1368ed48 | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_t;
                                                                            store_u = 0x01 + (var_g + var_g);
                                                                            if (var_g) {
                                                                                store_u[0] = var_af;
                                                                            }
                                                                        }
                                                                    }
                                                                }
                                                            } else {
                                                                uint256 var_a = var_a + 0x20;
                                                            }
                                                        } else {
                                                            uint256 var_a = memory.length + 0x80;
                                                        }
                                                    }
                                                }
                                            }
                                        }
                                    }
                                }
                                store_g = 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00ffff & store_g;
                                if (store_c < 0x02 && store_n > 0 && (0 < store_n && (store_c < 0x02 && (store_d && (uint32(uint32(type(uint256).max + store_n) / 0x02) < store_n && (uint32(uint32(type(uint256).max + store_n) / 0x02) < store_n && (keccak256(memory[var_a:var_a + (var_g + var_a - var_a)]) % store_d < store_v && keccak256(memory[var_a:var_a + (var_g + var_a - var_a)]) % store_d >= store_v))))) && uint32(uint32(type(uint256).max + store_n) / 0x02) < store_n)) {
                                    if (!0x01) {
                                        store_g = 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00 & store_g;
                                    } else {
                                        if (0 >= store_n) {
                                            store_n = 0;
                                            if (store_c < 0x02) {
                                                store_d = 0;
                                                store_l += store_d - store_d * uint8(0x64 - uint8(store_b / 0x0100000000000000000000)) / 0x64;
                                                store_w += 0x01;
                                                if (!store_w > store_w + 0x01) {
                                                    store_w[0x04 * store_w] = address(var_g) | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_w[0x04 * store_w];
                                                    store_y = var_c;
                                                    store_z = var_ah;
                                                    store_aa = uint64(var_bi) | 0xffffffffffffffffffffffffffffffffffffffffffffffff0000000000000000 & store_aa;
                                                    store_h = uint8(uint8(0x01 + store_c) % 0x02) | 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00 & store_h;
                                                    store_b = 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00 & store_b;
                                                    store_e = unresolved_3e76018b;
                                                    store_b = store_b & 0xffffffffffffffffffffffffffffffffffffffffffff00ffffffff00000000ff | 0x0100 * uint32((store_b & 0xffffffffffffffffffffffffffffffffffffffffffff00ffffffffffffffffff) / 0x010000000000);
                                                    store_b = store_b & 0xffffffffffffffffffffffffffffffffffffff00ff00ffffffffffffffffffff | uint8((store_b & 0xffffffffffffffffffffffffffffffffffffff00ffffffffffffffffffffffff) / 0x010000000000000000000000) * 0x0100000000000000000000;
                                                    payable(address(store_w[0x03 * uint32(uint32(type(uint256).max + store_n) / 0x02)].field_0)).transfer(store_d * uint8(0x64 - uint8(store_b / 0x0100000000000000000000)) / 0x64);
                                                    require(success);
                                                }
                                            }
                                        }
                                    }
                                }
                            }
                        }
                    } else {
                        if (store_c < 0x02 && store_n > 0) {
                            store_g = 0x010000 | 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00ffff & store_g;
                            if (getOraclizeWinnerGasFee <= 0) {
                                store_h = 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00ff & store_h;
                                store_g = 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00 & store_g;
                            } else {
                                if (store_l < getOraclizeWinnerGasFee * unresolved_a9db9ce6) {
                                    store_h = 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00ff & store_h;
                                    store_g = 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00 & store_g;
                                } else {
                                    store_g = 0x0100 | 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00ff & store_g;
                                    uint256 var_a = var_a + 0x20;
                                    require(0x20 > 0);
                                    if (0 < var_g) {
                                        uint256 var_a = 0x20 + (var_a + 0x20);
                                        if (memory.length < var_a) {
                                            if (store_p && !store_p.code.length) {
                                                require(store_p.code.length);
                                                (bool success, bytes memory ret0) = address(store_p).getAddress{ gas: gasleft() - 0x02c6, value: 0 }(); // call
                                                require(success);
                                            }
                                        } else {
                                            if (store_p) {
                                                require(store_p.code.length);
                                                (bool success, bytes memory ret0) = address(store_p).getAddress{ gas: gasleft() - 0x02c6, value: 0 }(); // call
                                                require(success);
                                                require(store_p.code.length);
                                                (bool success, bytes memory ret0) = address(store_p).getAddress{ gas: gasleft() - 0x02c6, value: 0 }(); // call
                                                require(success);
                                                store_q = address(var_g) | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_q;
                                                require(store_r.code.length);
                                                (bool success, bytes memory ret0) = address(store_r).randomDS_getSessionPubKeyHash{ gas: gasleft() - 0x02c6, value: 0 }(); // call
                                                require(success);
                                                uint256 var_a = var_a + 0x60;
                                                uint256 var_a = var_a + 0x20;
                                                if (store_p) {
                                                    require(store_p.code.length);
                                                    (bool success, bytes memory ret0) = address(store_p).getAddress{ gas: gasleft() - 0x02c6, value: 0 }(); // call
                                                    require(success);
                                                    require(store_p.code.length);
                                                    (bool success, bytes memory ret0) = address(store_p).getAddress{ gas: gasleft() - 0x02c6, value: 0 }(); // call
                                                    require(success);
                                                    store_q = address(var_g) | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_q;
                                                    if (memory.length < var_a) {
                                                        if (!0x03) {
                                                            if (0 < var_g && (0x01 < var_g && 0x02 < var_g)) {
                                                                uint256 var_a = var_a + 0x20;
                                                                if (store_p) {
                                                                    if (address(0x146500cfd35b22e4a392fe0adc06de1a1368ed48).code.length <= 0) {
                                                                        require(store_p.code.length);
                                                                        (bool success, bytes memory ret0) = address(store_p).getAddress{ gas: gasleft() - 0x02c6, value: 0 }(); // call
                                                                        require(success);
                                                                        require(store_p.code.length);
                                                                        (bool success, bytes memory ret0) = address(store_p).getAddress{ gas: gasleft() - 0x02c6, value: 0 }(); // call
                                                                        require(success);
                                                                        store_q = address(var_g) | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_q;
                                                                        uint256 var_am = 0x20 + (0x20 + (0x04 + var_a)) - (0x04 + var_a);
                                                                        if (0 >= var_g) {
                                                                            if (!(0x1f & var_g)) {
                                                                                require(store_r.code.length);
                                                                                (bool success, bytes memory ret0) = address(store_r).Unresolved_2ef3accc{ gas: gasleft() - 0x02c6, value: 0 }(var_am, getOraclizeWinnerGasFee); // call
                                                                                require(success);
                                                                                if (var_ao < 0x20) {
                                                                                    bytes var_g = sha256(var_ap & ~(0x0100 ** (0x20 - var_ao) - 0x01) | var_g & 0x0100 ** (0x20 - var_ao) - 0x01);
                                                                                    require(memory[memory[0x40]]);
                                                                                    storage_map_s[0] = keccak256(memory[var_a:var_a + (var_ax + (0x20 + (var_au + (var_a + 0x08))) - var_a)]);
                                                                                }
                                                                            } else {
                                                                                require(store_r.code.length);
                                                                                (bool success, bytes memory ret0) = address(store_r).Unresolved_00000000{ gas: gasleft() - 0x02c6, value: 0 }(var_am, getOraclizeWinnerGasFee); // call
                                                                                require(success);
                                                                            }
                                                                        }
                                                                    } else {
                                                                        store_t = 0x146500cfd35b22e4a392fe0adc06de1a1368ed48 | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_t;
                                                                        store_u = 0x01 + (var_g + var_g);
                                                                        if (var_g) {
                                                                            store_u[0] = var_af;
                                                                        }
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
            }
        } else {
            require(store_a);
        }
    }
    
    /// @custom:selector    0x348ead55
    /// @custom:signature   Unresolved_348ead55() public view returns (bytes memory)
    function Unresolved_348ead55() public view returns (bytes memory) {
        return abi.encodePacked(0x20, var_f);
    }
    
    /// @custom:selector    0x38bbfa50
    /// @custom:signature   Unresolved_38bbfa50(uint256 arg0, uint256 arg1, uint256 arg2) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    function Unresolved_38bbfa50(uint256 arg0, uint256 arg1, uint256 arg2) public {
        uint256 var_c = msg.data[0x20 + (0x04 + arg2):0x20 + (0x04 + arg2) + msg.data[0x04 + arg2]];
        require(store_a);
        if (store_p) {
            require(store_p.code.length);
            (bool success, bytes memory ret0) = address(store_p).getAddress{ gas: gasleft() - 0x02c6, value: 0 }(); // call
            require(success);
            require(store_p.code.length);
            (bool success, bytes memory ret0) = address(store_p).getAddress{ gas: gasleft() - 0x02c6, value: 0 }(); // call
            require(success);
            store_q = address(var_g) | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_q;
            require(store_r.code.length);
            (bool success, bytes memory ret0) = address(store_r).cbAddress{ gas: gasleft() - 0x02c6, value: 0 }(); // call
            require(success);
            require(msg.sender == address(var_g));
            store_g = store_g & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00ff;
            if (store_m) {
                if (uint8(store_g / 0x010000)) {
                    if (0 < var_g && (0x01 < var_g && 0x02 < var_g)) {
                        if ((0x0100000000000000000000000000000000000000000000000000000000000000 * (var_h / 0x0100000000000000000000000000000000000000000000000000000000000000) & 0xff00000000000000000000000000000000000000000000000000000000000000) == 0x0100000000000000000000000000000000000000000000000000000000000000) {
                            if (0x45 < var_g) {
                                require(var_g >= 0x20);
                            }
                        } else {
                            if (uint8(store_h / 0x0100) >= 0x03) {
                                store_g = 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00 & store_g;
                            } else {
                                if (getOraclizeWinnerGasFee <= 0) {
                                    store_h = 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00ff & store_h;
                                    store_g = 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00 & store_g;
                                } else {
                                    if (store_l < getOraclizeWinnerGasFee * unresolved_a9db9ce6) {
                                        store_h = 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00ff & store_h;
                                        store_g = 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00 & store_g;
                                    } else {
                                        store_g = 0x0100 | 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00ff & store_g;
                                        uint256 var_a = var_a + 0x20;
                                        require(0x20 > 0);
                                        if (0 < var_g) {
                                            uint256 var_a = 0x20 + (var_a + 0x20);
                                            if (memory.length >= var_a && store_p) {
                                                require(store_p.code.length);
                                                (bool success, bytes memory ret0) = address(store_p).getAddress{ gas: gasleft() - 0x02c6, value: 0 }(); // call
                                                require(success);
                                                require(store_p.code.length);
                                                (bool success, bytes memory ret0) = address(store_p).getAddress{ gas: gasleft() - 0x02c6, value: 0 }(); // call
                                                require(success);
                                                store_q = address(var_g) | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_q;
                                                require(store_r.code.length);
                                                (bool success, bytes memory ret0) = address(store_r).randomDS_getSessionPubKeyHash{ gas: gasleft() - 0x02c6, value: 0 }(); // call
                                                require(success);
                                                uint256 var_a = var_a + 0x60;
                                                uint256 var_a = var_a + 0x20;
                                                if (store_p) {
                                                    require(store_p.code.length);
                                                    (bool success, bytes memory ret0) = address(store_p).getAddress{ gas: gasleft() - 0x02c6, value: 0 }(); // call
                                                    require(success);
                                                    require(store_p.code.length);
                                                    (bool success, bytes memory ret0) = address(store_p).getAddress{ gas: gasleft() - 0x02c6, value: 0 }(); // call
                                                    require(success);
                                                    store_q = address(var_g) | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_q;
                                                    if (memory.length < var_a) {
                                                        if (!0x03) {
                                                            if (0 < var_g && (0x01 < var_g && 0x02 < var_g)) {
                                                                uint256 var_a = var_a + 0x20;
                                                                if (store_p) {
                                                                    if (address(0x146500cfd35b22e4a392fe0adc06de1a1368ed48).code.length <= 0) {
                                                                        require(store_p.code.length);
                                                                        (bool success, bytes memory ret0) = address(store_p).getAddress{ gas: gasleft() - 0x02c6, value: 0 }(); // call
                                                                        require(success);
                                                                        require(store_p.code.length);
                                                                        (bool success, bytes memory ret0) = address(store_p).getAddress{ gas: gasleft() - 0x02c6, value: 0 }(); // call
                                                                        require(success);
                                                                        store_q = address(var_g) | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_q;
                                                                        uint256 var_al = 0x20 + (0x20 + (0x04 + var_a)) - (0x04 + var_a);
                                                                        if (0 >= var_g) {
                                                                            if (!(0x1f & var_g)) {
                                                                                require(store_r.code.length);
                                                                                (bool success, bytes memory ret0) = address(store_r).Unresolved_2ef3accc{ gas: gasleft() - 0x02c6, value: 0 }(var_al, getOraclizeWinnerGasFee); // call
                                                                                require(success);
                                                                                if (var_an < 0x20) {
                                                                                    bytes var_g = sha256(var_ao & ~(0x0100 ** (0x20 - var_an) - 0x01) | var_g & 0x0100 ** (0x20 - var_an) - 0x01);
                                                                                    require(memory[memory[0x40]]);
                                                                                    storage_map_s[0] = keccak256(memory[var_a:var_a + (var_aw + (0x20 + (var_at + (var_a + 0x08))) - var_a)]);
                                                                                }
                                                                            } else {
                                                                                require(store_r.code.length);
                                                                                (bool success, bytes memory ret0) = address(store_r).Unresolved_00000000{ gas: gasleft() - 0x02c6, value: 0 }(var_al, getOraclizeWinnerGasFee); // call
                                                                                require(success);
                                                                            }
                                                                        }
                                                                    } else {
                                                                        store_t = 0x146500cfd35b22e4a392fe0adc06de1a1368ed48 | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_t;
                                                                        store_u = 0x01 + (var_g + var_g);
                                                                        if (var_g) {
                                                                            store_u[0] = var_ae;
                                                                        }
                                                                    }
                                                                }
                                                            }
                                                        } else {
                                                            uint256 var_a = var_a + 0x20;
                                                        }
                                                    } else {
                                                        uint256 var_a = memory.length + 0x80;
                                                    }
                                                }
                                            }
                                        }
                                    }
                                }
                            }
                            store_g = 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00ffff & store_g;
                            if (store_c < 0x02 && store_n > 0 && (0 < store_n && (store_c < 0x02 && (store_d && (uint32(uint32(type(uint256).max + store_n) / 0x02) < store_n && (uint32(uint32(type(uint256).max + store_n) / 0x02) < store_n && (keccak256(memory[var_a:var_a + (var_g + var_a - var_a)]) % store_d < store_v && keccak256(memory[var_a:var_a + (var_g + var_a - var_a)]) % store_d >= store_v))))) && uint32(uint32(type(uint256).max + store_n) / 0x02) < store_n)) {
                                if (!0x01) {
                                    store_g = 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00 & store_g;
                                } else {
                                    if (0 >= store_n) {
                                        store_n = 0;
                                        if (store_c < 0x02) {
                                            store_d = 0;
                                            store_l += store_d - store_d * uint8(0x64 - uint8(store_b / 0x0100000000000000000000)) / 0x64;
                                            store_w += 0x01;
                                            if (!store_w > store_w + 0x01) {
                                                store_w[0x04 * store_w] = address(var_g) | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_w[0x04 * store_w];
                                                store_y = var_c;
                                                store_z = var_ag;
                                                store_aa = uint64(var_bh) | 0xffffffffffffffffffffffffffffffffffffffffffffffff0000000000000000 & store_aa;
                                                store_h = uint8(uint8(0x01 + store_c) % 0x02) | 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00 & store_h;
                                                store_b = 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00 & store_b;
                                                store_e = unresolved_3e76018b;
                                                store_b = store_b & 0xffffffffffffffffffffffffffffffffffffffffffff00ffffffff00000000ff | 0x0100 * uint32((store_b & 0xffffffffffffffffffffffffffffffffffffffffffff00ffffffffffffffffff) / 0x010000000000);
                                                store_b = store_b & 0xffffffffffffffffffffffffffffffffffffff00ff00ffffffffffffffffffff | uint8((store_b & 0xffffffffffffffffffffffffffffffffffffff00ffffffffffffffffffffffff) / 0x010000000000000000000000) * 0x0100000000000000000000;
                                                payable(address(store_w[0x03 * uint32(uint32(type(uint256).max + store_n) / 0x02)].field_0)).transfer(store_d * uint8(0x64 - uint8(store_b / 0x0100000000000000000000)) / 0x64);
                                                require(success);
                                            }
                                        }
                                    }
                                }
                            }
                        }
                    }
                } else {
                    if (store_c < 0x02 && store_n > 0) {
                        store_g = 0x010000 | 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00ffff & store_g;
                        if (getOraclizeWinnerGasFee <= 0) {
                            store_h = 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00ff & store_h;
                            store_g = 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00 & store_g;
                        } else {
                            if (store_l < getOraclizeWinnerGasFee * unresolved_a9db9ce6) {
                                store_h = 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00ff & store_h;
                                store_g = 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00 & store_g;
                            } else {
                                store_g = 0x0100 | 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00ff & store_g;
                                uint256 var_a = var_a + 0x20;
                                require(0x20 > 0);
                                if (0 < var_g) {
                                    uint256 var_a = 0x20 + (var_a + 0x20);
                                    if (memory.length < var_a) {
                                        if (store_p && !store_p.code.length) {
                                            require(store_p.code.length);
                                            (bool success, bytes memory ret0) = address(store_p).getAddress{ gas: gasleft() - 0x02c6, value: 0 }(); // call
                                            require(success);
                                        }
                                    } else {
                                        if (store_p) {
                                            require(store_p.code.length);
                                            (bool success, bytes memory ret0) = address(store_p).getAddress{ gas: gasleft() - 0x02c6, value: 0 }(); // call
                                            require(success);
                                            require(store_p.code.length);
                                            (bool success, bytes memory ret0) = address(store_p).getAddress{ gas: gasleft() - 0x02c6, value: 0 }(); // call
                                            require(success);
                                            store_q = address(var_g) | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_q;
                                            require(store_r.code.length);
                                            (bool success, bytes memory ret0) = address(store_r).randomDS_getSessionPubKeyHash{ gas: gasleft() - 0x02c6, value: 0 }(); // call
                                            require(success);
                                            uint256 var_a = var_a + 0x60;
                                            uint256 var_a = var_a + 0x20;
                                            if (store_p) {
                                                require(store_p.code.length);
                                                (bool success, bytes memory ret0) = address(store_p).getAddress{ gas: gasleft() - 0x02c6, value: 0 }(); // call
                                                require(success);
                                                require(store_p.code.length);
                                                (bool success, bytes memory ret0) = address(store_p).getAddress{ gas: gasleft() - 0x02c6, value: 0 }(); // call
                                                require(success);
                                                store_q = address(var_g) | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_q;
                                                if (memory.length < var_a) {
                                                    if (!0x03) {
                                                        if (0 < var_g && (0x01 < var_g && 0x02 < var_g)) {
                                                            uint256 var_a = var_a + 0x20;
                                                            if (store_p) {
                                                                if (address(0x146500cfd35b22e4a392fe0adc06de1a1368ed48).code.length <= 0) {
                                                                    require(store_p.code.length);
                                                                    (bool success, bytes memory ret0) = address(store_p).getAddress{ gas: gasleft() - 0x02c6, value: 0 }(); // call
                                                                    require(success);
                                                                    require(store_p.code.length);
                                                                    (bool success, bytes memory ret0) = address(store_p).getAddress{ gas: gasleft() - 0x02c6, value: 0 }(); // call
                                                                    require(success);
                                                                    store_q = address(var_g) | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_q;
                                                                    uint256 var_al = 0x20 + (0x20 + (0x04 + var_a)) - (0x04 + var_a);
                                                                    if (0 >= var_g) {
                                                                        if (!(0x1f & var_g)) {
                                                                            require(store_r.code.length);
                                                                            (bool success, bytes memory ret0) = address(store_r).Unresolved_2ef3accc{ gas: gasleft() - 0x02c6, value: 0 }(var_al, getOraclizeWinnerGasFee); // call
                                                                            require(success);
                                                                            if (var_an < 0x20) {
                                                                                bytes var_g = sha256(var_ao & ~(0x0100 ** (0x20 - var_an) - 0x01) | var_g & 0x0100 ** (0x20 - var_an) - 0x01);
                                                                                require(memory[memory[0x40]]);
                                                                                storage_map_s[0] = keccak256(memory[var_a:var_a + (var_aw + (0x20 + (var_at + (var_a + 0x08))) - var_a)]);
                                                                            }
                                                                        } else {
                                                                            require(store_r.code.length);
                                                                            (bool success, bytes memory ret0) = address(store_r).Unresolved_00000000{ gas: gasleft() - 0x02c6, value: 0 }(var_al, getOraclizeWinnerGasFee); // call
                                                                            require(success);
                                                                        }
                                                                    }
                                                                } else {
                                                                    store_t = 0x146500cfd35b22e4a392fe0adc06de1a1368ed48 | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_t;
                                                                    store_u = 0x01 + (var_g + var_g);
                                                                    if (var_g) {
                                                                        store_u[0] = var_ae;
                                                                    }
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
        }
    }
    
    /// @custom:selector    0x39eb3491
    /// @custom:signature   Unresolved_39eb3491() public view returns (uint32)
    function Unresolved_39eb3491() public view returns (uint32) {
        return uint32(store_b / 0x0100);
    }
    
    /// @custom:selector    0x46ff64f3
    /// @custom:signature   Unresolved_46ff64f3(uint256 arg0) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_46ff64f3(uint256 arg0) public {
        require(store_a);
        require(store_a == msg.sender);
        require(arg0 > 0);
        unresolved_bd3a5208 = arg0;
    }
    
    /// @custom:selector    0x4d9b3735
    /// @custom:signature   Unresolved_4d9b3735() public view returns (uint256)
    function Unresolved_4d9b3735() public view returns (uint256) {
        return store_l;
    }
    
    /// @custom:selector    0x5215cc59
    /// @custom:signature   Unresolved_5215cc59(uint32 arg0) public
    /// @param              arg0 ["uint32", "bytes4", "int32"]
    function Unresolved_5215cc59(uint32 arg0) public {
        require(store_a);
        require(store_a == msg.sender);
        require(unresolved_d264a878 > 0);
        store_ad = arg0 | 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffff00000000 & store_ad;
    }
    
    /// @custom:selector    0x5e9e2226
    /// @custom:signature   Unresolved_5e9e2226(uint256 arg0) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_5e9e2226(uint256 arg0) public {
        require(store_a);
        require(store_a == msg.sender);
        require(arg0 > 0);
        getOraclizeWinnerGasFee = arg0;
    }
    
    /// @custom:selector    0x616fbee7
    /// @custom:signature   Unresolved_616fbee7(uint256 arg0) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_616fbee7(uint256 arg0) public {
        require(store_a);
        require(store_a == msg.sender);
        unresolved_3e76018b = arg0;
        store_b = 0x01 | 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00 & store_b;
    }
    
    /// @custom:selector    0x71c82c14
    /// @custom:signature   Unresolved_71c82c14(uint256 arg0) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_71c82c14(uint256 arg0) public {
        require(store_a);
        require(store_a == msg.sender);
        require(arg0 > 0);
        unresolved_a9db9ce6 = arg0;
        if (store_p) {
            if (address(0x146500cfd35b22e4a392fe0adc06de1a1368ed48).code.length <= 0) {
                require(store_p.code.length);
                (bool success, bytes memory ret0) = address(store_p).getAddress{ gas: gasleft() - 0x02c6, value: 0 }(); // call
                require(success);
                require(store_p.code.length);
                (bool success, bytes memory ret0) = address(store_p).getAddress{ gas: gasleft() - 0x02c6, value: 0 }(); // call
                require(success);
                store_q = address(var_d) | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_q;
                require(store_r.code.length);
                (bool success, bytes memory ret0) = address(store_r).setCustomGasPrice{ gas: gasleft() - 0x02c6, value: 0 }(arg0); // call
                require(success);
            } else {
                store_t = 0x146500cfd35b22e4a392fe0adc06de1a1368ed48 | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_t;
                store_u = 0x01 + (var_d + var_d);
                if (var_d) {
                    store_u[0] = var_g;
                }
            }
        }
    }
    
    /// @custom:selector    0x913967d0
    /// @custom:signature   Unresolved_913967d0() public view returns (bool)
    function Unresolved_913967d0() public view returns (bool) {
        return uint8(store_b / 0x010000000000000000000000);
    }
    
    /// @custom:selector    0x9161f789
    /// @custom:signature   Unresolved_9161f789() public view returns (uint256)
    function Unresolved_9161f789() public view returns (uint256) {
        if ((unresolved_bd3a5208 + getOraclizeWinnerGasFee) * unresolved_a9db9ce6) {
            return store_l / ((unresolved_bd3a5208 + getOraclizeWinnerGasFee) * unresolved_a9db9ce6);
        }
    }
    
    /// @custom:selector    0xa26759cb
    /// @custom:signature   Unresolved_a26759cb() public payable
    function Unresolved_a26759cb() public payable {
        require(store_a);
        require(store_a == msg.sender);
        store_l += msg.value;
    }
    
    /// @custom:selector    0xd4b795c0
    /// @custom:signature   Unresolved_d4b795c0() public view returns (uint256)
    function Unresolved_d4b795c0() public view returns (uint256) {
        if (store_c < 0x02) {
            return storage_map_ae[msg.sender];
        }
    }
    
    /// @custom:selector    0xd53abe1b
    /// @custom:signature   Unresolved_d53abe1b(uint256 arg0) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_d53abe1b(uint256 arg0) public {
        require(store_a);
        require(store_a == msg.sender);
        require(store_m);
        store_g = 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00 & store_g;
        if (arg0) {
            store_g = 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00ffff & store_g;
            if (store_c < 0x02) {
                if (0 >= store_n) {
                    store_n = 0;
                    store_h = uint8(uint8(0x01 + store_c) % 0x02) | 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00 & store_h;
                    store_b = 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00 & store_b;
                    store_e = unresolved_3e76018b;
                    store_b = store_b & 0xffffffffffffffffffffffffffffffffffffffffffff00ffffffff00000000ff | 0x0100 * uint32((store_b & 0xffffffffffffffffffffffffffffffffffffffffffff00ffffffffffffffffff) / 0x010000000000);
                    if (uint8(store_b / 0x01000000000000000000000000)) {
                        store_b = store_b & 0xffffffffffffffffffffffffffffffffffffff00ff00ffffffffffffffffffff | uint8((store_b & 0xffffffffffffffffffffffffffffffffffffff00ffffffffffffffffffffffff) / 0x010000000000000000000000) * 0x0100000000000000000000;
                    }
                } else {
                    if (0 < store_n && (store_c < 0x02 && store_c < 0x02)) {
                        storage_map_af[store_n[0].field_0.field_0] = 0;
                        payable(address(store_n[0].field_0.field_0)).transfer(storage_map_af[store_n[0].field_0.field_0]);
                        require(success);
                    }
                }
            }
        }
    }
    
    /// @custom:selector    0xe66dde38
    /// @custom:signature   Unresolved_e66dde38(uint256 arg0) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_e66dde38(uint256 arg0) public {
        require(store_a);
        require(store_a == msg.sender);
        require(unresolved_a9db9ce6 > 0);
        require(!store_m);
        store_g = 0x01 | 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00 & store_g;
        if (uint8((0x01 | 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00 & store_g) / 0x0100) && (arg0 && uint8(store_g / 0x010000))) {
            if (getOraclizeWinnerGasFee <= 0) {
                store_h = 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00ff & store_h;
                store_g = 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00 & store_g;
            } else {
                if (store_l < getOraclizeWinnerGasFee * unresolved_a9db9ce6) {
                    store_h = 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00ff & store_h;
                    store_g = 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00 & store_g;
                } else {
                    store_g = 0x0100 | 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00ff & store_g;
                    uint256 var_a = var_a + 0x20;
                    require(0x20 > 0);
                    if (0 < var_h) {
                        uint256 var_a = 0x20 + (var_a + 0x20);
                        if (memory.length >= var_a && store_p) {
                            require(store_p.code.length);
                            (bool success, bytes memory ret0) = address(store_p).getAddress{ gas: gasleft() - 0x02c6, value: 0 }(); // call
                            require(success);
                            require(store_p.code.length);
                            (bool success, bytes memory ret0) = address(store_p).getAddress{ gas: gasleft() - 0x02c6, value: 0 }(); // call
                            require(success);
                            store_q = address(var_h) | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_q;
                            require(store_r.code.length);
                            (bool success, bytes memory ret0) = address(store_r).randomDS_getSessionPubKeyHash{ gas: gasleft() - 0x02c6, value: 0 }(); // call
                            require(success);
                            uint256 var_a = var_a + 0x60;
                            uint256 var_a = var_a + 0x20;
                            if (store_p) {
                                require(store_p.code.length);
                                (bool success, bytes memory ret0) = address(store_p).getAddress{ gas: gasleft() - 0x02c6, value: 0 }(); // call
                                require(success);
                                require(store_p.code.length);
                                (bool success, bytes memory ret0) = address(store_p).getAddress{ gas: gasleft() - 0x02c6, value: 0 }(); // call
                                require(success);
                                store_q = address(var_h) | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_q;
                                if (memory.length < var_a) {
                                    if (!0x03) {
                                        if (0 < var_h && (0x01 < var_h && 0x02 < var_h)) {
                                            uint256 var_a = var_a + 0x20;
                                            if (store_p) {
                                                if (address(0x146500cfd35b22e4a392fe0adc06de1a1368ed48).code.length <= 0) {
                                                    require(store_p.code.length);
                                                    (bool success, bytes memory ret0) = address(store_p).getAddress{ gas: gasleft() - 0x02c6, value: 0 }(); // call
                                                    require(success);
                                                    require(store_p.code.length);
                                                    (bool success, bytes memory ret0) = address(store_p).getAddress{ gas: gasleft() - 0x02c6, value: 0 }(); // call
                                                    require(success);
                                                    store_q = address(var_h) | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_q;
                                                    uint256 var_ac = 0x20 + (0x20 + (0x04 + var_a)) - (0x04 + var_a);
                                                    var_ad = var_h;
                                                    if (0 >= var_h) {
                                                        if (!(0x1f & var_h)) {
                                                            require(store_r.code.length);
                                                            (bool success, bytes memory ret0) = address(store_r).Unresolved_2ef3accc{ gas: gasleft() - 0x02c6, value: 0 }(var_ac, getOraclizeWinnerGasFee); // call
                                                            require(success);
                                                            uint256 var_a = var_a + 0x20;
                                                            if (memory.length < var_a) {
                                                                uint256 var_a = var_a + (0x20 + 0x20 * var_h);
                                                                if (!var_h) {
                                                                    if (memory.length >= var_a) {
                                                                        uint256 var_a = 0x20 + (memory.length + 0x20);
                                                                        if (0x01 <= 0 && 0 >= var_h) {
                                                                            uint256 var_al = 0x20 + (0x20 + (0x20 + (0x20 + (0x04 + var_a)))) - (0x04 + var_a);
                                                                            if (0 >= var_h) {
                                                                                if (!(0x1f & var_h)) {
                                                                                    if (0 >= var_ap) {
                                                                                        if (!(0x1f & var_ap)) {
                                                                                            require(store_r.code.length);
                                                                                            (bool success, bytes memory ret0) = address(store_r).Unresolved_c55c1cb6{ gas: gasleft() - 0x25ee, value: var_h }(0, var_al); // call
                                                                                            require(success);
                                                                                            if (var_aq < 0x20) {
                                                                                                bytes var_h = sha256(var_ar & ~(0x0100 ** (0x20 - var_aq) - 0x01) | var_h & 0x0100 ** (0x20 - var_aq) - 0x01);
                                                                                                require(memory[memory[0x40]]);
                                                                                                storage_map_s[var_h] = keccak256(memory[var_a:var_a + (var_ba + (0x20 + (var_ax + (var_a + 0x08))) - var_a)]);
                                                                                            }
                                                                                        } else {
                                                                                            require(store_r.code.length);
                                                                                            (bool success, bytes memory ret0) = address(store_r).Unresolved_00000000{ gas: gasleft() - 0x25ee, value: var_h }(0, var_al); // call
                                                                                            require(success);
                                                                                        }
                                                                                    }
                                                                                } else {
                                                                                    if (0 < var_ap) {
                                                                                        require(store_r.code.length);
                                                                                        (bool success, bytes memory ret0) = address(store_r).Unresolved_00000000{ gas: gasleft() - 0x25ee, value: var_h }(0, var_al); // call
                                                                                        require(success);
                                                                                    }
                                                                                }
                                                                            }
                                                                        }
                                                                    }
                                                                } else {
                                                                    uint256 var_a = var_a + 0x20;
                                                                }
                                                            }
                                                        } else {
                                                            require(store_r.code.length);
                                                            (bool success, bytes memory ret0) = address(store_r).Unresolved_00000000{ gas: gasleft() - 0x02c6, value: 0 }(var_ac, getOraclizeWinnerGasFee, var_ad, ~(0x0100 ** (0x20 - (0x1f & var_h)) - 0x01) & var_bw, var_bx); // call
                                                            require(success);
                                                        }
                                                    }
                                                } else {
                                                    store_t = 0x146500cfd35b22e4a392fe0adc06de1a1368ed48 | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_t;
                                                    store_u = 0x01 + (var_h + var_h);
                                                    if (var_h) {
                                                        store_u[0] = var_v;
                                                    }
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
    
    /// @custom:selector    0xfef5ae43
    /// @custom:signature   Unresolved_fef5ae43() public payable
    function Unresolved_fef5ae43() public payable {
        require(store_a);
        require(msg.value > store_e);
        require(store_m);
        if (!uint8(store_g / 0x010000)) {
            if (uint32(store_b / 0x0100)) {
                require(!uint32(store_b / 0x0100));
            }
        } else {
            if (!uint32(store_b / 0x0100)) {
                require(!uint32(store_b / 0x0100));
            } else {
                if ((store_c + 0x01) % 0x02 < 0x02) {
                    require(store_ag < uint32(store_b / 0x0100));
                    if ((store_c + 0x01) % 0x02 < 0x02) {
                        store_ag += 0x01;
                        if (!store_ag > store_ag + 0x01 && (store_c + 0x01) % 0x02 < 0x02) {
                            store_ag[0x03 * store_ag] = address(var_f) | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_ag[0x03 * store_ag];
                            store_ai = var_g;
                            store_aj = var_h;
                            if ((store_c + 0x01) % 0x02 < 0x02) {
                                storage_map_ak[msg.sender] += msg.value;
                                if ((store_c + 0x01) % 0x02 < 0x02) {
                                    store_ah += msg.value;
                                }
                            }
                        }
                    }
                }
            }
        }
    }
}
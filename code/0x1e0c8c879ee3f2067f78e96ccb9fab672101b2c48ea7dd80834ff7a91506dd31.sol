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
    
    address store_q; // storage slot: 0x00
    bytes32 store_u; // storage slot: 0x00
    address store_s; // storage slot: 0x01
    bytes32 store_r; // storage slot: 0x01
    bytes32[] store_v; // storage slot: 0x02
    address store_a; // storage slot: 0x05
    uint256 store_m; // storage slot: 0x06
    bytes32 store_h; // storage slot: 0x07
    uint8 store_n; // storage slot: 0x07
    uint256 store_k; // storage slot: 0x08
    bytes32 store_i; // storage slot: 0x0e
    uint8 store_c; // storage slot: 0x0e
    bytes32 store_e; // storage slot: 0x0f
    uint256 public unresolved_3e76018b; // storage slot: 0x10
    bytes32 store_b; // storage slot: 0x11
    uint256 public unresolved_bd3a5208; // storage slot: 0x12
    uint256 public getOraclizeWinnerGasFee; // storage slot: 0x13
    uint256 public unresolved_a9db9ce6; // storage slot: 0x14
    bytes32 store_ab; // storage slot: 0x15
    uint32 public unresolved_d264a878; // storage slot: 0x15
    address store_x; // storage slot: 0x16
    bytes store_ac; // storage slot: 0x17
    bytes store_z; // storage slot: 0x18
    uint64 store_g; // storage slot: 0x19
    bytes32 store_ah; // storage slot: 0x01 + (0x03 * store_af + keccak256((store_c + 0x01) % 0x02 + 0x08))
    bytes32 store_ai; // storage slot: 0x02 + (0x03 * store_af + keccak256((store_c + 0x01) % 0x02 + 0x08))
    bytes32 store_w; // storage slot: 0x02 + (0x03 * uint32(uint32(0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff + store_o) / 0x02) + keccak256(store_c + 0x08))
    bytes32[] store_af; // storage slot: (store_c + 0x01) % 0x02 + 0x08
    uint256 store_ag; // storage slot: (store_c + 0x01) % 0x02 + 0x0c
    uint256 store_d; // storage slot: store_c + 0x0c
    uint256 store_o; // storage slot: store_c + 0x08
    
    mapping(uint256 => bytes32) storage_map_t; // storage slot: 0x03
    mapping(bytes32 => uint256) storage_map_l; // storage slot: 0x0a
    mapping(address => bytes32) storage_map_ad; // storage slot: 0x0a + store_c
    mapping(address => uint256) storage_map_aj; // storage slot: 0x0a + (store_c + 0x01) % 0x02
    mapping(bytes32 => uint256) storage_map_ae; // storage slot: store_c + 0x0a
    
    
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
    
    /// @custom:selector    0x2463de5a
    /// @custom:signature   getPastWinnerTimestamps() public view returns (bytes memory)
    function getPastWinnerTimestamps() public view returns (bytes memory) {
        return abi.encodePacked(0x20, var_g);
    }
    
    /// @custom:selector    0x0c2ec050
    /// @custom:signature   isCurrentRoundFinishing() public view returns (bool)
    function isCurrentRoundFinishing() public view returns (bool) {
        return uint8(store_h / 0x010000);
    }
    
    /// @custom:selector    0xb07a3107
    /// @custom:signature   isOraclizeQueued() public view returns (bool)
    function isOraclizeQueued() public view returns (bool) {
        return uint8(store_h / 0x0100);
    }
    
    /// @custom:selector    0x092a5cce
    /// @custom:signature   Unresolved_092a5cce() public
    function Unresolved_092a5cce() public {
        require(store_a);
        require(store_a == msg.sender);
        store_h = 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00ffff & store_h;
        if (0 >= 0x02) {
            store_i = uint8(uint8(0x01 + store_c) % 0x02) | 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00 & store_i;
            store_b = 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00 & store_b;
            store_e = unresolved_3e76018b;
            store_b = store_b & 0xffffffffffffffffffffffffffffffffffffffffffff00ffffffff00000000ff | 0x0100 * uint32((store_b & 0xffffffffffffffffffffffffffffffffffffffffffff00ffffffffffffffffff) / 0x010000000000);
            if (uint8(store_b / 0x01000000000000000000000000)) {
                store_b = store_b & 0xffffffffffffffffffffffffffffffffffffff00ff00ffffffffffffffffffff | uint8((store_b & 0xffffffffffffffffffffffffffffffffffffff00ffffffffffffffffffffffff) / 0x010000000000000000000000) * 0x0100000000000000000000;
            }
            selfdestruct(store_a);
        } else {
            if (0 < 0x02) {
                if (0 >= store_k) {
                    store_k = 0;
                } else {
                    if (0 < store_k && (0 < 0x02 && 0 < 0x02)) {
                        storage_map_l[store_k[0].field_0.field_0] = 0;
                        payable(address(store_k[0].field_0.field_0)).transfer(storage_map_l[store_k[0].field_0.field_0]);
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
        require(store_m >= arg0);
        store_m -= arg0;
        payable(address(store_a)).transfer(arg0);
        require(success);
    }
    
    /// @custom:selector    0x1c35e7ba
    /// @custom:signature   Unresolved_1c35e7ba() public
    function Unresolved_1c35e7ba() public {
        require(store_a);
        require(store_a == msg.sender);
        require(store_n);
        require(!uint8(store_h / 0x010000));
        if (store_c < 0x02 && store_o > 0) {
            store_h = 0x010000 | 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00ffff & store_h;
            if (getOraclizeWinnerGasFee <= 0) {
                store_i = 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00ff & store_i;
                store_h = 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00 & store_h;
            } else {
                if (store_m < getOraclizeWinnerGasFee * unresolved_a9db9ce6) {
                    store_i = 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00ff & store_i;
                    store_h = 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00 & store_h;
                } else {
                    store_h = 0x0100 | 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00ff & store_h;
                    uint256 var_a = var_a + 0x20;
                    require(0x20 > 0);
                    if (0 < var_k) {
                        uint256 var_a = 0x20 + (var_a + 0x20);
                        if (memory.length >= var_a && store_q) {
                            require(store_q.code.length);
                            (bool success, bytes memory ret0) = address(store_q).getAddress{ gas: gasleft() - 0x02c6, value: 0 }(); // call
                            require(success);
                            require(store_q.code.length);
                            (bool success, bytes memory ret0) = address(store_q).getAddress{ gas: gasleft() - 0x02c6, value: 0 }(); // call
                            require(success);
                            store_r = address(var_k) | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_r;
                            require(store_s.code.length);
                            (bool success, bytes memory ret0) = address(store_s).randomDS_getSessionPubKeyHash{ gas: gasleft() - 0x02c6, value: 0 }(); // call
                            require(success);
                            require(var_k >= 0x08);
                            if (0x38 >= 0x40) {
                                uint256 var_a = var_a + 0x80;
                                uint256 var_a = var_a + 0x20;
                                if (store_q) {
                                    require(store_q.code.length);
                                    (bool success, bytes memory ret0) = address(store_q).getAddress{ gas: gasleft() - 0x02c6, value: 0 }(); // call
                                    require(success);
                                    require(store_q.code.length);
                                    (bool success, bytes memory ret0) = address(store_q).getAddress{ gas: gasleft() - 0x02c6, value: 0 }(); // call
                                    require(success);
                                    store_r = address(var_k) | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_r;
                                    if (memory.length < var_a) {
                                        if (!0x04) {
                                            if (0 < var_k && (0x01 < var_k && (0x02 < var_k && 0x03 < var_k))) {
                                                uint256 var_a = var_a + 0x20;
                                                if (store_q) {
                                                    if (address(0x146500cfd35b22e4a392fe0adc06de1a1368ed48).code.length <= 0) {
                                                        require(store_q.code.length);
                                                        (bool success, bytes memory ret0) = address(store_q).getAddress{ gas: gasleft() - 0x02c6, value: 0 }(); // call
                                                        require(success);
                                                        require(store_q.code.length);
                                                        (bool success, bytes memory ret0) = address(store_q).getAddress{ gas: gasleft() - 0x02c6, value: 0 }(); // call
                                                        require(success);
                                                        store_r = address(var_k) | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_r;
                                                        uint256 var_am = 0x20 + (0x20 + (0x04 + var_a)) - (0x04 + var_a);
                                                        var_an = var_k;
                                                        if (0 >= var_k) {
                                                            if (!(0x1f & var_k)) {
                                                                require(store_s.code.length);
                                                                (bool success, bytes memory ret0) = address(store_s).Unresolved_2ef3accc{ gas: gasleft() - 0x02c6, value: 0 }(var_am, getOraclizeWinnerGasFee); // call
                                                                require(success);
                                                                uint256 var_a = 0x20 + (var_a + 0x20);
                                                                if (var_aw < 0x20) {
                                                                    bytes var_k = sha256(var_ay & ~(0x0100 ** (0x20 - var_aw) - 0x01) | var_k & 0x0100 ** (0x20 - var_aw) - 0x01);
                                                                    require(memory[memory[0x40]]);
                                                                    storage_map_t[0] = keccak256(memory[var_a:var_a + (var_bh + (0x20 + (var_be + (var_k + var_a))) - var_a)]);
                                                                }
                                                            } else {
                                                                require(store_s.code.length);
                                                                (bool success, bytes memory ret0) = address(store_s).Unresolved_00000000{ gas: gasleft() - 0x02c6, value: 0 }(var_am, var_ap / 0x0100000000000000000000000000000000000000000000000000000000, var_an, ~(0x0100 ** (0x20 - (0x1f & var_k)) - 0x01) & var_br); // call
                                                                require(success);
                                                            }
                                                        }
                                                    } else {
                                                        store_u = 0x146500cfd35b22e4a392fe0adc06de1a1368ed48 | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_u;
                                                        store_v = 0x01 + (var_k + var_k);
                                                        if (var_k) {
                                                            store_v[0] = var_ad;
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
    
    /// @custom:selector    0x2014e5d1
    /// @custom:signature   Unresolved_2014e5d1() public view returns (bool)
    function Unresolved_2014e5d1() public view returns (bool) {
        return store_n;
    }
    
    /// @custom:selector    0x27dc297e
    /// @custom:signature   Unresolved_27dc297e(uint256 arg0, uint256 arg1) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_27dc297e(uint256 arg0, uint256 arg1) public {
        uint256 var_a = var_a + (0x20 * ((msg.data[0x04 + arg1] + 0x1f) / 0x20) + 0x20);
        if (memory.length < var_a) {
            require(store_a);
            if (store_q) {
                require(store_q.code.length);
                (bool success, bytes memory ret0) = address(store_q).getAddress{ gas: gasleft() - 0x02c6, value: 0 }(); // call
                require(success);
                require(store_q.code.length);
                (bool success, bytes memory ret0) = address(store_q).getAddress{ gas: gasleft() - 0x02c6, value: 0 }(); // call
                require(success);
                store_r = address(var_g) | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_r;
                require(store_s.code.length);
                (bool success, bytes memory ret0) = address(store_s).cbAddress{ gas: gasleft() - 0x02c6, value: 0 }(); // call
                require(success);
                require(msg.sender == address(var_g));
                store_h = store_h & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00ff;
                if (store_n) {
                    if (uint8(store_h / 0x010000)) {
                        if (0 < var_g && (0x01 < var_g && 0x02 < var_g)) {
                            if ((0x0100000000000000000000000000000000000000000000000000000000000000 * (var_h / 0x0100000000000000000000000000000000000000000000000000000000000000) & 0xff00000000000000000000000000000000000000000000000000000000000000) == 0x0100000000000000000000000000000000000000000000000000000000000000) {
                                if (0x45 < var_g) {
                                    require(var_q >= 0x20);
                                }
                            } else {
                                if (uint8(store_i / 0x0100) >= 0x03) {
                                    store_h = 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00 & store_h;
                                } else {
                                    if (getOraclizeWinnerGasFee <= 0) {
                                        store_i = 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00ff & store_i;
                                        store_h = 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00 & store_h;
                                    } else {
                                        if (store_m < getOraclizeWinnerGasFee * unresolved_a9db9ce6) {
                                            store_i = 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00ff & store_i;
                                            store_h = 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00 & store_h;
                                        } else {
                                            store_h = 0x0100 | 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00ff & store_h;
                                            uint256 var_a = var_a + 0x20;
                                            require(0x20 > 0);
                                            if (0 < var_g) {
                                                uint256 var_a = 0x20 + (var_a + 0x20);
                                                if (memory.length >= var_a && store_q) {
                                                    if (address(0x146500cfd35b22e4a392fe0adc06de1a1368ed48).code.length <= 0) {
                                                        require(store_q.code.length);
                                                        (bool success, bytes memory ret0) = address(store_q).getAddress{ gas: gasleft() - 0x02c6, value: 0 }(); // call
                                                        require(success);
                                                        require(store_q.code.length);
                                                        (bool success, bytes memory ret0) = address(store_q).getAddress{ gas: gasleft() - 0x02c6, value: 0 }(); // call
                                                        require(success);
                                                        store_r = address(var_g) | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_r;
                                                        require(store_s.code.length);
                                                        (bool success, bytes memory ret0) = address(store_s).randomDS_getSessionPubKeyHash{ gas: gasleft() - 0x02c6, value: 0 }(); // call
                                                        require(success);
                                                    } else {
                                                        store_u = 0x146500cfd35b22e4a392fe0adc06de1a1368ed48 | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_u;
                                                        uint256 var_a = var_a + 0x40;
                                                        store_v = 0x01 + (var_g + var_g);
                                                        if (var_g) {
                                                            store_v[0] = var_ac;
                                                        }
                                                    }
                                                }
                                            }
                                        }
                                    }
                                }
                                store_h = 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00ffff & store_h;
                                if (store_c < 0x02 && store_o > 0 && (0 < store_o && (store_c < 0x02 && (store_d && (uint32(uint32(type(uint256).max + store_o) / 0x02) < store_o && (uint32(uint32(type(uint256).max + store_o) / 0x02) < store_o && (keccak256(memory[var_a:var_a + (var_g + var_a - var_a)]) % store_d < store_w && keccak256(memory[var_a:var_a + (var_g + var_a - var_a)]) % store_d >= store_w))))) && uint32(uint32(type(uint256).max + store_o) / 0x02) < store_o)) {
                                    if (!store_o[uint32(uint32(type(uint256).max + store_o) / 0x02) * 0x03].field_0.field_0) {
                                        store_h = 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00 & store_h;
                                    } else {
                                        if (0 >= store_o) {
                                            store_o = 0;
                                            if (store_c < 0x02) {
                                                store_d = 0;
                                                store_m += store_d - store_d * uint8(0x64 - uint8(store_b / 0x0100000000000000000000)) / 0x64;
                                                store_x += 0x01;
                                            }
                                        }
                                    }
                                }
                            }
                        }
                    } else {
                        if (store_c < 0x02 && store_o > 0) {
                            store_h = 0x010000 | 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00ffff & store_h;
                            if (getOraclizeWinnerGasFee <= 0) {
                                store_i = 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00ff & store_i;
                                store_h = 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00 & store_h;
                            } else {
                                if (store_m < getOraclizeWinnerGasFee * unresolved_a9db9ce6) {
                                    store_i = 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00ff & store_i;
                                    store_h = 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00 & store_h;
                                } else {
                                    store_h = 0x0100 | 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00ff & store_h;
                                    uint256 var_a = var_a + 0x20;
                                    require(0x20 > 0);
                                    if (0 < var_g) {
                                        uint256 var_a = 0x20 + (var_a + 0x20);
                                        if (memory.length >= var_a && store_q) {
                                            if (address(0x146500cfd35b22e4a392fe0adc06de1a1368ed48).code.length <= 0) {
                                                require(store_q.code.length);
                                                (bool success, bytes memory ret0) = address(store_q).getAddress{ gas: gasleft() - 0x02c6, value: 0 }(); // call
                                                require(success);
                                                require(store_q.code.length);
                                                (bool success, bytes memory ret0) = address(store_q).getAddress{ gas: gasleft() - 0x02c6, value: 0 }(); // call
                                                require(success);
                                                store_r = address(var_g) | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_r;
                                                require(store_s.code.length);
                                                (bool success, bytes memory ret0) = address(store_s).randomDS_getSessionPubKeyHash{ gas: gasleft() - 0x02c6, value: 0 }(); // call
                                                require(success);
                                            } else {
                                                store_u = 0x146500cfd35b22e4a392fe0adc06de1a1368ed48 | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_u;
                                                store_v = 0x01 + (var_g + var_g);
                                                if (var_g) {
                                                    store_v[0] = var_ac;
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
    
    /// @custom:selector    0x38bbfa50
    /// @custom:signature   Unresolved_38bbfa50(uint256 arg0, uint256 arg1, uint256 arg2) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    function Unresolved_38bbfa50(uint256 arg0, uint256 arg1, uint256 arg2) public {
        require(store_a);
        if (store_q) {
            require(store_q.code.length);
            (bool success, bytes memory ret0) = address(store_q).getAddress{ gas: gasleft() - 0x02c6, value: 0 }(); // call
            require(success);
            require(store_q.code.length);
            (bool success, bytes memory ret0) = address(store_q).getAddress{ gas: gasleft() - 0x02c6, value: 0 }(); // call
            require(success);
            store_r = address(var_g) | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_r;
            require(store_s.code.length);
            (bool success, bytes memory ret0) = address(store_s).cbAddress{ gas: gasleft() - 0x02c6, value: 0 }(); // call
            require(success);
            require(msg.sender == address(var_g));
            store_h = store_h & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00ff;
            if (store_n) {
                if (uint8(store_h / 0x010000)) {
                    if (0 < var_g && (0x01 < var_g && 0x02 < var_g)) {
                        if ((0x0100000000000000000000000000000000000000000000000000000000000000 * (var_h / 0x0100000000000000000000000000000000000000000000000000000000000000) & 0xff00000000000000000000000000000000000000000000000000000000000000) == 0x0100000000000000000000000000000000000000000000000000000000000000) {
                            if (0x45 < var_g) {
                                require(var_g >= 0x20);
                            }
                        } else {
                            if (uint8(store_i / 0x0100) >= 0x03) {
                                store_h = 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00 & store_h;
                            } else {
                                if (getOraclizeWinnerGasFee <= 0) {
                                    store_i = 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00ff & store_i;
                                    store_h = 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00 & store_h;
                                } else {
                                    if (store_m < getOraclizeWinnerGasFee * unresolved_a9db9ce6) {
                                        store_i = 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00ff & store_i;
                                        store_h = 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00 & store_h;
                                    } else {
                                        store_h = 0x0100 | 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00ff & store_h;
                                        uint256 var_a = var_a + 0x20;
                                        require(0x20 > 0);
                                        if (0 < var_g) {
                                            uint256 var_a = 0x20 + (var_a + 0x20);
                                            if (memory.length >= var_a && store_q) {
                                                if (address(0x146500cfd35b22e4a392fe0adc06de1a1368ed48).code.length <= 0) {
                                                    require(store_q.code.length);
                                                    (bool success, bytes memory ret0) = address(store_q).getAddress{ gas: gasleft() - 0x02c6, value: 0 }(); // call
                                                    require(success);
                                                    require(store_q.code.length);
                                                    (bool success, bytes memory ret0) = address(store_q).getAddress{ gas: gasleft() - 0x02c6, value: 0 }(); // call
                                                    require(success);
                                                    store_r = address(var_g) | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_r;
                                                    require(store_s.code.length);
                                                    (bool success, bytes memory ret0) = address(store_s).randomDS_getSessionPubKeyHash{ gas: gasleft() - 0x02c6, value: 0 }(); // call
                                                    require(success);
                                                } else {
                                                    store_u = 0x146500cfd35b22e4a392fe0adc06de1a1368ed48 | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_u;
                                                    uint256 var_a = var_a + 0x40;
                                                    store_v = 0x01 + (var_g + var_g);
                                                    if (var_g) {
                                                        store_v[0] = var_ab;
                                                    }
                                                }
                                            }
                                        }
                                    }
                                }
                            }
                            store_h = 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00ffff & store_h;
                            if (store_c < 0x02 && store_o > 0 && (0 < store_o && (store_c < 0x02 && (store_d && (uint32(uint32(type(uint256).max + store_o) / 0x02) < store_o && (uint32(uint32(type(uint256).max + store_o) / 0x02) < store_o && (keccak256(memory[var_a:var_a + (var_g + var_a - var_a)]) % store_d < store_w && keccak256(memory[var_a:var_a + (var_g + var_a - var_a)]) % store_d >= store_w))))) && uint32(uint32(type(uint256).max + store_o) / 0x02) < store_o)) {
                                if (!store_o[uint32(uint32(type(uint256).max + store_o) / 0x02) * 0x03].field_0.field_0) {
                                    store_h = 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00 & store_h;
                                } else {
                                    if (0 >= store_o) {
                                        store_o = 0;
                                        if (store_c < 0x02) {
                                            store_d = 0;
                                            store_m += store_d - store_d * uint8(0x64 - uint8(store_b / 0x0100000000000000000000)) / 0x64;
                                            store_x += 0x01;
                                        }
                                    }
                                }
                            }
                        }
                    }
                } else {
                    if (store_c < 0x02 && store_o > 0) {
                        store_h = 0x010000 | 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00ffff & store_h;
                        if (getOraclizeWinnerGasFee <= 0) {
                            store_i = 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00ff & store_i;
                            store_h = 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00 & store_h;
                        } else {
                            if (store_m < getOraclizeWinnerGasFee * unresolved_a9db9ce6) {
                                store_i = 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00ff & store_i;
                                store_h = 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00 & store_h;
                            } else {
                                store_h = 0x0100 | 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00ff & store_h;
                                uint256 var_a = var_a + 0x20;
                                require(0x20 > 0);
                                if (0 < var_g) {
                                    uint256 var_a = 0x20 + (var_a + 0x20);
                                    if (memory.length >= var_a && store_q) {
                                        if (address(0x146500cfd35b22e4a392fe0adc06de1a1368ed48).code.length <= 0) {
                                            require(store_q.code.length);
                                            (bool success, bytes memory ret0) = address(store_q).getAddress{ gas: gasleft() - 0x02c6, value: 0 }(); // call
                                            require(success);
                                            require(store_q.code.length);
                                            (bool success, bytes memory ret0) = address(store_q).getAddress{ gas: gasleft() - 0x02c6, value: 0 }(); // call
                                            require(success);
                                            store_r = address(var_g) | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_r;
                                            require(store_s.code.length);
                                            (bool success, bytes memory ret0) = address(store_s).randomDS_getSessionPubKeyHash{ gas: gasleft() - 0x02c6, value: 0 }(); // call
                                            require(success);
                                        } else {
                                            store_u = 0x146500cfd35b22e4a392fe0adc06de1a1368ed48 | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_u;
                                            store_v = 0x01 + (var_g + var_g);
                                            if (var_g) {
                                                store_v[0] = var_ab;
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
    
    /// @custom:selector    0x4a790540
    /// @custom:signature   Unresolved_4a790540() public view returns (bytes memory)
    function Unresolved_4a790540() public view returns (bytes memory) {
        return abi.encodePacked(0x20, var_g);
    }
    
    /// @custom:selector    0x4d9b3735
    /// @custom:signature   Unresolved_4d9b3735() public view returns (uint256)
    function Unresolved_4d9b3735() public view returns (uint256) {
        return store_m;
    }
    
    /// @custom:selector    0x4fb7f1d7
    /// @custom:signature   Unresolved_4fb7f1d7() public view returns (bytes memory)
    function Unresolved_4fb7f1d7() public view returns (bytes memory) {
        return abi.encodePacked(0x20, var_g);
    }
    
    /// @custom:selector    0x5215cc59
    /// @custom:signature   Unresolved_5215cc59(uint32 arg0) public
    /// @param              arg0 ["uint32", "bytes4", "int32"]
    function Unresolved_5215cc59(uint32 arg0) public {
        require(store_a);
        require(store_a == msg.sender);
        require(unresolved_d264a878 > 0);
        store_ab = arg0 | 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffff00000000 & store_ab;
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
        if (store_q) {
            if (address(0x146500cfd35b22e4a392fe0adc06de1a1368ed48).code.length <= 0) {
                require(store_q.code.length);
                (bool success, bytes memory ret0) = address(store_q).getAddress{ gas: gasleft() - 0x02c6, value: 0 }(); // call
                require(success);
                require(store_q.code.length);
                (bool success, bytes memory ret0) = address(store_q).getAddress{ gas: gasleft() - 0x02c6, value: 0 }(); // call
                require(success);
                store_r = address(var_d) | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_r;
                require(store_s.code.length);
                (bool success, bytes memory ret0) = address(store_s).setCustomGasPrice{ gas: gasleft() - 0x02c6, value: 0 }(arg0); // call
                require(success);
            } else {
                store_u = 0x146500cfd35b22e4a392fe0adc06de1a1368ed48 | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_u;
                store_v = 0x01 + (var_d + var_d);
                if (var_d) {
                    store_v[0] = var_g;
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
            return store_m / ((unresolved_bd3a5208 + getOraclizeWinnerGasFee) * unresolved_a9db9ce6);
        }
    }
    
    /// @custom:selector    0xa26759cb
    /// @custom:signature   Unresolved_a26759cb() public payable
    function Unresolved_a26759cb() public payable {
        require(store_a);
        require(store_a == msg.sender);
        store_m += msg.value;
    }
    
    /// @custom:selector    0xb778e69e
    /// @custom:signature   Unresolved_b778e69e() public view returns (bytes memory)
    function Unresolved_b778e69e() public view returns (bytes memory) {
        return abi.encodePacked(0x20, var_g);
    }
    
    /// @custom:selector    0xd4b795c0
    /// @custom:signature   Unresolved_d4b795c0() public view returns (uint256)
    function Unresolved_d4b795c0() public view returns (uint256) {
        if (store_c < 0x02) {
            return storage_map_ad[msg.sender];
        }
    }
    
    /// @custom:selector    0xd53abe1b
    /// @custom:signature   Unresolved_d53abe1b(uint256 arg0) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_d53abe1b(uint256 arg0) public {
        require(store_a);
        require(store_a == msg.sender);
        require(store_n);
        store_h = 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00 & store_h;
        if (arg0) {
            store_h = 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00ffff & store_h;
            if (store_c < 0x02) {
                if (0 >= store_o) {
                    store_o = 0;
                    store_i = uint8(uint8(0x01 + store_c) % 0x02) | 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00 & store_i;
                    store_b = 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00 & store_b;
                    store_e = unresolved_3e76018b;
                    store_b = store_b & 0xffffffffffffffffffffffffffffffffffffffffffff00ffffffff00000000ff | 0x0100 * uint32((store_b & 0xffffffffffffffffffffffffffffffffffffffffffff00ffffffffffffffffff) / 0x010000000000);
                    if (uint8(store_b / 0x01000000000000000000000000)) {
                        store_b = store_b & 0xffffffffffffffffffffffffffffffffffffff00ff00ffffffffffffffffffff | uint8((store_b & 0xffffffffffffffffffffffffffffffffffffff00ffffffffffffffffffffffff) / 0x010000000000000000000000) * 0x0100000000000000000000;
                    }
                } else {
                    if (0 < store_o && (store_c < 0x02 && store_c < 0x02)) {
                        storage_map_ae[store_o[0].field_0.field_0] = 0;
                        payable(address(store_o[0].field_0.field_0)).transfer(storage_map_ae[store_o[0].field_0.field_0]);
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
        require(!store_n);
        store_h = 0x01 | 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00 & store_h;
        if (uint8((0x01 | 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00 & store_h) / 0x0100) && (arg0 && uint8(store_h / 0x010000))) {
            if (getOraclizeWinnerGasFee <= 0) {
                store_i = 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00ff & store_i;
                store_h = 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00 & store_h;
            } else {
                if (store_m < getOraclizeWinnerGasFee * unresolved_a9db9ce6) {
                    store_i = 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00ff & store_i;
                    store_h = 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00 & store_h;
                } else {
                    store_h = 0x0100 | 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00ff & store_h;
                    uint256 var_a = var_a + 0x20;
                    require(0x20 > 0);
                    if (0 < var_k) {
                        uint256 var_a = 0x20 + (var_a + 0x20);
                        if (memory.length >= var_a && store_q) {
                            require(store_q.code.length);
                            (bool success, bytes memory ret0) = address(store_q).getAddress{ gas: gasleft() - 0x02c6, value: 0 }(); // call
                            require(success);
                            require(store_q.code.length);
                            (bool success, bytes memory ret0) = address(store_q).getAddress{ gas: gasleft() - 0x02c6, value: 0 }(); // call
                            require(success);
                            store_r = address(var_k) | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_r;
                            require(store_s.code.length);
                            (bool success, bytes memory ret0) = address(store_s).randomDS_getSessionPubKeyHash{ gas: gasleft() - 0x02c6, value: 0 }(); // call
                            require(success);
                            require(var_k >= 0x08);
                            if (0x38 >= 0x40) {
                                uint256 var_a = var_a + 0x80;
                                uint256 var_a = var_a + 0x20;
                                if (store_q) {
                                    require(store_q.code.length);
                                    (bool success, bytes memory ret0) = address(store_q).getAddress{ gas: gasleft() - 0x02c6, value: 0 }(); // call
                                    require(success);
                                    require(store_q.code.length);
                                    (bool success, bytes memory ret0) = address(store_q).getAddress{ gas: gasleft() - 0x02c6, value: 0 }(); // call
                                    require(success);
                                    store_r = address(var_k) | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_r;
                                    if (memory.length < var_a) {
                                        if (!0x04) {
                                            if (0 < var_k && (0x01 < var_k && (0x02 < var_k && 0x03 < var_k))) {
                                                uint256 var_a = var_a + 0x20;
                                                if (store_q) {
                                                    if (address(0x146500cfd35b22e4a392fe0adc06de1a1368ed48).code.length <= 0) {
                                                        require(store_q.code.length);
                                                        (bool success, bytes memory ret0) = address(store_q).getAddress{ gas: gasleft() - 0x02c6, value: 0 }(); // call
                                                        require(success);
                                                        require(store_q.code.length);
                                                        (bool success, bytes memory ret0) = address(store_q).getAddress{ gas: gasleft() - 0x02c6, value: 0 }(); // call
                                                        require(success);
                                                        store_r = address(var_k) | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_r;
                                                        uint256 var_am = 0x20 + (0x20 + (0x04 + var_a)) - (0x04 + var_a);
                                                        var_an = var_k;
                                                        if (0 >= var_k) {
                                                            if (!(0x1f & var_k)) {
                                                                require(store_s.code.length);
                                                                (bool success, bytes memory ret0) = address(store_s).Unresolved_2ef3accc{ gas: gasleft() - 0x02c6, value: 0 }(var_am, getOraclizeWinnerGasFee); // call
                                                                require(success);
                                                                uint256 var_a = 0x20 + (var_a + 0x20);
                                                                if (var_aw < 0x20) {
                                                                    bytes var_k = sha256(var_ay & ~(0x0100 ** (0x20 - var_aw) - 0x01) | var_k & 0x0100 ** (0x20 - var_aw) - 0x01);
                                                                    require(memory[memory[0x40]]);
                                                                    storage_map_t[0] = keccak256(memory[var_a:var_a + (var_bh + (0x20 + (var_be + (var_k + var_a))) - var_a)]);
                                                                }
                                                            } else {
                                                                require(store_s.code.length);
                                                                (bool success, bytes memory ret0) = address(store_s).Unresolved_00000000{ gas: gasleft() - 0x02c6, value: 0 }(var_am, var_ap / 0x0100000000000000000000000000000000000000000000000000000000, var_an, ~(0x0100 ** (0x20 - (0x1f & var_k)) - 0x01) & var_br); // call
                                                                require(success);
                                                            }
                                                        }
                                                    } else {
                                                        store_u = 0x146500cfd35b22e4a392fe0adc06de1a1368ed48 | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_u;
                                                        store_v = 0x01 + (var_k + var_k);
                                                        if (var_k) {
                                                            store_v[0] = var_ad;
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
    
    /// @custom:selector    0xfef5ae43
    /// @custom:signature   Unresolved_fef5ae43() public payable
    function Unresolved_fef5ae43() public payable {
        require(store_a);
        require(msg.value > store_e);
        require(store_n);
        if (!uint8(store_h / 0x010000)) {
            if (uint32(store_b / 0x0100)) {
                require(!uint32(store_b / 0x0100));
            }
        } else {
            if (!uint32(store_b / 0x0100)) {
                require(!uint32(store_b / 0x0100));
            } else {
                if ((store_c + 0x01) % 0x02 < 0x02) {
                    require(store_af < uint32(store_b / 0x0100));
                    if ((store_c + 0x01) % 0x02 < 0x02) {
                        store_af += 0x01;
                        if (!store_af > store_af + 0x01 && (store_c + 0x01) % 0x02 < 0x02) {
                            store_af[0x03 * store_af] = address(var_f) | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_af[0x03 * store_af];
                            store_ah = var_g;
                            store_ai = var_h;
                            if ((store_c + 0x01) % 0x02 < 0x02) {
                                storage_map_aj[msg.sender] += msg.value;
                                if ((store_c + 0x01) % 0x02 < 0x02) {
                                    store_ag += msg.value;
                                }
                            }
                        }
                    }
                }
            }
        }
    }
}
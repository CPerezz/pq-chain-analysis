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
    uint256 public constant unresolved_43c1598d = 1000000;
    uint256 public constant unresolved_7705500b = 1000;
    
    address public unresolved_8da5cb5b; // storage slot: 0x00
    bytes32 store_u; // storage slot: 0x00
    address store_t; // storage slot: 0x01
    bytes32 store_a; // storage slot: 0x01
    address store_g; // storage slot: 0x02
    bytes32 store_m; // storage slot: 0x02
    address store_i; // storage slot: 0x03
    bytes32 store_h; // storage slot: 0x03
    bytes32[] store_n; // storage slot: 0x04
    bytes store_o; // storage slot: 0x09
    uint256 public minimumBet; // storage slot: 0x0b
    uint256 public unresolved_3e9836c6; // storage slot: 0x0c
    uint256 public unresolved_ce507401; // storage slot: 0x0d
    uint256 public unresolved_927d37a0; // storage slot: 0x0e
    uint256 public unresolved_eecd8ea3; // storage slot: 0x0f
    uint256 store_c; // storage slot: 0x10
    uint256 public houseFee; // storage slot: 0x11
    
    mapping(uint256 => bytes32) storage_map_j; // storage slot: 0x05
    mapping(uint256 => bytes32) storage_map_k; // storage slot: 0x07
    mapping(address => bytes) storage_map_l; // storage slot: 0x08
    mapping(address => uint256) public unresolved_c57f24a5; // storage slot: 0x0a
    
    event Event_3f676362();
    event Event_5f762320();
    event Event_8be0079c();
    event Paused();
    event Resumed();
    
    /// @custom:selector    0xd0821b0e
    /// @custom:signature   bet(uint8 arg0) public payable
    /// @param              arg0 ["bool", "uint8", "bytes1", "int8"]
    function bet(uint8 arg0) public payable {
        require(!uint8(store_a / 0x010000000000000000000000000000000000000000));
        require(minimumBet <= msg.value);
        require(store_c >= (0x03e8 - houseFee) * msg.value / 0x03e8 - unresolved_3e9836c6 * unresolved_ce507401);
        uint256 var_a = var_a + 0x20;
        require(0x01 > 0);
        if (0 < var_k) {
            uint256 var_a = var_a + 0x40;
            if (memory.length >= var_a && store_g != 0) {
                require(store_g.code.length);
                (bool success, bytes memory ret0) = address(store_g).getAddress{ value: 0 }(); // call
                require(success);
                require(store_g.code.length);
                (bool success, bytes memory ret0) = address(store_g).getAddress{ value: 0 }(); // call
                require(success);
                store_h = address(var_k) | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_h;
                require(store_i.code.length);
                (bool success, bytes memory ret0) = address(store_i).randomDS_getSessionPubKeyHash{ value: 0 }(); // call
                require(success);
                require(var_k >= 0x08);
                if (0x38 >= 0x40) {
                    uint256 var_a = var_a + 0x80;
                    uint256 var_a = var_a + 0x20;
                    if (store_g != 0) {
                        require(store_g.code.length);
                        (bool success, bytes memory ret0) = address(store_g).getAddress{ value: 0 }(); // call
                        require(success);
                        require(store_g.code.length);
                        (bool success, bytes memory ret0) = address(store_g).getAddress{ value: 0 }(); // call
                        require(success);
                        store_h = address(var_k) | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_h;
                        if (memory.length < var_a) {
                            if (!0x04) {
                                if (0 < 0x04 && (0 < var_k && (0x01 < 0x04 && (0x01 < var_k && (0x02 < 0x04 && (0x02 < var_k && (0x03 < 0x04 && 0x03 < var_k))))))) {
                                    uint256 var_a = var_a + 0x20;
                                    if (store_g != 0) {
                                        if (address(0x146500cfd35b22e4a392fe0adc06de1a1368ed48).code.length <= 0) {
                                            require(store_g.code.length);
                                            (bool success, bytes memory ret0) = address(store_g).getAddress{ value: 0 }(); // call
                                            require(success);
                                            require(store_g.code.length);
                                            (bool success, bytes memory ret0) = address(store_g).getAddress{ value: 0 }(); // call
                                            require(success);
                                            store_h = address(var_k) | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_h;
                                            uint256 var_al = 0x20 + (0x20 + (0x04 + var_a)) - (0x04 + var_a);
                                            var_am = var_k;
                                            if (0 >= var_k) {
                                                if (!(0x1f & var_k)) {
                                                    require(store_i.code.length);
                                                    (bool success, bytes memory ret0) = address(store_i).Unresolved_2ef3accc{ value: 0 }(var_al); // call
                                                    require(success);
                                                    if (memory.length < var_a) {
                                                        uint256 var_a = var_a + 0x40;
                                                        if (0x01 < 0x04 && (0 < 0x04 && var_av < 0x20)) {
                                                            bytes var_k = sha256(var_ax & ~(0x0100 ** (0x20 - var_av) - 0x01) | var_k & 0x0100 ** (0x20 - var_av) - 0x01);
                                                            require(memory[memory[0x40]]);
                                                            if (0x02 < 0x04 && var_bh < 0x20) {
                                                                storage_map_j[0] = keccak256(memory[var_a:var_a + (var_bh + (0x20 + (var_be + (var_k + var_a))) - var_a)]);
                                                                if (uint8(arg0) <= 0x01 && 0 <= 0x04) {
                                                                    storage_map_k[0] = address(var_k) | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & storage_map_k[0];
                                                                    storage_map_k[0].field_1 = var_ao;
                                                                    if (var_br <= 0x01) {
                                                                        storage_map_k[0].field_2 = var_br | 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00 & storage_map_k[0].field_2;
                                                                        if (var_bs <= 0x04) {
                                                                            storage_map_k[0].field_2 = var_bs * 0x0100 | 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00ff & storage_map_k[0].field_2;
                                                                            storage_map_k[0].field_3 = var_bt;
                                                                            storage_map_k[0].field_4 = var_bu;
                                                                            storage_map_l[msg.sender] += 0x01;
                                                                        }
                                                                    }
                                                                }
                                                            }
                                                        }
                                                    }
                                                } else {
                                                    require(store_i.code.length);
                                                    (bool success, bytes memory ret0) = address(store_i).Unresolved_00000000{ value: 0 }(var_al, var_ao / 0x0100000000000000000000000000000000000000000000000000000000, var_am, ~(0x0100 ** (0x20 - (0x1f & var_k)) - 0x01) & var_cd, var_ce); // call
                                                    require(success);
                                                }
                                            }
                                        } else {
                                            store_m = 0x146500cfd35b22e4a392fe0adc06de1a1368ed48 | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_m;
                                            store_n = 0x01 + (var_k + var_k);
                                            if (var_k) {
                                                store_n[0] = var_ad;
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
    
    /// @custom:selector    0x129c45fc
    /// @custom:signature   getBetByIndex(uint256 arg0) public view returns (bytes memory)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function getBetByIndex(uint256 arg0) public view returns (bytes memory) {
        if (arg0 < store_o && (0 <= 0x01 && (0 <= 0x04 && (storage_map_k[store_o[arg0]].field_2.field_0 <= 0x01 && (storage_map_k[store_o[arg0]].field_2.field_0 <= 0x01 && (uint8(storage_map_k[store_o[arg0]].field_2 / 0x0100) <= 0x04 && (uint8(storage_map_k[store_o[arg0]].field_2 / 0x0100) <= 0x04 && (var_t <= 0x01 && var_v <= 0x04)))))))) {
            return abi.encodePacked(address(var_q), var_s, uint8(var_t), uint8(var_v), var_y, var_aa, store_o[arg0]);
        }
    }
    
    /// @custom:selector    0x046f7da2
    /// @custom:signature   Unresolved_046f7da2() public
    function Unresolved_046f7da2() public {
        require(msg.sender == unresolved_8da5cb5b);
        require(uint8(store_a / 0x010000000000000000000000000000000000000000));
        store_a = 0 * 0x010000000000000000000000000000000000000000 | 0xffffffffffffffffffffff00ffffffffffffffffffffffffffffffffffffffff & store_a;
        emit Resumed();
    }
    
    /// @custom:selector    0x14648796
    /// @custom:signature   Unresolved_14648796(address arg0) public view returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_14648796(address arg0) public view returns (uint256) {
        return storage_map_l[arg0];
    }
    
    /// @custom:selector    0x27dc297e
    /// @custom:signature   Unresolved_27dc297e(uint256 arg0, uint256 arg1) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_27dc297e(uint256 arg0, uint256 arg1) public {
        uint256 var_a = var_a + (0x20 + (0x1f + msg.data[0x04 + arg1]) / 0x20 * 0x20);
        uint256 var_c = msg.data[0x20 + (0x04 + arg1):0x20 + (0x04 + arg1) + msg.data[0x04 + arg1]];
        if (memory.length < var_a && store_g != 0) {
            if (address(0x146500cfd35b22e4a392fe0adc06de1a1368ed48).code.length <= 0) {
                require(store_g.code.length);
                (bool success, bytes memory ret0) = address(store_g).getAddress{ value: 0 }(); // call
                require(success);
                require(store_g.code.length);
                (bool success, bytes memory ret0) = address(store_g).getAddress{ value: 0 }(); // call
                require(success);
                store_h = address(var_f) | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_h;
                require(store_i.code.length);
                (bool success, bytes memory ret0) = address(store_i).cbAddress{ value: 0 }(); // call
                require(success);
                require(msg.sender == address(var_f));
                unresolved_927d37a0 -= storage_map_k[arg0].field_4;
                store_c = (address(this).balance - unresolved_927d37a0) * unresolved_eecd8ea3 / 0x0f4240;
                if (0 < var_f && (0x01 < var_f && 0x02 < var_f)) {
                    if ((0xff00000000000000000000000000000000000000000000000000000000000000 & 0x0100000000000000000000000000000000000000000000000000000000000000 * (var_i / 0x0100000000000000000000000000000000000000000000000000000000000000)) == 0x0100000000000000000000000000000000000000000000000000000000000000) {
                        if (0x45 < var_f) {
                            uint256 var_a = var_a + 0x20;
                            require(var_r >= 0x20);
                        }
                    } else {
                        if (0x01 == 0) {
                            storage_map_k[arg0].field_3 = keccak256(memory[var_a:var_a + (var_f + var_a - var_a)]) % 0x0100;
                            if (storage_map_k[arg0].field_2.field_0 <= 0x01) {
                                if (storage_map_k[arg0].field_3 % 0x02 != storage_map_k[arg0].field_2.field_0) {
                                    if (0x02 <= 0x04) {
                                        storage_map_k[arg0].field_2 = 0x0200 | 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00ff & storage_map_k[arg0].field_2;
                                        storage_map_k[arg0].field_4 = 0;
                                        emit Event_3f676362(arg0);
                                    }
                                } else {
                                    if (0x01 <= 0x04) {
                                        storage_map_k[arg0].field_2 = 0x0100 | 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00ff & storage_map_k[arg0].field_2;
                                        if (storage_map_k[arg0].field_2.field_0 <= 0x01 && (storage_map_k[arg0].field_2.field_0 <= 0x01 && (uint8(storage_map_k[arg0].field_2 / 0x0100) <= 0x04 && uint8(storage_map_k[arg0].field_2 / 0x0100) <= 0x04))) {
                                            payable(address(address(var_f))).transfer(var_x);
                                            if (!success) {
                                                unresolved_c57f24a5[address(var_f)] += var_x;
                                                unresolved_927d37a0 += var_x;
                                                store_c = (address(this).balance - unresolved_927d37a0) * unresolved_eecd8ea3 / 0x0f4240;
                                            }
                                            emit Event_3f676362(arg0);
                                        }
                                    }
                                }
                            }
                        } else {
                            if (0x03 <= 0x04) {
                                storage_map_k[arg0].field_2 = 0x0300 | 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00ff & storage_map_k[arg0].field_2;
                                storage_map_k[arg0].field_4 = storage_map_k[arg0].field_1;
                                if (storage_map_k[arg0].field_2.field_0 <= 0x01 && (storage_map_k[arg0].field_2.field_0 <= 0x01 && (uint8(storage_map_k[arg0].field_2 / 0x0100) <= 0x04 && uint8(storage_map_k[arg0].field_2 / 0x0100) <= 0x04))) {
                                    payable(address(address(var_f))).transfer(var_x);
                                    if (!success) {
                                        unresolved_c57f24a5[address(var_f)] += var_x;
                                        unresolved_927d37a0 += var_x;
                                        store_c = (address(this).balance - unresolved_927d37a0) * unresolved_eecd8ea3 / 0x0f4240;
                                    }
                                    emit Event_3f676362(arg0);
                                }
                            }
                        }
                    }
                }
            } else {
                store_m = 0x146500cfd35b22e4a392fe0adc06de1a1368ed48 | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_m;
                store_n = 0x01 + (var_f + var_f);
                if (var_f) {
                    store_n[0] = var_c;
                }
            }
        }
    }
    
    /// @custom:selector    0x35674888
    /// @custom:signature   Unresolved_35674888(uint256 arg0) public view returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_35674888(uint256 arg0) public view returns (uint256) {
        return (0x03e8 - houseFee) * arg0 / 0x03e8 - unresolved_3e9836c6 * unresolved_ce507401;
    }
    
    /// @custom:selector    0x37e8c09e
    /// @custom:signature   Unresolved_37e8c09e(uint256 arg0) public view returns (bytes memory)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_37e8c09e(uint256 arg0) public view returns (bytes memory) {
        if (0 <= 0x01 && (0 <= 0x04 && (storage_map_k[arg0].field_2.field_0 <= 0x01 && (storage_map_k[arg0].field_2.field_0 <= 0x01 && (uint8(storage_map_k[arg0].field_2 / 0x0100) <= 0x04 && (uint8(storage_map_k[arg0].field_2 / 0x0100) <= 0x04 && (var_t <= 0x01 && var_v <= 0x04))))))) {
            return abi.encodePacked(address(var_q), var_s, uint8(var_t), uint8(var_v), var_y, var_aa, arg0);
        }
    }
    
    /// @custom:selector    0x38bbfa50
    /// @custom:signature   Unresolved_38bbfa50(uint256 arg0, uint256 arg1, uint256 arg2) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    function Unresolved_38bbfa50(uint256 arg0, uint256 arg1, uint256 arg2) public {
        uint256 var_c = msg.data[0x20 + (0x04 + arg2):0x20 + (0x04 + arg2) + msg.data[0x04 + arg2]];
        if (store_g != 0) {
            if (address(0x146500cfd35b22e4a392fe0adc06de1a1368ed48).code.length <= 0) {
                require(store_g.code.length);
                (bool success, bytes memory ret0) = address(store_g).getAddress{ value: 0 }(); // call
                require(success);
                require(store_g.code.length);
                (bool success, bytes memory ret0) = address(store_g).getAddress{ value: 0 }(); // call
                require(success);
                store_h = address(var_f) | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_h;
                require(store_i.code.length);
                (bool success, bytes memory ret0) = address(store_i).cbAddress{ value: 0 }(); // call
                require(success);
                require(msg.sender == address(var_f));
                unresolved_927d37a0 -= storage_map_k[arg0].field_4;
                store_c = (address(this).balance - unresolved_927d37a0) * unresolved_eecd8ea3 / 0x0f4240;
                if (0 < var_f && (0x01 < var_f && 0x02 < var_f)) {
                    if ((0xff00000000000000000000000000000000000000000000000000000000000000 & 0x0100000000000000000000000000000000000000000000000000000000000000 * (var_i / 0x0100000000000000000000000000000000000000000000000000000000000000)) == 0x0100000000000000000000000000000000000000000000000000000000000000) {
                        if (0x45 < var_f) {
                            uint256 var_a = var_a + 0x20;
                            require(var_f >= 0x20);
                        }
                    } else {
                        if (0x01 == 0) {
                            storage_map_k[arg0].field_3 = keccak256(memory[var_a:var_a + (var_f + var_a - var_a)]) % 0x0100;
                            if (storage_map_k[arg0].field_2.field_0 <= 0x01) {
                                if (storage_map_k[arg0].field_3 % 0x02 != storage_map_k[arg0].field_2.field_0) {
                                    if (0x02 <= 0x04) {
                                        storage_map_k[arg0].field_2 = 0x0200 | 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00ff & storage_map_k[arg0].field_2;
                                        storage_map_k[arg0].field_4 = 0;
                                        emit Event_3f676362(arg0);
                                    }
                                } else {
                                    if (0x01 <= 0x04) {
                                        storage_map_k[arg0].field_2 = 0x0100 | 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00ff & storage_map_k[arg0].field_2;
                                        if (storage_map_k[arg0].field_2.field_0 <= 0x01 && (storage_map_k[arg0].field_2.field_0 <= 0x01 && (uint8(storage_map_k[arg0].field_2 / 0x0100) <= 0x04 && uint8(storage_map_k[arg0].field_2 / 0x0100) <= 0x04))) {
                                            payable(address(address(var_f))).transfer(var_w);
                                            if (!success) {
                                                unresolved_c57f24a5[address(var_f)] += var_w;
                                                unresolved_927d37a0 += var_w;
                                                store_c = (address(this).balance - unresolved_927d37a0) * unresolved_eecd8ea3 / 0x0f4240;
                                            }
                                            emit Event_3f676362(arg0);
                                        }
                                    }
                                }
                            }
                        } else {
                            if (0x03 <= 0x04) {
                                storage_map_k[arg0].field_2 = 0x0300 | 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00ff & storage_map_k[arg0].field_2;
                                storage_map_k[arg0].field_4 = storage_map_k[arg0].field_1;
                                if (storage_map_k[arg0].field_2.field_0 <= 0x01 && (storage_map_k[arg0].field_2.field_0 <= 0x01 && (uint8(storage_map_k[arg0].field_2 / 0x0100) <= 0x04 && uint8(storage_map_k[arg0].field_2 / 0x0100) <= 0x04))) {
                                    payable(address(address(var_f))).transfer(var_w);
                                    if (!success) {
                                        unresolved_c57f24a5[address(var_f)] += var_w;
                                        unresolved_927d37a0 += var_w;
                                        store_c = (address(this).balance - unresolved_927d37a0) * unresolved_eecd8ea3 / 0x0f4240;
                                    }
                                    emit Event_3f676362(arg0);
                                }
                            }
                        }
                    }
                }
            } else {
                store_m = 0x146500cfd35b22e4a392fe0adc06de1a1368ed48 | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_m;
                store_n = 0x01 + (var_f + var_f);
                if (var_f) {
                    store_n[0] = var_c;
                }
            }
        }
    }
    
    /// @custom:selector    0x57549c7b
    /// @custom:signature   Unresolved_57549c7b(uint256 arg0) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_57549c7b(uint256 arg0) public {
        require(msg.sender == unresolved_8da5cb5b);
        require(uint8(store_a / 0x010000000000000000000000000000000000000000));
        unresolved_eecd8ea3 = arg0;
        store_c = (address(this).balance - unresolved_927d37a0) * unresolved_eecd8ea3 / 0x0f4240;
    }
    
    /// @custom:selector    0x5a09f2f4
    /// @custom:signature   Unresolved_5a09f2f4(uint256 arg0) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_5a09f2f4(uint256 arg0) public {
        require(msg.sender == unresolved_8da5cb5b);
        require(uint8(store_a / 0x010000000000000000000000000000000000000000));
        houseFee = arg0;
    }
    
    /// @custom:selector    0x71c82c14
    /// @custom:signature   Unresolved_71c82c14(uint256 arg0) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_71c82c14(uint256 arg0) public {
        require(msg.sender == unresolved_8da5cb5b);
        require(uint8(store_a / 0x010000000000000000000000000000000000000000));
        unresolved_ce507401 = arg0;
        if (store_g != 0) {
            if (address(0x146500cfd35b22e4a392fe0adc06de1a1368ed48).code.length <= 0) {
                require(store_g.code.length);
                (bool success, bytes memory ret0) = address(store_g).getAddress{ value: 0 }(); // call
                require(success);
                require(store_g.code.length);
                (bool success, bytes memory ret0) = address(store_g).getAddress{ value: 0 }(); // call
                require(success);
                store_h = address(var_c) | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_h;
                require(store_i.code.length);
                (bool success, bytes memory ret0) = address(store_i).Unresolved_ca6ad1e4{ value: 0 }(unresolved_ce507401); // call
                require(success);
            } else {
                store_m = 0x146500cfd35b22e4a392fe0adc06de1a1368ed48 | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_m;
                store_n = 0x01 + (var_c + var_c);
                if (var_c) {
                    store_n[0] = var_g;
                }
            }
        }
    }
    
    /// @custom:selector    0x79ba5097
    /// @custom:signature   Unresolved_79ba5097() public
    function Unresolved_79ba5097() public {
        require(msg.sender == store_t);
        emit Event_8be0079c(unresolved_8da5cb5b, store_t);
        store_u = store_t | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_u;
        store_a = 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_a;
    }
    
    /// @custom:selector    0x7d85e4f4
    /// @custom:signature   Unresolved_7d85e4f4(address arg0, uint256 arg1) public view returns (bytes memory)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_7d85e4f4(address arg0, uint256 arg1) public view returns (bytes memory) {
        if (arg1 < storage_map_l[arg0] && (0 <= 0x01 && (0 <= 0x04 && (storage_map_k[storage_map_l[arg0][arg1]].field_2.field_0 <= 0x01 && (storage_map_k[storage_map_l[arg0][arg1]].field_2.field_0 <= 0x01 && (uint8(storage_map_k[storage_map_l[arg0][arg1]].field_2 / 0x0100) <= 0x04 && (uint8(storage_map_k[storage_map_l[arg0][arg1]].field_2 / 0x0100) <= 0x04 && (var_t <= 0x01 && var_v <= 0x04)))))))) {
            return abi.encodePacked(address(var_q), var_s, uint8(var_t), uint8(var_v), var_y, var_aa, storage_map_l[arg0][arg1]);
        }
    }
    
    /// @custom:selector    0x8456cb59
    /// @custom:signature   Unresolved_8456cb59() public
    function Unresolved_8456cb59() public {
        require(msg.sender == unresolved_8da5cb5b);
        require(!uint8(store_a / 0x010000000000000000000000000000000000000000));
        store_a = 0x010000000000000000000000000000000000000000 | 0xffffffffffffffffffffff00ffffffffffffffffffffffffffffffffffffffff & store_a;
        emit Paused();
    }
    
    /// @custom:selector    0x8772ae3c
    /// @custom:signature   Unresolved_8772ae3c(uint256 arg0) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_8772ae3c(uint256 arg0) public {
        require(msg.sender == unresolved_8da5cb5b);
        require(uint8(store_a / 0x010000000000000000000000000000000000000000));
        minimumBet = arg0;
    }
    
    /// @custom:selector    0x8ac40259
    /// @custom:signature   Unresolved_8ac40259() public view returns (uint256)
    function Unresolved_8ac40259() public view returns (uint256) {
        if (0x03e8 - houseFee) {
            return (store_c + unresolved_3e9836c6 * unresolved_ce507401) / (0x03e8 - houseFee) * 0x03e8;
        }
    }
    
    /// @custom:selector    0xa4a6a950
    /// @custom:signature   Unresolved_a4a6a950(uint256 arg0) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_a4a6a950(uint256 arg0) public {
        require(msg.sender == unresolved_8da5cb5b);
        if (0 <= 0x04 && uint8(storage_map_k[arg0].field_2 / 0x0100) <= 0x04) {
            require(uint8(storage_map_k[arg0].field_2 / 0x0100) == 0);
            unresolved_927d37a0 -= storage_map_k[arg0].field_4;
            store_c = (address(this).balance - unresolved_927d37a0) * unresolved_eecd8ea3 / 0x0f4240;
            if (0x04 <= 0x04) {
                storage_map_k[arg0].field_2 = 0x0400 | 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00ff & storage_map_k[arg0].field_2;
                storage_map_k[arg0].field_4 = storage_map_k[arg0].field_1;
                unresolved_c57f24a5[storage_map_k[arg0].field_0.field_0.field_0] += unresolved_c57f24a5[storage_map_k[arg0].field_0.field_0.field_0].field_4;
                unresolved_927d37a0 += unresolved_c57f24a5[storage_map_k[arg0].field_0.field_0.field_0].field_4;
                store_c = (address(this).balance - unresolved_927d37a0) * unresolved_eecd8ea3 / 0x0f4240;
            }
        }
    }
    
    /// @custom:selector    0xaa80b145
    /// @custom:signature   Unresolved_aa80b145() public view returns (address)
    function Unresolved_aa80b145() public view returns (address) {
        return address(this).balance - unresolved_927d37a0;
    }
    
    /// @custom:selector    0xab6b1f68
    /// @custom:signature   Unresolved_ab6b1f68(address arg0, uint256 arg1) public view returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_ab6b1f68(address arg0, uint256 arg1) public view returns (uint256) {
        if (arg1 < storage_map_l[arg0]) {
            return storage_map_l[arg0][arg1];
        }
    }
    
    /// @custom:selector    0xb187bd26
    /// @custom:signature   Unresolved_b187bd26() public view returns (bool)
    function Unresolved_b187bd26() public view returns (bool) {
        return uint8(store_a / 0x010000000000000000000000000000000000000000);
    }
    
    /// @custom:selector    0xb539cd55
    /// @custom:signature   Unresolved_b539cd55() public view returns (uint256)
    function Unresolved_b539cd55() public view returns (uint256) {
        return store_c;
    }
    
    /// @custom:selector    0xb93dab0b
    /// @custom:signature   Unresolved_b93dab0b() public view returns (uint256)
    function Unresolved_b93dab0b() public view returns (uint256) {
        return store_o;
    }
    
    /// @custom:selector    0xc902c3ae
    /// @custom:signature   Unresolved_c902c3ae(uint256 arg0) public view returns (bytes memory)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_c902c3ae(uint256 arg0) public view returns (bytes memory) {
        if (storage_map_k[arg0].field_2.field_0 <= 0x01 && uint8(storage_map_k[arg0].field_2 / 0x0100) <= 0x04) {
            return abi.encodePacked(storage_map_k[arg0].field_0.field_0.field_0, storage_map_k[arg0].field_1, storage_map_k[arg0].field_2.field_0.field_0, uint8(storage_map_k[arg0].field_2 / 0x0100), storage_map_k[arg0].field_3, storage_map_k[arg0].field_4);
        }
    }
    
    /// @custom:selector    0xd305843c
    /// @custom:signature   Unresolved_d305843c(uint256 arg0) public pure returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_d305843c(uint256 arg0) public pure returns (uint256) {
        uint256 var_a = var_a + (0x20 + (0x1f + msg.data[0x04 + arg0]) / 0x20 * 0x20);
        uint256 var_c = msg.data[0x20 + (0x04 + arg0):0x20 + (0x04 + arg0) + msg.data[0x04 + arg0]];
        return keccak256(memory[var_a:var_a + (var_g + var_a - var_a)]) % 0x0100;
    }
    
    /// @custom:selector    0xd4ee1d90
    /// @custom:signature   Unresolved_d4ee1d90() public view returns (address)
    function Unresolved_d4ee1d90() public view returns (address) {
        return store_t;
    }
    
    /// @custom:selector    0xd615903a
    /// @custom:signature   Unresolved_d615903a() public
    function Unresolved_d615903a() public {
        require(unresolved_c57f24a5[msg.sender] > 0);
        unresolved_c57f24a5[msg.sender] = 0;
        unresolved_927d37a0 -= unresolved_c57f24a5[msg.sender];
        store_c = (address(this).balance - unresolved_927d37a0) * unresolved_eecd8ea3 / 0x0f4240;
        payable(address(msg.sender)).transfer(unresolved_c57f24a5[msg.sender]);
        require(success);
        emit Event_5f762320(msg.sender, unresolved_c57f24a5[msg.sender]);
    }
    
    /// @custom:selector    0xefe0a1c2
    /// @custom:signature   Unresolved_efe0a1c2(uint256 arg0) public view returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_efe0a1c2(uint256 arg0) public view returns (uint256) {
        if (arg0 < store_o) {
            return store_o[arg0];
        }
    }
    
    /// @custom:selector    0xf2fde38b
    /// @custom:signature   Unresolved_f2fde38b(address arg0) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_f2fde38b(address arg0) public {
        require(msg.sender == unresolved_8da5cb5b);
        store_a = arg0 | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_a;
    }
    
    /// @custom:selector    0xf3fef3a3
    /// @custom:signature   Unresolved_f3fef3a3(address arg0, uint256 arg1) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_f3fef3a3(address arg0, uint256 arg1) public {
        require(msg.sender == unresolved_8da5cb5b);
        require(address(this).balance - unresolved_927d37a0 >= arg1);
        store_c = (address(this).balance - unresolved_927d37a0 - arg1) * unresolved_eecd8ea3 / 0x0f4240;
        payable(address(arg0)).transfer(arg1);
        require(success);
    }
    
    /// @custom:selector    0xfbf44a1b
    /// @custom:signature   Unresolved_fbf44a1b(uint256 arg0) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_fbf44a1b(uint256 arg0) public {
        require(msg.sender == unresolved_8da5cb5b);
        require(uint8(store_a / 0x010000000000000000000000000000000000000000));
        unresolved_3e9836c6 = arg0;
    }
}
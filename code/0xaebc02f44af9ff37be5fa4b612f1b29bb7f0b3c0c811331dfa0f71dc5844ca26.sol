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
    address public unresolved_8da5cb5b; // storage slot: 0x00
    bytes32 store_z; // storage slot: 0x00
    address store_d; // storage slot: 0x01
    bytes32 store_k; // storage slot: 0x01
    address store_f; // storage slot: 0x02
    bytes32 store_e; // storage slot: 0x02
    uint256[] store_l; // storage slot: 0x03
    address public unresolved_fc6f9468; // storage slot: 0x06
    bytes32 store_v; // storage slot: 0x06
    address store_w; // storage slot: 0x07
    bytes32 store_r; // storage slot: 0x07
    address store_t; // storage slot: 0x08
    bytes32 store_c; // storage slot: 0x08
    bytes store_a; // storage slot: 0x09
    bytes store_i; // storage slot: 0x0a
    bytes32 store_y; // storage slot: 0x0b
    bytes store_m; // storage slot: 0x0c
    bytes store_o; // storage slot: 0x0d
    uint256 public unresolved_1209b1f6; // storage slot: 0x0e
    bytes store_p; // storage slot: 0x0f
    bytes32 store_q; // storage slot: 0x10
    bytes store_n; // storage slot: 0x11
    bytes32 store_g; // storage slot: 0x12
    address store_x; // storage slot: msg.data[arg0 + 0x24] * 0x03 + keccak256(0x05 + keccak256(store_i, 0x13)) + 0x01
    bytes32[] store_u; // storage slot: 0x02 + (0x03 * arg0 + keccak256(0x05 + keccak256(store_i, 0x13)))
    
    mapping(uint256 => bytes32) storage_map_h; // storage slot: 0x04
    mapping(bytes32 => bytes32) storage_map_j; // storage slot: 0x13
    
    event Event_8be0079c();
    event LogEndGameBegin(bool);
    event LogEndGameFail(bool);
    event LogStartNewGame(bool, uint256, bytes);
    
    /// @custom:selector    0xa0be06f9
    /// @custom:signature   adminFee() public view returns (uint256)
    function adminFee() public view returns (uint256) {
        return store_a;
    }
    
    /// @custom:selector    0x6cbc2ded
    /// @custom:signature   endGame() public
    function endGame() public {
        require(msg.sender == unresolved_8da5cb5b, "sender is not drawerAddress");
        store_c = 0xffffffffffffffffffffff00ffffffffffffffffffffffffffffffffffffffff & store_c;
        require(0x1c > 0);
        if (0 < var_d && store_d) {
            require(store_d.code.length);
            (bool success, bytes memory ret0) = address(store_d).getAddress{ value: 0 }(); // call
            require(success);
            require(ret0.length >= 0x20);
            require(store_d.code.length);
            (bool success, bytes memory ret0) = address(store_d).getAddress{ value: 0 }(); // call
            require(success);
            require(ret0.length >= 0x20);
            store_e = address(var_d) | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_e;
            require(store_f.code.length);
            (bool success, bytes memory ret0) = address(store_f).randomDS_getSessionPubKeyHash{ value: 0 }(); // call
            require(success);
            require(ret0.length >= 0x20);
            require(var_d >= 0x08);
            if (0x38 >= 0x40) {
                uint256 var_a = var_a + 0x80;
                if (store_d) {
                    require(store_d.code.length);
                    (bool success, bytes memory ret0) = address(store_d).getAddress{ value: 0 }(); // call
                    require(success);
                    require(ret0.length >= 0x20);
                    require(store_d.code.length);
                    (bool success, bytes memory ret0) = address(store_d).getAddress{ value: 0 }(); // call
                    require(success);
                    require(ret0.length >= 0x20);
                    store_e = address(var_d) | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_e;
                    uint256 var_a = var_a + 0xa0;
                    if (!0x04 && (0 < var_d && (0x01 < var_d && (0x02 < var_d && (0x03 < var_d && store_d))))) {
                        if (address(0x146500cfd35b22e4a392fe0adc06de1a1368ed48).code.length <= 0) {
                            require(store_d.code.length);
                            (bool success, bytes memory ret0) = address(store_d).getAddress{ value: 0 }(); // call
                            require(success);
                            require(ret0.length >= 0x20);
                            require(store_d.code.length);
                            (bool success, bytes memory ret0) = address(store_d).getAddress{ value: 0 }(); // call
                            require(success);
                            require(ret0.length >= 0x20);
                            store_e = address(var_d) | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_e;
                            uint256 var_ac = 0x20 + (0x20 + (0x04 + var_a)) - (0x04 + var_a);
                            if (0 >= var_d) {
                                if (!(0x1f & var_d)) {
                                    require(store_f.code.length);
                                    (bool success, bytes memory ret0) = address(store_f).Unresolved_2ef3accc{ value: 0 }(var_ac); // call
                                    require(success);
                                    require(ret0.length >= 0x20);
                                    if (var_d <= store_g * tx.gasprice + 0x0de0b6b3a7640000) {
                                        uint256 var_a = var_a + 0x40;
                                        uint256 var_d = this.code[this.code.length:this.code.length + (memory.length - var_a)];
                                    } else {
                                        uint256 var_a = 0x20 + (var_a + 0x20);
                                        if (var_am < 0x20) {
                                            bytes var_d = sha256(var_ao & ~(0x0100 ** (0x20 - var_am) - 0x01) | var_d & 0x0100 ** (0x20 - var_am) - 0x01);
                                            require(memory[memory[0x40]]);
                                            require(ret0.length >= 0x20);
                                            storage_map_h[0] = keccak256(memory[var_a:var_a + (var_ay + (0x20 + (var_av + (var_d + var_a))) - var_a)]);
                                            storage_map_j[store_i].field_4 = 0;
                                            emit LogEndGameBegin(0x01);
                                        }
                                    }
                                } else {
                                    require(store_f.code.length);
                                }
                            }
                        } else {
                            store_k = 0x146500cfd35b22e4a392fe0adc06de1a1368ed48 | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_k;
                            store_l = 0x01 + (var_d + var_d);
                            if (var_d) {
                                store_l[0] = var_v;
                            }
                        }
                    }
                }
            }
        }
    }
    
    /// @custom:selector    0x1b31abda
    /// @custom:signature   getGameDetails(uint256 arg0) public view returns (bytes memory)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function getGameDetails(uint256 arg0) public view returns (bytes memory) {
        require(arg0 >= 0, "Game Number should be over 0");
        uint256 var_b = var_b + (0x20 + 0x20 * store_n);
        if (0x01 >= 0x01 + store_o) {
            return abi.encodePacked(storage_map_j[arg0], storage_map_j[arg0].field_1, storage_map_j[arg0].field_5, storage_map_j[arg0].field_2, 0x20 + (0x20 + (0x20 + (0x20 + (0x20 + (0x20 + var_b))))) - var_b, 0x20 * var_n + (0x20 + (0x20 + (0x20 + (0x20 + (0x20 + (0x20 + (0x20 + var_b))))))) - var_b, var_n, var_n);
        }
    }
    
    /// @custom:selector    0xbcc412da
    /// @custom:signature   getGameHistory(uint256 arg0) public view returns (bytes memory)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function getGameHistory(uint256 arg0) public view returns (bytes memory) {
        require(0 <= arg0, "game number is error");
        if (0 >= storage_map_j[arg0].field_5) {
            uint256 var_f = this.code[this.code.length:this.code.length + store_m * 0x20];
            uint256 var_c = var_c + (0x20 + 0x20 * store_n);
            if (0x01 >= 0x01 + store_o && store_p >= 0x01 + store_m) {
                return abi.encodePacked(storage_map_j[arg0], storage_map_j[arg0].field_1 * var_l * (0x64 - store_a) / 0x64 + storage_map_j[arg0].field_2, var_l, 0x20 + (0x20 + (0x20 + (0x20 + (0x20 + (0x20 + var_c))))) - var_c, 0x20 * var_l + (0x20 + (0x20 + (0x20 + (0x20 + (0x20 + (0x20 + (0x20 + var_c))))))) - var_c, 0x20 * var_l + (0x20 + (0x20 * var_l + (0x20 + (0x20 + (0x20 + (0x20 + (0x20 + (0x20 + (0x20 + var_c))))))))) - var_c, var_l, var_l, var_l);
            }
        }
    }
    
    /// @custom:selector    0x9d6e5ecb
    /// @custom:signature   getPlayerAllTickets(address arg0, uint256 arg1, uint256 arg2) public view returns (bytes memory)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    function getPlayerAllTickets(address arg0, uint256 arg1, uint256 arg2) public view returns (bytes memory) {
        require(arg0, "address should be not 0");
        if (arg1 >= arg2) {
            uint256 var_b = var_b + (0x20 + 0x20 * (0 * (0x01 + store_m)));
            if (arg1 >= arg2) {
                return abi.encodePacked(0x20 + (0x20 + var_b) - var_b, 0x20 * var_g + (0x20 + (0x20 + (0x20 + var_b))) - var_b, var_g, var_g);
            }
        }
    }
    
    /// @custom:selector    0xaf715984
    /// @custom:signature   getPlayerTickets(address arg0, uint256 arg1) public view returns (bytes memory)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function getPlayerTickets(address arg0, uint256 arg1) public view returns (bytes memory) {
        require(arg0, "address should be not 0");
        require(0 <= arg1, "game number is error");
        if (0 >= storage_map_j[arg1].field_5) {
            uint256 var_c = var_c + (0x20 + 0x20 * storage_map_j[arg1].field_8[arg0]);
            return abi.encodePacked(0x20 + (0x20 + var_c) - var_c, 0x20 * var_h + (0x20 + (0x20 + (0x20 + var_c))) - var_c, var_h, var_h);
        }
    }
    
    /// @custom:selector    0x7d83f19b
    /// @custom:signature   orclizeGasPrice() public view returns (uint256)
    function orclizeGasPrice() public view returns (uint256) {
        return store_g;
    }
    
    /// @custom:selector    0xd8fac591
    /// @custom:signature   prizeNumCount() public view returns (uint256)
    function prizeNumCount() public view returns (uint256) {
        return store_q;
    }
    
    /// @custom:selector    0xd280ee98
    /// @custom:signature   setDrawerAddress(address arg0) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function setDrawerAddress(address arg0) public {
        if (msg.sender == unresolved_8da5cb5b) {
            if (msg.sender) {
                store_r = arg0 | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_r;
            } else {
                uint256 var_d = var_d;
                revert("new address is zero");
            }
        } else {
            uint256 var_d = var_d;
            revert("sender is not owner");
        }
    }
    
    /// @custom:selector    0xd690c51c
    /// @custom:signature   startGame(uint256 arg0, uint256[] arg1) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function startGame(uint256 arg0, uint256[] arg1) public {
        require(msg.sender == unresolved_8da5cb5b, "sender is not drawerAddress");
        if (store_p >= 0x01 + store_m) {
            store_i += 0x01;
            storage_map_j[0x01 + store_i].field_1 = unresolved_1209b1f6;
            storage_map_j[store_i].field_2 = arg0;
            store_c = 0x010000000000000000000000000000000000000000 | 0xffffffffffffffffffffff00ffffffffffffffffffffffffffffffffffffffff & store_c;
            if (!((storage_map_j[type(uint256).max + store_i].field_3 & !(storage_map_j[type(uint256).max + store_i].field_3 & 0x01) * 0x0100 + type(uint256).max) / 0x02)) {
                emit LogStartNewGame(uint8((0x010000000000000000000000000000000000000000 | 0xffffffffffffffffffffff00ffffffffffffffffffffffffffffffffffffffff & store_c) / 0x010000000000000000000000000000000000000000), type(uint256).max + store_i, 0x60, (storage_map_j[type(uint256).max + store_i].field_3 & !(storage_map_j[type(uint256).max + store_i].field_3 & 0x01) * 0x0100 + type(uint256).max) / 0x02);
            } else {
                if (0x1f < (storage_map_j[type(uint256).max + store_i].field_3 & !(storage_map_j[type(uint256).max + store_i].field_3 & 0x01) * 0x0100 + type(uint256).max) / 0x02) {
                    emit LogStartNewGame(uint8((0x010000000000000000000000000000000000000000 | 0xffffffffffffffffffffff00ffffffffffffffffffffffffffffffffffffffff & store_c) / 0x010000000000000000000000000000000000000000), type(uint256).max + store_i, 0x60, (storage_map_j[type(uint256).max + store_i].field_3 & !(storage_map_j[type(uint256).max + store_i].field_3 & 0x01) * 0x0100 + type(uint256).max) / 0x02);
                } else {
                    emit LogStartNewGame(uint8((0x010000000000000000000000000000000000000000 | 0xffffffffffffffffffffff00ffffffffffffffffffffffffffffffffffffffff & store_c) / 0x010000000000000000000000000000000000000000), type(uint256).max + store_i, 0x60, (storage_map_j[type(uint256).max + store_i].field_3 & !(storage_map_j[type(uint256).max + store_i].field_3 & 0x01) * 0x0100 + type(uint256).max) / 0x02, storage_map_j[type(uint256).max + store_i].field_3 / 0x0100 * 0x0100);
                }
            }
        } else {
            if (store_p < msg.data[0x04 + arg1] && store_p < msg.data[0x04 + arg1]) {
                storage_map_j[store_i].field_9[store_p] = msg.data[0x20 * store_p + (arg1 + 0x24)];
                store_i += 0x01;
                storage_map_j[0x01 + store_i].field_1 = unresolved_1209b1f6;
                storage_map_j[store_i].field_2 = arg0;
                store_c = 0x010000000000000000000000000000000000000000 | 0xffffffffffffffffffffff00ffffffffffffffffffffffffffffffffffffffff & store_c;
                if (!((storage_map_j[type(uint256).max + store_i].field_3 & !(storage_map_j[type(uint256).max + store_i].field_3 & 0x01) * 0x0100 + type(uint256).max) / 0x02)) {
                    emit LogStartNewGame(uint8((0x010000000000000000000000000000000000000000 | 0xffffffffffffffffffffff00ffffffffffffffffffffffffffffffffffffffff & store_c) / 0x010000000000000000000000000000000000000000), type(uint256).max + store_i, 0x60, (storage_map_j[type(uint256).max + store_i].field_3 & !(storage_map_j[type(uint256).max + store_i].field_3 & 0x01) * 0x0100 + type(uint256).max) / 0x02);
                } else {
                    emit LogStartNewGame(uint8((0x010000000000000000000000000000000000000000 | 0xffffffffffffffffffffff00ffffffffffffffffffffffffffffffffffffffff & store_c) / 0x010000000000000000000000000000000000000000), type(uint256).max + store_i, 0x60, (storage_map_j[type(uint256).max + store_i].field_3 & !(storage_map_j[type(uint256).max + store_i].field_3 & 0x01) * 0x0100 + type(uint256).max) / 0x02, storage_map_j[type(uint256).max + store_i].field_3 / 0x0100 * 0x0100);
                }
            }
        }
    }
    
    /// @custom:selector    0x117a5b90
    /// @custom:signature   Unresolved_117a5b90(uint256 arg0) public view returns (bytes memory)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_117a5b90(uint256 arg0) public view returns (bytes memory) {
        uint256 var_c = var_c + (0x20 + (0x1f + (0x0100 * !(0x01 & storage_map_j[arg0].field_6) - 0x01 & storage_map_j[arg0].field_6) / 0x02) / 0x20 * 0x20);
        if (!(0x1f & var_l)) {
            return abi.encodePacked(storage_map_j[arg0], storage_map_j[arg0].field_1, storage_map_j[arg0].field_2, 0xc0, storage_map_j[arg0].field_4, 0x20 + (var_l + (0x20 + (var_c + 0xc0)) - (0x1f & var_l)) - var_c, var_l, ~(0x0100 ** (0x20 - (0x1f & var_l)) - 0x01) & var_n, var_l);
        } else {
            return abi.encodePacked(storage_map_j[arg0], storage_map_j[arg0].field_1, storage_map_j[arg0].field_2, 0xc0, storage_map_j[arg0].field_4, 0x20 + (var_l + (0x20 + (var_c + 0xc0)) - (0x1f & var_l)) - var_c, var_l, ~(0x0100 ** (0x20 - (0x1f & var_l)) - 0x01) & var_n, var_l, ~(0x0100 ** (0x20 - (0x1f & var_l)) - 0x01) & var_r);
        }
    }
    
    /// @custom:selector    0x15981650
    /// @custom:signature   Unresolved_15981650(uint256 arg0) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_15981650(uint256 arg0) public {
        if (msg.sender == unresolved_8da5cb5b) {
            if (msg.sender) {
                require(arg0 >= 0, "Price is under 0");
                unresolved_1209b1f6 = arg0;
            } else {
                uint256 var_e = var_e;
                revert("new address is zero");
            }
        } else {
            uint256 var_e = var_e;
            revert("sender is not owner");
        }
    }
    
    /// @custom:selector    0x1f0ef750
    /// @custom:signature   Unresolved_1f0ef750(uint256 arg0) public view returns (bytes memory)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_1f0ef750(uint256 arg0) public view returns (bytes memory) {
        require(0 <= arg0, "game number is error");
        if (store_p >= 0x01 + store_m && 0 >= storage_map_j[arg0].field_5) {
            uint256 var_c = var_c + (0x20 + 0x20 * (0 * store_m));
            return abi.encodePacked(0x20 + (0x20 + (0x20 + var_c)) - var_c, 0x20 * var_i + (0x20 + (0x20 + (0x20 + (0x20 + var_c)))) - var_c, 0x20 * var_i + (0x20 + (0x20 * var_i + (0x20 + (0x20 + (0x20 + (0x20 + var_c)))))) - var_c, var_i, var_i, var_i);
        }
    }
    
    /// @custom:selector    0x27dc297e
    /// @custom:signature   Unresolved_27dc297e(uint256 arg0, uint256 arg1) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_27dc297e(uint256 arg0, uint256 arg1) public {
        var_e = this.code[this.code.length:this.code.length];
        if (store_d) {
            if (address(0x146500cfd35b22e4a392fe0adc06de1a1368ed48).code.length <= 0) {
                require(store_d.code.length);
                (bool success, bytes memory ret0) = address(store_d).getAddress{ value: 0 }(); // call
                require(success);
                require(ret0.length >= 0x20);
                require(store_d.code.length);
                (bool success, bytes memory ret0) = address(store_d).getAddress{ value: 0 }(); // call
                require(success);
                require(ret0.length >= 0x20);
                store_e = address(var_g) | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_e;
                require(store_f.code.length);
                (bool success, bytes memory ret0) = address(store_f).cbAddress{ value: 0 }(); // call
                require(success);
                require(ret0.length >= 0x20);
                require(msg.sender == address(var_g), "Should be eqaul to request");
                if (0 < var_g && (0x01 < var_g && (0x02 < var_g && 0x45 < var_g))) {
                    uint256 var_a = 0x20 + (var_a + 0x20);
                    require(var_g >= 0x20);
                    if (0x66 + 0x0100000000000000000000000000000000000000000000000000000000000000 * (var_j / 0x0100000000000000000000000000000000000000000000000000000000000000) / 0x0100000000000000000000000000000000000000000000000000000000000000 + 0x20 >= 0x20 + (0x66 + 0x0100000000000000000000000000000000000000000000000000000000000000 * (var_j / 0x0100000000000000000000000000000000000000000000000000000000000000) / 0x0100000000000000000000000000000000000000000000000000000000000000) + 0x20) {
                        bytes var_g = sha256(arg0);
                        require(memory[memory[0x40]]);
                        require(ret0.length >= 0x20);
                        if (var_g < 0x20 && keccak256(memory[var_a:var_a + (var_g + var_a - var_a)]) != keccak256(memory[var_a:var_a + (0x20 + var_a - var_a)])) {
                            emit LogEndGameFail(0);
                            if (storage_map_j[store_i].field_4 == arg0) {
                                storage_map_j[store_i] = block.timestamp;
                                payable(address(store_t)).transfer(storage_map_j[store_i].field_5 * storage_map_j[store_i].field_1 * store_a / 0x64);
                                require(success);
                                storage_map_j[store_i].field_6 = store_l;
                                uint256 var_e = this.code[this.code.length:this.code.length + store_m * 0x20];
                            }
                            emit LogEndGameFail(0);
                        }
                    }
                }
            } else {
                store_k = 0x146500cfd35b22e4a392fe0adc06de1a1368ed48 | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_k;
                store_l = 0x01 + (var_g + var_g);
                if (var_g) {
                    store_l[0] = var_e;
                }
            }
        }
    }
    
    /// @custom:selector    0x28fd8fc4
    /// @custom:signature   Unresolved_28fd8fc4(uint256 arg0, uint256 arg1) public view
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_28fd8fc4(uint256 arg0, uint256 arg1) public view {
    }
    
    /// @custom:selector    0x2c1e816d
    /// @custom:signature   Unresolved_2c1e816d(address arg0) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_2c1e816d(address arg0) public {
        if (msg.sender == unresolved_8da5cb5b) {
            if (msg.sender) {
                store_v = arg0 | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_v;
            } else {
                uint256 var_d = var_d;
                revert("new address is zero");
            }
        } else {
            uint256 var_d = var_d;
            revert("sender is not owner");
        }
    }
    
    /// @custom:selector    0x2fe97f65
    /// @custom:signature   Unresolved_2fe97f65() public view returns (address)
    function Unresolved_2fe97f65() public view returns (address) {
        return store_w;
    }
    
    /// @custom:selector    0x324556ab
    /// @custom:signature   Unresolved_324556ab(uint256 arg0, uint256 arg1) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_324556ab(uint256 arg0, uint256 arg1) public {
        if (msg.sender == unresolved_8da5cb5b) {
            require(msg.data[0x04 + arg0] > 0, "winner index is empty");
            require(msg.data[arg1 + 0x04] > 0, "win numbers count is empty");
            if (0 < msg.data[0x04 + arg0] && 0 < msg.data[0x04 + arg0]) {
                storage_map_j[store_i].field_10[msg.data[arg0 + 0x24]] = 0x01 | 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00 & storage_map_j[store_i].field_10[msg.data[arg0 + 0x24]];
                if (0 < msg.data[0x04 + arg0] && (msg.data[arg0 + 0x24] < storage_map_j[store_i].field_5 && 0 < msg.data[arg1 + 0x04])) {
                    payable(address(store_x)).transfer(msg.data[arg1 + 0x24]);
                    revert();
                }
            }
        } else {
            uint256 var_a = var_a;
            revert("sender is not owner");
        }
    }
    
    /// @custom:selector    0x38bbfa50
    /// @custom:signature   Unresolved_38bbfa50(uint256 arg0, uint256 arg1, uint256 arg2) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    function Unresolved_38bbfa50(uint256 arg0, uint256 arg1, uint256 arg2) public {
        if (store_d) {
            if (address(0x146500cfd35b22e4a392fe0adc06de1a1368ed48).code.length <= 0) {
                require(store_d.code.length);
                (bool success, bytes memory ret0) = address(store_d).getAddress{ value: 0 }(); // call
                require(success);
                require(ret0.length >= 0x20);
                require(store_d.code.length);
                (bool success, bytes memory ret0) = address(store_d).getAddress{ value: 0 }(); // call
                require(success);
                require(ret0.length >= 0x20);
                store_e = address(var_f) | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_e;
                require(store_f.code.length);
                (bool success, bytes memory ret0) = address(store_f).cbAddress{ value: 0 }(); // call
                require(success);
                require(ret0.length >= 0x20);
                require(msg.sender == address(var_f), "Should be eqaul to request");
                if (0 < var_f && (0x01 < var_f && (0x02 < var_f && 0x45 < var_f))) {
                    uint256 var_a = 0x20 + (var_a + 0x20);
                    require(var_f >= 0x20);
                    if (0x66 + 0x0100000000000000000000000000000000000000000000000000000000000000 * (var_i / 0x0100000000000000000000000000000000000000000000000000000000000000) / 0x0100000000000000000000000000000000000000000000000000000000000000 + 0x20 >= 0x20 + (0x66 + 0x0100000000000000000000000000000000000000000000000000000000000000 * (var_i / 0x0100000000000000000000000000000000000000000000000000000000000000) / 0x0100000000000000000000000000000000000000000000000000000000000000) + 0x20) {
                        bytes var_f = sha256(arg0);
                        require(memory[memory[0x40]]);
                        require(ret0.length >= 0x20);
                        if (var_f < 0x20 && keccak256(memory[var_a:var_a + (var_f + var_a - var_a)]) != keccak256(memory[var_a:var_a + (0x20 + var_a - var_a)])) {
                            emit LogEndGameFail(0);
                            if (storage_map_j[store_i].field_4 == arg0) {
                                storage_map_j[store_i] = block.timestamp;
                                payable(address(store_t)).transfer(storage_map_j[store_i].field_5 * storage_map_j[store_i].field_1 * store_a / 0x64);
                                require(success);
                                storage_map_j[store_i].field_6 = store_l;
                                uint256 var_k = this.code[this.code.length:this.code.length + store_m * 0x20];
                            }
                            emit LogEndGameFail(0);
                        }
                    }
                }
            } else {
                store_k = 0x146500cfd35b22e4a392fe0adc06de1a1368ed48 | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_k;
                store_l = 0x01 + (var_f + var_f);
                if (var_f) {
                    store_l[0] = var_k;
                }
            }
        }
    }
    
    /// @custom:selector    0x41275358
    /// @custom:signature   Unresolved_41275358() public view returns (address)
    function Unresolved_41275358() public view returns (address) {
        return store_t;
    }
    
    /// @custom:selector    0x41c0e1b5
    /// @custom:signature   Unresolved_41c0e1b5() public
    function Unresolved_41c0e1b5() public {
        if (msg.sender == unresolved_8da5cb5b) {
            if (msg.sender) {
                selfdestruct(unresolved_8da5cb5b);
            } else {
                uint256 var_d = var_d;
                revert("new address is zero");
            }
        } else {
            uint256 var_d = var_d;
            revert("sender is not owner");
        }
    }
    
    /// @custom:selector    0x4554f975
    /// @custom:signature   Unresolved_4554f975(uint256 arg0, uint256 arg1) public view
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_4554f975(uint256 arg0, uint256 arg1) public view {
        require(uint8(store_c / 0x010000000000000000000000000000000000000000), "game is processing sth");
        require(arg1 > 0, "ticket count should be not under 0");
        if (unresolved_1209b1f6) {
            require(arg1 * unresolved_1209b1f6 / unresolved_1209b1f6 != arg1, "ticket price is not equal");
        }
    }
    
    /// @custom:selector    0x4eaa555e
    /// @custom:signature   Unresolved_4eaa555e() public view returns (string memory)
    function Unresolved_4eaa555e() public view returns (string memory) {
        return string(rlp.encodePacked(store_i));
    }
    
    /// @custom:selector    0x722fed7e
    /// @custom:signature   Unresolved_722fed7e() public view returns (bool)
    function Unresolved_722fed7e() public view returns (bool) {
        return uint8(store_c / 0x010000000000000000000000000000000000000000);
    }
    
    /// @custom:selector    0x788a40ae
    /// @custom:signature   Unresolved_788a40ae() public view returns (uint256)
    function Unresolved_788a40ae() public view returns (uint256) {
        return store_y;
    }
    
    /// @custom:selector    0x8705fcd4
    /// @custom:signature   Unresolved_8705fcd4(address arg0) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_8705fcd4(address arg0) public {
        if (msg.sender == unresolved_8da5cb5b) {
            if (msg.sender) {
                store_c = arg0 | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_c;
            } else {
                uint256 var_d = var_d;
                revert("new address is zero");
            }
        } else {
            uint256 var_d = var_d;
            revert("sender is not owner");
        }
    }
    
    /// @custom:selector    0x8beb60b6
    /// @custom:signature   Unresolved_8beb60b6(uint256 arg0) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_8beb60b6(uint256 arg0) public {
        if (msg.sender == unresolved_8da5cb5b) {
            if (msg.sender) {
                require(arg0 >= 0, "Fee is under 0");
                store_a = arg0;
            } else {
                uint256 var_e = var_e;
                revert("new address is zero");
            }
        } else {
            uint256 var_e = var_e;
            revert("sender is not owner");
        }
    }
    
    /// @custom:selector    0xa109ca54
    /// @custom:signature   Unresolved_a109ca54() public view returns (uint256)
    function Unresolved_a109ca54() public view returns (uint256) {
        return store_p;
    }
    
    /// @custom:selector    0xd86b2982
    /// @custom:signature   Unresolved_d86b2982() public view returns (uint256)
    function Unresolved_d86b2982() public view returns (uint256) {
        return store_m;
    }
    
    /// @custom:selector    0xd8d40cee
    /// @custom:signature   Unresolved_d8d40cee() public view returns (uint256)
    function Unresolved_d8d40cee() public view returns (uint256) {
        return store_i;
    }
    
    /// @custom:selector    0xf2fde38b
    /// @custom:signature   Unresolved_f2fde38b(address arg0) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_f2fde38b(address arg0) public {
        if (msg.sender == unresolved_8da5cb5b) {
            require(arg0, "newOwner addres is zero");
            emit Event_8be0079c(unresolved_8da5cb5b, arg0);
            store_z = arg0 | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_z;
        } else {
            uint256 var_e = var_e;
            revert("sender is not owner");
        }
    }
    
    /// @custom:selector    0xf4703d26
    /// @custom:signature   Unresolved_f4703d26() public view returns (uint256)
    function Unresolved_f4703d26() public view returns (uint256) {
        return store_o;
    }
    
    /// @custom:selector    0x419eafdc
    /// @custom:signature   winPercent(uint256 arg0) public view returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function winPercent(uint256 arg0) public view returns (uint256) {
        if (arg0 < store_n) {
            return store_n[arg0];
        }
    }
}
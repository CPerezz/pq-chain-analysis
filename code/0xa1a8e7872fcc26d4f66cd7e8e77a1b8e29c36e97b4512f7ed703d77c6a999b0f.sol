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
    address store_g; // storage slot: 0x00
    bytes32 store_m; // storage slot: 0x00
    address store_i; // storage slot: 0x01
    bytes32 store_h; // storage slot: 0x01
    bytes32[] store_j; // storage slot: 0x02
    bytes32 store_e; // storage slot: 0x05
    bytes public getStatus; // storage slot: 0x06
    bytes public unresolved_9ff91aa8; // storage slot: 0x07
    bytes store_r; // storage slot: 0x09
    bytes store_n; // storage slot: 0x0a
    bytes store_o; // storage slot: 0x0b
    bytes store_p; // storage slot: 0x0c
    bytes store_q; // storage slot: 0x0d
    bytes store_l; // storage slot: 0x0e
    
    mapping(bytes32 => bytes32) storage_map_k; // storage slot: 0x0f
    mapping(uint256 => bytes) storage_map_a; // storage slot: 0x10
    mapping(bytes32 => mapping(address => bytes32[])) storage_map_d; // storage slot: 0x11
    mapping(bytes32 => mapping(uint8 => uint256)) storage_map_f; // storage slot: 0x12
    
    event CostEvent(uint256, uint256);
    event Event_370d5f68();
    event Event_8ff35185();
    event Event_9cfa9e40();
    event UnlockEvent(uint256, uint256);
    
    /// @custom:selector    0x12065fe0
    /// @custom:signature   getBalance() public view returns (uint256)
    function getBalance() public view returns (uint256) {
        return address(this).balance;
    }
    
    /// @custom:selector    0xbd5d9400
    /// @custom:signature   getPrizeInfo(uint256 arg0) public view returns (bytes memory)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function getPrizeInfo(uint256 arg0) public view returns (bytes memory) {
        if (!msg.sender.code.length) {
            if (arg0) {
                return abi.encodePacked(arg0, storage_map_a[arg0].field_0.field_0, storage_map_a[arg0].field_1, storage_map_a[arg0].field_2, storage_map_a[arg0].field_3, storage_map_a[arg0]);
            } else {
                return abi.encodePacked(getStatus, storage_map_a[getStatus].field_0.field_0, storage_map_a[getStatus].field_1, storage_map_a[getStatus].field_2, storage_map_a[getStatus].field_3, storage_map_a[getStatus]);
            }
        } else {
            uint256 var_a = var_a;
            revert("sorry humans only");
        }
    }
    
    /// @custom:selector    0x0e392288
    /// @custom:signature   isWinner(uint256 arg0) public view returns (bool)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function isWinner(uint256 arg0) public view returns (bool) {
        if (0 >= storage_map_d[arg0][msg.sender]) {
            return false;
        } else {
            if (0 < storage_map_d[arg0][msg.sender]) {
                return true;
            }
        }
    }
    
    /// @custom:selector    0xc129ff32
    /// @custom:signature   ticket(uint256 arg0) public view
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function ticket(uint256 arg0) public view {
        if (!msg.sender.code.length) {
            if (arg0 <= getStatus) {
                require(getStatus - arg0 <= unresolved_9ff91aa8, "ticket expired");
                require(0 < storage_map_d[arg0][msg.sender], "no match num found");
            }
        } else {
            uint256 var_a = var_a;
            revert("sorry humans only");
        }
    }
    
    /// @custom:selector    0x22af2233
    /// @custom:signature   Unresolved_22af2233(uint256 arg0, uint256 arg1, uint256 arg2) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    function Unresolved_22af2233(uint256 arg0, uint256 arg1, uint256 arg2) public payable {
        uint256 var_b = msg.data[0x04 + arg1];
        uint256 var_d = msg.data[0x04 + arg2];
        uint256 var_c = msg.data[0x20 + (0x04 + arg2):0x20 + (0x04 + arg2) + 0x20 * var_d];
        if (!msg.sender.code.length) {
            require(arg0 == getStatus, "PalaceOrder Phase Error");
            if (0 >= var_e) {
                require(storage_map_d[getStatus][msg.sender] <= 0x64, "Too many orders");
                if (store_e) {
                    require(0 * store_e / store_e != 0, "Value!=minUint*amount");
                }
            } else {
                if (0 < var_e) {
                    require(uint8(var_c));
                    if (0 < var_e) {
                        require(uint8(var_c) <= 0x0f);
                        if (0 < var_e && (0 < var_e && 0 < var_e)) {
                            storage_map_d[getStatus][msg.sender] += 0x01;
                            storage_map_d[getStatus][msg.sender][storage_map_d[getStatus][msg.sender]] = uint8(var_e) | 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00 & storage_map_d[getStatus][msg.sender][storage_map_d[getStatus][msg.sender]];
                            storage_map_d[getStatus][msg.sender][storage_map_d[getStatus][msg.sender]] = storage_map_d[getStatus][msg.sender][storage_map_d[getStatus][msg.sender]] & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00ff | 0x0100 * uint8(var_m);
                            if (0 < var_e && (0 < var_e && (uint8(var_c) + storage_map_f[getStatus][uint8(var_c)] >= storage_map_f[getStatus][uint8(var_c)] && 0 < var_e))) {
                                storage_map_f[getStatus][uint8(var_c)] += uint8(var_c);
                            }
                        }
                    }
                }
            }
            revert("Order Amount Error");
        } else {
            uint8 var_f = var_f;
            revert("sorry humans only");
        }
    }
    
    /// @custom:selector    0x27dc297e
    /// @custom:signature   Unresolved_27dc297e(uint256 arg0, uint256 arg1) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_27dc297e(uint256 arg0, uint256 arg1) public {
        var_e = this.code[this.code.length:this.code.length];
        require(store_g.code.length);
        (bool success, bytes memory ret0) = address(store_g).getAddress{ value: 0 }(); // call
        require(success);
        require(ret0.length >= 0x20);
        require(store_g.code.length);
        (bool success, bytes memory ret0) = address(store_g).getAddress{ value: 0 }(); // call
        require(success);
        require(ret0.length >= 0x20);
        store_h = address(var_g) | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_h;
        require(store_i.code.length);
        (bool success, bytes memory ret0) = address(store_i).cbAddress{ value: 0 }(); // call
        require(success);
        require(ret0.length >= 0x20);
        if (address(var_g) == msg.sender) {
            require(uint8(unresolved_9ff91aa8 / 0x010000) >= 0x01, "status<1 or queryId not match");
            require(uint8(unresolved_9ff91aa8 / 0x010000) >= 0x01, "status<1 or queryId not match");
            if (0 < var_g && (0x01 < var_g && (0x02 < var_g && 0x45 < var_g))) {
                uint256 var_a = 0x20 + (var_a + 0x20);
                require(var_g >= 0x20);
                if (0x66 + 0x0100000000000000000000000000000000000000000000000000000000000000 * (var_j / 0x0100000000000000000000000000000000000000000000000000000000000000) / 0x0100000000000000000000000000000000000000000000000000000000000000 + 0x20 >= 0x20 + (0x66 + 0x0100000000000000000000000000000000000000000000000000000000000000 * (var_j / 0x0100000000000000000000000000000000000000000000000000000000000000) / 0x0100000000000000000000000000000000000000000000000000000000000000) + 0x20) {
                    bytes var_g = sha256(arg0);
                    require(memory[memory[0x40]]);
                    require(ret0.length >= 0x20);
                    if (var_g < 0x20 && keccak256(memory[var_a:var_a + (var_g + var_a - var_a)]) != keccak256(memory[var_a:var_a + (0x20 + var_a - var_a)])) {
                        emit Event_9cfa9e40(getStatus, 0x40, 0x19, 0x50726f6f6620566572696669636174696f6e204661696c656400000000000000);
                        if (!0) {
                            if (storage_map_k[getStatus].field_1 <= block.timestamp) {
                                if (block.timestamp - storage_map_k[getStatus].field_1 >= store_l - 0x01) {
                                    emit Event_9cfa9e40(getStatus, 0x40, 0x1a, 0x43616c6c4261636b656420427574204f7574206f662054696d65000000000000);
                                } else {
                                    require(store_g.code.length);
                                    (bool success, bytes memory ret0) = address(store_g).getAddress{ value: 0 }(); // call
                                    require(success);
                                    require(ret0.length >= 0x20);
                                    require(store_g.code.length);
                                    (bool success, bytes memory ret0) = address(store_g).getAddress{ value: 0 }(); // call
                                    require(success);
                                    require(ret0.length >= 0x20);
                                    store_h = address(var_g) | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_h;
                                    require(store_i.code.length);
                                    (bool success, bytes memory ret0) = address(store_i).cbAddress{ value: 0 }(); // call
                                    require(success);
                                    require(ret0.length >= 0x20);
                                    if (address(var_g) == msg.sender) {
                                        if (store_g) {
                                            require(store_g.code.length);
                                            (bool success, bytes memory ret0) = address(store_g).getAddress{ value: 0 }(); // call
                                            require(success);
                                            require(ret0.length >= 0x20);
                                            require(store_g.code.length);
                                            (bool success, bytes memory ret0) = address(store_g).getAddress{ value: 0 }(); // call
                                            require(success);
                                            require(ret0.length >= 0x20);
                                            store_h = address(var_g) | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_h;
                                            require(store_i.code.length);
                                            (bool success, bytes memory ret0) = address(store_i).cbAddress{ value: 0 }(); // call
                                            require(success);
                                            require(ret0.length >= 0x20);
                                            if (address(var_g) == msg.sender) {
                                                if (storage_map_a[getStatus] + storage_map_a[getStatus] >= storage_map_a[getStatus]) {
                                                    storage_map_a[getStatus] += storage_map_a[getStatus];
                                                    emit UnlockEvent(getStatus - unresolved_9ff91aa8, storage_map_a[getStatus - unresolved_9ff91aa8]);
                                                    storage_map_a[getStatus - unresolved_9ff91aa8] = 0;
                                                    if (store_g) {
                                                        if (address(0x146500cfd35b22e4a392fe0adc06de1a1368ed48).code.length <= 0) {
                                                            require(store_g.code.length);
                                                            (bool success, bytes memory ret0) = address(store_g).getAddress{ value: 0 }(); // call
                                                            require(success);
                                                            require(ret0.length >= 0x20);
                                                            require(store_g.code.length);
                                                            (bool success, bytes memory ret0) = address(store_g).getAddress{ value: 0 }(); // call
                                                            require(success);
                                                            require(ret0.length >= 0x20);
                                                            store_h = address(var_g) | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_h;
                                                            require(store_i.code.length);
                                                            (bool success, bytes memory ret0) = address(store_i).cbAddress{ value: 0 }(); // call
                                                            require(success);
                                                            require(ret0.length >= 0x20);
                                                            if (address(var_g) == msg.sender) {
                                                                if (storage_map_a[getStatus] && uint8(unresolved_9ff91aa8 / 0x0100) * storage_map_a[getStatus] / storage_map_a[getStatus] == uint8(unresolved_9ff91aa8 / 0x0100)) {
                                                                    payable(address(address(unresolved_9ff91aa8 / 0x01000000))).transfer(uint8(unresolved_9ff91aa8 / 0x0100) * storage_map_a[getStatus] / 0x64);
                                                                    require(success);
                                                                    if (uint8(unresolved_9ff91aa8 / 0x0100) * storage_map_a[getStatus] / 0x64 <= storage_map_a[getStatus]) {
                                                                        storage_map_a[getStatus] -= uint8(unresolved_9ff91aa8 / 0x0100) * storage_map_a[getStatus] / 0x64;
                                                                        emit CostEvent(getStatus, uint8(unresolved_9ff91aa8 / 0x0100) * storage_map_a[getStatus] / 0x64);
                                                                        storage_map_k[getStatus] = uint8(uint8(keccak256(memory[var_a:var_a + (var_g + var_a - var_a)])) % 0x10) | 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00 & storage_map_k[getStatus];
                                                                        storage_map_k[getStatus].field_2 = storage_map_k[getStatus];
                                                                    }
                                                                }
                                                            } else {
                                                                uint256 var_h = var_h;
                                                                revert("Oraclize Address only");
                                                            }
                                                        } else {
                                                            store_m = 0x146500cfd35b22e4a392fe0adc06de1a1368ed48 | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_m;
                                                            store_j = 0x01 + (var_g + var_g);
                                                            if (var_g) {
                                                                store_j[0] = var_e;
                                                            }
                                                        }
                                                    }
                                                }
                                            } else {
                                                uint256 var_h = var_h;
                                                revert("Oraclize Address only");
                                            }
                                        }
                                    } else {
                                        uint256 var_h = var_h;
                                        revert("Oraclize Address only");
                                    }
                                }
                            }
                        } else {
                            emit Event_9cfa9e40(getStatus, 0x40, 0x19, 0x50726f6f6620566572696669636174696f6e204661696c656400000000000000);
                        }
                    }
                }
            }
        } else {
            uint256 var_h = var_h;
            revert("Oraclize Address only");
        }
    }
    
    /// @custom:selector    0x38bbfa50
    /// @custom:signature   Unresolved_38bbfa50(uint256 arg0, uint256 arg1, uint256 arg2) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    function Unresolved_38bbfa50(uint256 arg0, uint256 arg1, uint256 arg2) public {
        require(store_g.code.length);
        (bool success, bytes memory ret0) = address(store_g).getAddress{ value: 0 }(); // call
        require(success);
        require(ret0.length >= 0x20);
        require(store_g.code.length);
        (bool success, bytes memory ret0) = address(store_g).getAddress{ value: 0 }(); // call
        require(success);
        require(ret0.length >= 0x20);
        store_h = address(var_f) | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_h;
        require(store_i.code.length);
        (bool success, bytes memory ret0) = address(store_i).cbAddress{ value: 0 }(); // call
        require(success);
        require(ret0.length >= 0x20);
        if (address(var_f) == msg.sender) {
            require(uint8(unresolved_9ff91aa8 / 0x010000) >= 0x01, "status<1 or queryId not match");
            require(uint8(unresolved_9ff91aa8 / 0x010000) >= 0x01, "status<1 or queryId not match");
            if (0 < var_f && (0x01 < var_f && (0x02 < var_f && 0x45 < var_f))) {
                uint256 var_a = 0x20 + (var_a + 0x20);
                require(var_f >= 0x20);
                if (0x66 + 0x0100000000000000000000000000000000000000000000000000000000000000 * (var_i / 0x0100000000000000000000000000000000000000000000000000000000000000) / 0x0100000000000000000000000000000000000000000000000000000000000000 + 0x20 >= 0x20 + (0x66 + 0x0100000000000000000000000000000000000000000000000000000000000000 * (var_i / 0x0100000000000000000000000000000000000000000000000000000000000000) / 0x0100000000000000000000000000000000000000000000000000000000000000) + 0x20) {
                    bytes var_f = sha256(arg0);
                    require(memory[memory[0x40]]);
                    require(ret0.length >= 0x20);
                    if (var_f < 0x20 && keccak256(memory[var_a:var_a + (var_f + var_a - var_a)]) != keccak256(memory[var_a:var_a + (0x20 + var_a - var_a)])) {
                        emit Event_9cfa9e40(getStatus, 0x40, 0x19, 0x50726f6f6620566572696669636174696f6e204661696c656400000000000000);
                        if (!0) {
                            if (storage_map_k[getStatus].field_1 <= block.timestamp) {
                                if (block.timestamp - storage_map_k[getStatus].field_1 >= store_l - 0x01) {
                                    emit Event_9cfa9e40(getStatus, 0x40, 0x1a, 0x43616c6c4261636b656420427574204f7574206f662054696d65000000000000);
                                } else {
                                    require(store_g.code.length);
                                    (bool success, bytes memory ret0) = address(store_g).getAddress{ value: 0 }(); // call
                                    require(success);
                                    require(ret0.length >= 0x20);
                                    require(store_g.code.length);
                                    (bool success, bytes memory ret0) = address(store_g).getAddress{ value: 0 }(); // call
                                    require(success);
                                    require(ret0.length >= 0x20);
                                    store_h = address(var_f) | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_h;
                                    require(store_i.code.length);
                                    (bool success, bytes memory ret0) = address(store_i).cbAddress{ value: 0 }(); // call
                                    require(success);
                                    require(ret0.length >= 0x20);
                                    if (address(var_f) == msg.sender) {
                                        if (store_g) {
                                            require(store_g.code.length);
                                            (bool success, bytes memory ret0) = address(store_g).getAddress{ value: 0 }(); // call
                                            require(success);
                                            require(ret0.length >= 0x20);
                                            require(store_g.code.length);
                                            (bool success, bytes memory ret0) = address(store_g).getAddress{ value: 0 }(); // call
                                            require(success);
                                            require(ret0.length >= 0x20);
                                            store_h = address(var_f) | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_h;
                                            require(store_i.code.length);
                                            (bool success, bytes memory ret0) = address(store_i).cbAddress{ value: 0 }(); // call
                                            require(success);
                                            require(ret0.length >= 0x20);
                                            if (address(var_f) == msg.sender) {
                                                if (storage_map_a[getStatus] + storage_map_a[getStatus] >= storage_map_a[getStatus]) {
                                                    storage_map_a[getStatus] += storage_map_a[getStatus];
                                                    emit UnlockEvent(getStatus - unresolved_9ff91aa8, storage_map_a[getStatus - unresolved_9ff91aa8]);
                                                    storage_map_a[getStatus - unresolved_9ff91aa8] = 0;
                                                    if (store_g) {
                                                        if (address(0x146500cfd35b22e4a392fe0adc06de1a1368ed48).code.length <= 0) {
                                                            require(store_g.code.length);
                                                            (bool success, bytes memory ret0) = address(store_g).getAddress{ value: 0 }(); // call
                                                            require(success);
                                                            require(ret0.length >= 0x20);
                                                            require(store_g.code.length);
                                                            (bool success, bytes memory ret0) = address(store_g).getAddress{ value: 0 }(); // call
                                                            require(success);
                                                            require(ret0.length >= 0x20);
                                                            store_h = address(var_f) | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_h;
                                                            require(store_i.code.length);
                                                            (bool success, bytes memory ret0) = address(store_i).cbAddress{ value: 0 }(); // call
                                                            require(success);
                                                            require(ret0.length >= 0x20);
                                                            if (address(var_f) == msg.sender) {
                                                                if (storage_map_a[getStatus] && uint8(unresolved_9ff91aa8 / 0x0100) * storage_map_a[getStatus] / storage_map_a[getStatus] == uint8(unresolved_9ff91aa8 / 0x0100)) {
                                                                    payable(address(address(unresolved_9ff91aa8 / 0x01000000))).transfer(uint8(unresolved_9ff91aa8 / 0x0100) * storage_map_a[getStatus] / 0x64);
                                                                    require(success);
                                                                    if (uint8(unresolved_9ff91aa8 / 0x0100) * storage_map_a[getStatus] / 0x64 <= storage_map_a[getStatus]) {
                                                                        storage_map_a[getStatus] -= uint8(unresolved_9ff91aa8 / 0x0100) * storage_map_a[getStatus] / 0x64;
                                                                        emit CostEvent(getStatus, uint8(unresolved_9ff91aa8 / 0x0100) * storage_map_a[getStatus] / 0x64);
                                                                        storage_map_k[getStatus] = uint8(uint8(keccak256(memory[var_a:var_a + (var_f + var_a - var_a)])) % 0x10) | 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00 & storage_map_k[getStatus];
                                                                        storage_map_k[getStatus].field_2 = storage_map_k[getStatus];
                                                                    }
                                                                }
                                                            } else {
                                                                uint256 var_g = var_g;
                                                                revert("Oraclize Address only");
                                                            }
                                                        } else {
                                                            store_m = 0x146500cfd35b22e4a392fe0adc06de1a1368ed48 | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_m;
                                                            store_j = 0x01 + (var_f + var_f);
                                                            if (var_f) {
                                                                store_j[0] = var_k;
                                                            }
                                                        }
                                                    }
                                                }
                                            } else {
                                                uint256 var_g = var_g;
                                                revert("Oraclize Address only");
                                            }
                                        }
                                    } else {
                                        uint256 var_g = var_g;
                                        revert("Oraclize Address only");
                                    }
                                }
                            }
                        } else {
                            emit Event_9cfa9e40(getStatus, 0x40, 0x19, 0x50726f6f6620566572696669636174696f6e204661696c656400000000000000);
                        }
                    }
                }
            }
        } else {
            uint256 var_g = var_g;
            revert("Oraclize Address only");
        }
    }
    
    /// @custom:selector    0x3b7104f2
    /// @custom:signature   Unresolved_3b7104f2() public payable
    function Unresolved_3b7104f2() public payable {
        if (block.timestamp > storage_map_k[getStatus].field_1) {
            if (uint8(unresolved_9ff91aa8 / 0x010000)) {
                if (block.timestamp - storage_map_k[getStatus].field_1 > store_l) {
                    require(uint8(unresolved_9ff91aa8 / 0x010000), "recreate Status must greater than 0 ");
                    if (uint8(unresolved_9ff91aa8 / 0x010000) <= 0x03) {
                        unresolved_9ff91aa8 = unresolved_9ff91aa8 & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00ffff | 0x010000 * uint8(0x01 + uint8(unresolved_9ff91aa8 / 0x010000));
                    } else {
                        storage_map_k[getStatus].field_1 = block.timestamp;
                        unresolved_9ff91aa8 = 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00ffff & unresolved_9ff91aa8;
                        emit Event_8ff35185(0x40, getStatus, 0x10, 0x737461747573203e203320726573657400000000000000000000000000000000);
                        if (store_g) {
                            if (address(0x146500cfd35b22e4a392fe0adc06de1a1368ed48).code.length <= 0) {
                                require(store_g.code.length);
                                (bool success, bytes memory ret0) = address(store_g).getAddress{ value: 0 }(); // call
                                require(success);
                                require(ret0.length >= 0x20);
                                require(store_g.code.length);
                                (bool success, bytes memory ret0) = address(store_g).getAddress{ value: 0 }(); // call
                                require(success);
                                require(ret0.length >= 0x20);
                                store_h = address(var_h) | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_h;
                                require(store_i.code.length);
                                (bool success, bytes memory ret0) = address(store_i).setCustomGasPrice{ value: 0 }(store_o); // call
                                require(success);
                            } else {
                                store_m = 0x146500cfd35b22e4a392fe0adc06de1a1368ed48 | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_m;
                                store_j = 0x01 + (var_h + var_h);
                                if (var_h) {
                                    store_j[0] = var_j;
                                }
                            }
                        }
                    }
                }
            } else {
                storage_map_k[getStatus].field_1 = block.timestamp + store_p;
                emit Event_370d5f68(0x60, getStatus, 0, 0x0b, 0x4c6f772042616c616e6365000000000000000000000000000000000000000000);
            }
        }
    }
    
    /// @custom:selector    0x41c0e1b5
    /// @custom:signature   Unresolved_41c0e1b5() public
    function Unresolved_41c0e1b5() public {
        if (!msg.sender.code.length) {
            if (msg.sender == address(unresolved_9ff91aa8 / 0x01000000)) {
                require(!address(this).balance, "require balance == 0");
                selfdestruct(address(unresolved_9ff91aa8 / 0x01000000));
            } else {
                uint256 var_e = var_e;
                revert("Owner only");
            }
        } else {
            uint256 var_e = var_e;
            revert("sorry humans only");
        }
    }
    
    /// @custom:selector    0x645a6f1c
    /// @custom:signature   Unresolved_645a6f1c(uint256 arg0, uint256 arg1, uint256 arg2) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    function Unresolved_645a6f1c(uint256 arg0, uint256 arg1, uint256 arg2) public payable {
        if (!msg.sender.code.length) {
            if (msg.sender == address(unresolved_9ff91aa8 / 0x01000000)) {
                store_l = arg0;
                store_n = arg1;
                if (store_g) {
                    if (address(0x146500cfd35b22e4a392fe0adc06de1a1368ed48).code.length <= 0) {
                        require(store_g.code.length);
                        (bool success, bytes memory ret0) = address(store_g).getAddress{ value: 0 }(); // call
                        require(success);
                        require(ret0.length >= 0x20);
                        require(store_g.code.length);
                        (bool success, bytes memory ret0) = address(store_g).getAddress{ value: 0 }(); // call
                        require(success);
                        require(ret0.length >= 0x20);
                        store_h = address(var_c) | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_h;
                        require(store_i.code.length);
                        (bool success, bytes memory ret0) = address(store_i).Unresolved_ca6ad1e4{ value: 0 }(arg2); // call
                        require(success);
                        store_o = arg2;
                    } else {
                        store_m = 0x146500cfd35b22e4a392fe0adc06de1a1368ed48 | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_m;
                        store_j = 0x01 + (var_c + var_c);
                        if (var_c) {
                            store_j[0] = var_g;
                        }
                    }
                }
            } else {
                uint256 var_f = var_f;
                revert("Owner only");
            }
        } else {
            uint256 var_f = var_f;
            revert("sorry humans only");
        }
    }
    
    /// @custom:selector    0x94fa2129
    /// @custom:signature   Unresolved_94fa2129(uint256 arg0) public view returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_94fa2129(uint256 arg0) public view returns (uint256) {
        if (!msg.sender.code.length) {
            return storage_map_a[arg0];
        } else {
            uint256 var_a = var_a;
            revert("sorry humans only");
        }
    }
    
    /// @custom:selector    0xb2f64215
    /// @custom:signature   Unresolved_b2f64215(bool arg0, uint256 arg1, uint256 arg2) public payable
    /// @param              arg0 ["bool", "uint8", "bytes1", "int8"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    function Unresolved_b2f64215(bool arg0, uint256 arg1, uint256 arg2) public payable {
        if (!msg.sender.code.length) {
            if (msg.sender == address(unresolved_9ff91aa8 / 0x01000000)) {
                store_p = arg2;
                store_q = arg1;
                unresolved_9ff91aa8 = uint8(arg0) | 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00 & unresolved_9ff91aa8;
            } else {
                uint256 var_d = var_d;
                revert("Owner only");
            }
        } else {
            uint256 var_d = var_d;
            revert("sorry humans only");
        }
    }
    
    /// @custom:selector    0xeced0280
    /// @custom:signature   Unresolved_eced0280() public view returns (uint256)
    function Unresolved_eced0280() public view returns (uint256) {
        if (!msg.sender.code.length) {
            return getStatus;
        } else {
            uint256 var_d = var_d;
            revert("sorry humans only");
        }
    }
    
    /// @custom:selector    0xf5306095
    /// @custom:signature   Unresolved_f5306095(bool arg0, uint256 arg1) public payable
    /// @param              arg0 ["bool", "uint8", "bytes1", "int8"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_f5306095(bool arg0, uint256 arg1) public payable {
        if (!msg.sender.code.length) {
            if (msg.sender == address(unresolved_9ff91aa8 / 0x01000000)) {
                unresolved_9ff91aa8 = unresolved_9ff91aa8 & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00ffff | 0x010000 * uint8(arg0);
                store_r = arg1;
            } else {
                uint256 var_d = var_d;
                revert("Owner only");
            }
        } else {
            uint256 var_d = var_d;
            revert("sorry humans only");
        }
    }
}
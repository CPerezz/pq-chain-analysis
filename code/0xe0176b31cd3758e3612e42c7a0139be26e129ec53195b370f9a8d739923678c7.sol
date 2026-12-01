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
    bytes32 store_o; // storage slot: 0x00
    address store_j; // storage slot: 0x01
    bytes32 store_i; // storage slot: 0x01
    bytes32[] store_p; // storage slot: 0x02
    address store_t; // storage slot: 0x05
    bytes32 store_f; // storage slot: 0x05
    address store_s; // storage slot: 0x06
    bytes32 store_e; // storage slot: 0x06
    bytes32 store_g; // storage slot: 0x0d
    uint256 store_r; // storage slot: 0x0e
    bytes32 store_b; // storage slot: 0x0f
    bytes32 store_w; // storage slot: 0x10
    uint32 public unresolved_7d7a3351; // storage slot: 0x10
    uint256 public unresolved_803672ba; // storage slot: 0x11
    uint256 public getTotalBets; // storage slot: 0x12
    bytes32 store_d; // storage slot: 0x13
    
    mapping(uint256 => bytes32) storage_map_l; // storage slot: 0x03
    mapping(address => uint256) public getAddressBalance; // storage slot: 0x07
    mapping(address => bytes32) storage_map_q; // storage slot: 0x08
    mapping(address => uint256) storage_map_x; // storage slot: 0x09
    mapping(address => bytes32) storage_map_u; // storage slot: 0x0a
    mapping(uint256 => bytes32) storage_map_m; // storage slot: 0x0b
    mapping(uint256 => uint256) storage_map_n; // storage slot: 0x0c
    
    event BetPlaced(address, bytes32, uint256);
    event PlayerDeposited(address, uint256);
    event PlayerWithdrew(address, uint256);
    
    /// @custom:selector    0x884bf67c
    /// @custom:signature   getPrizePool() public view returns (uint256)
    function getPrizePool() public view returns (uint256) {
        return store_b;
    }
    
    /// @custom:selector    0x9b057610
    /// @custom:signature   getTotalWinnings() public view returns (uint256)
    function getTotalWinnings() public view returns (uint256) {
        return store_d;
    }
    
    /// @custom:selector    0xb6faed2c
    /// @custom:signature   initTransferContract(address arg0) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function initTransferContract(address arg0) public {
        require(!uint8(store_e / 0x010000000000000000000000000000000000000000));
        store_f = arg0 | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_f;
        store_e = 0xffffffffffffffffffffff00ffffffffffffffffffffffffffffffffffffffff & (arg0 | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_e) | 0x010000000000000000000000000000000000000000;
    }
    
    /// @custom:selector    0x2afcf480
    /// @custom:signature   invest(uint256 arg0) public view
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function invest(uint256 arg0) public view {
        require(!msg.sender.code.length);
        require(arg0 > 0);
        if (store_g <= 0x03e8) {
            require(arg0 <= 0x03e8 - store_g);
            if (arg0 && 0x0de0b6b3a7640000 * arg0 / arg0 == 0x0de0b6b3a7640000) {
                require(0x0de0b6b3a7640000 * arg0 <= getAddressBalance[msg.sender]);
            }
        }
    }
    
    /// @custom:selector    0xfd8f9ade
    /// @custom:signature   throwDice(uint256 arg0) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function throwDice(uint256 arg0) public payable {
        require(!msg.sender.code.length);
        require(arg0 <= getAddressBalance[msg.sender]);
        require(arg0 > 0x5af3107a4000);
        if (arg0 <= getAddressBalance[msg.sender]) {
            getAddressBalance[msg.sender] -= arg0;
            uint256 var_c = var_c + 0x20;
            require(0x07 > 0);
            if (0 < var_m) {
                uint256 var_c = 0x20 + (var_c + 0x20);
                if (memory.length >= var_c && store_h) {
                    require(store_h.code.length);
                    (bool success, bytes memory ret0) = address(store_h).getAddress{ value: 0 }(); // call
                    require(success);
                    require(store_h.code.length);
                    (bool success, bytes memory ret0) = address(store_h).getAddress{ value: 0 }(); // call
                    require(success);
                    store_i = address(var_m) | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_i;
                    require(store_j.code.length);
                    (bool success, bytes memory ret0) = address(store_j).randomDS_getSessionPubKeyHash{ value: 0 }(); // call
                    require(success);
                    require(var_m >= 0x08);
                    if (0x38 >= 0x40) {
                        uint256 var_c = var_c + 0x80;
                        uint256 var_c = var_c + 0x20;
                        if (store_h) {
                            require(store_h.code.length);
                            (bool success, bytes memory ret0) = address(store_h).getAddress{ value: 0 }(); // call
                            require(success);
                            require(store_h.code.length);
                            (bool success, bytes memory ret0) = address(store_h).getAddress{ value: 0 }(); // call
                            require(success);
                            store_i = address(var_m) | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_i;
                            if (memory.length < var_c) {
                                if (!0x04) {
                                    if (0 < var_m && (0x01 < var_m && (0x02 < var_m && 0x03 < var_m))) {
                                        uint256 var_c = var_c + 0x20;
                                        if (store_h) {
                                            if (address(0x146500cfd35b22e4a392fe0adc06de1a1368ed48).code.length <= 0) {
                                                require(store_h.code.length);
                                                (bool success, bytes memory ret0) = address(store_h).getAddress{ value: 0 }(); // call
                                                require(success);
                                                require(store_h.code.length);
                                                (bool success, bytes memory ret0) = address(store_h).getAddress{ value: 0 }(); // call
                                                require(success);
                                                store_i = address(var_m) | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_i;
                                                uint256 var_an = 0x20 + (0x20 + (0x04 + var_c)) - (0x04 + var_c);
                                                var_ao = var_m;
                                                if (0 >= var_m) {
                                                    if (!(0x1f & var_m)) {
                                                        require(store_j.code.length);
                                                        (bool success, bytes memory ret0) = address(store_j).Unresolved_2ef3accc{ value: 0 }(var_an); // call
                                                        require(success);
                                                        uint256 var_c = 0x20 + (var_c + 0x20);
                                                        if (var_ax < 0x20) {
                                                            bytes var_m = sha256(var_az & ~(0x0100 ** (0x20 - var_ax) - 0x01) | var_m & 0x0100 ** (0x20 - var_ax) - 0x01);
                                                            require(memory[memory[0x40]]);
                                                            if (var_bj < 0x20) {
                                                                storage_map_l[0] = keccak256(memory[var_c:var_c + (var_bj + (0x20 + (var_bg + (var_m + var_c))) - var_c)]);
                                                                storage_map_m[0] = msg.sender | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & storage_map_m[0];
                                                                storage_map_n[0] = arg0;
                                                                emit BetPlaced(msg.sender, 0, arg0);
                                                                if (0x01 + getTotalBets >= getTotalBets) {
                                                                    getTotalBets += 0x01;
                                                                }
                                                            }
                                                        }
                                                    } else {
                                                        require(store_j.code.length);
                                                        (bool success, bytes memory ret0) = address(store_j).Unresolved_00000000{ value: 0 }(var_an, var_aq / 0x0100000000000000000000000000000000000000000000000000000000, var_ao, ~(0x0100 ** (0x20 - (0x1f & var_m)) - 0x01) & var_bp, var_bq); // call
                                                        require(success);
                                                    }
                                                }
                                            } else {
                                                store_o = 0x146500cfd35b22e4a392fe0adc06de1a1368ed48 | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_o;
                                                store_p = 0x01 + (var_m + var_m);
                                                if (var_m) {
                                                    store_p[0] = var_af;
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
    
    /// @custom:selector    0x142495c0
    /// @custom:signature   Unresolved_142495c0(address arg0) public view returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_142495c0(address arg0) public view returns (uint256) {
        return storage_map_q[arg0];
    }
    
    /// @custom:selector    0x27dc297e
    /// @custom:signature   Unresolved_27dc297e(uint256 arg0, uint256 arg1) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_27dc297e(uint256 arg0, uint256 arg1) public {
        uint256 var_a = var_a + (0x20 * ((msg.data[0x04 + arg1] + 0x1f) / 0x20) + 0x20);
        if (memory.length < var_a && store_h) {
            if (address(0x146500cfd35b22e4a392fe0adc06de1a1368ed48).code.length <= 0) {
                require(store_h.code.length);
                (bool success, bytes memory ret0) = address(store_h).getAddress{ value: 0 }(); // call
                require(success);
                require(store_h.code.length);
                (bool success, bytes memory ret0) = address(store_h).getAddress{ value: 0 }(); // call
                require(success);
                store_i = address(var_f) | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_i;
                require(store_j.code.length);
                (bool success, bytes memory ret0) = address(store_j).cbAddress{ value: 0 }(); // call
                require(success);
                require(msg.sender == address(var_f));
                if (0 < var_f && (0x01 < var_f && 0x02 < var_f)) {
                    if ((0x0100000000000000000000000000000000000000000000000000000000000000 * (var_g / 0x0100000000000000000000000000000000000000000000000000000000000000) & 0xff00000000000000000000000000000000000000000000000000000000000000) == 0x0100000000000000000000000000000000000000000000000000000000000000) {
                        if (0x45 < var_f) {
                            require(var_q >= 0x20);
                        }
                    } else {
                        require(storage_map_m[arg0].field_0);
                        if (storage_map_n[arg0] / 0x64 / 0x03e8 + store_r >= store_r) {
                            store_r += storage_map_n[arg0] / 0x64 / 0x03e8;
                        }
                    }
                }
            } else {
                store_o = 0x146500cfd35b22e4a392fe0adc06de1a1368ed48 | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_o;
                store_p = 0x01 + (var_f + var_f);
                if (var_f) {
                    store_p[0] = var_v;
                }
            }
        }
    }
    
    /// @custom:selector    0x2e1a7d4d
    /// @custom:signature   Unresolved_2e1a7d4d(uint256 arg0) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_2e1a7d4d(uint256 arg0) public {
        require(!msg.sender.code.length);
        require(arg0 > 0);
        require(arg0 <= getAddressBalance[msg.sender]);
        require(store_s.code.length);
        (bool success, bytes memory ret0) = address(store_s).Unresolved_a9059cbb{ value: 0 }(msg.sender); // call
        require(success);
        if (var_g > 0 && var_g <= getAddressBalance[msg.sender]) {
            getAddressBalance[msg.sender] -= var_g;
            emit PlayerWithdrew(msg.sender, var_g);
        }
    }
    
    /// @custom:selector    0x38bbfa50
    /// @custom:signature   Unresolved_38bbfa50(uint256 arg0, uint256 arg1, uint256 arg2) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    function Unresolved_38bbfa50(uint256 arg0, uint256 arg1, uint256 arg2) public {
        if (store_h) {
            if (address(0x146500cfd35b22e4a392fe0adc06de1a1368ed48).code.length <= 0) {
                require(store_h.code.length);
                (bool success, bytes memory ret0) = address(store_h).getAddress{ value: 0 }(); // call
                require(success);
                require(store_h.code.length);
                (bool success, bytes memory ret0) = address(store_h).getAddress{ value: 0 }(); // call
                require(success);
                store_i = address(var_f) | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_i;
                require(store_j.code.length);
                (bool success, bytes memory ret0) = address(store_j).cbAddress{ value: 0 }(); // call
                require(success);
                require(msg.sender == address(var_f));
                if (0 < var_f && (0x01 < var_f && 0x02 < var_f)) {
                    if ((0x0100000000000000000000000000000000000000000000000000000000000000 * (var_g / 0x0100000000000000000000000000000000000000000000000000000000000000) & 0xff00000000000000000000000000000000000000000000000000000000000000) == 0x0100000000000000000000000000000000000000000000000000000000000000) {
                        if (0x45 < var_f) {
                            require(var_f >= 0x20);
                        }
                    } else {
                        require(storage_map_m[arg0].field_0);
                        if (storage_map_n[arg0] / 0x64 / 0x03e8 + store_r >= store_r) {
                            store_r += storage_map_n[arg0] / 0x64 / 0x03e8;
                        }
                    }
                }
            } else {
                store_o = 0x146500cfd35b22e4a392fe0adc06de1a1368ed48 | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_o;
                store_p = 0x01 + (var_f + var_f);
                if (var_f) {
                    store_p[0] = var_u;
                }
            }
        }
    }
    
    /// @custom:selector    0x47e7ef24
    /// @custom:signature   Unresolved_47e7ef24(address arg0, uint256 arg1) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_47e7ef24(address arg0, uint256 arg1) public {
        require(store_t == msg.sender);
        if (arg1 + getAddressBalance[arg0] >= getAddressBalance[arg0]) {
            getAddressBalance[arg0] += arg1;
            emit PlayerDeposited(arg0, arg1);
        }
    }
    
    /// @custom:selector    0x68de408d
    /// @custom:signature   Unresolved_68de408d(address arg0) public view returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_68de408d(address arg0) public view returns (uint256) {
        return storage_map_u[arg0];
    }
    
    /// @custom:selector    0x71c82c14
    /// @custom:signature   Unresolved_71c82c14(uint256 arg0) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_71c82c14(uint256 arg0) public {
        require(0x0d5330ed59866efacdad16b4a5674587205d8a38 == msg.sender);
        unresolved_803672ba = arg0;
        if (store_h) {
            if (address(0x146500cfd35b22e4a392fe0adc06de1a1368ed48).code.length <= 0) {
                require(store_h.code.length);
                (bool success, bytes memory ret0) = address(store_h).getAddress{ value: 0 }(); // call
                require(success);
                require(store_h.code.length);
                (bool success, bytes memory ret0) = address(store_h).getAddress{ value: 0 }(); // call
                require(success);
                store_i = address(var_c) | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_i;
                require(store_j.code.length);
                (bool success, bytes memory ret0) = address(store_j).Unresolved_ca6ad1e4{ value: 0 }(arg0); // call
                require(success);
            } else {
                store_o = 0x146500cfd35b22e4a392fe0adc06de1a1368ed48 | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_o;
                store_p = 0x01 + (var_c + var_c);
                if (var_c) {
                    store_p[0] = var_g;
                }
            }
        }
    }
    
    /// @custom:selector    0x7896e98a
    /// @custom:signature   Unresolved_7896e98a(uint32 arg0) public
    /// @param              arg0 ["uint32", "bytes4", "int32"]
    function Unresolved_7896e98a(uint32 arg0) public {
        require(0x0d5330ed59866efacdad16b4a5674587205d8a38 == msg.sender);
        store_w = arg0 | 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffff00000000 & store_w;
    }
    
    /// @custom:selector    0x7d68f463
    /// @custom:signature   Unresolved_7d68f463() public
    function Unresolved_7d68f463() public {
        require(!msg.sender.code.length);
        require(storage_map_u[msg.sender] > 0);
        if (store_r && (storage_map_u[msg.sender] * store_r / store_r == storage_map_u[msg.sender] && (storage_map_u[msg.sender] <= storage_map_u[msg.sender] * store_r && storage_map_x[msg.sender] * store_r - storage_map_x[msg.sender] + storage_map_x[msg.sender] >= storage_map_x[msg.sender]))) {
            storage_map_x[msg.sender] += storage_map_x[msg.sender] * store_r - storage_map_x[msg.sender];
            if (getAddressBalance[msg.sender] * store_r - getAddressBalance[msg.sender] + getAddressBalance[msg.sender] >= getAddressBalance[msg.sender]) {
                getAddressBalance[msg.sender] += getAddressBalance[msg.sender] * store_r - getAddressBalance[msg.sender];
            }
        }
    }
    
    /// @custom:selector    0xa0f6b511
    /// @custom:signature   Unresolved_a0f6b511() public view
    function Unresolved_a0f6b511() public view {
        require(!msg.sender.code.length);
        require(storage_map_q[msg.sender] > 0);
    }
    
    /// @custom:selector    0xa81b3c3e
    /// @custom:signature   Unresolved_a81b3c3e() public view returns (uint256)
    function Unresolved_a81b3c3e() public view returns (uint256) {
        return store_g;
    }
    
    /// @custom:selector    0xdbbebccc
    /// @custom:signature   Unresolved_dbbebccc(address arg0) public view returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_dbbebccc(address arg0) public view returns (uint256) {
        if (store_r && (storage_map_u[arg0] * store_r / store_r == storage_map_u[arg0] && storage_map_u[arg0] <= storage_map_u[arg0] * store_r)) {
            return storage_map_u[arg0] * store_r - storage_map_u[arg0];
        }
    }
}
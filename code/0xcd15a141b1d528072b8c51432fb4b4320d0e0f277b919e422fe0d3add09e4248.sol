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
    uint256 public constant LIMIT_AMOUNT_BETS = 100;
    
    address store_g; // storage slot: 0x00
    bytes32 store_k; // storage slot: 0x00
    address store_i; // storage slot: 0x01
    bytes32 store_h; // storage slot: 0x01
    bytes32[] store_l; // storage slot: 0x02
    bytes32 store_d; // storage slot: 0x06
    uint256 public unresolved_fe5e1853; // storage slot: 0x07
    uint256 public numberOfBets; // storage slot: 0x08
    bytes32 store_b; // storage slot: 0x09
    bytes32 store_m; // storage slot: 0x0a
    address[] public unresolved_f71d96cb; // storage slot: 0x0b
    
    mapping(uint256 => bytes32) storage_map_j; // storage slot: 0x03
    mapping(uint256 => uint256) storage_map_e; // storage slot: 0x0c
    mapping(address => uint256) storage_map_c; // storage slot: 0x0d
    
    
    /// @custom:selector    0x7365870b
    /// @custom:signature   bet(uint256 arg0) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function bet(uint256 arg0) public payable {
        if (numberOfBets < store_b && storage_map_c[msg.sender] > 0 && (!0x01 && arg0 >= 0x01 && (arg0 <= 0x0a && msg.value >= store_d))) {
            storage_map_c[msg.sender] = arg0;
            storage_map_e[arg0] += 0x01;
            storage_map_e[arg0][storage_map_e[arg0]] = msg.sender | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & storage_map_e[arg0][storage_map_e[arg0]];
            numberOfBets += 0x01;
            unresolved_fe5e1853 += msg.value;
            if (store_b <= 0x01 + numberOfBets && numberOfBets >= store_b) {
                require(0x07 > 0);
                if (0 < var_f && store_g) {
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
                    (bool success, bytes memory ret0) = address(store_i).randomDS_getSessionPubKeyHash{ value: 0 }(); // call
                    require(success);
                    require(ret0.length >= 0x20);
                    require(var_f >= 0x08);
                    if (0x38 >= 0x40) {
                        uint256 var_c = var_c + 0x80;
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
                            uint256 var_c = var_c + 0xa0;
                            if (!0x04 && (0 < var_f && (0x01 < var_f && (0x02 < var_f && (0x03 < var_f && store_g))))) {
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
                                    uint256 var_ae = 0x20 + (0x20 + (0x04 + var_c)) - (0x04 + var_c);
                                    if (0 >= var_f) {
                                        if (!(0x1f & var_f)) {
                                            require(store_i.code.length);
                                            (bool success, bytes memory ret0) = address(store_i).Unresolved_2ef3accc{ value: 0 }(var_ae); // call
                                            require(success);
                                            require(ret0.length >= 0x20);
                                            if (var_f <= 0x030d40 * tx.gasprice + 0x0de0b6b3a7640000) {
                                                uint256 var_c = var_c + 0x40;
                                                uint256 var_f = this.code[this.code.length:this.code.length + (memory.length - var_c)];
                                            } else {
                                                uint256 var_c = 0x20 + (var_c + 0x20);
                                                if (var_ao < 0x20) {
                                                    bytes var_f = sha256(var_aq & ~(0x0100 ** (0x20 - var_ao) - 0x01) | var_f & 0x0100 ** (0x20 - var_ao) - 0x01);
                                                    require(memory[memory[0x40]]);
                                                    require(ret0.length >= 0x20);
                                                    storage_map_j[0] = keccak256(memory[var_c:var_c + (var_ba + (0x20 + (var_ax + (var_f + var_c))) - var_c)]);
                                                }
                                            }
                                        } else {
                                            require(store_i.code.length);
                                        }
                                    }
                                } else {
                                    store_k = 0x146500cfd35b22e4a392fe0adc06de1a1368ed48 | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_k;
                                    store_l = 0x01 + (var_f + var_f);
                                    if (var_f) {
                                        store_l[0] = var_x;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
    }
    
    /// @custom:selector    0x4081d916
    /// @custom:signature   checkPlayerExists(address arg0) public view returns (bool)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function checkPlayerExists(address arg0) public view returns (bool) {
        if (storage_map_c[arg0] <= 0) {
            return false;
        } else {
            return true;
        }
    }
    
    /// @custom:selector    0x7ce52eb6
    /// @custom:signature   distributePrizes() public
    function distributePrizes() public {
        if (numberOfBets >= store_b && storage_map_e[store_m]) {
            if (0 >= storage_map_e[store_m]) {
                if (0x01 > 0x0a) {
                    unresolved_fe5e1853 = 0;
                    numberOfBets = 0;
                } else {
                    storage_map_e[0x01] = 0;
                }
            } else {
                if (0 < storage_map_e[store_m]) {
                    payable(address(storage_map_e[store_m][0].field_0)).transfer(unresolved_fe5e1853 / storage_map_e[store_m]);
                    revert();
                }
            }
        }
    }
    
    /// @custom:selector    0x0a50e361
    /// @custom:signature   generateNumberWinner() public payable
    function generateNumberWinner() public payable {
        if (numberOfBets >= store_b) {
            require(0x07 > 0);
            if (0 < var_d && store_g) {
                require(store_g.code.length);
                (bool success, bytes memory ret0) = address(store_g).getAddress{ value: 0 }(); // call
                require(success);
                require(ret0.length >= 0x20);
                require(store_g.code.length);
                (bool success, bytes memory ret0) = address(store_g).getAddress{ value: 0 }(); // call
                require(success);
                require(ret0.length >= 0x20);
                store_h = address(var_d) | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_h;
                require(store_i.code.length);
                (bool success, bytes memory ret0) = address(store_i).randomDS_getSessionPubKeyHash{ value: 0 }(); // call
                require(success);
                require(ret0.length >= 0x20);
                require(var_d >= 0x08);
                if (0x38 >= 0x40) {
                    uint256 var_a = var_a + 0x80;
                    if (store_g) {
                        require(store_g.code.length);
                        (bool success, bytes memory ret0) = address(store_g).getAddress{ value: 0 }(); // call
                        require(success);
                        require(ret0.length >= 0x20);
                        require(store_g.code.length);
                        (bool success, bytes memory ret0) = address(store_g).getAddress{ value: 0 }(); // call
                        require(success);
                        require(ret0.length >= 0x20);
                        store_h = address(var_d) | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_h;
                        uint256 var_a = var_a + 0xa0;
                        if (!0x04 && (0 < var_d && (0x01 < var_d && (0x02 < var_d && (0x03 < var_d && store_g))))) {
                            if (address(0x146500cfd35b22e4a392fe0adc06de1a1368ed48).code.length <= 0) {
                                require(store_g.code.length);
                                (bool success, bytes memory ret0) = address(store_g).getAddress{ value: 0 }(); // call
                                require(success);
                                require(ret0.length >= 0x20);
                                require(store_g.code.length);
                                (bool success, bytes memory ret0) = address(store_g).getAddress{ value: 0 }(); // call
                                require(success);
                                require(ret0.length >= 0x20);
                                store_h = address(var_d) | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_h;
                                uint256 var_ac = 0x20 + (0x20 + (0x04 + var_a)) - (0x04 + var_a);
                                if (0 >= var_d) {
                                    if (!(0x1f & var_d)) {
                                        require(store_i.code.length);
                                        (bool success, bytes memory ret0) = address(store_i).Unresolved_2ef3accc{ value: 0 }(var_ac); // call
                                        require(success);
                                        require(ret0.length >= 0x20);
                                        if (var_d <= 0x030d40 * tx.gasprice + 0x0de0b6b3a7640000) {
                                            uint256 var_a = var_a + 0x40;
                                            uint256 var_d = this.code[this.code.length:this.code.length + (memory.length - var_a)];
                                        } else {
                                            uint256 var_a = 0x20 + (var_a + 0x20);
                                            if (var_am < 0x20) {
                                                bytes var_d = sha256(var_ao & ~(0x0100 ** (0x20 - var_am) - 0x01) | var_d & 0x0100 ** (0x20 - var_am) - 0x01);
                                                require(memory[memory[0x40]]);
                                                require(ret0.length >= 0x20);
                                                storage_map_j[0] = keccak256(memory[var_a:var_a + (var_ay + (0x20 + (var_av + (var_d + var_a))) - var_a)]);
                                            }
                                        }
                                    } else {
                                        require(store_i.code.length);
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
    }
    
    /// @custom:selector    0xe08a96cd
    /// @custom:signature   maxAmountOfBets() public view returns (uint256)
    function maxAmountOfBets() public view returns (uint256) {
        return store_b;
    }
    
    /// @custom:selector    0xc38a8afd
    /// @custom:signature   minimumBet() public view returns (uint256)
    function minimumBet() public view returns (uint256) {
        return store_d;
    }
    
    /// @custom:selector    0x9a6a68e9
    /// @custom:signature   numberWinner() public view returns (uint256)
    function numberWinner() public view returns (uint256) {
        return store_m;
    }
    
    /// @custom:selector    0x27dc297e
    /// @custom:signature   Unresolved_27dc297e(uint256 arg0, uint256 arg1) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_27dc297e(uint256 arg0, uint256 arg1) public {
        var_e = this.code[this.code.length:this.code.length];
        if (0 < var_f && (0x01 < var_f && 0x02 < var_f)) {
            require((0x0100000000000000000000000000000000000000000000000000000000000000 * (var_g / 0x0100000000000000000000000000000000000000000000000000000000000000) & 0xff00000000000000000000000000000000000000000000000000000000000000) == 0x0100000000000000000000000000000000000000000000000000000000000000);
            if (0x45 < var_f) {
                uint256 var_a = 0x20 + (var_a + 0x20);
                require(var_f >= 0x20);
                if (0x66 + 0x0100000000000000000000000000000000000000000000000000000000000000 * (var_k / 0x0100000000000000000000000000000000000000000000000000000000000000) / 0x0100000000000000000000000000000000000000000000000000000000000000 + 0x20 >= 0x20 + (0x66 + 0x0100000000000000000000000000000000000000000000000000000000000000 * (var_k / 0x0100000000000000000000000000000000000000000000000000000000000000) / 0x0100000000000000000000000000000000000000000000000000000000000000) + 0x20) {
                    bytes var_f = sha256(arg0);
                    require(memory[memory[0x40]]);
                    require(ret0.length >= 0x20);
                    if (var_f < 0x20) {
                        require(keccak256(memory[var_a:var_a + (var_f + var_a - var_a)]) == keccak256(memory[var_a:var_a + (0x20 + var_a - var_a)]));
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
        if (0 < var_e && (0x01 < var_e && 0x02 < var_e)) {
            require((0x0100000000000000000000000000000000000000000000000000000000000000 * (var_f / 0x0100000000000000000000000000000000000000000000000000000000000000) & 0xff00000000000000000000000000000000000000000000000000000000000000) == 0x0100000000000000000000000000000000000000000000000000000000000000);
            if (0x45 < var_e) {
                uint256 var_a = 0x20 + (var_a + 0x20);
                require(var_e >= 0x20);
                if (0x66 + 0x0100000000000000000000000000000000000000000000000000000000000000 * (var_j / 0x0100000000000000000000000000000000000000000000000000000000000000) / 0x0100000000000000000000000000000000000000000000000000000000000000 + 0x20 >= 0x20 + (0x66 + 0x0100000000000000000000000000000000000000000000000000000000000000 * (var_j / 0x0100000000000000000000000000000000000000000000000000000000000000) / 0x0100000000000000000000000000000000000000000000000000000000000000) + 0x20) {
                    bytes var_e = sha256(arg0);
                    require(memory[memory[0x40]]);
                    require(ret0.length >= 0x20);
                    if (var_e < 0x20) {
                        require(keccak256(memory[var_a:var_a + (var_e + var_a - var_a)]) == keccak256(memory[var_a:var_a + (0x20 + var_a - var_a)]));
                    }
                }
            }
        }
    }
}
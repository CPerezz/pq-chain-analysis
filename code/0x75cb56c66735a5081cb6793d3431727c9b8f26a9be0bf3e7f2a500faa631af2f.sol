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
    bytes32 store_u; // storage slot: 0x00
    address store_h; // storage slot: 0x01
    bytes32 store_g; // storage slot: 0x01
    address store_f; // storage slot: 0x02
    bytes32 store_p; // storage slot: 0x02
    bytes32[] store_q; // storage slot: 0x03
    bytes32 store_s; // storage slot: 0x06
    uint256 store_t; // storage slot: 0x07
    uint256 public minBetAmount; // storage slot: 0x08
    uint256 public maxBetAmount; // storage slot: 0x09
    uint256 public numRolls; // storage slot: 0x0a
    uint256 public unresolved_7eb6e1ea; // storage slot: 0x0b
    uint256 public oraclizeGasLimit; // storage slot: 0x0c
    
    mapping(uint256 => bytes32) storage_map_i; // storage slot: 0x04
    mapping(uint256 => bytes32) storage_map_j; // storage slot: 0x0d
    mapping(uint256 => bytes32) storage_map_m; // storage slot: 0x0e
    mapping(uint256 => uint256) storage_map_k; // storage slot: 0x0f
    mapping(uint256 => bytes32) storage_map_o; // storage slot: 0x10
    mapping(uint256 => uint256) storage_map_l; // storage slot: 0x11
    mapping(uint256 => bytes32) storage_map_n; // storage slot: 0x12
    
    event Event_8be0079c();
    event Event_a7eb11c6();
    event Event_a9ab9f38();
    event Event_ede443f0();
    
    /// @custom:selector    0x370e9161
    /// @custom:signature   rollDice(uint256 arg0, uint256 arg1) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function rollDice(uint256 arg0, uint256 arg1) public payable {
        require(address(this).balance >= arg0 * msg.value + unresolved_7eb6e1ea);
        require(msg.value >= minBetAmount);
        require(msg.value <= maxBetAmount);
        require(arg0 > 0x01);
        require(arg0 <= 0x64);
        require(arg1 <= arg0);
        require(arg1 >= 0x01);
        unresolved_7eb6e1ea += arg0 * msg.value;
        if (arg0 <= 0) {
            require(arg0 > 0);
        } else {
            require(arg0 <= 0x20);
            if (0 < var_c && store_f) {
                require(store_f.code.length);
                (bool success, bytes memory ret0) = address(store_f).getAddress{ value: 0 }(); // call
                require(success);
                require(ret0.length >= 0x20);
                require(store_f.code.length);
                (bool success, bytes memory ret0) = address(store_f).getAddress{ value: 0 }(); // call
                require(success);
                require(ret0.length >= 0x20);
                store_g = address(var_c) | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_g;
                require(store_h.code.length);
                (bool success, bytes memory ret0) = address(store_h).randomDS_getSessionPubKeyHash(); // staticcall
                require(success);
                require(ret0.length >= 0x20);
                require(var_c >= 0x08);
                if (0x38 >= 0x40) {
                    uint256 var_b = var_b + 0x80;
                    if (store_f) {
                        require(store_f.code.length);
                        (bool success, bytes memory ret0) = address(store_f).getAddress{ value: 0 }(); // call
                        require(success);
                        require(ret0.length >= 0x20);
                        require(store_f.code.length);
                        (bool success, bytes memory ret0) = address(store_f).getAddress{ value: 0 }(); // call
                        require(success);
                        require(ret0.length >= 0x20);
                        store_g = address(var_c) | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_g;
                        uint256 var_b = var_b + 0xa0;
                        if (!0x04 && (0 < var_c && (0x01 < var_c && (0x02 < var_c && (0x03 < var_c && store_f))))) {
                            if (address(0xa2998efd205fb9d4b4963afb70778d6354ad3a41).code.length <= 0) {
                                require(store_f.code.length);
                                (bool success, bytes memory ret0) = address(store_f).getAddress{ value: 0 }(); // call
                                require(success);
                                require(ret0.length >= 0x20);
                                require(store_f.code.length);
                                (bool success, bytes memory ret0) = address(store_f).getAddress{ value: 0 }(); // call
                                require(success);
                                require(ret0.length >= 0x20);
                                store_g = address(var_c) | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_g;
                                uint256 var_ac = 0x20 + (0x20 + (0x04 + var_b)) - (0x04 + var_b);
                                if (0 >= var_c) {
                                    if (!(0x1f & var_c)) {
                                        require(store_h.code.length);
                                        (bool success, bytes memory ret0) = address(store_h).Unresolved_2ef3accc{ value: 0 }(var_ac); // call
                                        require(success);
                                        require(ret0.length >= 0x20);
                                        if (var_c <= oraclizeGasLimit * tx.gasprice + 0x0de0b6b3a7640000) {
                                            uint256 var_c = this.code[this.code.length:this.code.length + (memory.length - var_b)];
                                        } else {
                                            uint256 var_b = 0x20 + (var_b + 0x20);
                                            if (var_am < 0x20) {
                                                bytes var_c = sha256(var_ao & ~(0x0100 ** (0x20 - var_am) - 0x01) | var_c & 0x0100 ** (0x20 - var_am) - 0x01);
                                                require(memory[0x20]);
                                                require(ret0.length >= 0x20);
                                                uint256 var_b = var_az + (0x20 + (var_aw + (var_c + (0x20 + var_b))));
                                                storage_map_i[0] = keccak256(memory[0x20 + var_b:0x20 + var_b + var_c]);
                                                uint256 var_b = 0x20 + (0x20 + var_b);
                                                emit Event_a7eb11c6(0x60, keccak256(memory[0x20 + var_b:0x20 + var_b + var_c]), msg.sender, 0x15, 0x47657474696e672072616e646f6d206e756d6265720000000000000000000000);
                                                storage_map_j[0] = 0x01 | 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00 & storage_map_j[0];
                                                storage_map_k[0] = arg1;
                                                storage_map_l[0] = arg0;
                                                storage_map_m[0] = msg.sender | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & storage_map_m[0];
                                                storage_map_n[0] = keccak256(memory[0x20 + var_b:0x20 + var_b + var_c]);
                                                storage_map_o[0] = msg.value;
                                                numRolls += 0x01;
                                            }
                                        }
                                    } else {
                                        require(store_h.code.length);
                                    }
                                }
                            } else {
                                store_p = 0xa2998efd205fb9d4b4963afb70778d6354ad3a41 | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_p;
                                store_q = 0x01 + (var_c + var_c);
                                if (var_c) {
                                    store_q[0] = var_v;
                                }
                            }
                        }
                    }
                }
            }
        }
    }
    
    /// @custom:selector    0xfc3c0eee
    /// @custom:signature   setBankAddress(address arg0) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function setBankAddress(address arg0) public {
        require(msg.sender == unresolved_8da5cb5b);
        store_s = arg0 | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_s;
    }
    
    /// @custom:selector    0x7cfbc7a5
    /// @custom:signature   setMaxBetAmount(uint256 arg0) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function setMaxBetAmount(uint256 arg0) public {
        require(msg.sender == unresolved_8da5cb5b);
        maxBetAmount = arg0;
    }
    
    /// @custom:selector    0x6c188593
    /// @custom:signature   setMinBetAmount(uint256 arg0) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function setMinBetAmount(uint256 arg0) public {
        require(msg.sender == unresolved_8da5cb5b);
        minBetAmount = arg0;
    }
    
    /// @custom:selector    0x27dc297e
    /// @custom:signature   Unresolved_27dc297e(uint256 arg0, uint256 arg1) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_27dc297e(uint256 arg0, uint256 arg1) public {
        require(arg1 <= 0x0100000000);
        require(0x04 + arg1 + 0x20 <= 0x04 + (msg.data.length - 0x04));
        require(!(msg.data[0x04 + arg1] > 0x0100000000 | 0x20 + (0x04 + arg1) + msg.data[0x04 + arg1] > 0x04 + (msg.data.length - 0x04)));
        if (store_f) {
            if (address(0xa2998efd205fb9d4b4963afb70778d6354ad3a41).code.length <= 0) {
                require(store_f.code.length);
                (bool success, bytes memory ret0) = address(store_f).getAddress{ value: 0 }(); // call
                require(success);
                require(ret0.length >= 0x20);
                require(store_f.code.length);
                (bool success, bytes memory ret0) = address(store_f).getAddress{ value: 0 }(); // call
                require(success);
                require(ret0.length >= 0x20);
                store_g = address(var_f) | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_g;
                require(store_h.code.length);
                (bool success, bytes memory ret0) = address(store_h).cbAddress(); // staticcall
                require(success);
                require(ret0.length >= 0x20);
                require(msg.sender == address(var_f));
                if (0 < var_f && (0x01 < var_f && (0x02 < var_f && 0x45 < var_f))) {
                    uint256 var_a = 0x20 + (var_a + 0x20);
                    require(var_f >= 0x20);
                    if (0x20 + (0x44 + (0x02 + uint8(0x0100000000000000000000000000000000000000000000000000000000000000 * (var_i / 0x0100000000000000000000000000000000000000000000000000000000000000) / 0x0100000000000000000000000000000000000000000000000000000000000000))) + 0x20 >= 0x20 + (0x20 + (0x44 + (0x02 + uint8(0x0100000000000000000000000000000000000000000000000000000000000000 * (var_i / 0x0100000000000000000000000000000000000000000000000000000000000000) / 0x0100000000000000000000000000000000000000000000000000000000000000)))) + 0x20) {
                        uint256 var_a = 0x20 + (var_f + (0x20 + var_a));
                        if (var_f < 0x20) {
                            bytes var_f = sha256(var_k & ~(0x0100 ** (0x20 - var_f) - 0x01) | var_f & 0x0100 ** (0x20 - var_f) - 0x01);
                            require(memory[0x20]);
                            require(ret0.length >= 0x20);
                            uint256 var_a = 0x20 + (0x20 + var_a);
                            if (!0) {
                                uint256 var_a = var_f + (0x20 + var_a);
                                if (storage_map_l[arg0] - 0x01 && store_t) {
                                    unresolved_7eb6e1ea -= storage_map_l[arg0] * storage_map_l[arg0];
                                    if (0x01 + keccak256(memory[0x20 + var_a:0x20 + var_a + var_f]) % (storage_map_k[arg0] - 0x01) != storage_map_k[arg0]) {
                                        emit Event_ede443f0(storage_map_k[arg0].field_0.field_0.field_0, storage_map_k[arg0], 0x01 + keccak256(memory[0x20 + var_a:0x20 + var_a + var_f]) % (storage_map_k[arg0] - 0x01), storage_map_k[arg0]);
                                    } else {
                                        payable(address(storage_map_k[arg0].field_0.field_0)).transfer(storage_map_k[arg0] * storage_map_k[arg0] - storage_map_k[arg0] * storage_map_k[arg0] / store_t);
                                        require(success);
                                        emit Event_a9ab9f38(storage_map_k[arg0].field_0.field_0.field_0, storage_map_k[arg0], 0x01 + keccak256(memory[0x20 + var_a:0x20 + var_a + var_f]) % (storage_map_k[arg0] - 0x01), storage_map_k[arg0]);
                                    }
                                }
                            }
                        }
                    }
                }
            } else {
                store_p = 0xa2998efd205fb9d4b4963afb70778d6354ad3a41 | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_p;
                store_q = 0x01 + (var_f + var_f);
                if (var_f) {
                    store_q[0] = var_k;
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
        require(arg1 <= 0x0100000000);
        require(0x04 + arg1 + 0x20 <= 0x04 + (msg.data.length - 0x04));
        require(!(msg.data[0x04 + arg1] > 0x0100000000 | 0x20 + (0x04 + arg1) + msg.data[0x04 + arg1] > 0x04 + (msg.data.length - 0x04)));
        require(arg2 <= 0x0100000000);
        require(0x04 + arg2 + 0x20 <= 0x04 + (msg.data.length - 0x04));
        require(!(msg.data[0x04 + arg2] > 0x0100000000 | 0x20 + (0x04 + arg2) + msg.data[0x04 + arg2] > 0x04 + (msg.data.length - 0x04)));
        if (store_f) {
            if (address(0xa2998efd205fb9d4b4963afb70778d6354ad3a41).code.length <= 0) {
                require(store_f.code.length);
                (bool success, bytes memory ret0) = address(store_f).getAddress{ value: 0 }(); // call
                require(success);
                require(ret0.length >= 0x20);
                require(store_f.code.length);
                (bool success, bytes memory ret0) = address(store_f).getAddress{ value: 0 }(); // call
                require(success);
                require(ret0.length >= 0x20);
                store_g = address(var_f) | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_g;
                require(store_h.code.length);
                (bool success, bytes memory ret0) = address(store_h).cbAddress(); // staticcall
                require(success);
                require(ret0.length >= 0x20);
                require(msg.sender == address(var_f));
                if (0 < var_f && (0x01 < var_f && (0x02 < var_f && 0x45 < var_f))) {
                    uint256 var_a = 0x20 + (var_a + 0x20);
                    require(var_f >= 0x20);
                    if (0x20 + (0x44 + (0x02 + uint8(0x0100000000000000000000000000000000000000000000000000000000000000 * (var_i / 0x0100000000000000000000000000000000000000000000000000000000000000) / 0x0100000000000000000000000000000000000000000000000000000000000000))) + 0x20 >= 0x20 + (0x20 + (0x44 + (0x02 + uint8(0x0100000000000000000000000000000000000000000000000000000000000000 * (var_i / 0x0100000000000000000000000000000000000000000000000000000000000000) / 0x0100000000000000000000000000000000000000000000000000000000000000)))) + 0x20) {
                        uint256 var_a = 0x20 + (var_f + (0x20 + var_a));
                        if (var_f < 0x20) {
                            bytes var_f = sha256(var_k & ~(0x0100 ** (0x20 - var_f) - 0x01) | var_f & 0x0100 ** (0x20 - var_f) - 0x01);
                            require(memory[0x20]);
                            require(ret0.length >= 0x20);
                            uint256 var_a = 0x20 + (0x20 + var_a);
                            if (!0) {
                                uint256 var_a = var_f + (0x20 + var_a);
                                if (storage_map_l[arg0] - 0x01 && store_t) {
                                    unresolved_7eb6e1ea -= storage_map_l[arg0] * storage_map_l[arg0];
                                    if (0x01 + keccak256(memory[0x20 + var_a:0x20 + var_a + var_f]) % (storage_map_k[arg0] - 0x01) != storage_map_k[arg0]) {
                                        emit Event_ede443f0(storage_map_k[arg0].field_0.field_0.field_0, storage_map_k[arg0], 0x01 + keccak256(memory[0x20 + var_a:0x20 + var_a + var_f]) % (storage_map_k[arg0] - 0x01), storage_map_k[arg0]);
                                    } else {
                                        payable(address(storage_map_k[arg0].field_0.field_0)).transfer(storage_map_k[arg0] * storage_map_k[arg0] - storage_map_k[arg0] * storage_map_k[arg0] / store_t);
                                        require(success);
                                        emit Event_a9ab9f38(storage_map_k[arg0].field_0.field_0.field_0, storage_map_k[arg0], 0x01 + keccak256(memory[0x20 + var_a:0x20 + var_a + var_f]) % (storage_map_k[arg0] - 0x01), storage_map_k[arg0]);
                                    }
                                }
                            }
                        }
                    }
                }
            } else {
                store_p = 0xa2998efd205fb9d4b4963afb70778d6354ad3a41 | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_p;
                store_q = 0x01 + (var_f + var_f);
                if (var_f) {
                    store_q[0] = var_k;
                }
            }
        }
    }
    
    /// @custom:selector    0x5a09f2f4
    /// @custom:signature   Unresolved_5a09f2f4(uint256 arg0) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_5a09f2f4(uint256 arg0) public {
        require(msg.sender == unresolved_8da5cb5b);
        store_t = arg0;
    }
    
    /// @custom:selector    0x8d4c4b69
    /// @custom:signature   Unresolved_8d4c4b69(uint256 arg0) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_8d4c4b69(uint256 arg0) public {
        require(msg.sender == unresolved_8da5cb5b);
        if (store_f) {
            if (address(0xa2998efd205fb9d4b4963afb70778d6354ad3a41).code.length <= 0) {
                require(store_f.code.length);
                (bool success, bytes memory ret0) = address(store_f).getAddress{ value: 0 }(); // call
                require(success);
                require(ret0.length >= 0x20);
                require(store_f.code.length);
                (bool success, bytes memory ret0) = address(store_f).getAddress{ value: 0 }(); // call
                require(success);
                require(ret0.length >= 0x20);
                store_g = address(var_c) | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_g;
                require(store_h.code.length);
                (bool success, bytes memory ret0) = address(store_h).Unresolved_ca6ad1e4{ value: 0 }(arg0); // call
                require(success);
            } else {
                store_p = 0xa2998efd205fb9d4b4963afb70778d6354ad3a41 | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_p;
                store_q = 0x01 + (var_c + var_c);
                if (var_c) {
                    store_q[0] = var_g;
                }
            }
        }
    }
    
    /// @custom:selector    0xc7cffa0f
    /// @custom:signature   Unresolved_c7cffa0f(uint256 arg0) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_c7cffa0f(uint256 arg0) public {
        require(msg.sender == unresolved_8da5cb5b);
        oraclizeGasLimit = arg0;
    }
    
    /// @custom:selector    0xf2fde38b
    /// @custom:signature   Unresolved_f2fde38b(address arg0) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_f2fde38b(address arg0) public {
        require(msg.sender == unresolved_8da5cb5b);
        require(arg0);
        emit Event_8be0079c(unresolved_8da5cb5b, arg0);
        store_u = arg0 | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_u;
    }
    
    /// @custom:selector    0xff8c94a8
    /// @custom:signature   withdrawProfits(uint256 arg0) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function withdrawProfits(uint256 arg0) public {
        require(msg.sender == unresolved_8da5cb5b);
        payable(address(msg.sender)).transfer(arg0);
        require(success);
    }
}
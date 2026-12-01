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
    address store_d; // storage slot: 0x00
    bytes32 store_c; // storage slot: 0x00
    address store_b; // storage slot: 0x01
    bytes32 store_e; // storage slot: 0x01
    bytes32[] store_f; // storage slot: 0x02
    uint256 store_g; // storage slot: 0x05
    address store_a; // storage slot: 0x06
    
    mapping(uint256 => bytes32) storage_map_h; // storage slot: 0x03
    
    event LogNewProvableQuery(string);
    event generatedRandomNumber(uint256);
    
    /// @custom:selector    0xbf1fe420
    /// @custom:signature   setGasPrice(uint256 arg0) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function setGasPrice(uint256 arg0) public {
        require(msg.sender == store_a);
        if (store_b) {
            require(store_b.code.length);
            (bool success, bytes memory ret0) = address(store_b).getAddress{ value: 0 }(); // call
            require(success);
            require(ret0.length >= 0x20);
            require(store_b.code.length);
            (bool success, bytes memory ret0) = address(store_b).getAddress{ value: 0 }(); // call
            require(success);
            require(ret0.length >= 0x20);
            store_c = address(var_c) | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_c;
            require(store_d.code.length);
            (bool success, bytes memory ret0) = address(store_d).Unresolved_688dcfd7{ value: 0 }(0x3000000000000000000000000000000000000000000000000000000000000000); // call
            require(success);
            if (store_b) {
                if (address(0xa2998efd205fb9d4b4963afb70778d6354ad3a41).code.length <= 0) {
                    require(store_b.code.length);
                    (bool success, bytes memory ret0) = address(store_b).getAddress{ value: 0 }(); // call
                    require(success);
                    require(ret0.length >= 0x20);
                    require(store_b.code.length);
                    (bool success, bytes memory ret0) = address(store_b).getAddress{ value: 0 }(); // call
                    require(success);
                    require(ret0.length >= 0x20);
                    store_c = address(var_c) | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_c;
                    require(store_d.code.length);
                    (bool success, bytes memory ret0) = address(store_d).Unresolved_ca6ad1e4{ value: 0 }(arg0); // call
                    require(success);
                } else {
                    store_e = 0xa2998efd205fb9d4b4963afb70778d6354ad3a41 | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_e;
                    store_f = 0x01 + (var_c + var_c);
                    if (var_c) {
                        store_f[0] = var_g;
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
        require(arg1 <= 0x0100000000);
        require(0x04 + arg1 + 0x20 <= 0x04 + (msg.data.length - 0x04));
        require(!(msg.data[0x04 + arg1] > 0x0100000000 | 0x20 + (0x04 + arg1) + msg.data[0x04 + arg1] > 0x04 + (msg.data.length - 0x04)));
        if (store_b) {
            if (address(0xa2998efd205fb9d4b4963afb70778d6354ad3a41).code.length <= 0) {
                require(store_b.code.length);
                (bool success, bytes memory ret0) = address(store_b).getAddress{ value: 0 }(); // call
                require(success);
                require(ret0.length >= 0x20);
                require(store_b.code.length);
                (bool success, bytes memory ret0) = address(store_b).getAddress{ value: 0 }(); // call
                require(success);
                require(ret0.length >= 0x20);
                store_c = address(var_f) | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_c;
                require(store_d.code.length);
                (bool success, bytes memory ret0) = address(store_d).cbAddress(); // staticcall
                require(success);
                require(ret0.length >= 0x20);
                require(msg.sender == address(var_f));
                if (0 < var_f && (0x01 < var_f && (0x02 < var_f && 0x45 < var_f))) {
                    uint256 var_a = 0x20 + (var_a + 0x20);
                    require(var_f >= 0x20);
                    uint256 var_a = 0x20 + (var_f + (0x20 + var_a));
                    if (var_f < 0x20) {
                        bytes var_f = sha256(var_j & ~(0x0100 ** (0x20 - var_f) - 0x01) | var_f & 0x0100 ** (0x20 - var_f) - 0x01);
                        require(memory[0x20]);
                        require(ret0.length >= 0x20);
                        if (0x66 + (var_o >> 0xf8) + 0x4a < var_f) {
                            require(var_f >= var_f);
                            bytes var_f = sha256(var_j);
                            require(memory[0x20]);
                            require(ret0.length >= 0x20);
                            if (0x66 + (var_o >> 0xf8) + 0x28 < var_f) {
                                require(var_f == var_t >> 0xf8);
                                if (0 >= var_t >> 0xf8) {
                                    require(var_f >= 0x29);
                                    uint256 var_a = 0x20 + (var_a + 0x40);
                                    require(var_f >= 0x40);
                                }
                            }
                        }
                        if (!0) {
                            uint256 var_a = var_f + (0x20 + var_a);
                            if (0x0100 ** store_g - 0x01) {
                                emit generatedRandomNumber(keccak256(memory[0x20 + var_a:0x20 + var_a + var_f]) % (0x0100 ** store_g - 0x01));
                            }
                        }
                    }
                }
            } else {
                store_e = 0xa2998efd205fb9d4b4963afb70778d6354ad3a41 | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_e;
                store_f = 0x01 + (var_f + var_f);
                if (var_f) {
                    store_f[0] = var_j;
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
        if (store_b) {
            if (address(0xa2998efd205fb9d4b4963afb70778d6354ad3a41).code.length <= 0) {
                require(store_b.code.length);
                (bool success, bytes memory ret0) = address(store_b).getAddress{ value: 0 }(); // call
                require(success);
                require(ret0.length >= 0x20);
                require(store_b.code.length);
                (bool success, bytes memory ret0) = address(store_b).getAddress{ value: 0 }(); // call
                require(success);
                require(ret0.length >= 0x20);
                store_c = address(var_f) | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_c;
                require(store_d.code.length);
                (bool success, bytes memory ret0) = address(store_d).cbAddress(); // staticcall
                require(success);
                require(ret0.length >= 0x20);
                require(msg.sender == address(var_f));
                if (0 < var_f && (0x01 < var_f && (0x02 < var_f && 0x45 < var_f))) {
                    uint256 var_a = 0x20 + (var_a + 0x20);
                    require(var_f >= 0x20);
                    uint256 var_a = 0x20 + (var_f + (0x20 + var_a));
                    if (var_f < 0x20) {
                        bytes var_f = sha256(var_j & ~(0x0100 ** (0x20 - var_f) - 0x01) | var_f & 0x0100 ** (0x20 - var_f) - 0x01);
                        require(memory[0x20]);
                        require(ret0.length >= 0x20);
                        if (0x66 + (var_o >> 0xf8) + 0x4a < var_f) {
                            require(var_f >= var_f);
                            bytes var_f = sha256(var_j);
                            require(memory[0x20]);
                            require(ret0.length >= 0x20);
                            if (0x66 + (var_o >> 0xf8) + 0x28 < var_f) {
                                require(var_f == var_t >> 0xf8);
                                if (0 >= var_t >> 0xf8) {
                                    require(var_f >= 0x29);
                                    uint256 var_a = 0x20 + (var_a + 0x40);
                                    require(var_f >= 0x40);
                                    bytes var_f = sha256(var_j & ~(0x0100 ** (0x20 - var_f) - 0x01) | var_f & 0x0100 ** (0x20 - var_f) - 0x01);
                                    require(memory[0x20]);
                                    require(ret0.length >= 0x20);
                                    if (var_f < 0x20) {
                                        storage_map_h[arg0] = 0;
                                        uint256 var_a = 0x20 + (var_a + 0x60);
                                        require(var_f >= 0x49);
                                    }
                                }
                            }
                        }
                        if (!0) {
                            uint256 var_a = var_f + (0x20 + var_a);
                            if (0x0100 ** store_g - 0x01) {
                                emit generatedRandomNumber(keccak256(memory[0x20 + var_a:0x20 + var_a + var_f]) % (0x0100 ** store_g - 0x01));
                            }
                        }
                    }
                }
            } else {
                store_e = 0xa2998efd205fb9d4b4963afb70778d6354ad3a41 | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_e;
                store_f = 0x01 + (var_f + var_f);
                if (var_f) {
                    store_f[0] = var_j;
                }
            }
        }
    }
    
    /// @custom:selector    0xefa7b74a
    /// @custom:signature   Unresolved_efa7b74a() public
    function Unresolved_efa7b74a() public {
        require(msg.sender == store_a);
        payable(address(store_a)).transfer(address(this).balance);
        require(success);
    }
    
    /// @custom:selector    0x2fb565e8
    /// @custom:signature   update(uint256 arg0, uint256 arg1) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function update(uint256 arg0, uint256 arg1) public payable {
        store_g = arg1;
        if (arg1 <= 0) {
            require(arg1 > 0);
        } else {
            require(arg1 <= 0x20);
            if (0 < var_c && store_b) {
                require(store_b.code.length);
                (bool success, bytes memory ret0) = address(store_b).getAddress{ value: 0 }(); // call
                require(success);
                require(ret0.length >= 0x20);
                require(store_b.code.length);
                (bool success, bytes memory ret0) = address(store_b).getAddress{ value: 0 }(); // call
                require(success);
                require(ret0.length >= 0x20);
                store_c = address(var_c) | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_c;
                require(store_d.code.length);
                (bool success, bytes memory ret0) = address(store_d).randomDS_getSessionPubKeyHash(); // staticcall
                require(success);
                require(ret0.length >= 0x20);
                require(var_c >= 0x08);
                if (0x38 >= 0x40) {
                    uint256 var_b = 0x80 + var_b;
                    if (store_b) {
                        require(store_b.code.length);
                        (bool success, bytes memory ret0) = address(store_b).getAddress{ value: 0 }(); // call
                        require(success);
                        require(ret0.length >= 0x20);
                        require(store_b.code.length);
                        (bool success, bytes memory ret0) = address(store_b).getAddress{ value: 0 }(); // call
                        require(success);
                        require(ret0.length >= 0x20);
                        store_c = address(var_c) | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_c;
                        uint256 var_b = var_b + 0xa0;
                        if (!0x04 && (0 < var_c && (0x01 < var_c && (0x02 < var_c && (0x03 < var_c && store_b))))) {
                            if (address(0xa2998efd205fb9d4b4963afb70778d6354ad3a41).code.length <= 0) {
                                require(store_b.code.length);
                                (bool success, bytes memory ret0) = address(store_b).getAddress{ value: 0 }(); // call
                                require(success);
                                require(ret0.length >= 0x20);
                                require(store_b.code.length);
                                (bool success, bytes memory ret0) = address(store_b).getAddress{ value: 0 }(); // call
                                require(success);
                                require(ret0.length >= 0x20);
                                store_c = address(var_c) | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_c;
                                uint256 var_ac = 0x20 + (0x20 + (0x04 + var_b)) - (0x04 + var_b);
                                if (0 >= var_c) {
                                    if (!(0x1f & var_c)) {
                                        require(store_d.code.length);
                                        (bool success, bytes memory ret0) = address(store_d).Unresolved_2ef3accc{ value: 0 }(var_ac); // call
                                        require(success);
                                        require(ret0.length >= 0x20);
                                        if (var_c <= arg0 * tx.gasprice + 0x0de0b6b3a7640000) {
                                            uint256 var_c = this.code[this.code.length:this.code.length + (memory.length - var_b)];
                                        } else {
                                            uint256 var_b = 0x20 + (var_b + 0x20);
                                            if (var_am < 0x20) {
                                                bytes var_c = sha256(var_ao & ~(0x0100 ** (0x20 - var_am) - 0x01) | var_c & 0x0100 ** (0x20 - var_am) - 0x01);
                                                require(memory[0x20]);
                                                require(ret0.length >= 0x20);
                                                uint256 var_b = var_az + (0x20 + (var_aw + (var_c + (0x20 + var_b))));
                                                storage_map_h[0] = keccak256(memory[0x20 + var_b:0x20 + var_b + var_c]);
                                                emit LogNewProvableQuery(0x20 + var_b - var_b, 0x36);
                                            }
                                        }
                                    } else {
                                        require(store_d.code.length);
                                    }
                                }
                            } else {
                                store_e = 0xa2998efd205fb9d4b4963afb70778d6354ad3a41 | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_e;
                                store_f = 0x01 + (var_c + var_c);
                                if (var_c) {
                                    store_f[0] = var_v;
                                }
                            }
                        }
                    }
                }
            }
        }
    }
}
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
    
    mapping(uint256 => bytes32) storage_map_f; // storage slot: 0x03
    
    event newRandomNumber_bytes(bytes);
    event newRandomNumber_uint(uint256);
    
    /// @custom:selector    0x27dc297e
    /// @custom:signature   Unresolved_27dc297e(uint256 arg0, uint256 arg1) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_27dc297e(uint256 arg0, uint256 arg1) public {
        var_e = this.code[this.code.length:this.code.length];
        if (store_a) {
            if (address(0x146500cfd35b22e4a392fe0adc06de1a1368ed48).code.length <= 0) {
                require(store_a.code.length);
                (bool success, bytes memory ret0) = address(store_a).getAddress{ value: 0 }(); // call
                require(success);
                require(ret0.length >= 0x20);
                require(store_a.code.length);
                (bool success, bytes memory ret0) = address(store_a).getAddress{ value: 0 }(); // call
                require(success);
                require(ret0.length >= 0x20);
                store_b = address(var_g) | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_b;
                require(store_c.code.length);
                (bool success, bytes memory ret0) = address(store_c).cbAddress{ value: 0 }(); // call
                require(success);
                require(ret0.length >= 0x20);
                require(msg.sender == address(var_g));
                if (0 < var_g && (0x01 < var_g && (0x02 < var_g && 0x45 < var_g))) {
                    uint256 var_a = 0x20 + (var_a + 0x20);
                    require(var_g >= 0x20);
                    if (0x66 + 0x0100000000000000000000000000000000000000000000000000000000000000 * (var_j / 0x0100000000000000000000000000000000000000000000000000000000000000) / 0x0100000000000000000000000000000000000000000000000000000000000000 + 0x20 >= 0x20 + (0x66 + 0x0100000000000000000000000000000000000000000000000000000000000000 * (var_j / 0x0100000000000000000000000000000000000000000000000000000000000000) / 0x0100000000000000000000000000000000000000000000000000000000000000) + 0x20) {
                        bytes var_g = sha256(arg0);
                        require(memory[memory[0x40]]);
                        require(ret0.length >= 0x20);
                        if (var_g < 0x20 && keccak256(memory[var_a:var_a + (var_g + var_a - var_a)]) != keccak256(memory[var_a:var_a + (0x20 + var_a - var_a)]) && !0) {
                            emit newRandomNumber_bytes(0x20, var_g, ~(0x0100 ** (0x20 - (0x1f & var_g)) - 0x01) & var_o);
                            emit newRandomNumber_uint(keccak256(memory[var_a:var_a + (var_g + var_a - var_a)]) % 0x0a);
                        }
                    }
                }
            } else {
                store_e = 0x146500cfd35b22e4a392fe0adc06de1a1368ed48 | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_e;
                store_d = 0x01 + (var_g + var_g);
                if (var_g) {
                    store_d[0] = var_e;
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
        if (store_a) {
            if (address(0x146500cfd35b22e4a392fe0adc06de1a1368ed48).code.length <= 0) {
                require(store_a.code.length);
                (bool success, bytes memory ret0) = address(store_a).getAddress{ value: 0 }(); // call
                require(success);
                require(ret0.length >= 0x20);
                require(store_a.code.length);
                (bool success, bytes memory ret0) = address(store_a).getAddress{ value: 0 }(); // call
                require(success);
                require(ret0.length >= 0x20);
                store_b = address(var_f) | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_b;
                require(store_c.code.length);
                (bool success, bytes memory ret0) = address(store_c).cbAddress{ value: 0 }(); // call
                require(success);
                require(ret0.length >= 0x20);
                require(msg.sender == address(var_f));
                if (0 < var_f && (0x01 < var_f && (0x02 < var_f && 0x45 < var_f))) {
                    uint256 var_a = 0x20 + (var_a + 0x20);
                    require(var_f >= 0x20);
                    if (0x66 + 0x0100000000000000000000000000000000000000000000000000000000000000 * (var_i / 0x0100000000000000000000000000000000000000000000000000000000000000) / 0x0100000000000000000000000000000000000000000000000000000000000000 + 0x20 >= 0x20 + (0x66 + 0x0100000000000000000000000000000000000000000000000000000000000000 * (var_i / 0x0100000000000000000000000000000000000000000000000000000000000000) / 0x0100000000000000000000000000000000000000000000000000000000000000) + 0x20) {
                        bytes var_f = sha256(arg0);
                        require(memory[memory[0x40]]);
                        require(ret0.length >= 0x20);
                        if (var_f < 0x20 && keccak256(memory[var_a:var_a + (var_f + var_a - var_a)]) != keccak256(memory[var_a:var_a + (0x20 + var_a - var_a)]) && !0) {
                            emit newRandomNumber_bytes(0x20, var_f, ~(0x0100 ** (0x20 - (0x1f & var_f)) - 0x01) & var_o);
                            emit newRandomNumber_uint(keccak256(memory[var_a:var_a + (var_f + var_a - var_a)]) % 0x0a);
                        }
                    }
                }
            } else {
                store_e = 0x146500cfd35b22e4a392fe0adc06de1a1368ed48 | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_e;
                store_d = 0x01 + (var_f + var_f);
                if (var_f) {
                    store_d[0] = var_k;
                }
            }
        }
    }
    
    /// @custom:selector    0xa2e62045
    /// @custom:signature   update() public payable
    function update() public payable {
        require(0x07 > 0);
        if (0 < var_d && store_a) {
            require(store_a.code.length);
            (bool success, bytes memory ret0) = address(store_a).getAddress{ value: 0 }(); // call
            require(success);
            require(ret0.length >= 0x20);
            require(store_a.code.length);
            (bool success, bytes memory ret0) = address(store_a).getAddress{ value: 0 }(); // call
            require(success);
            require(ret0.length >= 0x20);
            store_b = address(var_d) | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_b;
            require(store_c.code.length);
            (bool success, bytes memory ret0) = address(store_c).randomDS_getSessionPubKeyHash{ value: 0 }(); // call
            require(success);
            require(ret0.length >= 0x20);
            require(var_d >= 0x08);
            if (0x38 >= 0x40) {
                uint256 var_a = var_a + 0x80;
                if (store_a) {
                    require(store_a.code.length);
                    (bool success, bytes memory ret0) = address(store_a).getAddress{ value: 0 }(); // call
                    require(success);
                    require(ret0.length >= 0x20);
                    require(store_a.code.length);
                    (bool success, bytes memory ret0) = address(store_a).getAddress{ value: 0 }(); // call
                    require(success);
                    require(ret0.length >= 0x20);
                    store_b = address(var_d) | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_b;
                    uint256 var_a = var_a + 0xa0;
                    if (!0x04 && (0 < var_d && (0x01 < var_d && (0x02 < var_d && (0x03 < var_d && store_a))))) {
                        if (address(0x146500cfd35b22e4a392fe0adc06de1a1368ed48).code.length <= 0) {
                            require(store_a.code.length);
                            (bool success, bytes memory ret0) = address(store_a).getAddress{ value: 0 }(); // call
                            require(success);
                            require(ret0.length >= 0x20);
                            require(store_a.code.length);
                            (bool success, bytes memory ret0) = address(store_a).getAddress{ value: 0 }(); // call
                            require(success);
                            require(ret0.length >= 0x20);
                            store_b = address(var_d) | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_b;
                            uint256 var_ac = 0x20 + (0x20 + (0x04 + var_a)) - (0x04 + var_a);
                            if (0 >= var_d) {
                                if (!(0x1f & var_d)) {
                                    require(store_c.code.length);
                                    (bool success, bytes memory ret0) = address(store_c).Unresolved_2ef3accc{ value: 0 }(var_ac); // call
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
                                            storage_map_f[0] = keccak256(memory[var_a:var_a + (var_ay + (0x20 + (var_av + (var_d + var_a))) - var_a)]);
                                        }
                                    }
                                } else {
                                    require(store_c.code.length);
                                }
                            }
                        } else {
                            store_e = 0x146500cfd35b22e4a392fe0adc06de1a1368ed48 | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_e;
                            store_d = 0x01 + (var_d + var_d);
                            if (var_d) {
                                store_d[0] = var_v;
                            }
                        }
                    }
                }
            }
        }
    }
}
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
    address store_c; // storage slot: 0x00
    bytes32 store_g; // storage slot: 0x00
    address store_e; // storage slot: 0x01
    bytes32 store_d; // storage slot: 0x01
    bytes32[] store_f; // storage slot: 0x02
    address public unresolved_8da5cb5b; // storage slot: 0x05
    bytes32 store_j; // storage slot: 0x05
    uint256 public currentDate; // storage slot: 0x06
    
    mapping(uint256 => bytes32) storage_map_i; // storage slot: 0x03
    mapping(bytes32 => uint256) storage_map_b; // storage slot: 0x07
    
    event newRandomNumber_uint(uint256);
    
    /// @custom:selector    0x44a766ae
    /// @custom:signature   dateMapNumber(uint256 arg0) public view returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function dateMapNumber(uint256 arg0) public view returns (uint256) {
        return storage_map_b[arg0];
    }
    
    /// @custom:selector    0x27dc297e
    /// @custom:signature   Unresolved_27dc297e(uint256 arg0, uint256 arg1) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_27dc297e(uint256 arg0, uint256 arg1) public {
        var_c = this.code[this.code.length:this.code.length];
        if (store_c != 0) {
            if (address(0xa2998efd205fb9d4b4963afb70778d6354ad3a41).code.length <= 0) {
                require(store_c.code.length);
                (bool success, bytes memory ret0) = address(store_c).getAddress{ value: 0 }(); // call
                require(success);
                require(ret0.length >= 0x20);
                require(store_c.code.length);
                (bool success, bytes memory ret0) = address(store_c).getAddress{ value: 0 }(); // call
                require(success);
                require(ret0.length >= 0x20);
                store_d = address(var_f) | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_d;
                require(store_e.code.length);
                (bool success, bytes memory ret0) = address(store_e).cbAddress{ value: 0 }(); // call
                require(success);
                require(ret0.length >= 0x20);
                require(msg.sender == address(var_f));
                if (0 < var_f && (0x01 < var_f && (0x02 < var_f && 0x45 < var_f))) {
                    uint256 var_a = var_a + 0x40;
                    require(var_f >= 0x20);
                    if (0x20 + (0x44 + (0x0100000000000000000000000000000000000000000000000000000000000000 * (var_i / 0x0100000000000000000000000000000000000000000000000000000000000000) / 0x0100000000000000000000000000000000000000000000000000000000000000 + 0x02) + 0x20) >= 0x20 + (0x44 + (0x0100000000000000000000000000000000000000000000000000000000000000 * (var_i / 0x0100000000000000000000000000000000000000000000000000000000000000) / 0x0100000000000000000000000000000000000000000000000000000000000000 + 0x02) + 0x20) + 0x20) {
                        bytes var_f = sha256(arg0);
                        require(memory[memory[0x40]]);
                        require(ret0.length >= 0x20);
                        if (var_f < 0x20 && keccak256(memory[var_a:var_a + (var_f + var_a - var_a)]) != keccak256(memory[var_a:var_a + (0x20 + var_a - var_a)])) {
                            require(0x02 == 0);
                            storage_map_b[currentDate] = keccak256(memory[var_a:var_a + (var_f + var_a - var_a)]) % 0x2710 * 0x64 + keccak256(memory[var_a:var_a + (0x20 + var_a - var_a)]) % 0x14;
                            emit newRandomNumber_uint(keccak256(memory[var_a:var_a + (var_f + var_a - var_a)]) % 0x2710 * 0x64 + keccak256(memory[var_a:var_a + (0x20 + var_a - var_a)]) % 0x14);
                            revert();
                        }
                    }
                }
            } else {
                store_g = 0xa2998efd205fb9d4b4963afb70778d6354ad3a41 | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_g;
                store_f = 0x01 + (var_f + var_f);
                if (var_f) {
                    store_f[0] = var_c;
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
        uint256 var_c = msg.data[0x20 + (0x04 + arg2):0x20 + (0x04 + arg2) + msg.data[0x04 + arg2]];
        if (store_c != 0) {
            if (address(0xa2998efd205fb9d4b4963afb70778d6354ad3a41).code.length <= 0) {
                require(store_c.code.length);
                (bool success, bytes memory ret0) = address(store_c).getAddress{ value: 0 }(); // call
                require(success);
                require(ret0.length >= 0x20);
                require(store_c.code.length);
                (bool success, bytes memory ret0) = address(store_c).getAddress{ value: 0 }(); // call
                require(success);
                require(ret0.length >= 0x20);
                store_d = address(var_f) | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_d;
                require(store_e.code.length);
                (bool success, bytes memory ret0) = address(store_e).cbAddress{ value: 0 }(); // call
                require(success);
                require(ret0.length >= 0x20);
                require(msg.sender == address(var_f));
                if (0 < var_f && (0x01 < var_f && (0x02 < var_f && 0x45 < var_f))) {
                    uint256 var_a = var_a + 0x40;
                    require(var_f >= 0x20);
                    if (0x20 + (0x44 + (0x0100000000000000000000000000000000000000000000000000000000000000 * (var_i / 0x0100000000000000000000000000000000000000000000000000000000000000) / 0x0100000000000000000000000000000000000000000000000000000000000000 + 0x02) + 0x20) >= 0x20 + (0x44 + (0x0100000000000000000000000000000000000000000000000000000000000000 * (var_i / 0x0100000000000000000000000000000000000000000000000000000000000000) / 0x0100000000000000000000000000000000000000000000000000000000000000 + 0x02) + 0x20) + 0x20) {
                        bytes var_f = sha256(arg0);
                        require(memory[memory[0x40]]);
                        require(ret0.length >= 0x20);
                        if (var_f < 0x20 && keccak256(memory[var_a:var_a + (var_f + var_a - var_a)]) != keccak256(memory[var_a:var_a + (0x20 + var_a - var_a)])) {
                            require(0x02 == 0);
                            storage_map_b[currentDate] = keccak256(memory[var_a:var_a + (var_f + var_a - var_a)]) % 0x2710 * 0x64 + keccak256(memory[var_a:var_a + (0x20 + var_a - var_a)]) % 0x14;
                            emit newRandomNumber_uint(keccak256(memory[var_a:var_a + (var_f + var_a - var_a)]) % 0x2710 * 0x64 + keccak256(memory[var_a:var_a + (0x20 + var_a - var_a)]) % 0x14);
                            revert();
                        }
                    }
                }
            } else {
                store_g = 0xa2998efd205fb9d4b4963afb70778d6354ad3a41 | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_g;
                store_f = 0x01 + (var_f + var_f);
                if (var_f) {
                    store_f[0] = var_c;
                }
            }
        }
    }
    
    /// @custom:selector    0x3902cd58
    /// @custom:signature   Unresolved_3902cd58(uint256 arg0, uint256 arg1) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_3902cd58(uint256 arg0, uint256 arg1) public payable {
        require(msg.sender == unresolved_8da5cb5b);
        require(storage_map_b[arg0] == 0);
        currentDate = arg0;
        require(0x07 != 0);
        if (0 < var_f && store_c != 0) {
            require(store_c.code.length);
            (bool success, bytes memory ret0) = address(store_c).getAddress{ value: 0 }(); // call
            require(success);
            require(ret0.length >= 0x20);
            require(store_c.code.length);
            (bool success, bytes memory ret0) = address(store_c).getAddress{ value: 0 }(); // call
            require(success);
            require(ret0.length >= 0x20);
            store_d = address(var_f) | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_d;
            require(store_e.code.length);
            (bool success, bytes memory ret0) = address(store_e).randomDS_getSessionPubKeyHash{ value: 0 }(); // call
            require(success);
            require(ret0.length >= 0x20);
            require(var_f >= 0x08);
            if (0x38 >= 0x40) {
                uint256 var_c = var_c + 0x80;
                if (store_c != 0) {
                    require(store_c.code.length);
                    (bool success, bytes memory ret0) = address(store_c).getAddress{ value: 0 }(); // call
                    require(success);
                    require(ret0.length >= 0x20);
                    require(store_c.code.length);
                    (bool success, bytes memory ret0) = address(store_c).getAddress{ value: 0 }(); // call
                    require(success);
                    require(ret0.length >= 0x20);
                    store_d = address(var_f) | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_d;
                    uint256 var_c = var_c + 0xa0;
                    if (!0x04 && (0 < 0x04 && (0 < var_f && (0x01 < 0x04 && (0x01 < var_f && (0x02 < 0x04 && (0x02 < var_f && (0x03 < 0x04 && (0x03 < var_f && store_c != 0))))))))) {
                        if (address(0xa2998efd205fb9d4b4963afb70778d6354ad3a41).code.length <= 0) {
                            require(store_c.code.length);
                            (bool success, bytes memory ret0) = address(store_c).getAddress{ value: 0 }(); // call
                            require(success);
                            require(ret0.length >= 0x20);
                            require(store_c.code.length);
                            (bool success, bytes memory ret0) = address(store_c).getAddress{ value: 0 }(); // call
                            require(success);
                            require(ret0.length >= 0x20);
                            store_d = address(var_f) | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_d;
                            uint256 var_ae = 0x20 + (0x20 + (0x04 + var_c)) - (0x04 + var_c);
                            if (0 >= var_f) {
                                if (!(0x1f & var_f)) {
                                    require(store_e.code.length);
                                    (bool success, bytes memory ret0) = address(store_e).Unresolved_2ef3accc{ value: 0 }(var_ae); // call
                                    require(success);
                                    require(ret0.length >= 0x20);
                                    if (var_f <= 0x0de0b6b3a7640000 + tx.gasprice * arg1) {
                                        uint256 var_c = var_c + 0x40;
                                        uint256 var_f = this.code[this.code.length:this.code.length + (memory.length - var_c)];
                                    } else {
                                        uint256 var_c = var_c + 0x40;
                                        if (0x01 < 0x04 && (0 < 0x04 && var_ao < 0x20)) {
                                            bytes var_f = sha256(var_aq & ~(0x0100 ** (0x20 - var_ao) - 0x01) | var_f & 0x0100 ** (0x20 - var_ao) - 0x01);
                                            require(memory[memory[0x40]]);
                                            require(ret0.length >= 0x20);
                                            if (0x02 < 0x04) {
                                                storage_map_i[0] = keccak256(memory[var_c:var_c + (var_ba + (0x20 + (var_ax + (var_f + var_c))) - var_c)]);
                                            }
                                        }
                                    }
                                } else {
                                    require(store_e.code.length);
                                }
                            }
                        } else {
                            store_g = 0xa2998efd205fb9d4b4963afb70778d6354ad3a41 | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_g;
                            store_f = 0x01 + (var_f + var_f);
                            if (var_f) {
                                store_f[0] = var_x;
                            }
                        }
                    }
                }
            }
        }
    }
    
    /// @custom:selector    0xf2fde38b
    /// @custom:signature   Unresolved_f2fde38b(address arg0) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_f2fde38b(address arg0) public {
        require(msg.sender == unresolved_8da5cb5b);
        store_j = arg0 | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_j;
    }
    
    /// @custom:selector    0x3bed33ce
    /// @custom:signature   withdrawEther(uint256 arg0) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function withdrawEther(uint256 arg0) public {
        require(msg.sender == unresolved_8da5cb5b);
        payable(address(msg.sender)).transfer(arg0);
        require(success);
    }
}
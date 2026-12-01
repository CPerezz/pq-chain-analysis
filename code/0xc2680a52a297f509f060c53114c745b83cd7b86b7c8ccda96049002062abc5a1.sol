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
    address public unresolved_b2bdfa7b; // storage slot: 0x00
    address store_l; // storage slot: 0x00
    address store_f; // storage slot: 0x01
    bytes32 store_e; // storage slot: 0x01
    address store_d; // storage slot: 0x02
    bytes32 store_h; // storage slot: 0x02
    uint256[] store_i; // storage slot: 0x03
    uint256 public winningNumber; // storage slot: 0x06
    uint256 store_c; // storage slot: 0x07
    uint256 store_b; // storage slot: 0x09
    
    mapping(uint256 => bytes32) storage_map_g; // storage slot: 0x04
    mapping(uint256 => bytes32) storage_map_j; // storage slot: 0x08
    
    event LogNewOraclizeQuery(string);
    event newRandomNumber_bytes(bytes);
    event newRandomNumber_uint(uint256);
    
    /// @custom:selector    0xb564e6c0
    /// @custom:signature   openLottery(uint256 arg0, uint256 arg1) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function openLottery(uint256 arg0, uint256 arg1) public payable {
        require(msg.sender == unresolved_b2bdfa7b);
        store_b = arg1;
        store_c = arg0;
        if (arg0 <= 0) {
            require(arg0 > 0);
        } else {
            require(arg0 <= 0x20);
            if (0 < var_c && store_d != 0) {
                require(store_d.code.length);
                (bool success, bytes memory ret0) = address(store_d).getAddress{ value: 0 }(); // call
                require(success);
                require(ret0.length >= 0x20);
                require(store_d.code.length);
                (bool success, bytes memory ret0) = address(store_d).getAddress{ value: 0 }(); // call
                require(success);
                require(ret0.length >= 0x20);
                store_e = address(var_c) | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_e;
                require(store_f.code.length);
                (bool success, bytes memory ret0) = address(store_f).randomDS_getSessionPubKeyHash(); // staticcall
                require(success);
                require(ret0.length >= 0x20);
                require(var_c >= 0x08);
                if (0x38 >= 0x40) {
                    uint256 var_b = var_b + 0x80;
                    if (store_d != 0) {
                        require(store_d.code.length);
                        (bool success, bytes memory ret0) = address(store_d).getAddress{ value: 0 }(); // call
                        require(success);
                        require(ret0.length >= 0x20);
                        require(store_d.code.length);
                        (bool success, bytes memory ret0) = address(store_d).getAddress{ value: 0 }(); // call
                        require(success);
                        require(ret0.length >= 0x20);
                        store_e = address(var_c) | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_e;
                        uint256 var_b = var_b + 0xa0;
                        if (!0x04 && (0 < 0x04 && (0 < var_c && (0x01 < 0x04 && (0x01 < var_c && (0x02 < 0x04 && (0x02 < var_c && (0x03 < 0x04 && (0x03 < var_c && store_d != 0))))))))) {
                            if (address(0xa2998efd205fb9d4b4963afb70778d6354ad3a41).code.length <= 0) {
                                require(store_d.code.length);
                                (bool success, bytes memory ret0) = address(store_d).getAddress{ value: 0 }(); // call
                                require(success);
                                require(ret0.length >= 0x20);
                                require(store_d.code.length);
                                (bool success, bytes memory ret0) = address(store_d).getAddress{ value: 0 }(); // call
                                require(success);
                                require(ret0.length >= 0x20);
                                store_e = address(var_c) | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_e;
                                uint256 var_ac = 0x20 + (0x20 + (0x04 + var_b)) - (0x04 + var_b);
                                if (0 >= var_c) {
                                    if (!(0x1f & var_c)) {
                                        require(store_f.code.length);
                                        (bool success, bytes memory ret0) = address(store_f).Unresolved_2ef3accc{ value: 0 }(var_ac); // call
                                        require(success);
                                        require(ret0.length >= 0x20);
                                        if (var_c <= 0x0de0b6b3a7640000 + tx.gasprice * 0x030d40) {
                                            uint256 var_c = this.code[this.code.length:this.code.length + (memory.length - var_b)];
                                        } else {
                                            uint256 var_b = var_b + 0x40;
                                            if (0x01 < 0x04 && (0 < 0x04 && var_am < 0x20)) {
                                                bytes var_c = sha256(var_ao & ~(0x0100 ** (0x20 - var_am) - 0x01) | var_c & 0x0100 ** (0x20 - var_am) - 0x01);
                                                require(memory[0x20]);
                                                require(ret0.length >= 0x20);
                                                if (0x02 < 0x04) {
                                                    uint256 var_b = var_az + (0x20 + (var_aw + (var_c + (0x20 + var_b))));
                                                    storage_map_g[0] = keccak256(memory[0x20 + var_b:0x20 + var_b + var_c]);
                                                    emit LogNewOraclizeQuery(0x20 + var_b - var_b, 0x36, 0x4f7261636c697a65207175657279207761732073656e742c207374616e64696e, 0x6720627920666f722074686520616e737765722e2e2e00000000000000000000);
                                                }
                                            }
                                        }
                                    } else {
                                        require(store_f.code.length);
                                    }
                                }
                            } else {
                                store_h = 0xa2998efd205fb9d4b4963afb70778d6354ad3a41 | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_h;
                                store_i = 0x01 + (var_c + var_c);
                                if (var_c) {
                                    store_i[0] = var_v;
                                }
                            }
                        }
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
        var_c = this.code[this.code.length:this.code.length];
        if (store_d != 0) {
            if (address(0xa2998efd205fb9d4b4963afb70778d6354ad3a41).code.length <= 0) {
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
                (bool success, bytes memory ret0) = address(store_f).cbAddress(); // staticcall
                require(success);
                require(ret0.length >= 0x20);
                require(msg.sender == address(var_f));
                if (0 < var_f && (0x01 < var_f && (0x02 < var_f && 0x45 < var_f))) {
                    uint256 var_a = var_a + 0x40;
                    require(var_f >= 0x20);
                    if (0x20 + (0x44 + (uint8(0x0100000000000000000000000000000000000000000000000000000000000000 * (var_i / 0x0100000000000000000000000000000000000000000000000000000000000000) / 0x0100000000000000000000000000000000000000000000000000000000000000) + 0x02) + 0x20) >= 0x20 + (0x44 + (uint8(0x0100000000000000000000000000000000000000000000000000000000000000 * (var_i / 0x0100000000000000000000000000000000000000000000000000000000000000) / 0x0100000000000000000000000000000000000000000000000000000000000000) + 0x02) + 0x20) + 0x20) {
                        uint256 var_a = 0x20 + (var_f + (0x20 + var_a));
                        if (var_f < 0x20) {
                            bytes var_f = sha256(var_c & ~(0x0100 ** (0x20 - var_f) - 0x01) | var_f & 0x0100 ** (0x20 - var_f) - 0x01);
                            require(memory[0x20]);
                            require(ret0.length >= 0x20);
                            uint256 var_a = 0x20 + (0x20 + var_a);
                            emit newRandomNumber_bytes(0x20 + var_a - var_a, var_f, ~(0x0100 ** (0x20 - (0x1f & var_f)) - 0x01) & var_r);
                            uint256 var_a = var_f + (0x20 + var_a);
                            if (0x02 ** (0x08 * store_c)) {
                                storage_map_j[store_b].field_2 = keccak256(memory[0x20 + var_a:0x20 + var_a + var_f]) % 0x02 ** (0x08 * store_c) + 0x2710;
                                winningNumber = keccak256(memory[0x20 + var_a:0x20 + var_a + var_f]) % 0x02 ** (0x08 * store_c) + 0x2710;
                                emit newRandomNumber_uint(keccak256(memory[0x20 + var_a:0x20 + var_a + var_f]) % 0x02 ** (0x08 * store_c) + 0x2710);
                            }
                            if (!(0x1f & var_f)) {
                                emit newRandomNumber_bytes(0x20 + var_a - var_a, var_f);
                            } else {
                                emit newRandomNumber_bytes(0x20 + var_a - var_a, var_f, ~(0x0100 ** (0x20 - (0x1f & var_f)) - 0x01) & var_r);
                            }
                        }
                    }
                }
            } else {
                store_h = 0xa2998efd205fb9d4b4963afb70778d6354ad3a41 | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_h;
                store_i = 0x01 + (var_f + var_f);
                if (var_f) {
                    store_i[0] = var_c;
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
        uint256 var_c = msg.data[0x20 + (0x04 + arg2):0x20 + (0x04 + arg2) + msg.data[0x04 + arg2]];
        if (store_d != 0) {
            if (address(0xa2998efd205fb9d4b4963afb70778d6354ad3a41).code.length <= 0) {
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
                (bool success, bytes memory ret0) = address(store_f).cbAddress(); // staticcall
                require(success);
                require(ret0.length >= 0x20);
                require(msg.sender == address(var_f));
                if (0 < var_f && (0x01 < var_f && (0x02 < var_f && 0x45 < var_f))) {
                    uint256 var_a = var_a + 0x40;
                    require(var_f >= 0x20);
                    if (0x20 + (0x44 + (uint8(0x0100000000000000000000000000000000000000000000000000000000000000 * (var_i / 0x0100000000000000000000000000000000000000000000000000000000000000) / 0x0100000000000000000000000000000000000000000000000000000000000000) + 0x02) + 0x20) >= 0x20 + (0x44 + (uint8(0x0100000000000000000000000000000000000000000000000000000000000000 * (var_i / 0x0100000000000000000000000000000000000000000000000000000000000000) / 0x0100000000000000000000000000000000000000000000000000000000000000) + 0x02) + 0x20) + 0x20) {
                        uint256 var_a = 0x20 + (var_f + (0x20 + var_a));
                        if (var_f < 0x20) {
                            bytes var_f = sha256(var_c & ~(0x0100 ** (0x20 - var_f) - 0x01) | var_f & 0x0100 ** (0x20 - var_f) - 0x01);
                            require(memory[0x20]);
                            require(ret0.length >= 0x20);
                            uint256 var_a = 0x20 + (0x20 + var_a);
                            emit newRandomNumber_bytes(0x20 + var_a - var_a, var_f, ~(0x0100 ** (0x20 - (0x1f & var_f)) - 0x01) & var_r);
                            uint256 var_a = var_f + (0x20 + var_a);
                            if (0x02 ** (0x08 * store_c)) {
                                storage_map_j[store_b].field_2 = keccak256(memory[0x20 + var_a:0x20 + var_a + var_f]) % 0x02 ** (0x08 * store_c) + 0x2710;
                                winningNumber = keccak256(memory[0x20 + var_a:0x20 + var_a + var_f]) % 0x02 ** (0x08 * store_c) + 0x2710;
                                emit newRandomNumber_uint(keccak256(memory[0x20 + var_a:0x20 + var_a + var_f]) % 0x02 ** (0x08 * store_c) + 0x2710);
                            }
                            if (!(0x1f & var_f)) {
                                emit newRandomNumber_bytes(0x20 + var_a - var_a, var_f);
                            } else {
                                emit newRandomNumber_bytes(0x20 + var_a - var_a, var_f, ~(0x0100 ** (0x20 - (0x1f & var_f)) - 0x01) & var_r);
                            }
                        }
                    }
                }
            } else {
                store_h = 0xa2998efd205fb9d4b4963afb70778d6354ad3a41 | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_h;
                store_i = 0x01 + (var_f + var_f);
                if (var_f) {
                    store_i[0] = var_c;
                }
            }
        }
    }
    
    /// @custom:selector    0x7e83adbf
    /// @custom:signature   Unresolved_7e83adbf(uint256 arg0, uint256 arg1) public view returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_7e83adbf(uint256 arg0, uint256 arg1) public view returns (uint256) {
        require(msg.sender == unresolved_b2bdfa7b);
        return storage_map_j[arg0][arg1];
    }
    
    /// @custom:selector    0x9b7f8cb4
    /// @custom:signature   Unresolved_9b7f8cb4(uint256 arg0, uint256 arg1, uint256 arg2) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    function Unresolved_9b7f8cb4(uint256 arg0, uint256 arg1, uint256 arg2) public {
        require(arg2 <= 0x0100000000);
        require(0x04 + arg2 + 0x20 <= 0x04 + (msg.data.length - 0x04));
        require(!(msg.data[0x04 + arg2] > 0x0100000000 | 0x20 + (0x04 + arg2) + msg.data[0x04 + arg2] * 0x20 > 0x04 + (msg.data.length - 0x04)));
        require(msg.sender == unresolved_b2bdfa7b);
        if (0 < msg.data[0x04 + arg2] && 0 < msg.data[0x04 + arg2]) {
            storage_map_j[arg0][msg.data[0x20 + (0x04 + arg2)]] = arg1;
        }
    }
    
    /// @custom:selector    0xcd8345e5
    /// @custom:signature   Unresolved_cd8345e5(uint256 arg0) public view returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_cd8345e5(uint256 arg0) public view returns (uint256) {
        require(msg.sender == unresolved_b2bdfa7b);
        return storage_map_j[arg0].field_2;
    }
    
    /// @custom:selector    0xf2fde38b
    /// @custom:signature   Unresolved_f2fde38b(address arg0) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_f2fde38b(address arg0) public {
        require(msg.sender == unresolved_b2bdfa7b);
        require(arg0 != 0);
        store_l = arg0 | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_l;
    }
    
    /// @custom:selector    0xf827c69e
    /// @custom:signature   Unresolved_f827c69e(uint256 arg0, uint256 arg1) public view returns (bytes memory)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_f827c69e(uint256 arg0, uint256 arg1) public view returns (bytes memory) {
        require(msg.sender == store_l);
        uint256 var_c = var_c + (0x20 + 0x20 * storage_map_j[arg0].field_1[arg1]);
        return abi.encodePacked(0x20 + var_c - var_c, var_g);
    }
}
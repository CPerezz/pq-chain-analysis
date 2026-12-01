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
    bytes32 store_b; // storage slot: 0x00
    address store_a; // storage slot: 0x01
    bytes32 store_h; // storage slot: 0x01
    bytes32[] store_d; // storage slot: 0x02
    bytes store_j; // storage slot: 0x05
    address public unresolved_8da5cb5b; // storage slot: 0x06
    address public unresolved_cf592dea; // storage slot: 0x07
    
    mapping(uint256 => bytes32) storage_map_l; // storage slot: 0x03
    mapping(uint256 => bytes32) storage_map_e; // storage slot: 0x08
    mapping(address => bytes) storage_map_g; // storage slot: 0x09
    mapping(bytes32 => bytes32) storage_map_f; // storage slot: 0x0a
    
    event LogNewProvableQuery(string);
    
    /// @custom:selector    0x27dc297e
    /// @custom:signature   Unresolved_27dc297e(uint256 arg0, uint256 arg1) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_27dc297e(uint256 arg0, uint256 arg1) public {
        require(arg1 <= 0x0100000000);
        require(0x04 + arg1 + 0x20 <= 0x04 + (msg.data.length - 0x04));
        require(!(msg.data[0x04 + arg1] > 0x0100000000 | 0x20 + (0x04 + arg1) + msg.data[0x04 + arg1] > 0x04 + (msg.data.length - 0x04)));
        var_c = this.code[this.code.length:this.code.length];
        if (store_a != 0) {
            if (address(0xa2998efd205fb9d4b4963afb70778d6354ad3a41).code.length <= 0) {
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
                (bool success, bytes memory ret0) = address(store_c).cbAddress(); // staticcall
                require(success);
                require(ret0.length >= 0x20);
                require(msg.sender == address(var_f));
                if (0 < var_f && (0x01 < var_f && (0x02 < var_f && 0x45 < var_f))) {
                    uint256 var_a = var_a + 0x40;
                    require(var_f >= 0x20);
                    if (0x20 + (0x44 + (uint8(var_i >> 0xf8 << 0xf8 >> 0xf8) + 0x02) + 0x20) >= 0x20 + (0x44 + (uint8(var_i >> 0xf8 << 0xf8 >> 0xf8) + 0x02) + 0x20) + 0x20) {
                        uint256 var_a = 0x20 + (var_f + (0x20 + var_a));
                        if (var_f < 0x20) {
                            bytes var_f = sha256(var_c & ~(0x0100 ** (0x20 - var_f) - 0x01) | var_f & 0x0100 ** (0x20 - var_f) - 0x01);
                            require(memory[0x20]);
                            require(ret0.length >= 0x20);
                            uint256 var_a = 0x20 + (0x20 + var_a);
                            storage_map_f[storage_map_e[arg0].field_0.field_0.field_0] = 0x01 | 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00 & storage_map_f[storage_map_e[arg0].field_0.field_0.field_0];
                            uint256 var_a = var_f + (0x20 + var_a);
                            storage_map_g[storage_map_e[arg0].field_0.field_0.field_0] = keccak256(memory[0x20 + var_a:0x20 + var_a + var_f]);
                            storage_map_e[arg0] = 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & storage_map_e[arg0];
                        }
                    }
                }
            } else {
                store_h = 0xa2998efd205fb9d4b4963afb70778d6354ad3a41 | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_h;
                store_d = 0x01 + (var_f + var_f);
                if (var_f) {
                    store_d[0] = var_c;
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
        if (store_a != 0) {
            if (address(0xa2998efd205fb9d4b4963afb70778d6354ad3a41).code.length <= 0) {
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
                (bool success, bytes memory ret0) = address(store_c).cbAddress(); // staticcall
                require(success);
                require(ret0.length >= 0x20);
                require(msg.sender == address(var_f));
                if (0 < var_f && (0x01 < var_f && (0x02 < var_f && 0x45 < var_f))) {
                    uint256 var_a = var_a + 0x40;
                    require(var_f >= 0x20);
                    if (0x20 + (0x44 + (uint8(var_i >> 0xf8 << 0xf8 >> 0xf8) + 0x02) + 0x20) >= 0x20 + (0x44 + (uint8(var_i >> 0xf8 << 0xf8 >> 0xf8) + 0x02) + 0x20) + 0x20) {
                        uint256 var_a = 0x20 + (var_f + (0x20 + var_a));
                        if (var_f < 0x20) {
                            bytes var_f = sha256(var_c & ~(0x0100 ** (0x20 - var_f) - 0x01) | var_f & 0x0100 ** (0x20 - var_f) - 0x01);
                            require(memory[0x20]);
                            require(ret0.length >= 0x20);
                            uint256 var_a = 0x20 + (0x20 + var_a);
                            storage_map_f[storage_map_e[arg0].field_0.field_0.field_0] = 0x01 | 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00 & storage_map_f[storage_map_e[arg0].field_0.field_0.field_0];
                            uint256 var_a = var_f + (0x20 + var_a);
                            storage_map_g[storage_map_e[arg0].field_0.field_0.field_0] = keccak256(memory[0x20 + var_a:0x20 + var_a + var_f]);
                            storage_map_e[arg0] = 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & storage_map_e[arg0];
                        }
                    }
                }
            } else {
                store_h = 0xa2998efd205fb9d4b4963afb70778d6354ad3a41 | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_h;
                store_d = 0x01 + (var_f + var_f);
                if (var_f) {
                    store_d[0] = var_c;
                }
            }
        }
    }
    
    /// @custom:selector    0x3d2e83f0
    /// @custom:signature   Unresolved_3d2e83f0(uint256 arg0) public view returns (address)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_3d2e83f0(uint256 arg0) public view returns (address) {
        return storage_map_e[arg0].field_0.field_0.field_0;
    }
    
    /// @custom:selector    0x811f287e
    /// @custom:signature   Unresolved_811f287e(address arg0) public returns (bytes memory)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_811f287e(address arg0) public returns (bytes memory) {
        require(unresolved_cf592dea.code.length);
        (bool success, bytes memory ret0) = address(unresolved_cf592dea).getNumberOfDeployedContracts(); // staticcall
        require(success);
        require(ret0.length >= 0x20);
        require(var_c > 0, "No topic contracts are deployed. Unable to perform random topic assignment");
        if (storage_map_g[arg0] != 0) {
            if (0 >= store_j) {
                uint256 var_h = var_n;
                require(unresolved_cf592dea.code.length);
                (bool success, bytes memory ret0) = address(unresolved_cf592dea).Unresolved_dc983f08(var_h); // staticcall
                require(success);
                uint256 var_b = var_b + (ret0.length + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
                require(ret0.length >= 0x20);
                require(var_c <= 0x0100000000);
                require(var_c + var_b + 0x20 <= var_b + ret0.length);
                require(!(var_j > 0x0100000000 | var_c + var_b + 0x20 + var_j * 0x20 > var_b + ret0.length));
                uint256 var_b = 0x20 * var_j + (var_b + 0x20);
                return abi.encodePacked(0x20 + var_b - var_b, var_c);
            }
        } else {
            uint256 var_b = var_b + 0x20;
        }
    }
    
    /// @custom:selector    0x8f3737d2
    /// @custom:signature   Unresolved_8f3737d2(address arg0) public view returns (bool)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_8f3737d2(address arg0) public view returns (bool) {
        return storage_map_f[arg0].field_0;
    }
    
    /// @custom:selector    0x902701b7
    /// @custom:signature   Unresolved_902701b7(address arg0, address arg1) public returns (bool)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_902701b7(address arg0, address arg1) public returns (bool) {
        require(unresolved_cf592dea.code.length);
        (bool success, bytes memory ret0) = address(unresolved_cf592dea).getNumberOfDeployedContracts(); // staticcall
        require(success);
        require(ret0.length >= 0x20);
        require(var_c > 0, "No topic contracts are deployed. Unable to perform random topic assignment");
        if (storage_map_g[arg0] != 0) {
            if (0 >= store_j) {
                uint256 var_h = var_m;
                require(unresolved_cf592dea.code.length);
                (bool success, bytes memory ret0) = address(unresolved_cf592dea).Unresolved_dc983f08(var_h); // staticcall
                require(success);
                uint256 var_b = var_b + (ret0.length + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
                require(ret0.length >= 0x20);
                require(var_c <= 0x0100000000);
                require(var_c + var_b + 0x20 <= var_b + ret0.length);
                require(!(var_j > 0x0100000000 | var_c + var_b + 0x20 + var_j * 0x20 > var_b + ret0.length));
                uint256 var_b = 0x20 * var_j + (var_b + 0x20);
                if (0 >= store_j) {
                    return false;
                } else {
                    if (0 < var_c) {
                        return true;
                    }
                }
            }
        } else {
            uint256 var_b = var_b + 0x20;
        }
    }
    
    /// @custom:selector    0xccb40d8f
    /// @custom:signature   Unresolved_ccb40d8f(address arg0) public view returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_ccb40d8f(address arg0) public view returns (uint256) {
        return storage_map_g[arg0];
    }
    
    /// @custom:selector    0xec634e27
    /// @custom:signature   Unresolved_ec634e27(uint256 arg0) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_ec634e27(uint256 arg0) public {
        require(msg.sender == unresolved_8da5cb5b, "You must be the creator of this Topic in order to do this.");
        store_j = arg0;
    }
    
    /// @custom:selector    0xed583078
    /// @custom:signature   Unresolved_ed583078() public
    function Unresolved_ed583078() public {
        require(msg.sender == unresolved_8da5cb5b, "You must be the creator of this Topic in order to do this.");
        payable(address(msg.sender)).transfer(address(this).balance);
        require(success);
    }
    
    /// @custom:selector    0xf0f22eb4
    /// @custom:signature   Unresolved_f0f22eb4() public payable
    function Unresolved_f0f22eb4() public payable {
        require(0x08 > 0);
        if (0 < var_c && store_a != 0) {
            require(store_a.code.length);
            (bool success, bytes memory ret0) = address(store_a).getAddress{ value: 0 }(); // call
            require(success);
            require(ret0.length >= 0x20);
            require(store_a.code.length);
            (bool success, bytes memory ret0) = address(store_a).getAddress{ value: 0 }(); // call
            require(success);
            require(ret0.length >= 0x20);
            store_b = address(var_c) | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_b;
            require(store_c.code.length);
            (bool success, bytes memory ret0) = address(store_c).randomDS_getSessionPubKeyHash(); // staticcall
            require(success);
            require(ret0.length >= 0x20);
            require(var_c >= 0x08);
            if (0x38 >= 0x40) {
                uint256 var_b = 0x80 + var_b;
                if (store_a != 0) {
                    require(store_a.code.length);
                    (bool success, bytes memory ret0) = address(store_a).getAddress{ value: 0 }(); // call
                    require(success);
                    require(ret0.length >= 0x20);
                    require(store_a.code.length);
                    (bool success, bytes memory ret0) = address(store_a).getAddress{ value: 0 }(); // call
                    require(success);
                    require(ret0.length >= 0x20);
                    store_b = address(var_c) | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_b;
                    uint256 var_b = var_b + 0xa0;
                    if (!0x04 && (0 < 0x04 && (0 < var_c && (0x01 < 0x04 && (0x01 < var_c && (0x02 < 0x04 && (0x02 < var_c && (0x03 < 0x04 && (0x03 < var_c && store_a != 0))))))))) {
                        if (address(0xa2998efd205fb9d4b4963afb70778d6354ad3a41).code.length <= 0) {
                            require(store_a.code.length);
                            (bool success, bytes memory ret0) = address(store_a).getAddress{ value: 0 }(); // call
                            require(success);
                            require(ret0.length >= 0x20);
                            require(store_a.code.length);
                            (bool success, bytes memory ret0) = address(store_a).getAddress{ value: 0 }(); // call
                            require(success);
                            require(ret0.length >= 0x20);
                            store_b = address(var_c) | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_b;
                            uint256 var_ac = 0x20 + (0x20 + (0x04 + var_b)) - (0x04 + var_b);
                            if (0 >= var_c) {
                                if (!(0x1f & var_c)) {
                                    require(store_c.code.length);
                                    (bool success, bytes memory ret0) = address(store_c).Unresolved_2ef3accc{ value: 0 }(var_ac); // call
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
                                                storage_map_l[0] = keccak256(memory[0x20 + var_b:0x20 + var_b + var_c]);
                                                storage_map_e[0] = msg.sender | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & storage_map_e[0];
                                                emit LogNewProvableQuery(0x20 + var_b - var_b, 0x36);
                                            }
                                        }
                                    }
                                } else {
                                    require(store_c.code.length);
                                }
                            }
                        } else {
                            store_h = 0xa2998efd205fb9d4b4963afb70778d6354ad3a41 | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_h;
                            store_d = 0x01 + (var_c + var_c);
                            if (var_c) {
                                store_d[0] = var_v;
                            }
                        }
                    }
                }
            }
        }
    }
}
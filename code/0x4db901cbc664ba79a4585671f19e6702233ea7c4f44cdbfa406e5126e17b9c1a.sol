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
    bytes32 store_l; // storage slot: 0x00
    address store_i; // storage slot: 0x01
    bytes32 store_h; // storage slot: 0x01
    address store_g; // storage slot: 0x02
    bytes32 store_k; // storage slot: 0x02
    uint256[] store_j; // storage slot: 0x03
    address public proxy; // storage slot: 0x06
    bytes32 store_e; // storage slot: 0x07
    bytes32 store_a; // storage slot: 0x08
    bytes32 store_f; // storage slot: 0x0a
    
    mapping(bytes32 => bytes) storage_map_b; // storage slot: 0x09
    
    event Event_8be0079c();
    
    /// @custom:selector    0xbf15071d
    /// @custom:signature   order() public view returns (uint256)
    function order() public view returns (uint256) {
        return store_a;
    }
    
    /// @custom:selector    0xa4b2ea6a
    /// @custom:signature   prizeList(uint256 arg0) public view returns (bytes memory)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function prizeList(uint256 arg0) public view returns (bytes memory) {
        uint256 var_c = var_c + (0x20 + (0x1f + (0x0100 * !(0x01 & storage_map_b[arg0]) - 0x01 & storage_map_b[arg0]) / 0x02) / 0x20 * 0x20);
        if (!(0x1f & var_g)) {
            return abi.encodePacked(0x20 + var_c - var_c, var_g);
        } else {
            return abi.encodePacked(0x20 + var_c - var_c, var_g, ~(0x0100 ** (0x20 - (0x1f & var_g)) - 0x01) & var_i);
        }
    }
    
    /// @custom:selector    0x073e3b4f
    /// @custom:signature   Unresolved_073e3b4f(uint256 arg0, uint256 arg1, uint256 arg2) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    function Unresolved_073e3b4f(uint256 arg0, uint256 arg1, uint256 arg2) public {
        require(arg0 <= 0x0100000000);
        require(0x04 + arg0 + 0x20 <= 0x04 + (msg.data.length - 0x04));
        require(!(msg.data[0x04 + arg0] > 0x0100000000 | 0x20 + (0x04 + arg0) + msg.data[0x04 + arg0] > 0x04 + (msg.data.length - 0x04)));
        require(arg1 <= 0x0100000000);
        require(0x04 + arg1 + 0x20 <= 0x04 + (msg.data.length - 0x04));
        require(!(msg.data[0x04 + arg1] > 0x0100000000 | 0x20 + (0x04 + arg1) + msg.data[0x04 + arg1] * 0x20 > 0x04 + (msg.data.length - 0x04)));
        require(arg2 <= 0x0100000000);
        require(0x04 + arg2 + 0x20 <= 0x04 + (msg.data.length - 0x04));
        require(!(msg.data[0x04 + arg2] > 0x0100000000 | 0x20 + (0x04 + arg2) + msg.data[0x04 + arg2] * 0x20 > 0x04 + (msg.data.length - 0x04)));
        require(msg.sender == unresolved_8da5cb5b);
        uint256 var_b = 0x20 + (0x04 + var_c) - (0x04 + var_c);
        require(proxy.code.length);
        (bool success, bytes memory ret0) = address(proxy).Unresolved_ccf1454a(var_b); // staticcall
        require(success);
        require(ret0.length >= 0x20);
        require(address(var_f).code.length);
        (bool success, bytes memory ret0) = address(address(var_f)).getNum(); // staticcall
        require(success);
        require(ret0.length >= 0x20);
        store_e = var_f;
        uint256 var_c = var_c + (0x20 + (0x1f + msg.data[0x04 + arg0]) / 0x20 * 0x20);
        uint256 var_c = var_c + (0x20 + 0x20 * msg.data[0x04 + arg1]);
        uint256 var_c = var_c + (0x20 + 0x20 * msg.data[0x04 + arg2]);
        storage_map_b[store_f] = 0x01 + (var_p + var_p);
        storage_map_b[store_f].field_1 = var_r;
        storage_map_b[store_f].field_2 = var_t;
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
        if (store_g != 0) {
            if (address(0xa2998efd205fb9d4b4963afb70778d6354ad3a41).code.length <= 0) {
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
                (bool success, bytes memory ret0) = address(store_i).cbAddress(); // staticcall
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
                            uint256 var_a = var_f + (0x20 + var_a);
                            if (store_e) {
                                require(proxy.code.length);
                                (bool success, bytes memory ret0) = address(proxy).addressOf(0x20 + (0x04 + var_a) - (0x04 + var_a)); // staticcall
                                require(success);
                                require(ret0.length >= 0x20);
                                uint256 var_r = keccak256(memory[0x20 + var_a:0x20 + var_a + var_f]) % store_e;
                                require(address(var_f).code.length);
                                (bool success, bytes memory ret0) = address(address(var_f)).getAddr(var_r); // staticcall
                                require(success);
                                require(ret0.length >= 0x20);
                                require(address(var_f) != 0);
                                uint256 var_a = var_a + (0x20 + 0x20 * storage_map_b[store_f].field_1);
                            }
                        }
                    }
                }
            } else {
                store_k = 0xa2998efd205fb9d4b4963afb70778d6354ad3a41 | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_k;
                store_j = 0x01 + (var_f + var_f);
                if (var_f) {
                    store_j[0] = var_c;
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
        if (store_g != 0) {
            if (address(0xa2998efd205fb9d4b4963afb70778d6354ad3a41).code.length <= 0) {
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
                (bool success, bytes memory ret0) = address(store_i).cbAddress(); // staticcall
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
                            uint256 var_a = var_f + (0x20 + var_a);
                            if (store_e) {
                                require(proxy.code.length);
                                (bool success, bytes memory ret0) = address(proxy).addressOf(0x20 + (0x04 + var_a) - (0x04 + var_a)); // staticcall
                                require(success);
                                require(ret0.length >= 0x20);
                                uint256 var_r = keccak256(memory[0x20 + var_a:0x20 + var_a + var_f]) % store_e;
                                require(address(var_f).code.length);
                                (bool success, bytes memory ret0) = address(address(var_f)).getAddr(var_r); // staticcall
                                require(success);
                                require(ret0.length >= 0x20);
                                require(address(var_f) != 0);
                                uint256 var_a = var_a + (0x20 + 0x20 * storage_map_b[store_f].field_1);
                            }
                        }
                    }
                }
            } else {
                store_k = 0xa2998efd205fb9d4b4963afb70778d6354ad3a41 | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_k;
                store_j = 0x01 + (var_f + var_f);
                if (var_f) {
                    store_j[0] = var_c;
                }
            }
        }
    }
    
    /// @custom:selector    0x6752c139
    /// @custom:signature   Unresolved_6752c139() public view returns (uint256)
    function Unresolved_6752c139() public view returns (uint256) {
        return store_e;
    }
    
    /// @custom:selector    0x715018a6
    /// @custom:signature   Unresolved_715018a6() public
    function Unresolved_715018a6() public {
        require(msg.sender == unresolved_8da5cb5b);
        emit Event_8be0079c(unresolved_8da5cb5b, 0);
        store_l = 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_l;
    }
    
    /// @custom:selector    0x8f32d59b
    /// @custom:signature   Unresolved_8f32d59b() public view returns (bool)
    function Unresolved_8f32d59b() public view returns (bool) {
        return msg.sender == unresolved_8da5cb5b;
    }
    
    /// @custom:selector    0xf2fde38b
    /// @custom:signature   Unresolved_f2fde38b(address arg0) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_f2fde38b(address arg0) public {
        require(msg.sender == unresolved_8da5cb5b);
        require(arg0 != 0);
        emit Event_8be0079c(unresolved_8da5cb5b, arg0);
        store_l = arg0 | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_l;
    }
}
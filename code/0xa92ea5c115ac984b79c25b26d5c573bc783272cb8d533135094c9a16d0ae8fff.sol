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
    bytes public constant unresolved_e8a3d485 = 0xBytes([104, 116, 116, 112, 115, 58, 47, 47, 102, 114, 101, 110, 108, 121, 102, 108, 121, 122, 46, 105, 111, 47, 102, 102, 45, 99, 111, 108, 108, 101, 99, 116, 105, 111, 110, 45, 109, 101, 116, 97, 100, 97, 116, 97, 47]);
    
    bytes32 store_h; // storage slot: 0x00
    string public unresolved_06fdde03; // storage slot: 0x01
    string public unresolved_95d89b41; // storage slot: 0x02
    address public unresolved_8da5cb5b; // storage slot: 0x08
    bytes32 store_m; // storage slot: 0x08
    bytes32 store_k; // storage slot: 0x09
    bytes32 store_j; // storage slot: 0x0a
    address[] public unresolved_8b83209b; // storage slot: 0x0d
    bytes32 store_e; // storage slot: 0x0e
    address store_g; // storage slot: 0x0f
    
    mapping(uint256 => bytes32) storage_map_d; // storage slot: 0x03
    mapping(address => uint256) public _balances; // storage slot: 0x04
    mapping(address => bytes32) storage_map_n; // storage slot: 0x05
    mapping(uint256 => bytes32) storage_map_c; // storage slot: 0x06
    mapping(address => mapping(address => bytes32)) storage_map_f; // storage slot: 0x07
    mapping(address => bytes32) storage_map_i; // storage slot: 0x0b
    mapping(address => bytes32) storage_map_q; // storage slot: 0x0c
    
    event Event_17307eab();
    event Event_8be0079c();
    event Event_8c5be1e5();
    
    /// @custom:selector    0x01ffc9a7
    /// @custom:signature   Unresolved_01ffc9a7(uint32 arg0) public pure returns (bool)
    /// @param              arg0 ["uint32", "bytes4", "int32"]
    function Unresolved_01ffc9a7(uint32 arg0) public pure returns (bool) {
        require(0x04 + (msg.data.length - 0x04) - 0x04 >= 0x20);
        require(arg0 == (arg0 & 0xffffffff00000000000000000000000000000000000000000000000000000000));
        if ((0xffffffff00000000000000000000000000000000000000000000000000000000 & arg0) == 0x80ac58cd00000000000000000000000000000000000000000000000000000000) {
            return (0xffffffff00000000000000000000000000000000000000000000000000000000 & arg0) == 0x80ac58cd00000000000000000000000000000000000000000000000000000000;
        } else {
            return (0xffffffff00000000000000000000000000000000000000000000000000000000 & arg0) == 0x01ffc9a700000000000000000000000000000000000000000000000000000000;
        }
    }
    
    /// @custom:selector    0x081812fc
    /// @custom:signature   Unresolved_081812fc(uint256 arg0) public view returns (address)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_081812fc(uint256 arg0) public view returns (address) {
        require(0x04 + (msg.data.length - 0x04) - 0x04 >= 0x20);
        if (0 >= arg0) {
            require(0 < arg0, "ERC721: approved query for nonexistent token");
        } else {
            require(arg0 < 0x0fad, "ERC721: approved query for nonexistent token");
        }
        return storage_map_c[arg0].field_0.field_0;
    }
    
    /// @custom:selector    0x095ea7b3
    /// @custom:signature   Unresolved_095ea7b3(address arg0, uint256 arg1) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_095ea7b3(address arg0, uint256 arg1) public {
        if (!msg.value && 0x04 + (msg.data.length - 0x04) - 0x04 >= 0x40) {
            require(arg1 < 0x0fad, "Doesn't exist!");
            require(arg0 != storage_map_d[arg1].field_0.field_0, "ERC721: approval to current owner");
            var_d = storage_map_d[arg1].field_0.field_0;
            require(address(store_e / 0x0100).code.length);
            (bool success, bytes memory ret0) = address(address(store_e / 0x0100)).Unresolved_c4552791(var_d); // staticcall
            require(success);
            uint256 var_e = var_e + (ret0.length + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
            require(var_e + ret0.length - var_e >= 0x20);
            require(var_f == address(var_f));
            require(address(var_f) != msg.sender, "ERC721: approve caller is not owner nor approved for all");
            require(storage_map_f[storage_map_d[arg1].field_0.field_0.field_0][msg.sender].field_0, "ERC721: approve caller is not owner nor approved for all");
            storage_map_c[arg1] = arg0 | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & storage_map_c[arg1];
            require(0 < arg1, "Doesn't exist!");
            require(arg1 < 0x0fad, "Doesn't exist!");
            if (storage_map_d[arg1].field_0.field_0 == 0) {
                require(store_g.code.length);
                (bool success, bytes memory ret0) = address(store_g).Unresolved_6352211e(arg1); // staticcall
                require(success);
                uint256 var_e = var_e + (ret0.length + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
                require(var_e + ret0.length - var_e >= 0x20);
                require(var_f == address(var_f));
                emit Event_8c5be1e5(address(var_f), arg0, arg1);
            } else {
                emit Event_8c5be1e5(storage_map_d[arg1].field_0.field_0, arg0, arg1);
            }
        }
        revert();
    }
    
    /// @custom:selector    0x18160ddd
    /// @custom:signature   Unresolved_18160ddd() public view returns (uint256)
    function Unresolved_18160ddd() public view returns (uint256) {
        return store_h;
    }
    
    /// @custom:selector    0x19165587
    /// @custom:signature   Unresolved_19165587(address arg0) public view
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_19165587(address arg0) public view {
        require(0x04 + (msg.data.length - 0x04) - 0x04 >= 0x20);
        require(true);
        require(storage_map_i[arg0] > 0, "PaymentSplitter: account has no shares");
        if (address(this).balance <= type(uint256).max - store_j && (!(address(this).balance + store_j & storage_map_i[arg0] > type(uint256).max / (address(this).balance + store_j)) && (store_k && (address(this).balance + store_j) * storage_map_i[arg0] / store_k >= storage_map_i[arg0]))) {
            require((address(this).balance + store_j) * storage_map_i[arg0] / store_k - storage_map_i[arg0] != 0, "PaymentSplitter: account is not due payment");
        }
    }
    
    /// @custom:selector    0x23b872dd
    /// @custom:signature   Unresolved_23b872dd(address arg0) public pure
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_23b872dd(address arg0) public pure {
        require(0x04 + (msg.data.length - 0x04) - 0x04 >= 0x60);
        require(true);
    }
    
    /// @custom:selector    0x3a98ef39
    /// @custom:signature   Unresolved_3a98ef39() public view returns (uint256)
    function Unresolved_3a98ef39() public view returns (uint256) {
        return store_k;
    }
    
    /// @custom:selector    0x42842e0e
    /// @custom:signature   Unresolved_42842e0e(address arg0) public pure
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_42842e0e(address arg0) public pure {
        require(0x04 + (msg.data.length - 0x04) - 0x04 >= 0x60);
        require(true);
    }
    
    /// @custom:selector    0x4eec5024
    /// @custom:signature   Unresolved_4eec5024(uint256 arg0, uint256 arg1) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_4eec5024(uint256 arg0, uint256 arg1) public {
        if (!msg.value && 0x04 + (msg.data.length - 0x04) - 0x04 >= 0x40) {
            require(arg1 <= 0xffffffffffffffff);
            require(0x04 + arg1 + 0x1f < 0x04 + (msg.data.length - 0x04));
            if (msg.data[0x04 + arg1] <= 0xffffffffffffffff && !(var_a + ((msg.data[0x04 + arg1] + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) + 0x20 + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) > 0xffffffffffffffff | var_a + ((msg.data[0x04 + arg1] + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) + 0x20 + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < var_a)) {
                uint256 var_a = var_a + ((msg.data[0x04 + arg1] + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) + 0x20 + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
                require(0x04 + arg1 + 0x20 + msg.data[0x04 + arg1] <= 0x04 + (msg.data.length - 0x04));
                uint256 var_c = msg.data[0x04 + arg1 + 0x20:0x04 + arg1 + 0x20 + msg.data[0x04 + arg1]];
                require(storage_map_d[arg0].field_0.field_0 == 0, "Cannot recover after transfer :(");
                uint256 var_a = 0x20 + var_a + 0x14 + 0x20;
                if (var_k != 0x41) {
                    if (uint8((var_m >> 0xff) + 0x1b) != 0x1b) {
                        uint256 var_a = 0x20 + var_a;
                        require(memory[0x20]);
                    }
                } else {
                    if (var_m <= 0x7fffffffffffffffffffffffffffffff5d576e7357a4501ddfe92f46681b20a0) {
                        uint256 var_a = 0x20 + var_a;
                        require(memory[0x20]);
                    } else {
                        if (0 <= 0x04 && 0x03 <= 0x04) {
                            if (0x03 != 0) {
                                if (0x01 <= 0x04 && 0x03 <= 0x04) {
                                    require(0x03 != 0x01, "ECDSA: invalid signature");
                                    if (0x02 <= 0x04 && 0x03 <= 0x04) {
                                        require(0x03 != 0x02, "ECDSA: invalid signature length");
                                        if (0x03 <= 0x04) {
                                            require(0x03 > 0x04, "ECDSA: invalid signature 's' value");
                                        }
                                    }
                                }
                            } else {
                                require(0 == 0x87a7219276164f5740302c24f5d709830f4ed91f, "Mint not signed!");
                                if (_balances[msg.sender] != 0) {
                                    storage_map_d[arg0] = msg.sender | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & storage_map_d[arg0];
                                } else {
                                    require(0 < arg0, "Doesn't exist!");
                                    require(arg0 < 0x0fad, "Doesn't exist!");
                                    if (storage_map_d[arg0].field_0.field_0 == 0) {
                                        require(store_g.code.length);
                                        (bool success, bytes memory ret0) = address(store_g).Unresolved_6352211e(arg0, 0x0e); // staticcall
                                        require(success);
                                        uint256 var_a = var_a + (ret0.length + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
                                        require(var_a + ret0.length - var_a >= 0x20);
                                        require(var_k == address(var_k));
                                    } else {
                                        if (storage_map_d[arg0].field_0.field_0 != msg.sender) {
                                            require(store_g.code.length);
                                            (bool success, bytes memory ret0) = address(store_g).Unresolved_70a08231(msg.sender, 0x0e); // staticcall
                                            require(success);
                                            uint256 var_a = var_a + (ret0.length + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
                                            require(var_a + ret0.length - var_a >= 0x20);
                                            if (var_k <= 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe) {
                                                _balances[msg.sender] = var_k + 0x01;
                                                storage_map_d[arg0] = msg.sender | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & storage_map_d[arg0];
                                            }
                                        } else {
                                            if (store_g.code.length) {
                                                (bool success, bytes memory ret0) = address(store_g).Unresolved_70a08231(msg.sender, 0x0e); // staticcall
                                            }
                                            revert();
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        revert();
    }
    
    /// @custom:selector    0x6352211e
    /// @custom:signature   Unresolved_6352211e(uint256 arg0) public returns (address)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_6352211e(uint256 arg0) public returns (address) {
        if (!msg.value && 0x04 + (msg.data.length - 0x04) - 0x04 >= 0x20) {
            require(0 < arg0, "Doesn't exist!");
            require(arg0 < 0x0fad, "Doesn't exist!");
            if (storage_map_d[arg0].field_0.field_0 == 0) {
                require(store_g.code.length);
                (bool success, bytes memory ret0) = address(store_g).Unresolved_6352211e(arg0); // staticcall
                require(success);
                uint256 var_c = var_c + (ret0.length + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
                require(var_c + ret0.length - var_c >= 0x20);
                require(var_h == address(var_h));
                return address(var_h);
            } else {
                var_a = storage_map_d[arg0].field_0.field_0;
                return var_a;
            }
        }
        revert();
    }
    
    /// @custom:selector    0x6f243a9c
    /// @custom:signature   Unresolved_6f243a9c(uint256 arg0) public pure
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_6f243a9c(uint256 arg0) public pure {
        revert();
    }
    
    /// @custom:selector    0x70a08231
    /// @custom:signature   Unresolved_70a08231(address arg0) public returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_70a08231(address arg0) public returns (uint256) {
        require(0x04 + (msg.data.length - 0x04) - 0x04 >= 0x20);
        require(true);
        require(arg0 != 0, "ERC721: balance query for the zero address");
        if (_balances[arg0] != 0) {
            return _balances[arg0];
        } else {
            require(store_g.code.length);
            (bool success, bytes memory ret0) = address(store_g).Unresolved_70a08231(arg0); // staticcall
            require(success);
            uint256 var_e = var_e + (ret0.length + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
            require(var_e + ret0.length - var_e >= 0x20);
            return var_g;
        }
    }
    
    /// @custom:selector    0x715018a6
    /// @custom:signature   Unresolved_715018a6() public
    function Unresolved_715018a6() public {
        require(unresolved_8da5cb5b == msg.sender, "Ownable: caller is not the owner");
        store_m = 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_m;
        emit Event_8be0079c(unresolved_8da5cb5b, 0);
    }
    
    /// @custom:selector    0x7de77ecc
    /// @custom:signature   Unresolved_7de77ecc(address arg0) public view returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_7de77ecc(address arg0) public view returns (uint256) {
        require(0x04 + (msg.data.length - 0x04) - 0x04 >= 0x20);
        require(true);
        return storage_map_n[arg0];
    }
    
    /// @custom:selector    0x9852595c
    /// @custom:signature   Unresolved_9852595c(address arg0) public view returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_9852595c(address arg0) public view returns (uint256) {
        require(0x04 + (msg.data.length - 0x04) - 0x04 >= 0x20);
        require(true);
        return storage_map_q[arg0];
    }
    
    /// @custom:selector    0x992924a6
    /// @custom:signature   Unresolved_992924a6(uint256 arg0) public view returns (address)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_992924a6(uint256 arg0) public view returns (address) {
        require(0x04 + (msg.data.length - 0x04) - 0x04 >= 0x20);
        return storage_map_d[arg0].field_0.field_0;
    }
    
    /// @custom:selector    0xa22cb465
    /// @custom:signature   Unresolved_a22cb465(address arg0, uint256 arg1) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_a22cb465(address arg0, uint256 arg1) public {
        require(0x04 + (msg.data.length - 0x04) - 0x04 >= 0x40);
        require(true);
        require(msg.sender != arg0, "ERC721: approve to caller");
        storage_map_f[msg.sender][arg0] = arg1 | 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00 & storage_map_f[msg.sender][arg0];
        emit Event_17307eab(msg.sender, arg0, arg1);
    }
    
    /// @custom:selector    0xb88d4fde
    /// @custom:signature   Unresolved_b88d4fde(address arg0) public pure
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_b88d4fde(address arg0) public pure {
        require(0x04 + (msg.data.length - 0x04) - 0x04 >= 0x80);
        require(true);
    }
    
    /// @custom:selector    0xc87b56dd
    /// @custom:signature   Unresolved_c87b56dd(uint256 arg0) public pure
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_c87b56dd(uint256 arg0) public pure {
        if (!msg.value && 0x04 + (msg.data.length - 0x04) - 0x04 >= 0x20) {
            require(0 < arg0, "Doesn't exist!");
            require(arg0 < 0x0fad, "Doesn't exist!");
            if (arg0 == 0) {
                uint256 var_c = 0x40 + var_c;
            }
        }
        revert();
    }
    
    /// @custom:selector    0xce7c2ac2
    /// @custom:signature   Unresolved_ce7c2ac2(address arg0) public view returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_ce7c2ac2(address arg0) public view returns (uint256) {
        require(0x04 + (msg.data.length - 0x04) - 0x04 >= 0x20);
        require(true);
        return storage_map_i[arg0];
    }
    
    /// @custom:selector    0xe33b7de3
    /// @custom:signature   Unresolved_e33b7de3() public view returns (uint256)
    function Unresolved_e33b7de3() public view returns (uint256) {
        return store_j;
    }
    
    /// @custom:selector    0xe985e9c5
    /// @custom:signature   Unresolved_e985e9c5(address arg0) public pure
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_e985e9c5(address arg0) public pure {
        require(0x04 + (msg.data.length - 0x04) - 0x04 >= 0x40);
        require(true);
    }
    
    /// @custom:selector    0xf2fde38b
    /// @custom:signature   Unresolved_f2fde38b(address arg0) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_f2fde38b(address arg0) public {
        require(0x04 + (msg.data.length - 0x04) - 0x04 >= 0x20);
        require(true);
        require(unresolved_8da5cb5b == msg.sender, "Ownable: caller is not the owner");
        require(arg0 != 0, "Ownable: new owner is the zero address");
        store_m = arg0 | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_m;
        emit Event_8be0079c(unresolved_8da5cb5b, arg0);
    }
}
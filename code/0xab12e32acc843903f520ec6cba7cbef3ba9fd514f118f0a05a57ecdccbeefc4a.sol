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
    bytes32 store_m; // storage slot: 0x00
    bytes32 store_b; // storage slot: 0x01
    string public unresolved_06fdde03; // storage slot: 0x02
    string public unresolved_95d89b41; // storage slot: 0x03
    bytes public unresolved_057cfe8c; // storage slot: 0x08
    uint8 store_k; // storage slot: 0x0a
    uint256 store_l; // storage slot: 0x0b
    string public revealURI; // storage slot: 0x0c
    uint256 store_n; // storage slot: 0x0d
    bytes32 store_q; // storage slot: 0x0e
    uint8 store_p; // storage slot: 0x0e
    
    mapping(uint256 => address) storage_map_c; // storage slot: 0x04
    mapping(address => uint128) storage_map_j; // storage slot: 0x05
    mapping(uint256 => bytes32) storage_map_g; // storage slot: 0x06
    mapping(address => mapping(address => bytes32)) storage_map_h; // storage slot: 0x07
    mapping(address => uint256) public authorized; // storage slot: 0x09
    
    event Event_17307eab();
    event Event_8be0079c();
    event Event_8c5be1e5();
    
    /// @custom:selector    0x7b47ec1a
    /// @custom:signature   burnToken(uint256 arg0) public view
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function burnToken(uint256 arg0) public view {
        if (!msg.value && 0x04 + (msg.data.length - 0x04) - 0x04 >= 0x20) {
            require(arg0 < store_b, "ERC721A: owner query for nonexistent token");
            uint256 var_a = 0x40 + var_a;
            if (address(var_h) != 0) {
                require(msg.sender == address(var_h));
            }
        }
        revert();
    }
    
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
        require(arg0 < store_b, "ERC721A: approved query for nonexistent token");
        return storage_map_g[arg0].field_0.field_0;
    }
    
    /// @custom:selector    0x095ea7b3
    /// @custom:signature   Unresolved_095ea7b3(address arg0, uint256 arg1) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_095ea7b3(address arg0, uint256 arg1) public {
        if (!msg.value && 0x04 + (msg.data.length - 0x04) - 0x04 >= 0x40) {
            require(arg1 < store_b, "ERC721A: owner query for nonexistent token");
            uint256 var_a = 0x40 + var_a;
            if (address(var_h) != 0) {
                require(arg0 != address(var_h), "ERC721A: approval to current owner");
                if (msg.sender == address(var_h)) {
                    require(msg.sender == address(var_h), "ERC721A: approve caller is not owner nor approved for all");
                } else {
                    require(storage_map_h[address(var_h)][msg.sender].field_0, "ERC721A: approve caller is not owner nor approved for all");
                }
                storage_map_g[arg1] = arg0 | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & storage_map_g[arg1];
                emit Event_8c5be1e5(address(var_h), arg0, arg1);
            }
        }
        revert();
    }
    
    /// @custom:selector    0x18160ddd
    /// @custom:signature   Unresolved_18160ddd() public view returns (uint256)
    function Unresolved_18160ddd() public view returns (uint256) {
        return store_b;
    }
    
    /// @custom:selector    0x23b872dd
    /// @custom:signature   Unresolved_23b872dd(address arg0) public pure
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_23b872dd(address arg0) public pure {
        require(0x04 + (msg.data.length - 0x04) - 0x04 >= 0x60);
        require(true);
    }
    
    /// @custom:selector    0x292500d9
    /// @custom:signature   Unresolved_292500d9(uint256 arg0, address arg1) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint128", "bytes16", "int128"]
    function Unresolved_292500d9(uint256 arg0, address arg1) public payable {
        require(0x04 + (msg.data.length - 0x04) - 0x04 >= 0x40);
        require(arg0 <= 0xffffffffffffffff);
        require(0x04 + arg0 + 0x1f < 0x04 + (msg.data.length - 0x04));
        if (msg.data[0x04 + arg0] <= 0xffffffffffffffff && !(var_a + ((msg.data[0x04 + arg0] + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) + 0x20 + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) > 0xffffffffffffffff | var_a + ((msg.data[0x04 + arg0] + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) + 0x20 + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < var_a)) {
            uint256 var_a = var_a + ((msg.data[0x04 + arg0] + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) + 0x20 + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
            if (0x04 + arg0 + 0x20 + msg.data[0x04 + arg0] <= 0x04 + (msg.data.length - 0x04)) {
                uint256 var_c = msg.data[0x04 + arg0 + 0x20:0x04 + arg0 + 0x20 + msg.data[0x04 + arg0]];
                require(tx.origin == msg.sender, "The function is being called by a contract.");
                require(block.timestamp > 0x621a6aa0, "You are attempting to mint before launch. Please come back later.");
                if (!(0x03782dace9d90000 & arg1 > 0x49c97747490eae839d7f99173121cfe7996bf9a2324a387c86)) {
                    require(msg.value >= 0x03782dace9d90000 * arg1, "Insufficient amount");
                    require(authorized[msg.sender] != 0x01, "You have already minted");
                    if (store_b <= 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe) {
                        require(store_b + 0x01 <= 0x1356, "No more available Voyagers");
                        uint256 var_a = 0x20 + var_a + 0x14 + 0x20;
                        if (var_k != 0x41) {
                            if (var_m >> 0xff <= 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe4 && uint8((var_m >> 0xff) + 0x1b) != 0x1b) {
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
                                        require(0 == unresolved_8da5cb5b, "Invalid signature");
                                        authorized[msg.sender] = 0x01;
                                        require(msg.sender != 0, "ERC721A: mint to the zero address");
                                        require(store_b >= store_b, "ERC721A: token already minted");
                                        require(arg1 > 0, "ERC721A: quantity must be greater than 0");
                                        uint256 var_a = 0x40 + var_a;
                                    }
                                }
                            }
                        }
                    }
                }
            }
            revert();
        }
    }
    
    /// @custom:selector    0x2f745c59
    /// @custom:signature   Unresolved_2f745c59(address arg0, uint256 arg1) public view returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_2f745c59(address arg0, uint256 arg1) public view returns (uint256) {
        if (!msg.value && 0x04 + (msg.data.length - 0x04) - 0x04 >= 0x40) {
            require(arg0 != 0, "ERC721A: balance query for the zero address");
            require(arg1 < storage_map_j[arg0].field_0.field_0, "ERC721A: owner index out of bounds");
            require(0 < store_b, "ERC721A: unable to get token of owner by index");
            uint256 var_e = 0x40 + var_e;
            if (address(var_j) == arg0 && 0 == arg1) {
                return 0;
            }
        }
        revert();
    }
    
    /// @custom:selector    0x42842e0e
    /// @custom:signature   Unresolved_42842e0e(address arg0) public pure
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_42842e0e(address arg0) public pure {
        require(0x04 + (msg.data.length - 0x04) - 0x04 >= 0x60);
        require(true);
    }
    
    /// @custom:selector    0x4f6ccce7
    /// @custom:signature   Unresolved_4f6ccce7(uint256 arg0) public view returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_4f6ccce7(uint256 arg0) public view returns (uint256) {
        require(0x04 + (msg.data.length - 0x04) - 0x04 >= 0x20);
        require(arg0 < store_b, "ERC721A: global index out of bounds");
        return arg0;
    }
    
    /// @custom:selector    0x51830227
    /// @custom:signature   Unresolved_51830227() public view returns (bool)
    function Unresolved_51830227() public view returns (bool) {
        return store_k;
    }
    
    /// @custom:selector    0x55f804b3
    /// @custom:signature   Unresolved_55f804b3(uint256 arg0) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_55f804b3(uint256 arg0) public {
        require(0x04 + (msg.data.length - 0x04) - 0x04 >= 0x20);
        require(arg0 <= 0xffffffffffffffff);
        require(0x04 + arg0 + 0x1f < 0x04 + (msg.data.length - 0x04));
        if (msg.data[0x04 + arg0] <= 0xffffffffffffffff && !(var_a + ((msg.data[0x04 + arg0] + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) + 0x20 + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) > 0xffffffffffffffff | var_a + ((msg.data[0x04 + arg0] + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) + 0x20 + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < var_a)) {
            uint256 var_a = var_a + ((msg.data[0x04 + arg0] + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) + 0x20 + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
            require(0x04 + arg0 + 0x20 + msg.data[0x04 + arg0] <= 0x04 + (msg.data.length - 0x04));
            require(unresolved_8da5cb5b == msg.sender, "Ownable: caller is not the owner");
            if ((store_l & 0x01) != (store_l / 0x02 < 0x20)) {
                store_l = 0x01 + (var_f + var_f);
            }
        }
    }
    
    /// @custom:selector    0x6352211e
    /// @custom:signature   Unresolved_6352211e(uint256 arg0) public view returns (address)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_6352211e(uint256 arg0) public view returns (address) {
        if (!msg.value && 0x04 + (msg.data.length - 0x04) - 0x04 >= 0x20) {
            require(arg0 < store_b, "ERC721A: owner query for nonexistent token");
            uint256 var_a = 0x40 + var_a;
            if (address(var_h) != 0) {
                return address(var_h);
            }
        }
        revert();
    }
    
    /// @custom:selector    0x70a08231
    /// @custom:signature   Unresolved_70a08231(address arg0) public view returns (address)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_70a08231(address arg0) public view returns (address) {
        require(0x04 + (msg.data.length - 0x04) - 0x04 >= 0x20);
        require(true);
        require(arg0 != 0, "ERC721A: balance query for the zero address");
        return storage_map_j[arg0].field_0.field_0;
    }
    
    /// @custom:selector    0x715018a6
    /// @custom:signature   Unresolved_715018a6() public
    function Unresolved_715018a6() public {
        require(unresolved_8da5cb5b == msg.sender, "Ownable: caller is not the owner");
        store_m = 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_m;
        emit Event_8be0079c(unresolved_8da5cb5b, 0);
    }
    
    /// @custom:selector    0x8103865f
    /// @custom:signature   Unresolved_8103865f(bool arg0) public
    /// @param              arg0 ["bool", "uint8", "bytes1", "int8"]
    function Unresolved_8103865f(bool arg0) public {
        require(0x04 + (msg.data.length - 0x04) - 0x04 >= 0x20);
        require(arg0 == uint8(arg0));
        require(tx.origin == msg.sender, "The function is being called by a contract.");
        require(block.timestamp > 0x621a6aa0, "You are attempting to mint before launch. Please come back later.");
        require(unresolved_8da5cb5b == msg.sender, "Ownable: caller is not the owner");
        if (store_n <= 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe) {
            require(store_n + 0x01 <= 0);
            if (store_n != type(uint256).max) {
                store_n += 0x01;
                require(msg.sender != 0, "ERC721A: mint to the zero address");
                require(store_b >= store_b, "ERC721A: token already minted");
                require(uint8(arg0) > 0, "ERC721A: quantity must be greater than 0");
                uint256 var_a = 0x40 + var_a;
            }
        }
    }
    
    /// @custom:selector    0xa22cb465
    /// @custom:signature   Unresolved_a22cb465(address arg0, uint256 arg1) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_a22cb465(address arg0, uint256 arg1) public {
        require(0x04 + (msg.data.length - 0x04) - 0x04 >= 0x40);
        require(true);
        require(arg0 != msg.sender, "ERC721A: approve to caller");
        storage_map_h[msg.sender][arg0] = arg1 | 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00 & storage_map_h[msg.sender][arg0];
        emit Event_17307eab(msg.sender, arg0, arg1);
    }
    
    /// @custom:selector    0xa811a37b
    /// @custom:signature   Unresolved_a811a37b(uint256 arg0) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_a811a37b(uint256 arg0) public {
        require(0x04 + (msg.data.length - 0x04) - 0x04 >= 0x20);
        require(arg0 <= 0xffffffffffffffff);
        require(0x04 + arg0 + 0x1f < 0x04 + (msg.data.length - 0x04));
        if (msg.data[0x04 + arg0] <= 0xffffffffffffffff && !(var_a + ((msg.data[0x04 + arg0] + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) + 0x20 + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) > 0xffffffffffffffff | var_a + ((msg.data[0x04 + arg0] + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) + 0x20 + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < var_a)) {
            uint256 var_a = var_a + ((msg.data[0x04 + arg0] + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) + 0x20 + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
            require(0x04 + arg0 + 0x20 + msg.data[0x04 + arg0] <= 0x04 + (msg.data.length - 0x04));
            require(unresolved_8da5cb5b == msg.sender, "Ownable: caller is not the owner");
            if ((revealURI & 0x01) != (revealURI / 0x02 < 0x20)) {
                revealURI = 0x01 + (var_f + var_f);
            }
        }
    }
    
    /// @custom:selector    0xb88d4fde
    /// @custom:signature   Unresolved_b88d4fde(address arg0) public pure
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_b88d4fde(address arg0) public pure {
        require(0x04 + (msg.data.length - 0x04) - 0x04 >= 0x80);
        require(true);
    }
    
    /// @custom:selector    0xc87b56dd
    /// @custom:signature   Unresolved_c87b56dd(uint256 arg0) public view
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_c87b56dd(uint256 arg0) public view {
        if (!msg.value && 0x04 + (msg.data.length - 0x04) - 0x04 >= 0x20) {
            require(arg0 < store_b, "ERC721Metadata: URI query for nonexistent token");
            if ((store_l & 0x01) != (store_l / 0x02 < 0x20) && ((store_l & 0x01) != (store_l / 0x02 < 0x20) && (arg0 == 0 && 0 <= 0xffffffffffffffff))) {
                uint256 var_a = var_a + 0x20;
            }
        }
        revert();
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
    
    /// @custom:selector    0xf84ee98a
    /// @custom:signature   Unresolved_f84ee98a(uint256 arg0, uint256 arg1) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_f84ee98a(uint256 arg0, uint256 arg1) public {
        require(0x04 + (msg.data.length - 0x04) - 0x04 >= 0x40);
        require(arg0 <= 0xffffffffffffffff);
        require(0x04 + arg0 + 0x1f < 0x04 + (msg.data.length - 0x04));
        if (msg.data[0x04 + arg0] <= 0xffffffffffffffff && !(var_a + ((msg.data[0x04 + arg0] + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) + 0x20 + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) > 0xffffffffffffffff | var_a + ((msg.data[0x04 + arg0] + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) + 0x20 + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < var_a)) {
            uint256 var_a = var_a + ((msg.data[0x04 + arg0] + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) + 0x20 + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
            if (0x04 + arg0 + 0x20 + msg.data[0x04 + arg0] <= 0x04 + (msg.data.length - 0x04)) {
                require(unresolved_8da5cb5b == msg.sender, "Ownable: caller is not the owner");
                require(!store_p, "Locked");
                store_q = 0x01 | 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00 & store_q;
                if ((unresolved_057cfe8c & 0x01) != (unresolved_057cfe8c / 0x02 < 0x20)) {
                    unresolved_057cfe8c = 0x01 + (var_f + var_f);
                }
            }
            revert();
        }
    }
}
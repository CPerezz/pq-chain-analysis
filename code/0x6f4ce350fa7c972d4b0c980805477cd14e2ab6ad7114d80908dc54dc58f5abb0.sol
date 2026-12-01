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
    uint256 public constant DEPOSITOR_ROLE = 64820633216523009778305801723016065652035860693985450049873434216155339692457;
    uint256 public constant SERVER_ROLE = 76284921332788044166177667724038823992128515320129353612925101275480849177719;
    
    string public unresolved_06fdde03; // storage slot: 0x00
    string public unresolved_95d89b41; // storage slot: 0x01
    bytes32[] store_i; // storage slot: 0x08
    address public unresolved_8da5cb5b; // storage slot: 0x0a
    bytes32 store_n; // storage slot: 0x0a
    bytes32 store_b; // storage slot: 0x0e
    uint256 store_m; // storage slot: 0x10
    
    mapping(uint256 => address) public unresolved_6352211e; // storage slot: 0x02
    mapping(address => bytes32) storage_map_k; // storage slot: 0x03
    mapping(uint256 => bytes32) storage_map_g; // storage slot: 0x04
    mapping(address => mapping(address => bytes32)) storage_map_h; // storage slot: 0x05
    mapping(address => mapping(uint256 => bytes32)) storage_map_l; // storage slot: 0x06
    mapping(uint256 => uint8) storage_map_q; // storage slot: 0x0b
    mapping(uint256 => bytes32) storage_map_a; // storage slot: 0x0c
    mapping(uint256 => bytes32) storage_map_d; // storage slot: 0x0d
    mapping(uint256 => mapping(address => uint8)) storage_map_p; // storage slot: 0x11
    mapping(uint256 => mapping(address => bytes32)) storage_map_j; // storage slot: 0x12
    
    event Event_17307eab();
    event Event_8be0079c();
    event Event_8c5be1e5();
    
    /// @custom:selector    0xda2fdcf7
    /// @custom:signature   getArtvatarByTokenId(uint256 arg0) public view returns (bytes memory)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function getArtvatarByTokenId(uint256 arg0) public view returns (bytes memory) {
        require(0x04 + (msg.data.length - 0x04) - 0x04 >= 0x20);
        return abi.encodePacked(var_i, var_k);
    }
    
    /// @custom:selector    0x8d75fe05
    /// @custom:signature   mintedTokens() public view returns (uint256)
    function mintedTokens() public view returns (uint256) {
        return store_b;
    }
    
    /// @custom:selector    0x93464ab3
    /// @custom:signature   togglePublicMint(uint256 arg0) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function togglePublicMint(uint256 arg0) public {
        require(0x04 + (msg.data.length - 0x04) - 0x04 >= 0x20);
        require(unresolved_8da5cb5b == msg.sender, "Ownable: caller is not the owner");
        storage_map_d[arg0].field_3 = !uint8(storage_map_d[arg0].field_3 / 0x0100) * 0x0100 | 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00ff & storage_map_d[arg0].field_3;
    }
    
    /// @custom:selector    0xb60ad571
    /// @custom:signature   tokenToArtvatar(uint256 arg0) public view returns (bytes memory)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function tokenToArtvatar(uint256 arg0) public view returns (bytes memory) {
        require(0x04 + (msg.data.length - 0x04) - 0x04 >= 0x20);
        return abi.encodePacked(storage_map_a[arg0], storage_map_a[arg0].field_1);
    }
    
    /// @custom:selector    0x01ffc9a7
    /// @custom:signature   Unresolved_01ffc9a7(uint32 arg0) public pure returns (bool)
    /// @param              arg0 ["uint32", "bytes4", "int32"]
    function Unresolved_01ffc9a7(uint32 arg0) public pure returns (bool) {
        require(0x04 + (msg.data.length - 0x04) - 0x04 >= 0x20);
        require(arg0 == (arg0 & 0xffffffff00000000000000000000000000000000000000000000000000000000));
        if ((0xffffffff00000000000000000000000000000000000000000000000000000000 & arg0) == 0x780e9d6300000000000000000000000000000000000000000000000000000000) {
            return (0xffffffff00000000000000000000000000000000000000000000000000000000 & arg0) == 0x780e9d6300000000000000000000000000000000000000000000000000000000;
        } else {
            if ((0xffffffff00000000000000000000000000000000000000000000000000000000 & arg0) == 0x80ac58cd00000000000000000000000000000000000000000000000000000000) {
                return (0xffffffff00000000000000000000000000000000000000000000000000000000 & arg0) == 0x80ac58cd00000000000000000000000000000000000000000000000000000000;
            } else {
                return (0xffffffff00000000000000000000000000000000000000000000000000000000 & arg0) == 0x01ffc9a700000000000000000000000000000000000000000000000000000000;
            }
        }
    }
    
    /// @custom:selector    0x081812fc
    /// @custom:signature   Unresolved_081812fc(uint256 arg0) public view returns (address)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_081812fc(uint256 arg0) public view returns (address) {
        require(0x04 + (msg.data.length - 0x04) - 0x04 >= 0x20);
        require(unresolved_6352211e[arg0].field_0.field_0 != 0, "ERC721: approved query for nonexistent token");
        return storage_map_g[arg0].field_0.field_0;
    }
    
    /// @custom:selector    0x095ea7b3
    /// @custom:signature   Unresolved_095ea7b3(address arg0, uint256 arg1) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_095ea7b3(address arg0, uint256 arg1) public {
        if (!msg.value && 0x04 + (msg.data.length - 0x04) - 0x04 >= 0x40) {
            require(unresolved_6352211e[arg1].field_0.field_0 != 0, "ERC721: owner query for nonexistent token");
            require(arg0 != unresolved_6352211e[arg1].field_0.field_0, "ERC721: approval to current owner");
            require(msg.sender != unresolved_6352211e[arg1].field_0.field_0, "ERC721: approve caller is not owner nor approved for all");
            require(storage_map_h[unresolved_6352211e[arg1].field_0.field_0.field_0][msg.sender].field_0, "ERC721: approve caller is not owner nor approved for all");
            storage_map_g[arg1] = arg0 | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & storage_map_g[arg1];
            require(unresolved_6352211e[arg1].field_0.field_0 != 0, "ERC721: owner query for nonexistent token");
            emit Event_8c5be1e5(unresolved_6352211e[arg1].field_0.field_0, arg0, arg1);
        }
        revert();
    }
    
    /// @custom:selector    0x18160ddd
    /// @custom:signature   Unresolved_18160ddd() public view returns (uint256)
    function Unresolved_18160ddd() public view returns (uint256) {
        return store_i;
    }
    
    /// @custom:selector    0x19438d24
    /// @custom:signature   Unresolved_19438d24(address arg0, bool arg1, uint256 arg2) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["bool", "uint8", "bytes1", "int8"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    function Unresolved_19438d24(address arg0, bool arg1, uint256 arg2) public payable {
        if (0x04 + (msg.data.length - 0x04) - 0x04 >= 0x60 && (arg1 == uint8(arg1) && !(storage_map_d[arg2].field_7 & uint8(arg1) > type(uint256).max / storage_map_d[arg2].field_7))) {
            require(storage_map_d[arg2].field_7 * uint8(arg1) <= msg.value, "NEED MORE MONEY");
            require(uint8(arg1) <= storage_map_d[arg2].field_4, "MAX_BUY_ONCE");
            require(uint8(storage_map_d[arg2].field_3 / 0x0100) == 0x01, "PUBLIC MINT NOT OPEN");
            if (storage_map_j[arg2][msg.sender].field_0.field_0 <= 0xff - uint8(arg1)) {
                require(uint8(storage_map_j[arg2][msg.sender].field_0.field_0 + uint8(arg1)) <= storage_map_j[arg2][msg.sender].field_5, "Sorry you cannot claim so much");
                require(storage_map_d[arg2] != 0, "Series not exists.");
                require(storage_map_d[arg2].field_3.field_0 != 0, "MINTING_CLOSED");
                if (storage_map_d[arg2].field_6 <= type(uint256).max - uint8(arg1)) {
                    require(storage_map_d[arg2].field_6 + uint8(arg1) <= storage_map_d[arg2].field_2, "MAX_SUPPLY reached.");
                    if (0 >= uint8(arg1)) {
                        payable(address(0x5349adaff849fe33a907ce9ac056dce0d1b801b4)).transfer(msg.value);
                        if (ret0.length == 0) {
                            if (success) {
                                if (storage_map_j[arg2][msg.sender].field_0.field_0 <= 0xff - uint8(arg1)) {
                                    storage_map_j[arg2][msg.sender] = uint8(storage_map_j[arg2][msg.sender].field_0.field_0 + uint8(arg1)) | 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00 & storage_map_j[arg2][msg.sender];
                                }
                            } else {
                                uint256 var_e = 0x04 + var_f + 0x20 - (0x04 + var_f);
                                revert("Failed to send Ether");
                            }
                        } else {
                            uint256 var_f = var_f + (ret0.length + 0x3f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
                            revert("Failed to send Ether");
                        }
                    }
                }
            }
        }
        revert();
    }
    
    /// @custom:selector    0x23b872dd
    /// @custom:signature   Unresolved_23b872dd(address arg0) public pure
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_23b872dd(address arg0) public pure {
        require(0x04 + (msg.data.length - 0x04) - 0x04 >= 0x60);
        require(true);
    }
    
    /// @custom:selector    0x2f745c59
    /// @custom:signature   Unresolved_2f745c59(address arg0, uint256 arg1) public view returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_2f745c59(address arg0, uint256 arg1) public view returns (uint256) {
        require(0x04 + (msg.data.length - 0x04) - 0x04 >= 0x40);
        require(true);
        require(arg0 != 0, "ERC721: balance query for the zero address");
        require(arg1 < storage_map_k[arg0], "ERC721Enumerable: owner index out of bounds");
        return storage_map_l[arg0][arg1];
    }
    
    /// @custom:selector    0x42842e0e
    /// @custom:signature   Unresolved_42842e0e(address arg0) public pure
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_42842e0e(address arg0) public pure {
        require(0x04 + (msg.data.length - 0x04) - 0x04 >= 0x60);
        require(true);
    }
    
    /// @custom:selector    0x4985fb5b
    /// @custom:signature   Unresolved_4985fb5b(uint256 arg0) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_4985fb5b(uint256 arg0) public {
        require(0x04 + (msg.data.length - 0x04) - 0x04 >= 0x20);
        require(arg0 <= 0xffffffffffffffff);
        require(0x04 + arg0 + 0x1f < 0x04 + (msg.data.length - 0x04));
        if (msg.data[0x04 + arg0] <= 0xffffffffffffffff && !(var_a + ((msg.data[0x04 + arg0] + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) + 0x20 + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) > 0xffffffffffffffff | var_a + ((msg.data[0x04 + arg0] + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) + 0x20 + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < var_a)) {
            uint256 var_a = var_a + ((msg.data[0x04 + arg0] + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) + 0x20 + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
            require(0x04 + arg0 + 0x20 + msg.data[0x04 + arg0] <= 0x04 + (msg.data.length - 0x04));
            require(unresolved_8da5cb5b == msg.sender, "Ownable: caller is not the owner");
            if ((store_m & 0x01) != (store_m / 0x02 < 0x20)) {
                store_m = 0x01 + (var_f + var_f);
            }
        }
    }
    
    /// @custom:selector    0x4f658406
    /// @custom:signature   Unresolved_4f658406(address arg0, bool arg1, uint256 arg2) public pure
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["bool", "uint8", "bytes1", "int8"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    function Unresolved_4f658406(address arg0, bool arg1, uint256 arg2) public pure {
        revert();
    }
    
    /// @custom:selector    0x4f6ccce7
    /// @custom:signature   Unresolved_4f6ccce7(uint256 arg0) public view returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_4f6ccce7(uint256 arg0) public view returns (uint256) {
        require(0x04 + (msg.data.length - 0x04) - 0x04 >= 0x20);
        require(arg0 < store_i, "ERC721Enumerable: global index out of bounds");
        if (arg0 < store_i) {
            return store_i[arg0];
        }
    }
    
    /// @custom:selector    0x51e33b0a
    /// @custom:signature   Unresolved_51e33b0a(uint256 arg0, address arg1) public view returns (bool)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_51e33b0a(uint256 arg0, address arg1) public view returns (bool) {
        require(0x04 + (msg.data.length - 0x04) - 0x04 >= 0x40);
        require(true);
        return storage_map_j[arg0][arg1].field_0.field_0;
    }
    
    /// @custom:selector    0x62277ba8
    /// @custom:signature   Unresolved_62277ba8(uint256 arg0) public view returns (bool)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_62277ba8(uint256 arg0) public view returns (bool) {
        if (!msg.value && (0x04 + (msg.data.length - 0x04) - 0x04 >= 0x20 && (storage_map_d[arg0].field_1 & 0x01) != (storage_map_d[arg0].field_1 / 0x02 < 0x20))) {
            uint256 var_c = var_c + (0x20 + (0x1f + storage_map_d[arg0].field_1 / 0x02) / 0x20 * 0x20);
            if ((storage_map_d[arg0].field_1 & 0x01) != (storage_map_d[arg0].field_1 / 0x02 < 0x20)) {
                return abi.encodePacked(storage_map_d[arg0], var_c + 0x0120 - var_c, storage_map_d[arg0].field_2, storage_map_d[arg0].field_3.field_0, uint8(storage_map_d[arg0].field_3 / 0x0100), storage_map_d[arg0].field_4, storage_map_d[arg0].field_5, storage_map_d[arg0].field_6, storage_map_d[arg0].field_7, var_h);
            }
        }
        revert();
    }
    
    /// @custom:selector    0x70a08231
    /// @custom:signature   Unresolved_70a08231(address arg0) public view returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_70a08231(address arg0) public view returns (uint256) {
        require(0x04 + (msg.data.length - 0x04) - 0x04 >= 0x20);
        require(true);
        require(arg0 != 0, "ERC721: balance query for the zero address");
        return storage_map_k[arg0];
    }
    
    /// @custom:selector    0x715018a6
    /// @custom:signature   Unresolved_715018a6() public
    function Unresolved_715018a6() public {
        require(unresolved_8da5cb5b == msg.sender, "Ownable: caller is not the owner");
        store_n = 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_n;
        emit Event_8be0079c(unresolved_8da5cb5b, 0);
    }
    
    /// @custom:selector    0x958da58c
    /// @custom:signature   Unresolved_958da58c(uint256 arg0) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_958da58c(uint256 arg0) public {
        require(0x04 + (msg.data.length - 0x04) - 0x04 >= 0x20);
        require(unresolved_8da5cb5b == msg.sender, "Ownable: caller is not the owner");
        storage_map_d[arg0].field_3 = !storage_map_d[arg0].field_3.field_0 | 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00 & storage_map_d[arg0].field_3;
    }
    
    /// @custom:selector    0xa22cb465
    /// @custom:signature   Unresolved_a22cb465(address arg0, uint256 arg1) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_a22cb465(address arg0, uint256 arg1) public {
        require(0x04 + (msg.data.length - 0x04) - 0x04 >= 0x40);
        require(true);
        require(msg.sender != arg0, "ERC721: approve to caller");
        storage_map_h[msg.sender][arg0] = arg1 | 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00 & storage_map_h[msg.sender][arg0];
        emit Event_17307eab(msg.sender, arg0, arg1);
    }
    
    /// @custom:selector    0xb2ec80fc
    /// @custom:signature   Unresolved_b2ec80fc(uint256 arg0, uint256 arg1) public pure
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_b2ec80fc(uint256 arg0, uint256 arg1) public pure {
        require(0x04 + (msg.data.length - 0x04) - 0x04 >= 0xa0);
        require(arg0 <= 0xffffffffffffffff);
        require(0x04 + arg0 + 0x1f < 0x04 + (msg.data.length - 0x04));
        if (msg.data[0x04 + arg0] <= 0xffffffffffffffff) {
            require(var_a + ((msg.data[0x04 + arg0] + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) + 0x20 + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) > 0xffffffffffffffff | var_a + ((msg.data[0x04 + arg0] + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) + 0x20 + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < var_a);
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
            require(unresolved_6352211e[arg0].field_0.field_0 != 0, "ERC721Metadata: URI query for nonexistent token");
            if ((store_m & 0x01) != (store_m / 0x02 < 0x20) && ((store_m & 0x01) != (store_m / 0x02 < 0x20) && (arg0 == 0 && 0 <= 0xffffffffffffffff))) {
                uint256 var_c = var_c + 0x20;
            }
        }
        revert();
    }
    
    /// @custom:selector    0xd55269bb
    /// @custom:signature   Unresolved_d55269bb(uint256 arg0, address arg1) public view returns (bool)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_d55269bb(uint256 arg0, address arg1) public view returns (bool) {
        require(0x04 + (msg.data.length - 0x04) - 0x04 >= 0x40);
        require(true);
        return storage_map_p[arg0][arg1].field_0.field_0;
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
        store_n = arg0 | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_n;
        emit Event_8be0079c(unresolved_8da5cb5b, arg0);
    }
    
    /// @custom:selector    0x07a974fc
    /// @custom:signature   withdrawnTokens(uint256 arg0) public view returns (bool)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function withdrawnTokens(uint256 arg0) public view returns (bool) {
        require(0x04 + (msg.data.length - 0x04) - 0x04 >= 0x20);
        return storage_map_q[arg0].field_0;
    }
}
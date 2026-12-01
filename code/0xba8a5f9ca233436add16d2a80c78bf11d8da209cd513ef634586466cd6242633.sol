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
    uint256 public constant unresolved_238ac933 = 462533016761298939574777302610645934271273840599;
    
    string public unresolved_06fdde03; // storage slot: 0x00
    string public unresolved_95d89b41; // storage slot: 0x01
    bytes32[] store_j; // storage slot: 0x08
    address public unresolved_8da5cb5b; // storage slot: 0x0a
    bytes32 store_p; // storage slot: 0x0a
    uint256 public unresolved_a035b1fe; // storage slot: 0x0b
    bytes public unresolved_c6682862; // storage slot: 0x0c
    bytes32 store_t; // storage slot: 0x0d
    uint8 store_m; // storage slot: 0x0d
    bytes public unresolved_081c8c44; // storage slot: 0x0e
    uint256 public maxMintingSupply; // storage slot: 0x0f
    bytes32 store_b; // storage slot: 0x10
    uint8 store_d; // storage slot: 0x10
    uint256 store_n; // storage slot: 0x11
    bytes32 store_q; // storage slot: 0x14
    bytes32 store_w; // storage slot: 0x15
    
    mapping(uint256 => address) public unresolved_6352211e; // storage slot: 0x02
    mapping(address => bytes32) storage_map_k; // storage slot: 0x03
    mapping(uint256 => bytes32) storage_map_g; // storage slot: 0x04
    mapping(address => mapping(address => bytes32)) storage_map_i; // storage slot: 0x05
    mapping(address => mapping(uint256 => bytes32)) storage_map_l; // storage slot: 0x06
    mapping(address => bytes32) storage_map_u; // storage slot: 0x12
    mapping(address => bytes32) storage_map_o; // storage slot: 0x13
    
    event Event_17307eab();
    event Event_8be0079c();
    event Event_8c5be1e5();
    
    /// @custom:selector    0x989bdbb6
    /// @custom:signature   lockMetadata() public
    function lockMetadata() public {
        require(unresolved_8da5cb5b == msg.sender, "Ownable: caller is not the owner");
        store_b = 0x01000000 | 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffff00ffffff & store_b;
    }
    
    /// @custom:selector    0x69d2ceb1
    /// @custom:signature   metadataLocked() public view returns (bool)
    function metadataLocked() public view returns (bool) {
        return uint8(store_b / 0x01000000);
    }
    
    /// @custom:selector    0x31f9c919
    /// @custom:signature   mintingActive() public view returns (bool)
    function mintingActive() public view returns (bool) {
        return uint8(store_b / 0x010000);
    }
    
    /// @custom:selector    0xe823d760
    /// @custom:signature   privateActive() public view returns (bool)
    function privateActive() public view returns (bool) {
        return store_d;
    }
    
    /// @custom:selector    0x7d55094d
    /// @custom:signature   toggleMinting() public
    function toggleMinting() public {
        require(unresolved_8da5cb5b == msg.sender, "Ownable: caller is not the owner");
        store_b = !uint8(store_b / 0x010000) * 0x010000 | 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00ffff & store_b;
    }
    
    /// @custom:selector    0xdfe5dd68
    /// @custom:signature   togglePrivateSale() public
    function togglePrivateSale() public {
        require(unresolved_8da5cb5b == msg.sender, "Ownable: caller is not the owner");
        store_b = !store_d | 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00 & store_b;
    }
    
    /// @custom:selector    0x59eda1b5
    /// @custom:signature   toggleWhitelistSale() public
    function toggleWhitelistSale() public {
        require(unresolved_8da5cb5b == msg.sender, "Ownable: caller is not the owner");
        store_b = !uint8(store_b / 0x0100) * 0x0100 | 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00ff & store_b;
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
            require(storage_map_i[unresolved_6352211e[arg1].field_0.field_0.field_0][msg.sender].field_0, "ERC721: approve caller is not owner nor approved for all");
            storage_map_g[arg1] = arg0 | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & storage_map_g[arg1];
            require(unresolved_6352211e[arg1].field_0.field_0 != 0, "ERC721: owner query for nonexistent token");
            emit Event_8c5be1e5(unresolved_6352211e[arg1].field_0.field_0, arg0, arg1);
        }
        revert();
    }
    
    /// @custom:selector    0x1499960c
    /// @custom:signature   Unresolved_1499960c(uint256 arg0) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_1499960c(uint256 arg0) public {
        require(0x04 + (msg.data.length - 0x04) - 0x04 >= 0x20);
        require(unresolved_8da5cb5b == msg.sender, "Ownable: caller is not the owner");
        require(maxMintingSupply < 0x1776, "Minting supply already maxed");
        if (maxMintingSupply <= type(uint256).max - arg0) {
            maxMintingSupply += arg0;
        }
    }
    
    /// @custom:selector    0x18160ddd
    /// @custom:signature   Unresolved_18160ddd() public view returns (uint256)
    function Unresolved_18160ddd() public view returns (uint256) {
        return store_j;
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
    
    /// @custom:selector    0x3ccfd60b
    /// @custom:signature   Unresolved_3ccfd60b() public payable
    function Unresolved_3ccfd60b() public payable {
        require(unresolved_8da5cb5b == msg.sender, "Ownable: caller is not the owner");
        payable(address(unresolved_8da5cb5b)).transfer(address(this).balance);
        require(success);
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
        require(arg0 < store_j, "ERC721Enumerable: global index out of bounds");
        if (arg0 < store_j) {
            return store_j[arg0];
        }
    }
    
    /// @custom:selector    0x51830227
    /// @custom:signature   Unresolved_51830227() public view returns (bool)
    function Unresolved_51830227() public view returns (bool) {
        return store_m;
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
            require(!uint8(store_b / 0x01000000), "Metadata is locked.");
            if ((store_n & 0x01) != (store_n / 0x02 < 0x20)) {
                store_n = 0x01 + (var_f + var_f);
            }
        }
    }
    
    /// @custom:selector    0x5d5f2de7
    /// @custom:signature   Unresolved_5d5f2de7(address arg0) public view returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_5d5f2de7(address arg0) public view returns (uint256) {
        require(0x04 + (msg.data.length - 0x04) - 0x04 >= 0x20);
        require(true);
        return storage_map_o[arg0];
    }
    
    /// @custom:selector    0x6dc78621
    /// @custom:signature   Unresolved_6dc78621(uint256 arg0, uint256 arg1, bool arg2) public pure
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["bool", "uint8", "bytes1", "int8"]
    function Unresolved_6dc78621(uint256 arg0, uint256 arg1, bool arg2) public pure {
        if (0x04 + (msg.data.length - 0x04) - 0x04 >= 0xa0) {
            require(arg2 == uint8(arg2));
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
        store_p = 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_p;
        emit Event_8be0079c(unresolved_8da5cb5b, 0);
    }
    
    /// @custom:selector    0x741a5a70
    /// @custom:signature   Unresolved_741a5a70() public view returns (uint256)
    function Unresolved_741a5a70() public view returns (uint256) {
        return store_q;
    }
    
    /// @custom:selector    0x80813aac
    /// @custom:signature   Unresolved_80813aac(uint256 arg0) public view
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_80813aac(uint256 arg0) public view {
        if (0x04 + (msg.data.length - 0x04) - 0x04 >= 0x20) {
            require(uint8(store_b / 0x010000), "Minting is not active");
            require(arg0 <= 0x06, "Max tokens is 6");
            if (store_j <= type(uint256).max - arg0) {
                require(store_j + arg0 <= maxMintingSupply, "TX would mint over the total");
                if (!(unresolved_a035b1fe & arg0 > type(uint256).max / unresolved_a035b1fe)) {
                    require(unresolved_a035b1fe * arg0 <= msg.value, "Over or underpaid");
                    if (0 < arg0 && store_j <= 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe) {
                        uint256 var_a = 0x20 + var_a;
                        require(msg.sender != 0, "ERC721: mint to the zero address");
                        if (unresolved_6352211e[store_j + 0x01].field_0.field_0 == 0) {
                            revert("ERC721: balance query for the zero address");
                        } else {
                            revert("ERC721: token already minted");
                        }
                    }
                }
            }
        }
        revert();
    }
    
    /// @custom:selector    0x91b7f5ed
    /// @custom:signature   Unresolved_91b7f5ed(uint256 arg0) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_91b7f5ed(uint256 arg0) public {
        require(0x04 + (msg.data.length - 0x04) - 0x04 >= 0x20);
        require(unresolved_8da5cb5b == msg.sender, "Ownable: caller is not the owner");
        unresolved_a035b1fe = arg0;
    }
    
    /// @custom:selector    0xa22cb465
    /// @custom:signature   Unresolved_a22cb465(address arg0, uint256 arg1) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_a22cb465(address arg0, uint256 arg1) public {
        require(0x04 + (msg.data.length - 0x04) - 0x04 >= 0x40);
        require(true);
        require(msg.sender != arg0, "ERC721: approve to caller");
        storage_map_i[msg.sender][arg0] = arg1 | 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00 & storage_map_i[msg.sender][arg0];
        emit Event_17307eab(msg.sender, arg0, arg1);
    }
    
    /// @custom:selector    0xa450381c
    /// @custom:signature   Unresolved_a450381c(uint256 arg0, uint256 arg1, bool arg2) public pure
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["bool", "uint8", "bytes1", "int8"]
    function Unresolved_a450381c(uint256 arg0, uint256 arg1, bool arg2) public pure {
        if (0x04 + (msg.data.length - 0x04) - 0x04 >= 0xa0) {
            require(arg2 == uint8(arg2));
        }
        revert();
    }
    
    /// @custom:selector    0xa475b5dd
    /// @custom:signature   Unresolved_a475b5dd() public
    function Unresolved_a475b5dd() public {
        require(unresolved_8da5cb5b == msg.sender, "Ownable: caller is not the owner");
        store_t = 0x01 | 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00 & store_t;
    }
    
    /// @custom:selector    0xb88d4fde
    /// @custom:signature   Unresolved_b88d4fde(address arg0) public pure
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_b88d4fde(address arg0) public pure {
        require(0x04 + (msg.data.length - 0x04) - 0x04 >= 0x80);
        require(true);
    }
    
    /// @custom:selector    0xb936b58d
    /// @custom:signature   Unresolved_b936b58d(address arg0) public view returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_b936b58d(address arg0) public view returns (uint256) {
        require(0x04 + (msg.data.length - 0x04) - 0x04 >= 0x20);
        require(true);
        return storage_map_u[arg0];
    }
    
    /// @custom:selector    0xc87b56dd
    /// @custom:signature   Unresolved_c87b56dd(uint256 arg0) public view
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_c87b56dd(uint256 arg0) public view {
        if (!msg.value && 0x04 + (msg.data.length - 0x04) - 0x04 >= 0x20) {
            require(unresolved_6352211e[arg0].field_0.field_0 != 0, "ERC721Metadata: URI query for nonexistent token");
            if ((store_n & 0x01) != (store_n / 0x02 < 0x20) && ((store_n & 0x01) != (store_n / 0x02 < 0x20) && (arg0 == 0 && 0 <= 0xffffffffffffffff))) {
                uint256 var_c = var_c + 0x20;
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
    
    /// @custom:selector    0xf2c4ce1e
    /// @custom:signature   Unresolved_f2c4ce1e(uint256 arg0) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_f2c4ce1e(uint256 arg0) public {
        require(0x04 + (msg.data.length - 0x04) - 0x04 >= 0x20);
        require(arg0 <= 0xffffffffffffffff);
        require(0x04 + arg0 + 0x1f < 0x04 + (msg.data.length - 0x04));
        if (msg.data[0x04 + arg0] <= 0xffffffffffffffff && !(var_a + ((msg.data[0x04 + arg0] + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) + 0x20 + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) > 0xffffffffffffffff | var_a + ((msg.data[0x04 + arg0] + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) + 0x20 + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < var_a)) {
            uint256 var_a = var_a + ((msg.data[0x04 + arg0] + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) + 0x20 + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
            require(0x04 + arg0 + 0x20 + msg.data[0x04 + arg0] <= 0x04 + (msg.data.length - 0x04));
            require(unresolved_8da5cb5b == msg.sender, "Ownable: caller is not the owner");
            if ((unresolved_081c8c44 & 0x01) != (unresolved_081c8c44 / 0x02 < 0x20)) {
                unresolved_081c8c44 = 0x01 + (var_f + var_f);
            }
        }
    }
    
    /// @custom:selector    0xf2fde38b
    /// @custom:signature   Unresolved_f2fde38b(address arg0) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_f2fde38b(address arg0) public {
        require(0x04 + (msg.data.length - 0x04) - 0x04 >= 0x20);
        require(true);
        require(unresolved_8da5cb5b == msg.sender, "Ownable: caller is not the owner");
        require(arg0 != 0, "Ownable: new owner is the zero address");
        store_p = arg0 | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_p;
        emit Event_8be0079c(unresolved_8da5cb5b, arg0);
    }
    
    /// @custom:selector    0x02ce5813
    /// @custom:signature   whitelistActive() public view returns (bool)
    function whitelistActive() public view returns (bool) {
        return uint8(store_b / 0x0100);
    }
    
    /// @custom:selector    0x9e1aa4da
    /// @custom:signature   whitelistMintedTotal() public view returns (uint256)
    function whitelistMintedTotal() public view returns (uint256) {
        return store_w;
    }
}
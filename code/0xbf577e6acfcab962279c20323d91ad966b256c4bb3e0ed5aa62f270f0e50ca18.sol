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
    string public unresolved_06fdde03; // storage slot: 0x00
    string public unresolved_95d89b41; // storage slot: 0x01
    address public unresolved_8da5cb5b; // storage slot: 0x07
    bytes32 store_g; // storage slot: 0x07
    
    mapping(uint256 => address) public unresolved_6352211e; // storage slot: 0x02
    mapping(address => bytes32) storage_map_e; // storage slot: 0x03
    mapping(uint256 => bytes32) storage_map_c; // storage slot: 0x04
    mapping(address => mapping(address => bytes32)) storage_map_d; // storage slot: 0x05
    mapping(uint256 => bytes32) storage_map_j; // storage slot: 0x06
    mapping(address => bytes32) storage_map_h; // storage slot: 0x09
    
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
        require(unresolved_6352211e[arg0].field_0.field_0 != 0, "ERC721: invalid token ID");
        return storage_map_c[arg0].field_0.field_0;
    }
    
    /// @custom:selector    0x095ea7b3
    /// @custom:signature   Unresolved_095ea7b3(address arg0, uint256 arg1) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_095ea7b3(address arg0, uint256 arg1) public {
        if (!msg.value && 0x04 + (msg.data.length - 0x04) - 0x04 >= 0x40) {
            require(unresolved_6352211e[arg1].field_0.field_0, "ERC721: invalid token ID");
            require(arg0 - unresolved_6352211e[arg1].field_0.field_0, "ERC721: approval to current owner");
            require(msg.sender != unresolved_6352211e[arg1].field_0.field_0, "ERC721: approve caller is not token owner or approved for all");
            require(storage_map_d[unresolved_6352211e[arg1].field_0.field_0.field_0][msg.sender].field_0, "ERC721: approve caller is not token owner or approved for all");
            storage_map_c[arg1] = arg0 | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & storage_map_c[arg1];
            require(unresolved_6352211e[arg1].field_0.field_0, "ERC721: invalid token ID");
            emit Event_8c5be1e5(unresolved_6352211e[arg1].field_0.field_0, arg0, arg1);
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
    
    /// @custom:selector    0x42842e0e
    /// @custom:signature   Unresolved_42842e0e(address arg0) public pure
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_42842e0e(address arg0) public pure {
        require(0x04 + (msg.data.length - 0x04) - 0x04 >= 0x60);
        require(true);
    }
    
    /// @custom:selector    0x6cef76b1
    /// @custom:signature   Unresolved_6cef76b1(uint256 arg0) public view
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_6cef76b1(uint256 arg0) public view {
        require(0x04 + (msg.data.length - 0x04) - 0x04 >= 0x80);
        require(arg0 <= 0xffffffffffffffff);
        require(0x04 + arg0 + 0x1f < 0x04 + (msg.data.length - 0x04));
        require(msg.data[0x04 + arg0] <= 0xffffffffffffffff);
        require(0x04 + arg0 + 0x20 + msg.data[0x04 + arg0] <= 0x04 + (msg.data.length - 0x04));
        require(0x04 + (msg.data.length - 0x04) - 0x24 >= 0x60);
        if (0x80 <= 0xffffffffffffffff && (!0x01 && (!0x02 | true && (0x28 <= 0x2a && 0x2a <= 0xffffffffffffffff)))) {
            uint256 var_d = var_d + 0x60;
            if (0 < var_f && (0x01 < var_f && (!0x02 | true && (0x28 <= 0x29 && 0x29 <= 0x01)))) {
                require(msg.sender == 0, "Strings: hex length insufficient");
            }
        }
    }
    
    /// @custom:selector    0x70a08231
    /// @custom:signature   Unresolved_70a08231(address arg0) public view returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_70a08231(address arg0) public view returns (uint256) {
        require(0x04 + (msg.data.length - 0x04) - 0x04 >= 0x20);
        require(true);
        require(arg0, "ERC721: address zero is not a valid owner");
        return storage_map_e[arg0];
    }
    
    /// @custom:selector    0x715018a6
    /// @custom:signature   Unresolved_715018a6() public
    function Unresolved_715018a6() public {
        require(unresolved_8da5cb5b == msg.sender, "Ownable: caller is not the owner");
        store_g = 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_g;
        emit Event_8be0079c(unresolved_8da5cb5b, 0);
    }
    
    /// @custom:selector    0x77788757
    /// @custom:signature   Unresolved_77788757(address arg0) public view returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_77788757(address arg0) public view returns (uint256) {
        require(0x04 + (msg.data.length - 0x04) - 0x04 >= 0x20);
        require(true);
        return storage_map_h[arg0];
    }
    
    /// @custom:selector    0xa22cb465
    /// @custom:signature   Unresolved_a22cb465(address arg0, uint256 arg1) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_a22cb465(address arg0, uint256 arg1) public {
        require(0x04 + (msg.data.length - 0x04) - 0x04 >= 0x40);
        require(true);
        require(msg.sender - arg0, "ERC721: approve to caller");
        storage_map_d[msg.sender][arg0] = arg1 | 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00 & storage_map_d[msg.sender][arg0];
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
    /// @custom:signature   Unresolved_c87b56dd(uint256 arg0) public view
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_c87b56dd(uint256 arg0) public view {
        if (!msg.value && 0x04 + (msg.data.length - 0x04) - 0x04 >= 0x20) {
            require(unresolved_6352211e[arg0].field_0.field_0 != 0, "ERC721: invalid token ID");
            if ((storage_map_j[arg0] & 0x01) - (storage_map_j[arg0] / 0x02 < 0x20) && ((storage_map_j[arg0] & 0x01) - (storage_map_j[arg0] / 0x02 < 0x20) && var_f <= 0)) {
                require(unresolved_6352211e[arg0].field_0.field_0 != 0, "ERC721: invalid token ID");
                if (0x80 <= 0xffffffffffffffff) {
                    uint256 var_c = var_c + 0xa0;
                }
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
        require(arg0, "Ownable: new owner is the zero address");
        store_g = arg0 | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_g;
        emit Event_8be0079c(unresolved_8da5cb5b, arg0);
    }
    
    /// @custom:selector    0x62b9c600
    /// @custom:signature   withdrawMintPayments() public
    function withdrawMintPayments() public {
        require(unresolved_8da5cb5b == msg.sender, "Ownable: caller is not the owner");
        payable(address(msg.sender)).transfer(address(this).balance);
        require(success);
    }
}
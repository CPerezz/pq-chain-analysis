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
    uint256 public unresolved_affed0e0; // storage slot: 0x00
    uint256 public unresolved_42cde4e8; // storage slot: 0x01
    bytes store_c; // storage slot: 0x03
    
    mapping(address => bytes32) storage_map_d; // storage slot: 0x02
    
    event Execution(address, uint256, bytes, address, uint256);
    event OwnersSet(uint256, address[]);
    
    /// @custom:selector    0xa0ab9653
    /// @custom:signature   Unresolved_a0ab9653(uint256 arg0, uint256 arg1, uint256 arg2, address arg3, uint256 arg4, uint256 arg5, address arg6, uint256 arg7) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    /// @param              arg5 ["uint256", "bytes32", "int256"]
    /// @param              arg6 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg7 ["uint256", "bytes32", "int256"]
    function Unresolved_a0ab9653(uint256 arg0, uint256 arg1, uint256 arg2, address arg3, uint256 arg4, uint256 arg5, address arg6, uint256 arg7) public {
        require(arg0 <= 0x0100000000);
        require(0x04 + arg0 + 0x20 <= 0x04 + (msg.data.length - 0x04));
        require(!(msg.data[0x04 + arg0] > 0x0100000000 | 0x20 + (0x04 + arg0) + msg.data[0x04 + arg0] * 0x20 > 0x04 + (msg.data.length - 0x04)));
        require(arg1 <= 0x0100000000);
        require(0x04 + arg1 + 0x20 <= 0x04 + (msg.data.length - 0x04));
        require(!(msg.data[0x04 + arg1] > 0x0100000000 | 0x20 + (0x04 + arg1) + msg.data[0x04 + arg1] * 0x20 > 0x04 + (msg.data.length - 0x04)));
        require(arg2 <= 0x0100000000);
        require(0x04 + arg2 + 0x20 <= 0x04 + (msg.data.length - 0x04));
        require(!(msg.data[0x04 + arg2] > 0x0100000000 | 0x20 + (0x04 + arg2) + msg.data[0x04 + arg2] * 0x20 > 0x04 + (msg.data.length - 0x04)));
        require(arg5 <= 0x0100000000);
        require(0x04 + arg5 + 0x20 <= 0x04 + (msg.data.length - 0x04));
        require(!(msg.data[0x04 + arg5] > 0x0100000000 | 0x20 + (0x04 + arg5) + msg.data[0x04 + arg5] > 0x04 + (msg.data.length - 0x04)));
        uint256 var_a = var_a + (0x20 + (0x1f + msg.data[0x04 + arg5]) / 0x20 * 0x20);
        uint256 var_c = msg.data[0x20 + (0x04 + arg5):0x20 + (0x04 + arg5) + msg.data[0x04 + arg5]];
        require(var_h >= unresolved_42cde4e8, "Signature threshold is not met");
        require(!arg6, "Executor must be Zero address or message sender");
        uint256 var_a = var_a + 0x0100;
        uint256 var_a = var_a + 0x0162;
        if (0 >= unresolved_42cde4e8) {
            unresolved_affed0e0 += 0x01;
            payable(address(arg3)).transfer(arg4);
            require(success, "Contract call to destination failed");
            if (!(0x1f & var_h)) {
                emit Execution(arg3, arg6, arg4, 0x20 + (0x20 + (0x20 + var_a)) - var_a, arg7, var_h);
            } else {
                emit Execution(arg3, arg6, arg4, 0x20 + (0x20 + (0x20 + var_a)) - var_a, arg7, var_h, ~(0x0100 ** (0x20 - (0x1f & var_h)) - 0x01) & var_aa);
            }
        } else {
            if (0 < var_h && (0 < var_h && 0 < var_h)) {
                uint256 var_a = 0x20 + var_a;
                address var_ae = ecrecover(keccak256(memory[0x20 + var_a:0x20 + var_a + var_h]), uint8(var_c), var_c, var_c);
                require(!memory[0x20], "recovered must not be duplicate and must be part of contract owners");
            }
        }
        revert("V,R,S arrays are not the same");
    }
    
    /// @custom:selector    0xaa5df9e2
    /// @custom:signature   Unresolved_aa5df9e2(uint256 arg0) public view returns (address)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_aa5df9e2(uint256 arg0) public view returns (address) {
        if (arg0 < store_c) {
            return store_c[arg0].field_0.field_0;
        }
    }
    
    /// @custom:selector    0xaffe39c1
    /// @custom:signature   Unresolved_affe39c1() public view returns (bytes memory)
    function Unresolved_affe39c1() public view returns (bytes memory) {
        return abi.encodePacked(0x20, var_f);
    }
    
    /// @custom:selector    0xf3182e85
    /// @custom:signature   Unresolved_f3182e85(uint256 arg0, uint256 arg1) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_f3182e85(uint256 arg0, uint256 arg1) public {
        require(arg1 <= 0x0100000000);
        require(0x04 + arg1 + 0x20 <= 0x04 + (msg.data.length - 0x04));
        require(!(msg.data[0x04 + arg1] > 0x0100000000 | 0x20 + (0x04 + arg1) + msg.data[0x04 + arg1] * 0x20 > 0x04 + (msg.data.length - 0x04)));
        uint256 var_a = var_a + (0x20 + 0x20 * msg.data[0x04 + arg1]);
        uint256 var_c = msg.data[0x20 + (0x04 + arg1):0x20 + (0x04 + arg1) + 0x20 * msg.data[0x04 + arg1]];
        require(address(this) == msg.sender, "Sender must be this contract");
        require(var_e > 0x14, "Invalid owners length or invalid range for threshold");
        require(var_e <= 0x14, "Invalid owners length or invalid range for threshold");
        if (0 >= store_c) {
            if (0 >= var_e) {
                store_c = var_e;
                unresolved_42cde4e8 = arg0;
                emit OwnersSet(unresolved_42cde4e8, 0x20 + (0x20 + var_a) - var_a, store_c);
            } else {
                if (0 < var_e) {
                    require(address(var_c) > 0, "Duplicate owners added");
                    if (0 < var_e) {
                        storage_map_d[address(var_c)] = 0x01 | 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00 & storage_map_d[address(var_c)];
                    }
                }
            }
        }
    }
}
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
    bytes32 store_a; // storage slot: 0x01
    bytes32 store_b; // storage slot: 0x02
    
    
    /// @custom:selector    0x843b1a09
    /// @custom:signature   spendNonce() public view returns (uint256)
    function spendNonce() public view returns (uint256) {
        return store_a;
    }
    
    /// @custom:selector    0x0924990c
    /// @custom:signature   Unresolved_0924990c(address arg0, uint256 arg1, address arg2, bool arg3, uint256 arg4, uint256 arg5, bool arg6, uint256 arg7, uint256 arg8) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg3 ["bool", "uint8", "bytes1", "int8"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    /// @param              arg5 ["uint256", "bytes32", "int256"]
    /// @param              arg6 ["bool", "uint8", "bytes1", "int8"]
    /// @param              arg7 ["uint256", "bytes32", "int256"]
    /// @param              arg8 ["uint256", "bytes32", "int256"]
    function Unresolved_0924990c(address arg0, uint256 arg1, address arg2, bool arg3, uint256 arg4, uint256 arg5, bool arg6, uint256 arg7, uint256 arg8) public {
        require(arg2.code.length);
        (bool success, bytes memory ret0) = address(arg2).Unresolved_70a08231{ value: 0 }(address(this)); // call
        require(success);
        require(ret0.length >= 0x20);
        require(var_d >= arg1, "6");
        require(arg0 != address(this), "2");
        if (0 >= 0x20) {
            uint256 var_c = var_c + 0x40;
            uint256 var_c = 0x20 + var_c;
            require(memory[(memory[0x40] - 0x20)]);
            uint256 var_c = 0x20 + var_c;
            require(!memory[(memory[0x40] - 0x20)], "5");
        }
    }
    
    /// @custom:selector    0x54fd4d50
    /// @custom:signature   Unresolved_54fd4d50() public view returns (uint256)
    function Unresolved_54fd4d50() public view returns (uint256) {
        return store_b;
    }
    
    /// @custom:selector    0x8a64e428
    /// @custom:signature   Unresolved_8a64e428(address arg0, uint256 arg1, uint256 arg2) public pure returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    function Unresolved_8a64e428(address arg0, uint256 arg1, uint256 arg2) public pure returns (uint256) {
        require(arg0 != address(this), "2");
        uint256 var_f = 0x14 + (0x20 + (0x14 + (0x20 + (0x20 + var_f))));
        return keccak256(memory[var_f:var_f + (var_i + var_f - var_f)]);
    }
    
    /// @custom:selector    0xb6ef7f65
    /// @custom:signature   Unresolved_b6ef7f65(address arg0, uint256 arg1, bool arg2, uint256 arg3, uint256 arg4, bool arg5, uint256 arg6, uint256 arg7) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["bool", "uint8", "bytes1", "int8"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    /// @param              arg5 ["bool", "uint8", "bytes1", "int8"]
    /// @param              arg6 ["uint256", "bytes32", "int256"]
    /// @param              arg7 ["uint256", "bytes32", "int256"]
    function Unresolved_b6ef7f65(address arg0, uint256 arg1, bool arg2, uint256 arg3, uint256 arg4, bool arg5, uint256 arg6, uint256 arg7) public {
        require(address(this).balance >= arg1, "3");
        require(arg0 != address(this), "2");
        if (0 >= 0x20) {
            uint256 var_f = var_f + 0x40;
            uint256 var_f = 0x20 + var_f;
            require(memory[(memory[0x40] - 0x20)]);
            uint256 var_f = 0x20 + var_f;
            require(!memory[(memory[0x40] - 0x20)], "5");
        }
    }
    
    /// @custom:selector    0xd4c4cf60
    /// @custom:signature   Unresolved_d4c4cf60(address arg0, uint256 arg1, address arg2, uint256 arg3) public pure returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    function Unresolved_d4c4cf60(address arg0, uint256 arg1, address arg2, uint256 arg3) public pure returns (uint256) {
        require(arg0 != address(this), "2");
        uint256 var_g = 0x14 + (0x20 + (0x14 + (0x14 + (0x20 + (0x20 + var_g)))));
        return keccak256(memory[var_g:var_g + (var_j + var_g - var_g)]);
    }
}
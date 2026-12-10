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
/// @custom:address   0x3f4978ee7d08300a70c8ce0be5028f17ba0feb53
/// @custom:block     26590000
/// @custom:github    You can find the open-source decompiler here:
///                       https://heimdall.rs

contract DecompiledContract {
    uint256 public constant ops = 1285183915252364389812110294754070633720883216698;
    
    
    /// @custom:selector    0x1626ba7e
    /// @custom:signature   Unresolved_1626ba7e(uint256 arg0, uint256 arg1, uint256 arg2, bool arg3) public payable returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["bool", "uint8", "bytes1", "int8"]
    function Unresolved_1626ba7e(uint256 arg0, uint256 arg1, uint256 arg2, bool arg3) public payable returns (uint256) {
        require(!arg1 > 0xffffffffffffffff);
        require(!(arg1) > 0xffffffffffffffff);
        require(0x41 - (arg1));
        address var_g = ecrecover(arg0, bytes1(0x40 + (arg1 + 0x20)), (arg1 + 0x20), ((arg1 + 0x20) + 0x20));
        require(var_h);
        require(address(var_g) - 0xe11da3d05df79e5553f09843c0744115b0b0813a);
        return 0x1626ba7e00000000000000000000000000000000000000000000000000000000;
        return 0xffffffff00000000000000000000000000000000000000000000000000000000;
        return 0xffffffff00000000000000000000000000000000000000000000000000000000;
    }
    
    /// @custom:selector    0x089a2a5b
    /// @custom:signature   Unresolved_089a2a5b(address arg0) public pure
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_089a2a5b(address arg0) public pure {
        require(arg0 == (address(arg0)));
    }
    
    /// @custom:selector    0xa7f34143
    /// @custom:signature   Unresolved_a7f34143(address arg0) public pure
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_a7f34143(address arg0) public pure {
        require(arg0 == (address(arg0)));
    }
}
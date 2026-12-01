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
    bytes32 store_c; // storage slot: 0x00
    uint256 public feep; // storage slot: 0x01
    
    event Event_8be0079c();
    
    /// @custom:selector    0x69fe0e2d
    /// @custom:signature   setFee(uint256 arg0) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function setFee(uint256 arg0) public {
        require(0x04 + (msg.data.length - 0x04) - 0x04 >= 0x20);
        require(unresolved_8da5cb5b == msg.sender, "Ownable: caller is not the owner");
        require(arg0 < 0x64, "bad-fee");
        feep = arg0;
    }
    
    /// @custom:selector    0x3074d407
    /// @custom:signature   Unresolved_3074d407(uint256 arg0, uint64 arg1, address arg2) public pure
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint64", "bytes8", "int64"]
    /// @param              arg2 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_3074d407(uint256 arg0, uint64 arg1, address arg2) public pure {
        if (0x04 + (msg.data.length - 0x04) - 0x04 >= 0xe0) {
            require(true);
            require(true);
        }
        revert();
    }
    
    /// @custom:selector    0x36c9e78d
    /// @custom:signature   Unresolved_36c9e78d(uint64 arg0, address arg1, uint256 arg2) public pure
    /// @param              arg0 ["uint64", "bytes8", "int64"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    function Unresolved_36c9e78d(uint64 arg0, address arg1, uint256 arg2) public pure {
        revert();
    }
    
    /// @custom:selector    0x4835df99
    /// @custom:signature   Unresolved_4835df99(uint256 arg0, uint64 arg1) public pure
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint64", "bytes8", "int64"]
    function Unresolved_4835df99(uint256 arg0, uint64 arg1) public pure {
        if (0x04 + (msg.data.length - 0x04) - 0x04 >= 0xc0) {
            require(true);
        }
        revert();
    }
    
    /// @custom:selector    0x715018a6
    /// @custom:signature   Unresolved_715018a6() public
    function Unresolved_715018a6() public {
        require(unresolved_8da5cb5b == msg.sender, "Ownable: caller is not the owner");
        store_c = 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_c;
        emit Event_8be0079c(unresolved_8da5cb5b, 0);
    }
    
    /// @custom:selector    0x912f6e36
    /// @custom:signature   Unresolved_912f6e36(uint256 arg0, uint64 arg1, uint256 arg2) public pure
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint64", "bytes8", "int64"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    function Unresolved_912f6e36(uint256 arg0, uint64 arg1, uint256 arg2) public pure {
        require(0x04 + (msg.data.length - 0x04) - 0x04 < 0xa0);
        revert();
    }
    
    /// @custom:selector    0xb58d6997
    /// @custom:signature   Unresolved_b58d6997(uint64 arg0, address arg1, uint256 arg2) public pure
    /// @param              arg0 ["uint64", "bytes8", "int64"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    function Unresolved_b58d6997(uint64 arg0, address arg1, uint256 arg2) public pure {
        revert();
    }
    
    /// @custom:selector    0xf2fde38b
    /// @custom:signature   Unresolved_f2fde38b(address arg0) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_f2fde38b(address arg0) public {
        require(0x04 + (msg.data.length - 0x04) - 0x04 >= 0x20);
        require(true);
        require(unresolved_8da5cb5b == msg.sender, "Ownable: caller is not the owner");
        require(arg0 != 0, "Ownable: new owner is the zero address");
        store_c = arg0 | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_c;
        emit Event_8be0079c(unresolved_8da5cb5b, arg0);
    }
    
    /// @custom:selector    0xf373bffc
    /// @custom:signature   Unresolved_f373bffc(uint256 arg0, uint64 arg1) public pure
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint64", "bytes8", "int64"]
    function Unresolved_f373bffc(uint256 arg0, uint64 arg1) public pure {
        if (0x04 + (msg.data.length - 0x04) - 0x04 >= 0x0100) {
            require(true);
        }
        revert();
    }
}
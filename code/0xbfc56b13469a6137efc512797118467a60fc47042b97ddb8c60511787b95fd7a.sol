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
    address public buyer; // storage slot: 0x00
    bytes32 store_b; // storage slot: 0x00
    address public seller; // storage slot: 0x01
    bytes32 store_d; // storage slot: 0x02
    
    event Claimed(address, bytes32);
    event Event_1aa10214();
    event Released(uint256);
    
    /// @custom:selector    0xe30e1f4d
    /// @custom:signature   claim(address arg0, bytes32 arg1, uint8 arg2, bytes32 arg3, bytes32 arg4) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["bool", "uint8", "bytes1", "int8"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    function claim(address arg0, bytes32 arg1, uint8 arg2, bytes32 arg3, bytes32 arg4) public {
        require(msg.sender == 0x75d802b5ce522e8baf2a41a7be0fb2f0d69b930a, "only the oracle can call this");
        require(buyer == 0, "escrow already claimed");
        uint256 var_b = 0x20 + var_b;
        address var_g = ecrecover(arg1, uint8(arg2), arg3, arg4);
        require(memory[(memory[0x40] - 0x20)]);
        require(address(var_g) == arg0, "invalid claim signature");
        store_b = arg0 | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_b;
        emit Claimed(buyer, arg1);
    }
    
    /// @custom:selector    0x1eb5ea2e
    /// @custom:signature   returnFunds() public
    function returnFunds() public {
        require(msg.sender != seller, "only seller or the oracle can call this");
        require(msg.sender == 0x75d802b5ce522e8baf2a41a7be0fb2f0d69b930a, "only seller or the oracle can call this");
        require(block.timestamp >= store_d, "escrow not yet expired");
        emit Event_1aa10214(address(this).balance);
        selfdestruct(seller);
    }
    
    /// @custom:selector    0x3197cbb6
    /// @custom:signature   Unresolved_3197cbb6() public view returns (uint256)
    function Unresolved_3197cbb6() public view returns (uint256) {
        return store_d;
    }
    
    /// @custom:selector    0x86d1a69f
    /// @custom:signature   Unresolved_86d1a69f() public
    function Unresolved_86d1a69f() public {
        require(buyer != 0, "escrow not yet claimed");
        require(msg.sender == 0x75d802b5ce522e8baf2a41a7be0fb2f0d69b930a, "only the oracle can call this");
        emit Released(address(this).balance);
        selfdestruct(buyer);
    }
}
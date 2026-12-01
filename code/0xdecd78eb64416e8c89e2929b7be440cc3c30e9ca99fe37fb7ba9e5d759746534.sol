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
    bytes32 store_c; // storage slot: 0x01
    address[] public unresolved_025e7c27; // storage slot: 0x03
    address public executor; // storage slot: 0x04
    
    
    /// @custom:selector    0x42cde4e8
    /// @custom:signature   Unresolved_42cde4e8() public view returns (uint256)
    function Unresolved_42cde4e8() public view returns (uint256) {
        return store_c;
    }
    
    /// @custom:selector    0xf12d394f
    /// @custom:signature   Unresolved_f12d394f(uint256 arg0, uint256 arg1, uint256 arg2, address arg3, uint256 arg4, uint256 arg5) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    /// @param              arg5 ["uint256", "bytes32", "int256"]
    function Unresolved_f12d394f(uint256 arg0, uint256 arg1, uint256 arg2, address arg3, uint256 arg4, uint256 arg5) public {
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
        require(msg.sender == executor, "no-permission");
        require(msg.data[0x04 + arg0] == store_c, "number-of-v");
        require(msg.data[0x04 + arg1] == store_c, "number-of-r");
        require(msg.data[0x04 + arg2] == store_c, "number-of-s");
        if (0 >= store_c) {
            unresolved_affed0e0 += 0x01;
            payable(address(arg3)).transfer(arg4);
            require(success);
        } else {
            if (0 < msg.data[0x04 + arg0] && (0 < msg.data[0x04 + arg1] && 0 < msg.data[0x04 + arg2])) {
                uint256 var_f = 0x20 + var_f;
                address var_p = ecrecover(keccak256(memory[0x20 + var_f:0x20 + var_f + var_l]), uint8(msg.data[0x20 + (0x04 + arg0)]), msg.data[0x20 + (0x04 + arg1)], msg.data[0x20 + (0x04 + arg2)]);
                require(!memory[0x20], "not-by-owner");
            }
        }
    }
}
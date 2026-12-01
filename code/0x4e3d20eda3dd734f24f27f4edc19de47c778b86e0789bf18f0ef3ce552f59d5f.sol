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
    uint256 public constant ep = 383729645941358223586800115189053225969362399496;
    uint256 public constant unresolved_8da5cb5b = 1029443623810611457139803457827425304265399719821;
    uint256 public constant unresolved_b0d691fe = 383729645941358223586800115189053225969362399496;
    
    
    /// @custom:selector    0x19822f7c
    /// @custom:signature   Unresolved_19822f7c(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3, uint256 arg4) public returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg8 ["uint256", "bytes32", "int256"]
    function Unresolved_19822f7c(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3, uint256 arg4) public returns (uint256) {
        require(0x04 + (msg.data.length - 0x04) - 0x04 >= 0x60);
        require(arg0 <= 0xffffffffffffffff);
        require(0x04 + (msg.data.length - 0x04) - (0x04 + arg0) >= 0x0120);
        require(msg.sender == 0x4337084d9e255ff0702461cf8895ce9e3b5ff108, "not ep");
        require(msg.data[0x0100 + (0x04 + arg0)] < msg.data.length - (0x04 + arg0) - 0x1f);
        require(msg.data[0x04 + arg0 + msg.data[0x0100 + (0x04 + arg0)]] <= 0xffffffffffffffff);
        require(0x04 + arg0 + msg.data[0x0100 + (0x04 + arg0)] + 0x20 <= msg.data.length - msg.data[0x04 + arg0 + msg.data[0x0100 + (0x04 + arg0)]]);
        require(msg.data[0x04 + arg0 + msg.data[0x0100 + (0x04 + arg0)]] == 0x41, "siglen");
        address var_g = ecrecover(arg1, uint8(msg.data[0x04 + arg0 + msg.data[0x0100 + (0x04 + arg0)] + 0x20 + 0x40]), msg.data[0x04 + arg0 + msg.data[0x0100 + (0x04 + arg0)] + 0x20], msg.data[0x04 + arg0 + msg.data[0x0100 + (0x04 + arg0)] + 0x20 + 0x20]);
        require(memory[0x20]);
        if (address(var_g) == 0xb451d93eb2d08c08cf75fc7add154d2e4347d78d) {
            if (arg2 > 0) {
                payable(address(msg.sender)).transfer(arg2);
                if (ret0.length != 0) {
                    uint256 var_b = var_b + (ret0.length + 0x3f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
                }
            }
            return 0;
        } else {
            return 0x01;
        }
    }
    
    /// @custom:selector    0xb61d27f6
    /// @custom:signature   Unresolved_b61d27f6(address arg0, uint256 arg1, uint256 arg2) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    function Unresolved_b61d27f6(address arg0, uint256 arg1, uint256 arg2) public {
        if (!msg.value && 0x04 + (msg.data.length - 0x04) - 0x04 >= 0x60) {
            require(arg2 <= 0xffffffffffffffff);
            require(0x04 + arg2 + 0x1f < 0x04 + (msg.data.length - 0x04));
            require(msg.data[0x04 + arg2] <= 0xffffffffffffffff);
            require(0x04 + arg2 + 0x20 + msg.data[0x04 + arg2] <= 0x04 + (msg.data.length - 0x04));
            require(msg.sender == 0x4337084d9e255ff0702461cf8895ce9e3b5ff108, "nauth");
            payable(address(arg0)).transfer(arg1);
            if (ret0.length != 0) {
                uint256 var_a = var_a + (ret0.length + 0x3f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
            }
            require(success);
        }
        revert();
    }
}
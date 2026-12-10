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
    error CustomError_00000000();
    
    /// @custom:selector    0x01ffc9a7
    /// @custom:signature   Unresolved_01ffc9a7(uint32 arg0) public pure returns (bool)
    /// @param              arg0 ["uint32", "bytes4", "int32"]
    function Unresolved_01ffc9a7(uint32 arg0) public pure returns (bool) {
        require(0x04 + (msg.data.length - 0x04) - 0x04 >= 0x20);
        require(arg0 == (arg0 & 0xffffffff00000000000000000000000000000000000000000000000000000000));
        if ((0xffffffff00000000000000000000000000000000000000000000000000000000 & arg0) == 0x150b7a0200000000000000000000000000000000000000000000000000000000) {
            return (0xffffffff00000000000000000000000000000000000000000000000000000000 & arg0) == 0x150b7a0200000000000000000000000000000000000000000000000000000000;
        } else {
            return (0xffffffff00000000000000000000000000000000000000000000000000000000 & arg0) == 0x01ffc9a700000000000000000000000000000000000000000000000000000000;
        }
    }
    
    /// @custom:selector    0x150b7a02
    /// @custom:signature   Unresolved_150b7a02(address arg0) public pure
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_150b7a02(address arg0) public pure {
        require(0x04 + (msg.data.length - 0x04) - 0x04 >= 0x80);
        require(true);
    }
    
    /// @custom:selector    0x1626ba7e
    /// @custom:signature   Unresolved_1626ba7e(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3) public returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    function Unresolved_1626ba7e(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3) public returns (uint256) {
        require(0x04 + (msg.data.length - 0x04) - 0x04 >= 0x40);
        require(arg1 <= 0xffffffffffffffff);
        require(0x04 + arg1 + 0x1f < 0x04 + (msg.data.length - 0x04));
        require(msg.data[0x04 + arg1] <= 0xffffffffffffffff);
        require(0x04 + arg1 + 0x20 + msg.data[0x04 + arg1] <= 0x04 + (msg.data.length - 0x04));
        if (msg.data[0x04 + arg1] == 0x41) {
            require(0 <= 0x20);
            require(0x20 <= msg.data[0x04 + arg1]);
            require(0x20 <= 0x40);
            require(0x40 <= msg.data[0x04 + arg1]);
            if (0x40 < msg.data[0x04 + arg1]) {
                if (uint8(msg.data[0x40 + (0x04 + arg1 + 0x20)] >> 0xf8 << 0xf8 >> 0xf8) >= 0x1b) {
                    address var_g = ecrecover(arg0, uint8(msg.data[0x40 + (0x04 + arg1 + 0x20)] >> 0xf8 << 0xf8 >> 0xf8), msg.data[0x04 + arg1 + 0x20], msg.data[0x04 + arg1 + 0x20 + 0x20]);
                    require(memory[0x20]);
                    if (address(var_g) - address(this)) {
                        return 0xffffffff00000000000000000000000000000000000000000000000000000000;
                    } else {
                        return 0x1626ba7e00000000000000000000000000000000000000000000000000000000;
                    }
                } else {
                    if (uint8(msg.data[0x40 + (0x04 + arg1 + 0x20)] >> 0xf8 << 0xf8 >> 0xf8) + 0x1b <= 0xff) {
                        address var_g = ecrecover(arg0, uint8(uint8(msg.data[0x40 + (0x04 + arg1 + 0x20)] >> 0xf8 << 0xf8 >> 0xf8) + 0x1b), msg.data[0x04 + arg1 + 0x20], msg.data[0x04 + arg1 + 0x20 + 0x20]);
                        require(memory[0x20]);
                        if (address(var_g) - address(this)) {
                            return 0xffffffff00000000000000000000000000000000000000000000000000000000;
                        } else {
                            return 0x1626ba7e00000000000000000000000000000000000000000000000000000000;
                        }
                    }
                }
            }
        } else {
            return 0xffffffff00000000000000000000000000000000000000000000000000000000;
        }
    }
    
    /// @custom:selector    0x34fcd5be
    /// @custom:signature   Unresolved_34fcd5be(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    function Unresolved_34fcd5be(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3) public payable {
        require(0x04 + (msg.data.length - 0x04) - 0x04 >= 0x20);
        require(arg0 <= 0xffffffffffffffff);
        require(0x04 + arg0 + 0x1f < 0x04 + (msg.data.length - 0x04));
        require(msg.data[0x04 + arg0] <= 0xffffffffffffffff);
        require(0x04 + arg0 + 0x20 + msg.data[0x04 + arg0] * 0x20 <= 0x04 + (msg.data.length - 0x04));
        require(msg.sender == address(this), "not self");
        require(msg.data[0x04 + arg0], CustomError_c2e5347d());
        require(msg.data[0x04 + arg0] <= 0x14, CustomError_3999d3be());
        if (0 < msg.data[0x04 + arg0] && 0 < msg.data[0x04 + arg0]) {
            require(msg.data[0x04 + arg0 + 0x20] < msg.data.length - (0x04 + arg0 + 0x20) - 0x5f);
            require(0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20] + 0x20 - (0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20]) >= 0x20);
            require(msg.data[0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20]] == address(msg.data[0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20]]));
            require(address(msg.data[0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20]]) - address(this), CustomError_fd802476());
            require(0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20] + 0x20 - (0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20]) >= 0x20);
            require(msg.data[0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20]] == address(msg.data[0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20]]));
            require(msg.data[0x40 + (0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20])] < msg.data.length - (0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20]) - 0x1f);
            require(msg.data[0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20] + msg.data[0x40 + (0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20])]] <= 0xffffffffffffffff);
            require(0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20] + msg.data[0x40 + (0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20])] + 0x20 <= msg.data.length - msg.data[0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20] + msg.data[0x40 + (0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20])]]);
            uint256 var_b = msg.data[0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20] + msg.data[0x40 + (0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20])] + 0x20:0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20] + msg.data[0x40 + (0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20])] + 0x20 + msg.data[0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20] + msg.data[0x40 + (0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20])]]];
            payable(address(address(msg.data[0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20]]))).transfer(msg.data[0x20 + (0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20])]);
            if (ret0.length != 0) {
                uint256 var_a = var_a + (ret0.length + 0x3f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
            }
            revert CustomError_5c0dee5d();
        }
    }
    
    /// @custom:selector    0xbc197c81
    /// @custom:signature   Unresolved_bc197c81(address arg0) public pure
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_bc197c81(address arg0) public pure {
        require(0x04 + (msg.data.length - 0x04) - 0x04 >= 0xa0);
        require(true);
    }
    
    /// @custom:selector    0xf23a6e61
    /// @custom:signature   Unresolved_f23a6e61(address arg0) public pure
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_f23a6e61(address arg0) public pure {
        require(0x04 + (msg.data.length - 0x04) - 0x04 >= 0xa0);
        require(true);
    }
}
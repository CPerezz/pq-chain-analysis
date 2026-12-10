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
    uint256 public constant unresolved_b0d691fe = 150797238586684342137401109178576904242;
    
    error NotEntryPoint();
    event Executed(uint256);
    
    /// @custom:selector    0x19822f7c
    /// @custom:signature   Unresolved_19822f7c(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3, uint256 arg4) public payable returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg8 ["uint256", "bytes32", "int256"]
    function Unresolved_19822f7c(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3, uint256 arg4) public payable returns (uint256) {
        require(arg0 <= 0xffffffffffffffff);
        require(0x71727de22e5e9d8baf0edac6f37da032 == msg.sender, CustomError_d663742a());
        require(0x04 + arg0 + 0x20 - (0x04 + arg0) >= 0x20);
        require(msg.data[0x04 + arg0] == address(msg.data[0x04 + arg0]));
        if (address(msg.data[0x04 + arg0]) == address(this)) {
            require(msg.data[0x04 + arg0 + 0x0100] < msg.data.length - (0x04 + arg0) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe1);
            require(msg.data[0x04 + arg0 + msg.data[0x04 + arg0 + 0x0100]] <= 0xffffffffffffffff);
            require(0x20 + (0x04 + arg0 + msg.data[0x04 + arg0 + 0x0100]) <= msg.data.length - msg.data[0x04 + arg0 + msg.data[0x04 + arg0 + 0x0100]]);
            if (msg.data[0x20 + (0x04 + arg0 + msg.data[0x04 + arg0 + 0x0100]) + 0x40] >= 0x1b) {
                uint256 var_d = var_d + 0x20;
                require(memory[0x20]);
                return 0;
            } else {
                if (0x1b + uint8(msg.data[0x20 + (0x04 + arg0 + msg.data[0x04 + arg0 + 0x0100]) + 0x40]) <= 0xff) {
                    uint256 var_d = var_d + 0x20;
                    revert();
                }
            }
        } else {
            if (arg2) {
                payable(address(msg.sender)).transfer(arg2);
                require(success, CustomError_5c0dee5d());
            }
            return 0x01;
        }
    }
    
    /// @custom:selector    0x34fcd5be
    /// @custom:signature   Unresolved_34fcd5be(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3) public payable returns (bytes memory)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    function Unresolved_34fcd5be(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3) public payable returns (bytes memory) {
        require(arg0 <= 0xffffffffffffffff);
        require(msg.data.length > 0x04 + arg0 + 0x1f);
        require(msg.data[0x04 + arg0] <= 0xffffffffffffffff);
        require(0x71727de22e5e9d8baf0edac6f37da032 == msg.sender, CustomError_d663742a());
        if (msg.data[0x04 + arg0] <= 0xffffffffffffffff) {
            if (0 >= msg.data[0x04 + arg0]) {
                emit Executed(msg.data[0x04 + arg0]);
                return abi.encodePacked(0x20, var_e);
            } else {
                if (0 < msg.data[0x04 + arg0]) {
                    require(msg.data[0x20 + (0x04 + arg0)] < msg.data.length - (0x20 + (0x04 + arg0)) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffa1);
                    require(msg.data[0x20 + (0x04 + arg0)] + (0x20 + (0x04 + arg0)) + 0x20 - (msg.data[0x20 + (0x04 + arg0)] + (0x20 + (0x04 + arg0))) >= 0x20);
                    require(msg.data[msg.data[0x20 + (0x04 + arg0)] + (0x20 + (0x04 + arg0))] == address(msg.data[msg.data[0x20 + (0x04 + arg0)] + (0x20 + (0x04 + arg0))]));
                    require(address(msg.data[msg.data[0x20 + (0x04 + arg0)] + (0x20 + (0x04 + arg0))]), CustomError_82d5d76a());
                    if (0 < msg.data[0x04 + arg0]) {
                        require(msg.data[0x20 + (0x04 + arg0)] < msg.data.length - (0x20 + (0x04 + arg0)) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffa1);
                        require(msg.data[0x20 + (0x04 + arg0)] + (0x20 + (0x04 + arg0)) + 0x20 - (msg.data[0x20 + (0x04 + arg0)] + (0x20 + (0x04 + arg0))) >= 0x20);
                        require(msg.data[msg.data[0x20 + (0x04 + arg0)] + (0x20 + (0x04 + arg0))] == address(msg.data[msg.data[0x20 + (0x04 + arg0)] + (0x20 + (0x04 + arg0))]));
                        if (0 < msg.data[0x04 + arg0]) {
                            require(msg.data[0x20 + (0x04 + arg0)] < msg.data.length - (0x20 + (0x04 + arg0)) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffa1);
                            if (0 < msg.data[0x04 + arg0]) {
                                require(msg.data[0x20 + (0x04 + arg0)] < msg.data.length - (0x20 + (0x04 + arg0)) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffa1);
                                require(msg.data[msg.data[0x20 + (0x04 + arg0)] + (0x20 + (0x04 + arg0)) + 0x40] < msg.data.length - (msg.data[0x20 + (0x04 + arg0)] + (0x20 + (0x04 + arg0))) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe1);
                                require(msg.data[msg.data[0x20 + (0x04 + arg0)] + (0x20 + (0x04 + arg0)) + msg.data[msg.data[0x20 + (0x04 + arg0)] + (0x20 + (0x04 + arg0)) + 0x40]] <= 0xffffffffffffffff);
                                require(0x20 + (msg.data[0x20 + (0x04 + arg0)] + (0x20 + (0x04 + arg0)) + msg.data[msg.data[0x20 + (0x04 + arg0)] + (0x20 + (0x04 + arg0)) + 0x40]) <= msg.data.length - msg.data[msg.data[0x20 + (0x04 + arg0)] + (0x20 + (0x04 + arg0)) + msg.data[msg.data[0x20 + (0x04 + arg0)] + (0x20 + (0x04 + arg0)) + 0x40]]);
                                uint256 var_e = msg.data[0x20 + (msg.data[0x20 + (0x04 + arg0)] + (0x20 + (0x04 + arg0)) + msg.data[msg.data[0x20 + (0x04 + arg0)] + (0x20 + (0x04 + arg0)) + 0x40]):0x20 + (msg.data[0x20 + (0x04 + arg0)] + (0x20 + (0x04 + arg0)) + msg.data[msg.data[0x20 + (0x04 + arg0)] + (0x20 + (0x04 + arg0)) + 0x40]) + msg.data[msg.data[0x20 + (0x04 + arg0)] + (0x20 + (0x04 + arg0)) + msg.data[msg.data[0x20 + (0x04 + arg0)] + (0x20 + (0x04 + arg0)) + 0x40]]];
                                payable(address(address(msg.data[msg.data[0x20 + (0x04 + arg0)] + (0x20 + (0x04 + arg0))]))).transfer(msg.data[0x20 + (msg.data[0x20 + (0x04 + arg0)] + (0x20 + (0x04 + arg0)))]);
                                require(ret0.length == 0, CustomError_5c0dee5d());
                                require(success, CustomError_5c0dee5d());
                            }
                        }
                    }
                }
            }
        }
    }
}
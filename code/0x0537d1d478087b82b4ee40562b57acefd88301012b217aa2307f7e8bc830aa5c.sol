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
    
    error CustomError_00000000();
    event Swept(address, address, uint256, uint256);
    
    /// @custom:selector    0x3f707e6b
    /// @custom:signature   Unresolved_3f707e6b(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    function Unresolved_3f707e6b(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3) public payable {
        require(arg0 <= 0xffffffffffffffff);
        require(msg.data.length > 0x04 + arg0 + 0x1f);
        require(msg.data[0x04 + arg0] <= 0xffffffffffffffff);
        require(address(this) == msg.sender, "Not authorized");
        if (0 < msg.data[0x04 + arg0] && 0 < msg.data[0x04 + arg0]) {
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
                    payable(address(address(msg.data[msg.data[0x20 + (0x04 + arg0)] + (0x20 + (0x04 + arg0))]))).transfer(msg.data[0x20 + (msg.data[0x20 + (0x04 + arg0)] + (0x20 + (0x04 + arg0)))]);
                    revert("Call reverted");
                }
            }
        }
    }
    
    /// @custom:selector    0xd96b6eb2
    /// @custom:signature   Unresolved_d96b6eb2(address arg0, uint256 arg1) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_d96b6eb2(address arg0, uint256 arg1) public {
        require(true);
        require(arg1 <= 0xffffffffffffffff);
        require(msg.data.length > 0x04 + arg1 + 0x1f);
        require(msg.data[0x04 + arg1] <= 0xffffffffffffffff);
        uint256 var_d = 0x34 + (0x20 + var_d);
        if (var_k <= 0x7fffffffffffffffffffffffffffffff5d576e7357a4501ddfe92f46681b20a0) {
            require(memory[0x20]);
        } else {
            if (0x03 <= 0x03) {
                if (0x03 <= 0x03) {
                    if (0x03 <= 0x03) {
                        require(0x03 > 0x03, CustomError_d78bce0c());
                        revert CustomError_fce698f7();
                    }
                    revert CustomError_f645eedf();
                }
                require(address(this) == 0, "Invalid signature");
                if (0x01 <= unresolved_affed0e0 + 0x01) {
                    unresolved_affed0e0 += 0x01;
                    if (address(this).balance) {
                        payable(address(arg0)).transfer(address(this).balance);
                        require(success, "ETH transfer failed");
                    }
                    emit Swept(address(this), arg0, address(this).balance, unresolved_affed0e0);
                }
            }
        }
    }
}
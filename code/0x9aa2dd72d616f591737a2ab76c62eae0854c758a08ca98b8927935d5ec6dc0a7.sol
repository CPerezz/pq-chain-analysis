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
    address store_d; // storage slot: 0x00
    address store_a; // storage slot: 0x01
    address store_b; // storage slot: 0x02
    address store_c; // storage slot: 0x03
    
    event Event_d65de0d4();
    event Event_f9e3c901();
    event WithdrawErc20(uint256, address);
    
    /// @custom:selector    0x3745c653
    /// @custom:signature   Unresolved_3745c653(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    function Unresolved_3745c653(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3) public payable {
        require(arg3 <= 0x0100000000);
        require(0x04 + arg3 + 0x20 <= 0x04 + (msg.data.length - 0x04));
        require(!(msg.data[0x04 + arg3] > 0x0100000000 | 0x20 + (0x04 + arg3) + msg.data[0x04 + arg3] > 0x04 + (msg.data.length - 0x04)));
        uint256 var_a = var_a + (0x20 + (0x1f + msg.data[0x04 + arg3]) / 0x20 * 0x20);
        if (0 <= 0x01) {
            uint256 var_a = 0x20 + (0x20 + (0x20 + (0x14 + (0x01 + (0x20 + var_a)))));
            require(var_l == 0x41, "ECDSA: invalid signature length");
            require(var_n <= 0x7fffffffffffffffffffffffffffffff5d576e7357a4501ddfe92f46681b20a0, "ECDSA: invalid signature 's' value");
            require(uint8(var_o) == 0x1b, "ECDSA: invalid signature 'v' value");
            uint256 var_a = 0x20 + var_a;
            address var_v = ecrecover(keccak256(memory[0x20 + var_a:0x20 + var_a + var_l]), uint8(var_o), var_t, var_n);
            require(memory[0x20]);
            require(address(var_v) != 0, "ECDSA: invalid signature");
            require(address(var_v) == store_a, "Signature validation failed.");
            require(block.timestamp < arg2, "Deadline expired.");
            require(store_b.code.length);
            (bool success, bytes memory ret0) = address(store_b).Unresolved_23b872dd{ value: 0 }(msg.sender, address(this), arg0, var_z); // call
            require(success);
            require(ret0.length >= 0x20);
            require(var_l, "USDC transferFrom failed.");
            require(store_c.code.length);
            (bool success, bytes memory ret0) = address(store_c).Unresolved_a9059cbb{ value: 0 }(msg.sender, arg1, arg0); // call
            require(success);
            require(ret0.length >= 0x20);
            require(var_l, "aDAI transfer failed.");
            emit Event_f9e3c901(msg.sender, arg0, arg1);
        }
    }
    
    /// @custom:selector    0xe2e8ef1f
    /// @custom:signature   Unresolved_e2e8ef1f(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    function Unresolved_e2e8ef1f(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3) public payable {
        require(arg3 <= 0x0100000000);
        require(0x04 + arg3 + 0x20 <= 0x04 + (msg.data.length - 0x04));
        require(!(msg.data[0x04 + arg3] > 0x0100000000 | 0x20 + (0x04 + arg3) + msg.data[0x04 + arg3] > 0x04 + (msg.data.length - 0x04)));
        uint256 var_a = var_a + (0x20 + (0x1f + msg.data[0x04 + arg3]) / 0x20 * 0x20);
        if (0x01 <= 0x01) {
            uint256 var_a = 0x20 + (0x20 + (0x20 + (0x14 + (0x01 + (0x20 + var_a)))));
            require(var_l == 0x41, "ECDSA: invalid signature length");
            require(var_n <= 0x7fffffffffffffffffffffffffffffff5d576e7357a4501ddfe92f46681b20a0, "ECDSA: invalid signature 's' value");
            require(uint8(var_o) == 0x1b, "ECDSA: invalid signature 'v' value");
            uint256 var_a = 0x20 + var_a;
            address var_v = ecrecover(keccak256(memory[0x20 + var_a:0x20 + var_a + var_l]), uint8(var_o), var_t, var_n);
            require(memory[0x20]);
            require(address(var_v) != 0, "ECDSA: invalid signature");
            require(address(var_v) == store_a, "Signature validation failed.");
            require(block.timestamp < arg2, "Deadline expired.");
            require(store_c.code.length);
            (bool success, bytes memory ret0) = address(store_c).Unresolved_23b872dd{ value: 0 }(msg.sender, address(this), arg0, var_z); // call
            require(success);
            require(ret0.length >= 0x20);
            require(var_l, "aDAI transferFrom failed.");
            require(store_b.code.length);
            (bool success, bytes memory ret0) = address(store_b).Unresolved_a9059cbb{ value: 0 }(msg.sender, arg1, arg0); // call
            require(success);
            require(ret0.length >= 0x20);
            require(var_l, "USDC transfer failed.");
            emit Event_d65de0d4(msg.sender, arg0, arg1);
        }
    }
    
    /// @custom:selector    0xbd1f4b52
    /// @custom:signature   withdrawErc20(address arg0, uint256 arg1) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function withdrawErc20(address arg0, uint256 arg1) public payable {
        require(msg.sender == store_d, "withdrawERC20 permission denied.");
        require(arg0.code.length);
        (bool success, bytes memory ret0) = address(arg0).Unresolved_a9059cbb{ value: 0 }(msg.sender); // call
        require(success);
        require(ret0.length >= 0x20);
        require(var_e, "ERC20 transfer failed.");
        emit WithdrawErc20(arg1, arg0);
    }
}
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
    
    error CustomError_00000000();
    event Executed(address, uint256, bytes);
    
    /// @custom:selector    0x18dfb3c7
    /// @custom:signature   Unresolved_18dfb3c7(uint256 arg0, uint256 arg1) public pure
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_18dfb3c7(uint256 arg0, uint256 arg1) public pure {
        require(arg0 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg0] <= 0xffffffffffffffff);
        require(arg1 <= 0xffffffffffffffff);
    }
    
    /// @custom:selector    0x19822f7c
    /// @custom:signature   Unresolved_19822f7c(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3) public returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg8 ["uint256", "bytes32", "int256"]
    function Unresolved_19822f7c(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3) public returns (uint256) {
        require(arg0 <= 0xffffffffffffffff);
        require(0x71727de22e5e9d8baf0edac6f37da032 == msg.sender, "account: not from EntryPoint");
        require(msg.data[0x04 + arg0 + 0x0100] < msg.data.length - (0x04 + arg0) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe1);
        require(msg.data[0x04 + arg0 + msg.data[0x04 + arg0 + 0x0100]] <= 0xffffffffffffffff);
        require(0x20 + (0x04 + arg0 + msg.data[0x04 + arg0 + 0x0100]) <= msg.data.length - msg.data[0x04 + arg0 + msg.data[0x04 + arg0 + 0x0100]]);
        if (var_g <= 0x7fffffffffffffffffffffffffffffff5d576e7357a4501ddfe92f46681b20a0) {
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
                if (address(this) == 0) {
                    return 0;
                } else {
                    if (arg2) {
                        payable(address(msg.sender)).transfer(arg2);
                    }
                    return 0x01;
                }
            }
        }
    }
    
    /// @custom:selector    0x47e1da2a
    /// @custom:signature   Unresolved_47e1da2a(uint256 arg0, uint256 arg1) public pure
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_47e1da2a(uint256 arg0, uint256 arg1) public pure {
        require(arg0 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg0] <= 0xffffffffffffffff);
        require(arg1 <= 0xffffffffffffffff);
    }
    
    /// @custom:selector    0x4a58db19
    /// @custom:signature   Unresolved_4a58db19() public payable
    function Unresolved_4a58db19() public payable {
        require(address(0x71727de22e5e9d8baf0edac6f37da032).code.length);
        (bool success, bytes memory ret0) = address(0x71727de22e5e9d8baf0edac6f37da032).Unresolved_b760faf9{ value: msg.value }(address(this)); // call
        require(success);
    }
    
    /// @custom:selector    0x4d44560d
    /// @custom:signature   Unresolved_4d44560d(address arg0, uint256 arg1) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_4d44560d(address arg0, uint256 arg1) public {
        require(true);
        require(address(this) == msg.sender, "only self");
        require(address(0x71727de22e5e9d8baf0edac6f37da032).code.length);
        (bool success, bytes memory ret0) = address(0x71727de22e5e9d8baf0edac6f37da032).Unresolved_205c2878(arg0); // call
        require(success);
    }
    
    /// @custom:selector    0xb61d27f6
    /// @custom:signature   Unresolved_b61d27f6(address arg0, uint256 arg1, uint256 arg2) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    function Unresolved_b61d27f6(address arg0, uint256 arg1, uint256 arg2) public {
        require(true);
        require(arg2 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg2] <= 0xffffffffffffffff);
        require(0x71727de22e5e9d8baf0edac6f37da032 == msg.sender, "not EntryPoint or self");
        require(0x71727de22e5e9d8baf0edac6f37da032 == msg.sender, "not EntryPoint or self");
        payable(address(arg0)).transfer(arg1);
        require(success);
        emit Executed(arg0, arg1, 0x40, msg.data[0x04 + arg2]);
    }
    
    /// @custom:selector    0xc399ec88
    /// @custom:signature   Unresolved_c399ec88() public returns (uint256)
    function Unresolved_c399ec88() public returns (uint256) {
        (bool success, bytes memory ret0) = address(0x71727de22e5e9d8baf0edac6f37da032).Unresolved_70a08231(address(this)); // staticcall
        require(success);
        uint256 var_c = var_c + (ret0.length + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
        require(var_c + ret0.length - var_c >= 0x20);
        return var_e;
    }
    
    /// @custom:selector    0xd087d288
    /// @custom:signature   Unresolved_d087d288() public returns (uint256)
    function Unresolved_d087d288() public returns (uint256) {
        (bool success, bytes memory ret0) = address(0x71727de22e5e9d8baf0edac6f37da032).Unresolved_35567e1a(address(this)); // staticcall
        require(success);
        uint256 var_d = var_d + (ret0.length + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
        require(var_d + ret0.length - var_d >= 0x20);
        return var_f;
    }
}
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
    uint256 public constant getRequired = 2;
    uint256 public constant MAX_OWNER_COUNT = 9;
    
    bytes store_a; // storage slot: 0x00
    bytes public unresolved_6f94a721; // storage slot: 0x01
    address store_c; // storage slot: 0x02
    address store_d; // storage slot: 0x04
    bytes32 store_e; // storage slot: 0x05
    
    
    /// @custom:selector    0x01173672
    /// @custom:signature   Unresolved_01173672(address arg0) public pure
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_01173672(address arg0) public pure {
        require(0x04 + (msg.data.length - 0x04) - 0x04 >= 0xc0);
        require(true);
    }
    
    /// @custom:selector    0x3bc33417
    /// @custom:signature   Unresolved_3bc33417(address arg0, uint256 arg1, uint256 arg2, uint256 arg3, uint256 arg4) public pure
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    function Unresolved_3bc33417(address arg0, uint256 arg1, uint256 arg2, uint256 arg3, uint256 arg4) public pure {
        if (!msg.value && 0x04 + (msg.data.length - 0x04) - 0x04 >= 0xc0) {
            require(arg2 <= 0xffffffffffffffff);
            require(0x04 + arg2 + 0x1f < 0x04 + (msg.data.length - 0x04));
            require(msg.data[0x04 + arg2] <= 0xffffffffffffffff);
            require(0x04 + arg2 + 0x20 + msg.data[0x04 + arg2] * 0x20 <= 0x04 + (msg.data.length - 0x04));
            require(arg3 <= 0xffffffffffffffff);
            require(0x04 + arg3 + 0x1f < 0x04 + (msg.data.length - 0x04));
            require(msg.data[0x04 + arg3] <= 0xffffffffffffffff);
            require(0x04 + arg3 + 0x20 + msg.data[0x04 + arg3] * 0x20 <= 0x04 + (msg.data.length - 0x04));
            require(arg4 <= 0xffffffffffffffff);
        }
        revert();
    }
    
    /// @custom:selector    0x48389f47
    /// @custom:signature   Unresolved_48389f47(uint256 arg0, uint256 arg1, address arg2, uint256 arg3, uint256 arg4, uint256 arg5) public pure
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    /// @param              arg5 ["uint256", "bytes32", "int256"]
    function Unresolved_48389f47(uint256 arg0, uint256 arg1, address arg2, uint256 arg3, uint256 arg4, uint256 arg5) public pure {
        require(0x04 + (msg.data.length - 0x04) - 0x04 >= 0xc0);
        require(arg0 <= 0xffffffffffffffff);
        require(0x04 + arg0 + 0x1f < 0x04 + (msg.data.length - 0x04));
        if (msg.data[0x04 + arg0] <= 0xffffffffffffffff && !(var_a + ((msg.data[0x04 + arg0] + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) + 0x20 + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) > 0xffffffffffffffff | var_a + ((msg.data[0x04 + arg0] + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) + 0x20 + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < var_a)) {
            if (0x04 + arg0 + 0x20 + msg.data[0x04 + arg0] <= 0x04 + (msg.data.length - 0x04)) {
                require(true);
                require(arg3 <= 0xffffffffffffffff);
                require(0x04 + arg3 + 0x1f < 0x04 + (msg.data.length - 0x04));
                require(msg.data[0x04 + arg3] <= 0xffffffffffffffff);
                require(0x04 + arg3 + 0x20 + msg.data[0x04 + arg3] * 0x20 <= 0x04 + (msg.data.length - 0x04));
                require(arg4 <= 0xffffffffffffffff);
                require(0x04 + arg4 + 0x1f < 0x04 + (msg.data.length - 0x04));
                require(msg.data[0x04 + arg4] <= 0xffffffffffffffff);
                require(0x04 + arg4 + 0x20 + msg.data[0x04 + arg4] * 0x20 <= 0x04 + (msg.data.length - 0x04));
                require(arg5 <= 0xffffffffffffffff);
            }
            revert();
        }
    }
    
    /// @custom:selector    0x85b2566a
    /// @custom:signature   Unresolved_85b2566a(address arg0, uint256 arg1, uint256 arg2, uint256 arg3, uint256 arg4) public pure
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    function Unresolved_85b2566a(address arg0, uint256 arg1, uint256 arg2, uint256 arg3, uint256 arg4) public pure {
        if (!msg.value && 0x04 + (msg.data.length - 0x04) - 0x04 >= 0xa0) {
            require(arg2 <= 0xffffffffffffffff);
            require(0x04 + arg2 + 0x1f < 0x04 + (msg.data.length - 0x04));
            require(msg.data[0x04 + arg2] <= 0xffffffffffffffff);
            require(0x04 + arg2 + 0x20 + msg.data[0x04 + arg2] * 0x20 <= 0x04 + (msg.data.length - 0x04));
            require(arg3 <= 0xffffffffffffffff);
            require(0x04 + arg3 + 0x1f < 0x04 + (msg.data.length - 0x04));
            require(msg.data[0x04 + arg3] <= 0xffffffffffffffff);
            require(0x04 + arg3 + 0x20 + msg.data[0x04 + arg3] * 0x20 <= 0x04 + (msg.data.length - 0x04));
            require(arg4 <= 0xffffffffffffffff);
        }
        revert();
    }
    
    /// @custom:selector    0xa0e67e2b
    /// @custom:signature   Unresolved_a0e67e2b() public view returns (bytes memory)
    function Unresolved_a0e67e2b() public view returns (bytes memory) {
        uint256 var_a = var_a + (0x20 + 0x20 * store_d);
        return abi.encodePacked(var_a + 0x20 - var_a, var_f);
    }
    
    /// @custom:selector    0xa24f31e1
    /// @custom:signature   Unresolved_a24f31e1(address arg0) public pure
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_a24f31e1(address arg0) public pure {
        require(0x04 + (msg.data.length - 0x04) - 0x04 >= 0xc0);
        require(true);
    }
    
    /// @custom:selector    0xb7d5e564
    /// @custom:signature   Unresolved_b7d5e564(address arg0, uint256 arg1, uint256 arg2, uint256 arg3, uint256 arg4) public pure
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    function Unresolved_b7d5e564(address arg0, uint256 arg1, uint256 arg2, uint256 arg3, uint256 arg4) public pure {
        if (!msg.value && 0x04 + (msg.data.length - 0x04) - 0x04 >= 0xc0) {
            require(arg2 <= 0xffffffffffffffff);
            require(0x04 + arg2 + 0x1f < 0x04 + (msg.data.length - 0x04));
            require(msg.data[0x04 + arg2] <= 0xffffffffffffffff);
            require(0x04 + arg2 + 0x20 + msg.data[0x04 + arg2] * 0x20 <= 0x04 + (msg.data.length - 0x04));
            require(arg3 <= 0xffffffffffffffff);
            require(0x04 + arg3 + 0x1f < 0x04 + (msg.data.length - 0x04));
            require(msg.data[0x04 + arg3] <= 0xffffffffffffffff);
            require(0x04 + arg3 + 0x20 + msg.data[0x04 + arg3] * 0x20 <= 0x04 + (msg.data.length - 0x04));
            require(arg4 <= 0xffffffffffffffff);
        }
        revert();
    }
    
    /// @custom:selector    0xc6a2a9f1
    /// @custom:signature   Unresolved_c6a2a9f1() public view returns (uint256)
    function Unresolved_c6a2a9f1() public view returns (uint256) {
        return store_e;
    }
}
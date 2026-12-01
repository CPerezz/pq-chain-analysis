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
    uint256 public constant MAX_OWNER_COUNT = 9;
    uint256 public constant unresolved_cc79f97b = 56;
    
    address store_b; // storage slot: 0x01
    bytes32 store_a; // storage slot: 0x02
    bytes32 store_c; // storage slot: 0x03
    
    
    /// @custom:selector    0x1398a5f6
    /// @custom:signature   getRequired() public view returns (uint256)
    function getRequired() public view returns (uint256) {
        return store_a;
    }
    
    /// @custom:selector    0x150b7a02
    /// @custom:signature   Unresolved_150b7a02(address arg0) public pure
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_150b7a02(address arg0) public pure {
        require(0x04 + (msg.data.length - 0x04) - 0x04 >= 0x80);
        require(true);
    }
    
    /// @custom:selector    0x7c99df4a
    /// @custom:signature   Unresolved_7c99df4a(address arg0, uint256 arg1, uint256 arg2, uint256 arg3) public pure
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    function Unresolved_7c99df4a(address arg0, uint256 arg1, uint256 arg2, uint256 arg3) public pure {
        if (!msg.value && 0x04 + (msg.data.length - 0x04) - 0x04 >= 0xc0) {
            require(arg2 <= 0xffffffffffffffff);
            require(0x04 + arg2 + 0x1f < 0x04 + (msg.data.length - 0x04));
            if (msg.data[0x04 + arg2] <= 0xffffffffffffffff && !(var_a + (msg.data[0x04 + arg2] * 0x20 + 0x20 + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) > 0xffffffffffffffff | var_a + (msg.data[0x04 + arg2] * 0x20 + 0x20 + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < var_a)) {
                require(0x04 + arg2 + 0x20 + msg.data[0x04 + arg2] * 0x20 <= 0x04 + (msg.data.length - 0x04));
                if (0x04 + arg2 + 0x20 >= 0x04 + arg2 + 0x20 + msg.data[0x04 + arg2] * 0x20) {
                    require(arg3 <= 0xffffffffffffffff);
                    require(0x04 + arg3 + 0x1f < 0x04 + (msg.data.length - 0x04));
                } else {
                    require(msg.data[0x04 + arg2 + 0x20] == uint8(msg.data[0x04 + arg2 + 0x20]));
                }
            }
        }
        revert();
    }
    
    /// @custom:selector    0xa0e67e2b
    /// @custom:signature   Unresolved_a0e67e2b() public view returns (bytes memory)
    function Unresolved_a0e67e2b() public view returns (bytes memory) {
        uint256 var_a = var_a + (0x20 + 0x20 * store_b);
        return abi.encodePacked(var_a + 0x20 - var_a, var_f);
    }
    
    /// @custom:selector    0xc6a2a9f1
    /// @custom:signature   Unresolved_c6a2a9f1() public view returns (uint256)
    function Unresolved_c6a2a9f1() public view returns (uint256) {
        return store_c;
    }
    
    /// @custom:selector    0xf23a6e61
    /// @custom:signature   Unresolved_f23a6e61(address arg0) public pure
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_f23a6e61(address arg0) public pure {
        require(0x04 + (msg.data.length - 0x04) - 0x04 >= 0xa0);
        require(true);
    }
}
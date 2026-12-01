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
    bytes32 store_a; // storage slot: 0x01
    address[] public unresolved_aa5df9e2; // storage slot: 0x03
    
    
    /// @custom:selector    0x42cde4e8
    /// @custom:signature   Unresolved_42cde4e8() public view returns (uint256)
    function Unresolved_42cde4e8() public view returns (uint256) {
        return store_a;
    }
    
    /// @custom:selector    0x6b5cf271
    /// @custom:signature   Unresolved_6b5cf271(uint256 arg0, uint256 arg1, uint256 arg2) public view returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    function Unresolved_6b5cf271(uint256 arg0, uint256 arg1, uint256 arg2) public view returns (uint256) {
        uint256 var_a = 0x20 + (var_a + 0x20 * ((msg.data[arg2 + 0x04] + 0x1f) / 0x20));
        uint256 var_c = msg.data[0x24 + arg2:0x24 + arg2 + msg.data[arg2 + 0x04]];
        uint256 var_a = 0x20 + (var_a + 0x6a + var_k);
        return keccak256(memory[var_a:var_a + (0x20 + (var_a + 0x6a + var_k) + var_k - var_a)]);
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
        uint256 var_a = 0x20 + (var_a + 0x20 * ((msg.data[0x04 + arg5] + 0x1f) / 0x20));
        uint256 var_c = msg.data[0x20 + (0x04 + arg5):0x20 + (0x04 + arg5) + msg.data[0x04 + arg5]];
        require(var_g == store_a, "only threhold number of sigs required");
        require(arg4 <= address(this).balance, "not enough balance");
        if (0 >= store_a) {
            unresolved_affed0e0 += 0x01;
            payable(address(arg3)).transfer(arg4);
            require(success, "nonce will increase only on success");
        } else {
            if (0 < var_g && (0 < var_g && 0 < var_g)) {
                uint256 var_a = 0x20 + var_a;
                require(memory[(memory[0x40] + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0)]);
                if (address(var_ac) > 0) {
                    revert("only owners can sign");
                } else {
                    revert("strictly ordered signatures required");
                }
            }
        }
        revert("length mistmatch");
    }
}
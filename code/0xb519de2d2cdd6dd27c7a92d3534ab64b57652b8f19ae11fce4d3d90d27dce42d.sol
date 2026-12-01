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
    bytes32 store_b; // storage slot: 0x01
    bytes32[] store_a; // storage slot: 0x02
    
    mapping(uint256 => bytes32) storage_map_c; // storage slot: 0x03
    
    
    /// @custom:selector    0x27dc297e
    /// @custom:signature   Unresolved_27dc297e(uint256 arg0, uint256 arg1) public view
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_27dc297e(uint256 arg0, uint256 arg1) public view {
        if (!msg.value && (0 < var_e && (0x01 < var_e && 0x02 < var_e))) {
            require((0x0100000000000000000000000000000000000000000000000000000000000000 * (var_f / 0x0100000000000000000000000000000000000000000000000000000000000000) & 0xff00000000000000000000000000000000000000000000000000000000000000) == 0x0100000000000000000000000000000000000000000000000000000000000000);
            if (0x45 < var_e) {
                require(var_q >= 0x20);
            }
        }
    }
    
    /// @custom:selector    0x38bbfa50
    /// @custom:signature   Unresolved_38bbfa50(uint256 arg0, uint256 arg1, uint256 arg2) public view
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    function Unresolved_38bbfa50(uint256 arg0, uint256 arg1, uint256 arg2) public view {
        if (!msg.value && (0 < var_e && (0x01 < var_e && 0x02 < var_e))) {
            require((0x0100000000000000000000000000000000000000000000000000000000000000 * (var_f / 0x0100000000000000000000000000000000000000000000000000000000000000) & 0xff00000000000000000000000000000000000000000000000000000000000000) == 0x0100000000000000000000000000000000000000000000000000000000000000);
            if (0x45 < var_e) {
                require(var_e >= 0x20);
            }
        }
    }
    
    /// @custom:selector    0xa2e62045
    /// @custom:signature   update() public payable
    function update() public payable {
        uint256 var_a = var_a + 0x20;
        if (0 < var_h) {
            store_b = 0x6f28b146804dba2d6f944c03528a8fdbc673df2c | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_b;
            if (address(0x6f28b146804dba2d6f944c03528a8fdbc673df2c | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_b).code.length) {
                (bool success, bytes memory ret0) = address(address(0x6f28b146804dba2d6f944c03528a8fdbc673df2c | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_b)).randomDS_getSessionPubKeyHash{ gas: gasleft() - 0x02c6, value: 0 }(); // call
                if (success) {
                    uint256 var_a = var_a + 0x60;
                    uint256 var_a = var_a + 0x20;
                    store_b = 0x6f28b146804dba2d6f944c03528a8fdbc673df2c | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_b;
                    if (memory.length < var_a) {
                        if (!0x03) {
                            if (0 < var_h && (0x01 < var_h && 0x02 < var_h)) {
                                uint256 var_a = var_a + 0x20;
                                store_b = 0x6f28b146804dba2d6f944c03528a8fdbc673df2c | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_b;
                                if (!var_h) {
                                    if (!(0x1f & var_h)) {
                                        if (address(0x6f28b146804dba2d6f944c03528a8fdbc673df2c | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_b).code.length) {
                                            (bool success, bytes memory ret0) = address(address(0x6f28b146804dba2d6f944c03528a8fdbc673df2c | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_b)).Unresolved_2ef3accc{ gas: gasleft() - 0x02c6, value: 0 }(0x40, 0x030d40); // call
                                            if (success && var_ab < 0x20) {
                                                bytes var_h = sha256(type(uint256).max + 0x0100 ** (0x20 - var_ab) & var_h | var_ac & ~(type(uint256).max + 0x0100 ** (0x20 - var_ab)));
                                                if (memory[memory[0x40]]) {
                                                    storage_map_c[0] = keccak256(memory[var_a:var_a + (var_ak + (0x20 + (0x08 + var_a + var_ag)) - var_a)]);
                                                }
                                            }
                                        }
                                    } else {
                                        if (address(0x6f28b146804dba2d6f944c03528a8fdbc673df2c | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_b).code.length) {
                                            (bool success, bytes memory ret0) = address(address(0x6f28b146804dba2d6f944c03528a8fdbc673df2c | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_b)).Unresolved_00000000{ gas: gasleft() - 0x02c6, value: 0 }(0x40, 0x030d40); // call
                                        }
                                    }
                                }
                            }
                        } else {
                            uint256 var_a = var_a + 0x20;
                        }
                    }
                }
            }
        }
        revert();
    }
}
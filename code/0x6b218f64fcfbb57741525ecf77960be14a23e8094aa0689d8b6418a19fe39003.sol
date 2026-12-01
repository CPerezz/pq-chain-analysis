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
    uint256 public unresolved_df98ba00; // storage slot: 0x00
    bytes32 store_d; // storage slot: 0x01
    address public unresolved_deff41c1; // storage slot: 0x02
    address[] public m_cosigners; // storage slot: 0x03
    uint256 store_a; // storage slot: 0x04
    
    
    /// @custom:selector    0x3bf2b4cd
    /// @custom:signature   approveDisband() public
    function approveDisband() public {
        if (0 >= store_a && 0 < m_cosigners && 0 < m_cosigners) {
            store_a += 0x01;
        }
    }
    
    /// @custom:selector    0xd41097e3
    /// @custom:signature   disbandTo(address arg0) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function disbandTo(address arg0) public {
        require(msg.sender == unresolved_deff41c1);
        require(store_a > 0x02);
        require(store_a > 0x01);
        require(store_a > 0);
        payable(address(arg0)).transfer(address(this).balance);
        require(success);
    }
    
    /// @custom:selector    0x0b7b3eb7
    /// @custom:signature   m_cosignersApprovedDisband(uint256 arg0) public view returns (address)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function m_cosignersApprovedDisband(uint256 arg0) public view returns (address) {
        if (arg0 < store_a) {
            return store_a[arg0].field_0.field_0.field_0;
        }
    }
    
    /// @custom:selector    0x8d475461
    /// @custom:signature   Unresolved_8d475461() public view returns (uint256)
    function Unresolved_8d475461() public view returns (uint256) {
        return store_d;
    }
    
    /// @custom:selector    0x91f34dbd
    /// @custom:signature   Unresolved_91f34dbd(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3, uint256 arg4, uint256 arg5) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg6 ["uint256", "bytes32", "int256"]
    /// @param              arg7 ["uint256", "bytes32", "int256"]
    /// @param              arg8 ["uint256", "bytes32", "int256"]
    function Unresolved_91f34dbd(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3, uint256 arg4, uint256 arg5) public {
        require(msg.sender == unresolved_deff41c1);
        require(arg0 >= unresolved_df98ba00);
        if (0 >= var_d) {
            require(0 <= address(this).balance);
            if (0 >= var_d) {
                uint256 var_c = msg.data[0x20 + (0x04 + arg2):0x20 + (0x04 + arg2) + 0x20 * msg.data[0x04 + arg2]];
                if (0 >= var_d) {
                    uint256 var_d = msg.data[0x64:0x64 + 0x60];
                    uint256 var_a = var_a + (0x20 + (0x1f + msg.data[0x04 + arg8]) / 0x20 * 0x20);
                    if (0 < 0x03 && var_d < m_cosigners) {
                        address var_d = ecrecover(keccak256(memory[var_a:var_a + (var_d + (var_d + (0x20 + (0x20 + (0x02 + var_a)))) - var_a)]), var_y, var_aa, var_ac);
                        if (memory[memory[0x40]] != 0x01) {
                            if (memory[memory[0x40]] != 0x01 && memory[memory[0x40]] != 0x01) {
                                require(memory[memory[0x40]] == 0x01);
                                unresolved_df98ba00 = arg0 + 0x01;
                                uint256 var_c = msg.data[0x20 + (0x04 + arg2):0x20 + (0x04 + arg2) + 0x20 * msg.data[0x04 + arg2]];
                                if (0 < var_d && (0 < var_d && 0 < var_d)) {
                                    payable(address(address(var_c))).transfer(var_c);
                                    require(success);
                                }
                            }
                        } else {
                            if (address(var_d) != m_cosigners[var_d].field_0.field_0 && address(var_d) != m_cosigners[var_d].field_0.field_0) {
                                require(address(var_d) == m_cosigners[var_d].field_0.field_0);
                            }
                        }
                    }
                }
            }
        }
    }
    
    /// @custom:selector    0xa0175b96
    /// @custom:signature   Unresolved_a0175b96(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3, uint256 arg4) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg5 ["uint256", "bytes32", "int256"]
    /// @param              arg6 ["uint256", "bytes32", "int256"]
    /// @param              arg7 ["uint256", "bytes32", "int256"]
    function Unresolved_a0175b96(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3, uint256 arg4) public {
        require(msg.sender == unresolved_deff41c1);
        require(arg0 >= unresolved_df98ba00);
        uint256 var_c = msg.data[0x20 + (0x04 + arg1):0x20 + (0x04 + arg1) + 0x20 * msg.data[0x04 + arg1]];
        if (0 >= var_f) {
            uint256 var_f = msg.data[0x44:0x44 + 0x60];
            uint256 var_a = var_a + (0x20 + (0x1f + msg.data[0x04 + arg7]) / 0x20 * 0x20);
            if (0 < 0x03 && var_f < m_cosigners) {
                address var_f = ecrecover(keccak256(memory[var_a:var_a + (var_f + (0x20 + (0x20 + (0x02 + var_a))) - var_a)]), var_t, var_v, var_x);
                if (memory[memory[0x40]] != 0x01) {
                    if (memory[memory[0x40]] != 0x01 && memory[memory[0x40]] != 0x01) {
                        require(memory[memory[0x40]] == 0x01);
                        unresolved_df98ba00 = arg0 + 0x01;
                        store_a = 0;
                        m_cosigners = msg.data[0x04 + arg1];
                    }
                } else {
                    if (address(var_f) != m_cosigners[var_f].field_0.field_0 && address(var_f) != m_cosigners[var_f].field_0.field_0) {
                        require(address(var_f) == m_cosigners[var_f].field_0.field_0);
                    }
                }
            }
        }
    }
}
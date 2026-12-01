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
    address[] public unresolved_2079fb9a; // storage slot: 0x00
    bytes32 store_b; // storage slot: 0x01
    uint8 store_d; // storage slot: 0x01
    bytes32 store_c; // storage slot: 0x02
    
    event SetSafeModeActivated(address);
    
    /// @custom:selector    0x959f9114
    /// @custom:signature   setSafeMode() public
    function setSafeMode() public {
        require(0 < unresolved_2079fb9a);
        if (0 < unresolved_2079fb9a) {
            store_b = 0x01 | 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00 & store_b;
            emit SetSafeModeActivated(msg.sender);
        }
    }
    
    /// @custom:selector    0x7df73e27
    /// @custom:signature   Unresolved_7df73e27(address arg0) public view returns (bool)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_7df73e27(address arg0) public view returns (bool) {
        if (0 >= unresolved_2079fb9a) {
            return false;
        } else {
            if (0 < unresolved_2079fb9a) {
                return true;
            }
        }
    }
    
    /// @custom:selector    0x97f6c448
    /// @custom:signature   Unresolved_97f6c448(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3, address arg4, uint256 arg5) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg5 ["uint256", "bytes32", "int256"]
    function Unresolved_97f6c448(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3, address arg4, uint256 arg5) public payable {
        require(arg2 <= 0x0100000000);
        require(0x04 + arg2 + 0x20 <= 0x04 + (msg.data.length - 0x04));
        require(!(msg.data[0x04 + arg2] > 0x0100000000 | 0x20 + (0x04 + arg2) + msg.data[0x04 + arg2] > 0x04 + (msg.data.length - 0x04)));
        require(arg5 <= 0x0100000000);
        require(0x04 + arg5 + 0x20 <= 0x04 + (msg.data.length - 0x04));
        require(!(msg.data[0x04 + arg5] > 0x0100000000 | 0x20 + (0x04 + arg5) + msg.data[0x04 + arg5] > 0x04 + (msg.data.length - 0x04)));
        uint256 var_a = var_a + (0x20 + (0x1f + msg.data[0x04 + arg5]) / 0x20 * 0x20);
        uint256 var_c = msg.data[0x20 + (0x04 + arg5):0x20 + (0x04 + arg5) + msg.data[0x04 + arg5]];
        require(0 < unresolved_2079fb9a);
        if (0 < unresolved_2079fb9a) {
            require(var_m == 0x41);
            if (uint8(var_o) >= 0x1b) {
                uint256 var_a = 0x20 + var_a;
                require(memory[0x20]);
                require(0 < unresolved_2079fb9a);
                if (0 < unresolved_2079fb9a) {
                    require(arg1 >= block.timestamp);
                    require(0 < unresolved_2079fb9a);
                    if (0 < unresolved_2079fb9a) {
                        if (0 >= 0x0a) {
                            if (0 < 0x0a) {
                                require(arg3 >= store_c);
                                if (0 < 0x0a) {
                                    require(arg3 <= store_c + 0x2710);
                                }
                            }
                        } else {
                            if (0 < 0x0a) {
                                require(store_c != arg3);
                            }
                        }
                        revert();
                    }
                    revert();
                }
            } else {
                uint256 var_a = 0x20 + var_a;
                var_q = keccak256(memory[var_a:var_a + var_m]);
                revert();
            }
            revert();
        }
    }
    
    /// @custom:selector    0x98f44b9a
    /// @custom:signature   Unresolved_98f44b9a(uint256 arg0, uint256 arg1, uint256 arg2, address arg3, address arg4, uint256 arg5) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg4 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg5 ["uint256", "bytes32", "int256"]
    function Unresolved_98f44b9a(uint256 arg0, uint256 arg1, uint256 arg2, address arg3, address arg4, uint256 arg5) public {
        require(arg5 <= 0x0100000000);
        require(0x04 + arg5 + 0x20 <= 0x04 + (msg.data.length - 0x04));
        require(!(msg.data[0x04 + arg5] > 0x0100000000 | 0x20 + (0x04 + arg5) + msg.data[0x04 + arg5] > 0x04 + (msg.data.length - 0x04)));
        uint256 var_a = var_a + (0x20 + (0x1f + msg.data[0x04 + arg5]) / 0x20 * 0x20);
        require(0 < unresolved_2079fb9a);
        if (0 < unresolved_2079fb9a) {
            require(var_l == 0x41);
            if (uint8(var_m) >= 0x1b) {
                uint256 var_a = 0x20 + var_a;
                require(memory[0x20]);
                require(0 < unresolved_2079fb9a);
                if (0 < unresolved_2079fb9a) {
                    require(arg1 >= block.timestamp);
                    require(0 < unresolved_2079fb9a);
                    if (0 < unresolved_2079fb9a) {
                        if (0 >= 0x0a) {
                            if (0 < 0x0a) {
                                require(arg2 >= store_c);
                                if (0 < 0x0a) {
                                    require(arg2 <= store_c + 0x2710);
                                }
                            }
                        } else {
                            if (0 < 0x0a) {
                                require(store_c != arg2);
                            }
                        }
                        revert();
                    }
                    revert();
                }
            } else {
                uint256 var_a = 0x20 + var_a;
                var_o = keccak256(memory[var_a:var_a + var_l]);
                revert();
            }
            revert();
        }
    }
    
    /// @custom:selector    0xa0b7967b
    /// @custom:signature   Unresolved_a0b7967b() public view returns (uint256)
    function Unresolved_a0b7967b() public view returns (uint256) {
        if (0 >= 0x0a) {
            return 0x01;
        }
    }
    
    /// @custom:selector    0xabe3219c
    /// @custom:signature   Unresolved_abe3219c() public view returns (bool)
    function Unresolved_abe3219c() public view returns (bool) {
        return store_d;
    }
}
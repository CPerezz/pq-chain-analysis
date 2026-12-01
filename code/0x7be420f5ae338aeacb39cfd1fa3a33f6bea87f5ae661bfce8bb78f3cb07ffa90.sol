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
    uint256 store_b; // storage slot: 0x01
    
    event Event_59bed9ab();
    
    /// @custom:selector    0x0dcd7a6c
    /// @custom:signature   Unresolved_0dcd7a6c(uint256 arg0, uint256 arg1, address arg2, uint256 arg3, uint256 arg4, uint256 arg5) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    /// @param              arg5 ["uint256", "bytes32", "int256"]
    function Unresolved_0dcd7a6c(uint256 arg0, uint256 arg1, address arg2, uint256 arg3, uint256 arg4, uint256 arg5) public {
        uint256 var_c = msg.data[arg5 + 0x24:arg5 + 0x24 + msg.data[arg5 + 0x04]];
        require(0 < unresolved_2079fb9a);
        if (0 < unresolved_2079fb9a) {
            require(arg3 >= block.timestamp);
            require(0x41 == var_k);
            uint256 var_a = var_a + 0x20;
            require(memory[(memory[0x40] + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0)]);
            require(msg.sender != address(var_s));
            require(0 < unresolved_2079fb9a);
            if (0 < unresolved_2079fb9a) {
                require(0 < unresolved_2079fb9a);
                if (0 < unresolved_2079fb9a) {
                    if (0 >= 0x0a) {
                        if (0 < 0x0a) {
                            require(arg4 >= store_b);
                            if (0 < 0x0a) {
                                require(arg4 <= 0x2710 + store_b);
                                if (0 < 0x0a) {
                                    store_b = arg4;
                                    require(arg2.code.length);
                                    (bool success, bytes memory ret0) = address(arg2).Unresolved_a9059cbb{ value: 0 }(address(arg0), arg1, var_v); // call
                                    require(success);
                                    require(ret0.length >= 0x20);
                                    require(var_k);
                                }
                            }
                        }
                    } else {
                        if (0 < 0x0a) {
                            require(store_b != arg4);
                        }
                    }
                    revert();
                }
                revert();
            }
            revert();
        }
    }
    
    /// @custom:selector    0x39125215
    /// @custom:signature   Unresolved_39125215(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3, uint256 arg4, uint256 arg5) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    /// @param              arg5 ["uint256", "bytes32", "int256"]
    function Unresolved_39125215(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3, uint256 arg4, uint256 arg5) public {
        uint256 var_c = msg.data[0x20 + (0x04 + arg5):0x20 + (0x04 + arg5) + msg.data[0x04 + arg5]];
        require(0 < unresolved_2079fb9a);
        if (0 < unresolved_2079fb9a) {
            require(arg3 >= block.timestamp);
            require(0x41 == var_l);
            uint256 var_a = var_a + 0x20;
            require(memory[(memory[0x40] + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0)]);
            require(msg.sender != address(var_v));
            require(0 < unresolved_2079fb9a);
            if (0 < unresolved_2079fb9a) {
                require(0 < unresolved_2079fb9a);
                if (0 < unresolved_2079fb9a) {
                    if (0 >= 0x0a) {
                        if (0 < 0x0a) {
                            require(arg4 >= store_b);
                            if (0 < 0x0a) {
                                require(arg4 <= 0x2710 + store_b);
                                if (0 < 0x0a) {
                                    store_b = arg4;
                                    (bool success, bytes memory ret0) = address(address(arg0)).Unresolved_00000000{ value: arg1 }(var_x); // call
                                    require(success);
                                    if (!(0x1f & var_l)) {
                                        emit Event_59bed9ab(msg.sender, address(var_v), keccak256(memory[var_a:var_a + (0x20 + (0x14 + (0x05 + var_a)) + var_l - var_a + 0x40)]), address(arg0), arg1, 0x20 + (0x20 + (0x20 + (0x20 + (0x20 + (0x20 + var_a))))) - var_a, var_l);
                                    } else {
                                        emit Event_59bed9ab(msg.sender, address(var_v), keccak256(memory[var_a:var_a + (0x20 + (0x14 + (0x05 + var_a)) + var_l - var_a + 0x40)]), address(arg0), arg1, 0x20 + (0x20 + (0x20 + (0x20 + (0x20 + (0x20 + var_a))))) - var_a, var_l, ~(0x0100 ** (0x20 - (0x1f & var_l)) - 0x01) & var_ac);
                                    }
                                }
                            }
                        }
                    } else {
                        if (0 < 0x0a) {
                            require(store_b != arg4);
                        }
                    }
                    revert();
                }
                revert();
            }
            revert();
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
    
    /// @custom:selector    0xa0b7967b
    /// @custom:signature   Unresolved_a0b7967b() public view returns (uint256)
    function Unresolved_a0b7967b() public view returns (uint256) {
        if (0 >= 0x0a) {
            return 0x01;
        }
    }
    
    /// @custom:selector    0xd2cfed96
    /// @custom:signature   Unresolved_d2cfed96(uint256 arg0, uint256 arg1, address arg2, uint256 arg3, uint256 arg4, uint256 arg5) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    /// @param              arg5 ["uint256", "bytes32", "int256"]
    function Unresolved_d2cfed96(uint256 arg0, uint256 arg1, address arg2, uint256 arg3, uint256 arg4, uint256 arg5) public {
        uint256 var_c = msg.data[arg5 + 0x24:arg5 + 0x24 + msg.data[arg5 + 0x04]];
        require(0 < unresolved_2079fb9a);
        if (0 < unresolved_2079fb9a) {
            require(arg3 >= block.timestamp);
            require(0x41 == var_k);
            uint256 var_a = var_a + 0x20;
            require(memory[(memory[0x40] + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0)]);
            require(msg.sender != address(var_s));
            require(0 < unresolved_2079fb9a);
            if (0 < unresolved_2079fb9a) {
                require(0 < unresolved_2079fb9a);
                if (0 < unresolved_2079fb9a) {
                    if (0 >= 0x0a) {
                        if (0 < 0x0a) {
                            require(arg4 >= store_b);
                            if (0 < 0x0a) {
                                require(arg4 <= 0x2710 + store_b);
                                if (0 < 0x0a) {
                                    store_b = arg4;
                                    require(arg2.code.length);
                                    (bool success, bytes memory ret0) = address(arg2).Unresolved_a9059cbb{ value: 0 }(address(arg0), arg1, var_v); // call
                                    require(success);
                                }
                            }
                        }
                    } else {
                        if (0 < 0x0a) {
                            require(store_b != arg4);
                        }
                    }
                    revert();
                }
                revert();
            }
            revert();
        }
    }
}
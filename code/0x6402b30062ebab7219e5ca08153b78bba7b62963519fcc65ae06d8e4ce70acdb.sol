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
    bytes32 store_d; // storage slot: 0x01
    uint8 store_c; // storage slot: 0x01
    bytes32 store_b; // storage slot: 0x02
    
    event Event_0909e8f7();
    event Event_6a1722b1();
    
    /// @custom:selector    0x2da03409
    /// @custom:signature   Unresolved_2da03409(address arg0, address arg1) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_2da03409(address arg0, address arg1) public {
        require(0 < unresolved_2079fb9a, "Sender is not signer");
        if (0 < unresolved_2079fb9a) {
            require(arg0.code.length);
            (bool success, bytes memory ret0) = address(arg0).Unresolved_3ef13367{ value: 0 }(arg1); // call
            require(success);
        }
    }
    
    /// @custom:selector    0x305d405f
    /// @custom:signature   Unresolved_305d405f(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3, uint256 arg4, uint256 arg5) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    /// @param              arg5 ["uint256", "bytes32", "int256"]
    function Unresolved_305d405f(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3, uint256 arg4, uint256 arg5) public {
        require(arg0 <= 0x0100000000);
        require(0x04 + arg0 + 0x20 <= 0x04 + (msg.data.length - 0x04));
        require(!(msg.data[0x04 + arg0] > 0x0100000000 | 0x20 + (0x04 + arg0) + msg.data[0x04 + arg0] * 0x20 > 0x04 + (msg.data.length - 0x04)));
        require(arg1 <= 0x0100000000);
        require(0x04 + arg1 + 0x20 <= 0x04 + (msg.data.length - 0x04));
        require(!(msg.data[0x04 + arg1] > 0x0100000000 | 0x20 + (0x04 + arg1) + msg.data[0x04 + arg1] * 0x20 > 0x04 + (msg.data.length - 0x04)));
        require(arg2 <= 0x0100000000);
        require(0x04 + arg2 + 0x20 <= 0x04 + (msg.data.length - 0x04));
        require(!(msg.data[0x04 + arg2] > 0x0100000000 | 0x20 + (0x04 + arg2) + msg.data[0x04 + arg2] > 0x04 + (msg.data.length - 0x04)));
        require(arg5 <= 0x0100000000);
        require(0x04 + arg5 + 0x20 <= 0x04 + (msg.data.length - 0x04));
        require(!(msg.data[0x04 + arg5] > 0x0100000000 | 0x20 + (0x04 + arg5) + msg.data[0x04 + arg5] > 0x04 + (msg.data.length - 0x04)));
        uint256 var_a = var_a + (0x20 + (0x1f + msg.data[0x04 + arg5]) / 0x20 * 0x20);
        uint256 var_c = msg.data[0x20 + (0x04 + arg5):0x20 + (0x04 + arg5) + msg.data[0x04 + arg5]];
        require(0 < unresolved_2079fb9a, "Sender is not signer");
        if (0 < unresolved_2079fb9a) {
            require(var_l <= 0x0a, "There must be less than 10 addresses.");
            if (0 >= var_l) {
                require(0x41 == var_l);
                if (uint8(var_r) >= 0x1b) {
                    uint256 var_a = 0x20 + var_a;
                    require(memory[0x20]);
                    require(arg3 >= block.timestamp);
                    require(0 < unresolved_2079fb9a, "Sender is not signer");
                    if (0 < unresolved_2079fb9a) {
                        if (0 >= 0x64) {
                            if (0 < 0x64) {
                                require(arg4 >= store_b);
                                if (0 < 0x64) {
                                    require(arg4 <= 0x2710 + store_b);
                                }
                            }
                        } else {
                            if (0 < 0x64) {
                                require(store_b != arg4);
                            }
                        }
                        revert("Sender is not signer");
                    }
                } else {
                    uint256 var_a = 0x20 + var_a;
                    revert();
                }
            } else {
                if (0 < var_l) {
                    require(0 < unresolved_2079fb9a);
                    if (0 < unresolved_2079fb9a) {
                        require(unresolved_2079fb9a[0].field_0 != address(var_c));
                    }
                }
            }
            revert("Addresses and values must have the same length.");
            revert("Sender is not signer");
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
        if (0 >= 0x64) {
            return 0x01;
        }
    }
    
    /// @custom:selector    0xa68a76cc
    /// @custom:signature   Unresolved_a68a76cc() public payable returns (uint256)
    function Unresolved_a68a76cc() public payable returns (uint256) {
        assembly { addr := create(0, var_a, 0x0626 + var_a - var_a) }
        require(240);
        emit Event_6a1722b1(address(240));
        return 0;
    }
    
    /// @custom:selector    0xabe3219c
    /// @custom:signature   Unresolved_abe3219c() public view returns (bool)
    function Unresolved_abe3219c() public view returns (bool) {
        return store_c;
    }
    
    /// @custom:selector    0xc2107370
    /// @custom:signature   Unresolved_c2107370(uint256 arg0, uint256 arg1, address arg2, uint256 arg3, uint256 arg4, uint256 arg5) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    /// @param              arg5 ["uint256", "bytes32", "int256"]
    function Unresolved_c2107370(uint256 arg0, uint256 arg1, address arg2, uint256 arg3, uint256 arg4, uint256 arg5) public {
        require(arg0 <= 0x0100000000);
        require(0x04 + arg0 + 0x20 <= 0x04 + (msg.data.length - 0x04));
        require(!(msg.data[0x04 + arg0] > 0x0100000000 | 0x20 + (0x04 + arg0) + msg.data[0x04 + arg0] * 0x20 > 0x04 + (msg.data.length - 0x04)));
        require(arg1 <= 0x0100000000);
        require(0x04 + arg1 + 0x20 <= 0x04 + (msg.data.length - 0x04));
        require(!(msg.data[0x04 + arg1] > 0x0100000000 | 0x20 + (0x04 + arg1) + msg.data[0x04 + arg1] * 0x20 > 0x04 + (msg.data.length - 0x04)));
        require(arg5 <= 0x0100000000);
        require(0x04 + arg5 + 0x20 <= 0x04 + (msg.data.length - 0x04));
        require(!(msg.data[0x04 + arg5] > 0x0100000000 | 0x20 + (0x04 + arg5) + msg.data[0x04 + arg5] > 0x04 + (msg.data.length - 0x04)));
        uint256 var_a = var_a + (0x20 + (0x1f + msg.data[0x04 + arg5]) / 0x20 * 0x20);
        uint256 var_c = msg.data[0x20 + (0x04 + arg5):0x20 + (0x04 + arg5) + msg.data[0x04 + arg5]];
        require(0 < unresolved_2079fb9a, "Sender is not signer");
        if (0 < unresolved_2079fb9a) {
            require(var_k <= 0x0a, "There must be less than 10 address.");
            if (0 >= var_k) {
                require(0x41 == var_k);
                if (uint8(var_p) >= 0x1b) {
                    uint256 var_a = 0x20 + var_a;
                    require(memory[0x20]);
                    require(arg3 >= block.timestamp);
                    require(0 < unresolved_2079fb9a, "Sender is not signer");
                    if (0 < unresolved_2079fb9a) {
                        if (0 >= 0x64) {
                            if (0 < 0x64) {
                                require(arg4 >= store_b);
                                if (0 < 0x64) {
                                    require(arg4 <= 0x2710 + store_b);
                                }
                            }
                        } else {
                            if (0 < 0x64) {
                                require(store_b != arg4);
                            }
                        }
                        revert("Sender is not signer");
                    }
                } else {
                    uint256 var_a = 0x20 + var_a;
                    revert();
                }
            } else {
                if (0 < var_k) {
                    require(0 < unresolved_2079fb9a);
                    if (0 < unresolved_2079fb9a) {
                        require(unresolved_2079fb9a[0].field_0 != address(var_c));
                    }
                }
            }
            revert("Addresses and values must have the same length.");
            revert("Sender is not signer");
        }
    }
    
    /// @custom:selector    0xfc0f392d
    /// @custom:signature   Unresolved_fc0f392d() public
    function Unresolved_fc0f392d() public {
        require(0 < unresolved_2079fb9a, "Sender is not signer");
        if (0 < unresolved_2079fb9a) {
            store_d = 0x01 | 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00 & store_d;
            emit Event_0909e8f7(msg.sender);
        }
    }
}
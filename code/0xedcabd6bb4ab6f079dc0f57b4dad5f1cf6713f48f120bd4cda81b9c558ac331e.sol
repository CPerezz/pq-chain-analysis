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
    bytes32 store_e; // storage slot: 0x01
    uint8 store_c; // storage slot: 0x01
    uint256 public unresolved_a0b7967b; // storage slot: 0x02
    bytes32 store_d; // storage slot: arg0 + 0x02
    
    event Event_b98c7eed();
    event Event_fb06bf5a();
    event LogTokenDeposit(address, address, uint256);
    
    /// @custom:selector    0x0dcd7a6c
    /// @custom:signature   Unresolved_0dcd7a6c(address arg0, uint256 arg1, address arg2, uint256 arg3, uint256 arg4, uint256 arg5) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    /// @param              arg5 ["uint256", "bytes32", "int256"]
    function Unresolved_0dcd7a6c(address arg0, uint256 arg1, address arg2, uint256 arg3, uint256 arg4, uint256 arg5) public {
        uint256 var_a = var_a + (0x20 + (0x1f + msg.data[0x04 + arg5]) / 0x20 * 0x20);
        uint256 var_c = msg.data[0x20 + (0x04 + arg5):0x20 + (0x04 + arg5) + msg.data[0x04 + arg5]];
        if (0 >= unresolved_2079fb9a) {
            uint256 var_e = var_x;
            revert("Invalid signer");
        } else {
            if (0 < unresolved_2079fb9a) {
                require(arg0 != address(this), "Cannot send to self");
                uint256 var_a = var_a + 0x40;
                if (var_p < 0x20) {
                    require(0 < unresolved_2079fb9a, "Safe mode is enabled");
                    if (0 < unresolved_2079fb9a) {
                        require(arg3 >= block.timestamp, "Transaction has expired");
                        require(0 < unresolved_2079fb9a, "Invalid signer");
                        if (0 < unresolved_2079fb9a) {
                            if (0 >= 0x0a) {
                                if (0 < 0x0a) {
                                    require(arg4 >= unresolved_a0b7967b, "Sequence id lower than window allowed");
                                    if (0 < 0x0a) {
                                        require(arg4 <= unresolved_a0b7967b + 0x03e8, "Sequence id too high");
                                        if (0 < 0x0a) {
                                            unresolved_a0b7967b = arg4;
                                            require(var_p == 0x41, "Invalid signature length");
                                            uint256 var_a = 0x20 + var_a;
                                            revert();
                                        }
                                    }
                                }
                            } else {
                                if (0 < 0x0a) {
                                    require(unresolved_a0b7967b != arg4, "Cannot reuse sequence id");
                                }
                            }
                            revert("Invalid signer");
                        }
                        revert("Safe mode is enabled");
                    }
                } else {
                    if (!store_c) {
                        revert("Transaction has expired");
                    } else {
                        revert("Safe mode is enabled");
                    }
                }
                revert("Invalid signer");
            }
        }
    }
    
    /// @custom:selector    0x2da03409
    /// @custom:signature   Unresolved_2da03409(address arg0, address arg1) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_2da03409(address arg0, address arg1) public {
        require(0 < unresolved_2079fb9a, "Invalid signer");
        if (0 < unresolved_2079fb9a) {
            require(arg1.code.length);
            (bool success, bytes memory ret0) = address(arg1).Unresolved_70a08231{ value: 0 }(arg0); // call
            require(success);
            require(ret0.length >= 0x20);
            if (var_g > 0) {
                require(arg0.code.length);
                (bool success, bytes memory ret0) = address(arg0).Unresolved_3ef13367{ value: 0 }(arg1); // call
                require(success);
                require(ret0.length >= 0x20);
                if (var_g) {
                    emit LogTokenDeposit(arg1, arg0, var_g);
                }
            }
        }
    }
    
    /// @custom:selector    0x39125215
    /// @custom:signature   Unresolved_39125215(address arg0, uint256 arg1, uint256 arg2, uint256 arg3, uint256 arg4, uint256 arg5) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    /// @param              arg5 ["uint256", "bytes32", "int256"]
    function Unresolved_39125215(address arg0, uint256 arg1, uint256 arg2, uint256 arg3, uint256 arg4, uint256 arg5) public {
        uint256 var_a = var_a + (0x20 + (0x1f + msg.data[0x04 + arg5]) / 0x20 * 0x20);
        uint256 var_c = msg.data[0x20 + (0x04 + arg5):0x20 + (0x04 + arg5) + msg.data[0x04 + arg5]];
        if (0 >= unresolved_2079fb9a) {
            uint256 var_f = var_y;
            revert("Invalid signer");
        } else {
            if (0 < unresolved_2079fb9a) {
                require(address(this).balance >= arg1, "Insufficient funds");
                require(arg0 != address(this), "Cannot send to self");
                uint256 var_a = var_a + 0x40;
                if (var_p < 0x20) {
                    require(0 < unresolved_2079fb9a, "Safe mode is enabled");
                    if (0 < unresolved_2079fb9a) {
                        require(arg3 >= block.timestamp, "Transaction has expired");
                        require(0 < unresolved_2079fb9a, "Invalid signer");
                        if (0 < unresolved_2079fb9a) {
                            if (0 >= 0x0a) {
                                if (0 < 0x0a) {
                                    require(arg4 >= unresolved_a0b7967b, "Sequence id lower than window allowed");
                                    if (0 < 0x0a) {
                                        require(arg4 <= unresolved_a0b7967b + 0x03e8, "Sequence id too high");
                                        if (0 < 0x0a) {
                                            unresolved_a0b7967b = arg4;
                                            require(var_p == 0x41, "Invalid signature length");
                                            uint256 var_a = 0x20 + var_a;
                                            revert();
                                        }
                                    }
                                }
                            } else {
                                if (0 < 0x0a) {
                                    require(unresolved_a0b7967b != arg4, "Cannot reuse sequence id");
                                }
                            }
                            revert("Invalid signer");
                        }
                        revert("Safe mode is enabled");
                    }
                } else {
                    if (!store_c) {
                        revert("Transaction has expired");
                    } else {
                        revert("Safe mode is enabled");
                    }
                }
                revert("Invalid signer");
            }
        }
    }
    
    /// @custom:selector    0x73bb0cb5
    /// @custom:signature   Unresolved_73bb0cb5(uint256 arg0) public pure returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_73bb0cb5(uint256 arg0) public pure returns (uint256) {
        uint256 var_a = var_a + 0x40;
        uint256 var_a = 0x20 + (var_h + (0x20 + var_a));
        return keccak256(memory[var_a:var_a + (var_h + var_a - var_a)]);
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
    
    /// @custom:selector    0xa2754259
    /// @custom:signature   Unresolved_a2754259(address arg0, uint256 arg1, uint256 arg2, uint256 arg3, uint256 arg4) public view returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    function Unresolved_a2754259(address arg0, uint256 arg1, uint256 arg2, uint256 arg3, uint256 arg4) public view returns (uint256) {
        uint256 var_a = var_a + (0x20 + (0x1f + msg.data[0x04 + arg2]) / 0x20 * 0x20);
        uint256 var_c = msg.data[0x20 + (0x04 + arg2):0x20 + (0x04 + arg2) + msg.data[0x04 + arg2]];
        require(address(this).balance >= arg1, "Insufficient funds");
        require(arg0 != address(this), "Cannot send to self");
        require(arg0 != 0, "Invalid toAddress");
        require(arg1 > 0, "Invalid value");
        require(arg3 > block.timestamp, "Invalid expireTime");
        require(arg4 > 0, "Invalid sequenceId");
        uint256 var_a = 0x20 + (0x20 + (var_j + (0x20 + (0x14 + (0x05 + (0x20 + var_a))))));
        return keccak256(memory[var_a:var_a + (var_j + var_a - var_a)]);
    }
    
    /// @custom:selector    0xa68a76cc
    /// @custom:signature   Unresolved_a68a76cc() public payable returns (uint256)
    function Unresolved_a68a76cc() public payable returns (uint256) {
        assembly { addr := create(0, var_a, 0x0771 + var_a - var_a) }
        require(240);
        emit Event_b98c7eed(address(240));
        return 0;
    }
    
    /// @custom:selector    0xabe3219c
    /// @custom:signature   Unresolved_abe3219c() public view returns (bool)
    function Unresolved_abe3219c() public view returns (bool) {
        return store_c;
    }
    
    /// @custom:selector    0xd258967b
    /// @custom:signature   Unresolved_d258967b(address arg0, uint256 arg1, address arg2, uint256 arg3, uint256 arg4) public view returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    function Unresolved_d258967b(address arg0, uint256 arg1, address arg2, uint256 arg3, uint256 arg4) public view returns (uint256) {
        require(arg0 != 0, "Invalid toAddress");
        require(arg2 != 0, "Invalid tokenContractAddress");
        require(arg1 > 0, "Invalid value");
        require(arg3 > block.timestamp, "Invalid expireTime");
        require(arg4 > 0, "Invalid sequenceId");
        uint256 var_h = 0x20 + (0x20 + (0x14 + (0x20 + (0x14 + (0x05 + (0x20 + var_h))))));
        return keccak256(memory[var_h:var_h + (var_k + var_h - var_h)]);
    }
    
    /// @custom:selector    0xed9989c1
    /// @custom:signature   Unresolved_ed9989c1(uint256 arg0) public view returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_ed9989c1(uint256 arg0) public view returns (uint256) {
        if (arg0 < 0x0a) {
            return store_d;
        }
    }
    
    /// @custom:selector    0xfc0f392d
    /// @custom:signature   Unresolved_fc0f392d() public
    function Unresolved_fc0f392d() public {
        require(0 < unresolved_2079fb9a, "Invalid signer");
        if (0 < unresolved_2079fb9a) {
            store_e = 0x01 | 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00 & store_e;
            emit Event_fb06bf5a(msg.sender);
        }
    }
}
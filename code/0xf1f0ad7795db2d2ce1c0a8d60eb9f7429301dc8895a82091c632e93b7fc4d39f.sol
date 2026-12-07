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
    address store_d; // storage slot: 0x00
    uint24 store_b; // storage slot: 0x00
    uint256 store_a; // storage slot: 0x00
    uint8 store_c; // storage slot: 0x00
    
    error RPD(uint256);
    fallback() external payable {
        if (msg.data.length) {
            if (0x60 - arg2) {
                address var_d = ecrecover(keccak256(memory[0x20:0x20 + (msg.data.length - 0x41 + 0x14)]), arg1 >> 0xf8, 0x80);
                require(memory[0x20], CustomError_898477d6());
                require((var_d == 0x403c92fa3623a5ffbba3054a4a24a55ceec73b13) * ret0.length, CustomError_898477d6());
                require(block.timestamp <= arg1 >> 0xe0, CustomError_898477d6());
                if (!(arg2 >> 0xf8)) {
                    payable(address(0x2d722c96f79d149dd21e9ef36f93fc12906ce9f8)).transfer(0);
                    revert();
                } else {
                    if (arg2 >> 0xf8 == 0x01) {
                        payable(address(0x2d722c96f79d149dd21e9ef36f93fc12906ce9f8)).transfer(0);
                        require(success);
                        (bool success, bytes memory ret0) = address(address(arg2 >> 0x38)).Unresolved_(memory[0x1c:0x1c + 0x24]); // staticcall
                        require(success);
                        if (0x77 < msg.data.length) {
                            if (arg3 == 0x32) {
                                (bool success, bytes memory ret0) = address(0).Unresolved_(memory[0x1c:0x1c + 0x04]); // staticcall
                                require(success, CustomError_898477d6());
                                require(arg3 == 0x01, CustomError_898477d6());
                                uint256 var_e = 0x0902f1ac * ((uint24(arg1) << uint8(arg1)) * (0x0186a0 - uint16(arg3 >> 0xd8))) / ((uint24(arg1) << uint8(arg1)) * (0x0186a0 - uint16(arg3 >> 0xd8)) + var_e * 0x0186a0);
                                require(0x022c0d9f * ((uint24(arg1) << uint8(arg1)) * (0x0186a0 - uint16(arg3 >> 0xd8))) / ((uint24(arg1) << uint8(arg1)) * (0x0186a0 - uint16(arg3 >> 0xd8)) + var_e * 0x0186a0) >= uint24(arg3 >> 0xb8) << arg3, CustomError_898477d6());
                                payable(address(0)).transfer(0);
                                revert();
                            } else {
                                if (arg3 == 0x33) {
                                    if (arg3 == 0) {
                                        payable(address(arg3 << 0x38 >> 0x60)).transfer(0);
                                        require(success);
                                    } else {
                                        if (arg3 == 0x01) {
                                            if (arg3 >= 0x01) {
                                                payable(address(arg3 << 0x38 >> 0x60)).transfer(0);
                                                require(success);
                                                require(!arg3, CustomError_898477d6());
                                            } else {
                                                payable(address(arg3 << 0x38 >> 0x60)).transfer(0);
                                                require(success);
                                            }
                                        } else {
                                            payable(address(arg3 << 0x38 >> 0x60)).transfer(0);
                                            require(success);
                                        }
                                    }
                                } else {
                                    if (arg3 == 0x34) {
                                        (bool success, bytes memory ret0) = address(address(this)).Unresolved_(memory[0x1c:0x1c + 0x44]); // staticcall
                                        if (success) {
                                            if (0xdd62ed3e >= 0x1fffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff) {
                                                payable(address(arg3 << 0x30 >> 0x60)).transfer(0);
                                            } else {
                                                payable(address(arg4 >> 0x60)).transfer(0);
                                            }
                                        }
                                        revert();
                                    } else {
                                        if (arg3 == 0x3c) {
                                            (bool success, bytes memory ret0) = address(0).Unresolved_(memory[0x1c:0x1c + 0x04]); // staticcall
                                            if (success) {
                                                (bool success, bytes memory ret0) = address(0).Unresolved_(memory[0x1c:0x1c + 0x44]); // staticcall
                                                require(success, CustomError_898477d6());
                                                require(0xf140a35a >= uint24(arg3 >> 0xc8) << arg3, CustomError_898477d6());
                                                require(arg3 == 0x01, CustomError_898477d6());
                                                if (arg3 != 0 && arg3 != 0x01) {
                                                    bytes32 var_f = arg3 << 0x38 >> 0x60;
                                                }
                                                payable(address(0)).transfer(0);
                                            }
                                            revert();
                                        } else {
                                            if (arg3 == 0x3d) {
                                                (bool success, bytes memory ret0) = address(0).Unresolved_(memory[0x1c:0x1c + 0x44]); // staticcall
                                                if (success) {
                                                    require(0x79a04876 >= uint24(arg3 >> 0xc8) << arg3, CustomError_898477d6());
                                                    payable(address(0)).transfer(0);
                                                }
                                                revert();
                                            } else {
                                                if (arg3 == 0x3e) {
                                                    if (arg3 == 0) {
                                                        if (arg4 >> 0x60 == 0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2 == 0x01) {
                                                            payable(address(0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2)).transfer(0);
                                                        } else {
                                                            (bool success, bytes memory ret0) = address(arg4 >> 0x60).Unresolved_(memory[0x1c:0x1c + 0x44]); // staticcall
                                                            if (success) {
                                                                payable(address(arg4 >> 0x60)).transfer(0);
                                                            }
                                                        }
                                                    } else {
                                                        if (arg3 == 0x01) {
                                                            if (arg4 >> 0x60 == 0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2 == 0x01) {
                                                                payable(address(0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2)).transfer(0);
                                                                if (success) {
                                                                    bytes32 var_f = uint24(arg1) << uint8(arg1);
                                                                    if (arg4 >> 0x60 == 0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2 == 0x01) {
                                                                        payable(address(arg3 << 0x30 >> 0x60)).transfer(var_f);
                                                                    } else {
                                                                        if (arg5 >> 0x60 == 0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2 == 0x01) {
                                                                            payable(address(arg3 << 0x30 >> 0x60)).transfer(0);
                                                                            if (success) {
                                                                                payable(address(0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2)).transfer(0xd0e30db0);
                                                                                if (success) {
                                                                                    payable(address(0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2)).transfer(0);
                                                                                }
                                                                            }
                                                                        } else {
                                                                            payable(address(arg3 << 0x30 >> 0x60)).transfer(0);
                                                                        }
                                                                    }
                                                                }
                                                            } else {
                                                                (bool success, bytes memory ret0) = address(arg4 >> 0x60).Unresolved_(memory[0x1c:0x1c + 0x44]); // staticcall
                                                                if (success) {
                                                                    payable(address(arg4 >> 0x60)).transfer(0);
                                                                }
                                                            }
                                                        } else {
                                                            if (arg4 >> 0x60 == 0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2 == 0x01) {
                                                                payable(address(0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2)).transfer(0);
                                                                if (success) {
                                                                    bytes32 var_f = uint24(arg1) << uint8(arg1);
                                                                    payable(address(arg5 >> 0x60)).transfer(var_f);
                                                                }
                                                            } else {
                                                                (bool success, bytes memory ret0) = address(arg4 >> 0x60).Unresolved_(memory[0x1c:0x1c + 0x44]); // staticcall
                                                                if (success) {
                                                                    payable(address(arg4 >> 0x60)).transfer(0);
                                                                }
                                                            }
                                                        }
                                                    }
                                                    revert();
                                                } else {
                                                    if (arg3 == 0x3f) {
                                                        if (arg3 == 0) {
                                                            payable(address(arg3 << 0x38 >> 0x60)).transfer(0);
                                                            require(success);
                                                        } else {
                                                            if (arg3 == 0x01) {
                                                                if (arg3 >= 0x01) {
                                                                    payable(address(arg3 << 0x38 >> 0x60)).transfer(0);
                                                                    require(success);
                                                                    require(!arg3, CustomError_898477d6());
                                                                } else {
                                                                    payable(address(arg3 << 0x38 >> 0x60)).transfer(0);
                                                                    require(success);
                                                                }
                                                            } else {
                                                                payable(address(arg3 << 0x38 >> 0x60)).transfer(0);
                                                                require(success);
                                                            }
                                                        }
                                                    } else {
                                                        if (arg3 == 0x40) {
                                                            if (arg3 == 0) {
                                                                payable(address(0)).transfer(0);
                                                                require(success);
                                                            } else {
                                                                if (arg3 == 0x01) {
                                                                    payable(address(0)).transfer(0);
                                                                    require(success);
                                                                    require(!arg3, CustomError_898477d6());
                                                                } else {
                                                                    payable(address(0)).transfer(0);
                                                                    require(success);
                                                                }
                                                            }
                                                        } else {
                                                            if (arg3 == 0x47) {
                                                                if (arg3 != 0 && arg3 != 0x01) {
                                                                    bytes32 var_f = arg5 >> 0x60;
                                                                }
                                                                payable(address(0)).transfer(0);
                                                                require(!success, CustomError_898477d6());
                                                            } else {
                                                                require(arg3 == 0x4b, CustomError_898477d6());
                                                                (bool success, bytes memory ret0) = address(0).Unresolved_(memory[0x1c:0x1c + 0x04]); // staticcall
                                                                require(success, CustomError_898477d6());
                                                                require(arg3 == 0x01, CustomError_898477d6());
                                                                require((uint24(arg1) << uint8(arg1)) * (0x0de0b6b3a7640000 - 0xfffd8963efd1fc6a506488495d951d5263988d25) / 0x0de0b6b3a7640000 * 0 / ((uint24(arg1) << uint8(arg1)) * (0x0de0b6b3a7640000 - 0xfffd8963efd1fc6a506488495d951d5263988d25) / 0x0de0b6b3a7640000 + var_f) >= uint24(arg3 >> 0xc8) << arg3, CustomError_898477d6());
                                                                payable(address(0)).transfer(0);
                                                                revert();
                                                            }
                                                        }
                                                    }
                                                }
                                            }
                                        }
                                    }
                                }
                            }
                        }
                    } else {
                        store_a = arg1;
                        (bool success, bytes memory ret0) = address(address(arg2 >> 0x38)).Unresolved_(memory[0x1c:0x1c + 0x24]); // staticcall
                        revert();
                    }
                }
            } else {
                if (msg.data.length == 0x84) {
                    require(store_a - 0x01, CustomError_898477d6());
                    store_a = 0x01;
                    payable(address(0x2d722c96f79d149dd21e9ef36f93fc12906ce9f8)).transfer(0);
                    require(success);
                } else {
                    if (msg.data.length == 0xa4 && arg4 == 0x01) {
                        (bool success, bytes memory ret0) = address(msg.sender).Unresolved_(memory[0x1c:0x1c + 0x04]); // staticcall
                        require(success);
                        payable(address(msg.sender)).transfer(0);
                        require(success);
                    }
                }
            }
        }
    }
    
}
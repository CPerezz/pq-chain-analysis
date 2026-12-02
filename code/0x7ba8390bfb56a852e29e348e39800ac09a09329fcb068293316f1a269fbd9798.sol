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
    uint256 store_a; // storage slot: 0x00
    
    event OwnerChanged(address);
    fallback() external payable {
        require(msg.data.length >= 0x04);
        if (var_g != 0xa6f9dae1) {
            if (var_g != 0x9fa43b24) {
                if (var_g != 0x77f0f67b) {
                    if (var_g != 0x68559884) {
                        if (var_g != 0xe752ac67) {
                            if (var_g != 0x049afdbf) {
                                if (var_g != 0xc9162298) {
                                    if (var_g != 0xf6acc645) {
                                        if (var_g != 0x1c54e580) {
                                            require(var_g == 0x8da5cb5b);
                                            return store_a;
                                        } else {
                                            require(arg0 < 0x010000000000000000000000000000000000000000);
                                            require(arg2 < 0x010000000000000000000000000000000000000000);
                                            require(arg3 < 0x010000000000000000000000000000000000000000);
                                            require(msg.data[0x04 + arg4] <= 0x41);
                                            require(address(arg0).code.length);
                                            require(address(this) ^ arg0);
                                            (bool success, bytes memory ret0) = address(arg0).Unresolved_(memory[0x029c:0x029c + 0x24]); // staticcall
                                            require(success);
                                            require(arg1 > 0 & var_k >= arg1);
                                            uint256 var_l = var_l + 0x20;
                                            if (var_l < 0x0340) {
                                                uint256 var_l = var_l + 0x20;
                                                if (var_l < 0x0340) {
                                                    uint256 var_l = var_l + 0x20;
                                                    if (var_l < 0x0340) {
                                                        uint256 var_l = var_l + 0x20;
                                                        if (var_l < 0x0340) {
                                                            uint256 var_l = var_l + 0x20;
                                                            if (var_l < 0x0340) {
                                                                uint256 var_l = var_l + 0x20;
                                                                if (var_l < 0x0340) {
                                                                    uint256 var_l = var_l + 0x20;
                                                                    if (var_l < 0x0340) {
                                                                        uint256 var_l = var_l + 0x20;
                                                                        if (var_l < 0x0340) {
                                                                            uint256 var_l = var_l + 0x20;
                                                                            if (var_l < 0x0340) {
                                                                                uint256 var_l = var_l + 0x20;
                                                                                if (var_l < 0x0340) {
                                                                                    uint256 var_l = var_l + 0x20;
                                                                                    if (var_l < 0x0340) {
                                                                                        uint256 var_l = var_l + 0x20;
                                                                                        if (var_l < 0x0340) {
                                                                                            uint256 var_l = var_l + 0x20;
                                                                                            if (var_l < 0x0340) {
                                                                                                uint256 var_l = var_l + 0x20;
                                                                                                if (var_l < 0x0340) {
                                                                                                    uint256 var_l = var_l + 0x20;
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
                                                        }
                                                    }
                                                }
                                            }
                                        }
                                    } else {
                                        require(arg0 < 0x010000000000000000000000000000000000000000);
                                        require(arg1 < 0x010000000000000000000000000000000000000000);
                                        require(arg2 < 0x010000000000000000000000000000000000000000);
                                        require(arg4 < 0x010000000000000000000000000000000000000000);
                                        uint256 var_h = msg.data[0x04 + arg6:0x04 + arg6 + 0x0204];
                                        require(msg.data[0x04 + arg6] <= 0x01e4);
                                        uint256 var_n = msg.data[0x04 + arg7:0x04 + arg7 + 0x0204];
                                        require(msg.data[0x04 + arg7] <= 0x01e4);
                                        require(msg.data[0x04 + arg8] <= 0x41);
                                        uint256 var_y = var_y + 0x20;
                                        if (var_y >= 0x0680) {
                                            (bool success, bytes memory ret0) = address(0x04).Unresolved_00000000{ gas: 0x12 + (0x20 + var_h) / 0x0a, value: 0 }(var_ah); // call
                                            require(success);
                                            uint256 var_ai = 0x20 + (0x0100 + var_h + 0x1f - (0x0100 + var_h - 0x01) % 0x20);
                                            (bool success, bytes memory ret0) = address(0x04).Unresolved_00000000{ gas: 0x12 + (0x20 + var_n) / 0x0a, value: 0 }(var_aj); // call
                                            require(success);
                                            (bool success, bytes memory ret0) = address(0x04).Unresolved_00000000{ gas: 0x42, value: 0 }(var_av, var_aw, var_ax, var_ay, var_az, var_ba, var_bb); // call
                                            var_ai = keccak256(memory[0x07e0:0x07e0 + (0xa0 + var_ao)]);
                                            (bool success, bytes memory ret0) = address(0x04).Unresolved_00000000{ gas: 0x52, value: 0 }(var_be, var_bf, var_bg, var_bh, var_bi, var_bj, var_bk); // call
                                            var_bm = keccak256(memory[0x0ae0:0x0ae0 + (0x20 + var_ao)]);
                                        } else {
                                            uint256 var_y = var_y + 0x20;
                                            if (var_y >= 0x0680) {
                                                (bool success, bytes memory ret0) = address(0x04).Unresolved_00000000{ gas: 0x12 + (0x20 + arg0) / 0x0a, value: 0 }(var_ah); // call
                                                require(success);
                                                (bool success, bytes memory ret0) = address(0x04).Unresolved_00000000{ gas: 0x12 + (0x20 + var_n) / 0x0a, value: 0 }(var_aj); // call
                                                require(success);
                                            } else {
                                                uint256 var_y = var_y + 0x20;
                                                if (var_y >= 0x0680) {
                                                    (bool success, bytes memory ret0) = address(0x04).Unresolved_00000000{ gas: 0x12 + (0x20 + arg0) / 0x0a, value: 0 }(var_ah); // call
                                                    require(success);
                                                    (bool success, bytes memory ret0) = address(0x04).Unresolved_00000000{ gas: 0x12 + (0x20 + var_n) / 0x0a, value: 0 }(var_aj); // call
                                                    require(success);
                                                } else {
                                                    uint256 var_y = var_y + 0x20;
                                                    if (var_y >= 0x0680) {
                                                        (bool success, bytes memory ret0) = address(0x04).Unresolved_00000000{ gas: 0x12 + (0x20 + arg0) / 0x0a, value: 0 }(var_ah); // call
                                                        require(success);
                                                        (bool success, bytes memory ret0) = address(0x04).Unresolved_00000000{ gas: 0x12 + (0x20 + var_n) / 0x0a, value: 0 }(var_aj); // call
                                                        require(success);
                                                    } else {
                                                        uint256 var_y = var_y + 0x20;
                                                        if (var_y >= 0x0680) {
                                                            (bool success, bytes memory ret0) = address(0x04).Unresolved_00000000{ gas: 0x12 + (0x20 + arg0) / 0x0a, value: 0 }(var_ah); // call
                                                            require(success);
                                                            (bool success, bytes memory ret0) = address(0x04).Unresolved_00000000{ gas: 0x12 + (0x20 + var_n) / 0x0a, value: 0 }(var_aj); // call
                                                            require(success);
                                                        } else {
                                                            uint256 var_y = var_y + 0x20;
                                                            if (var_y >= 0x0680) {
                                                                (bool success, bytes memory ret0) = address(0x04).Unresolved_00000000{ gas: 0x12 + (0x20 + arg0) / 0x0a, value: 0 }(var_ah); // call
                                                                require(success);
                                                                (bool success, bytes memory ret0) = address(0x04).Unresolved_00000000{ gas: 0x12 + (0x20 + var_n) / 0x0a, value: 0 }(var_aj); // call
                                                                require(success);
                                                            } else {
                                                                uint256 var_y = var_y + 0x20;
                                                                if (var_y >= 0x0680) {
                                                                    (bool success, bytes memory ret0) = address(0x04).Unresolved_00000000{ gas: 0x12 + (0x20 + arg0) / 0x0a, value: 0 }(var_ah); // call
                                                                    require(success);
                                                                    (bool success, bytes memory ret0) = address(0x04).Unresolved_00000000{ gas: 0x12 + (0x20 + var_n) / 0x0a, value: 0 }(var_aj); // call
                                                                    require(success);
                                                                } else {
                                                                    uint256 var_y = var_y + 0x20;
                                                                    if (var_y >= 0x0680) {
                                                                        (bool success, bytes memory ret0) = address(0x04).Unresolved_00000000{ gas: 0x12 + (0x20 + arg0) / 0x0a, value: 0 }(var_ah); // call
                                                                        require(success);
                                                                        (bool success, bytes memory ret0) = address(0x04).Unresolved_00000000{ gas: 0x12 + (0x20 + var_n) / 0x0a, value: 0 }(var_aj); // call
                                                                        require(success);
                                                                    } else {
                                                                        uint256 var_y = var_y + 0x20;
                                                                        if (var_y >= 0x0680) {
                                                                            (bool success, bytes memory ret0) = address(0x04).Unresolved_00000000{ gas: 0x12 + (0x20 + arg0) / 0x0a, value: 0 }(var_ah); // call
                                                                            require(success);
                                                                            (bool success, bytes memory ret0) = address(0x04).Unresolved_00000000{ gas: 0x12 + (0x20 + var_n) / 0x0a, value: 0 }(var_aj); // call
                                                                            require(success);
                                                                        } else {
                                                                            uint256 var_y = var_y + 0x20;
                                                                            if (var_y >= 0x0680) {
                                                                                (bool success, bytes memory ret0) = address(0x04).Unresolved_00000000{ gas: 0x12 + (0x20 + arg0) / 0x0a, value: 0 }(var_ah); // call
                                                                                require(success);
                                                                                (bool success, bytes memory ret0) = address(0x04).Unresolved_00000000{ gas: 0x12 + (0x20 + var_n) / 0x0a, value: 0 }(var_aj); // call
                                                                                require(success);
                                                                            } else {
                                                                                uint256 var_y = var_y + 0x20;
                                                                                if (var_y >= 0x0680) {
                                                                                    (bool success, bytes memory ret0) = address(0x04).Unresolved_00000000{ gas: 0x12 + (0x20 + arg0) / 0x0a, value: 0 }(var_ah); // call
                                                                                    require(success);
                                                                                    (bool success, bytes memory ret0) = address(0x04).Unresolved_00000000{ gas: 0x12 + (0x20 + var_n) / 0x0a, value: 0 }(var_aj); // call
                                                                                    require(success);
                                                                                } else {
                                                                                    uint256 var_y = var_y + 0x20;
                                                                                    if (var_y >= 0x0680) {
                                                                                        (bool success, bytes memory ret0) = address(0x04).Unresolved_00000000{ gas: 0x12 + (0x20 + arg0) / 0x0a, value: 0 }(var_ah); // call
                                                                                        require(success);
                                                                                        (bool success, bytes memory ret0) = address(0x04).Unresolved_00000000{ gas: 0x12 + (0x20 + var_n) / 0x0a, value: 0 }(var_aj); // call
                                                                                        require(success);
                                                                                    } else {
                                                                                        uint256 var_y = var_y + 0x20;
                                                                                        if (var_y >= 0x0680) {
                                                                                            (bool success, bytes memory ret0) = address(0x04).Unresolved_00000000{ gas: 0x12 + (0x20 + arg0) / 0x0a, value: 0 }(var_ah); // call
                                                                                            require(success);
                                                                                            (bool success, bytes memory ret0) = address(0x04).Unresolved_00000000{ gas: 0x12 + (0x20 + var_n) / 0x0a, value: 0 }(var_aj); // call
                                                                                            require(success);
                                                                                        } else {
                                                                                            uint256 var_y = var_y + 0x20;
                                                                                            if (var_y >= 0x0680) {
                                                                                                (bool success, bytes memory ret0) = address(0x04).Unresolved_00000000{ gas: 0x12 + (0x20 + arg0) / 0x0a, value: 0 }(var_ah); // call
                                                                                                require(success);
                                                                                                (bool success, bytes memory ret0) = address(0x04).Unresolved_00000000{ gas: 0x12 + (0x20 + var_n) / 0x0a, value: 0 }(var_aj); // call
                                                                                                require(success);
                                                                                            } else {
                                                                                                uint256 var_y = var_y + 0x20;
                                                                                                if (var_y >= 0x0680) {
                                                                                                    (bool success, bytes memory ret0) = address(0x04).Unresolved_00000000{ gas: 0x12 + (0x20 + arg0) / 0x0a, value: 0 }(var_ah); // call
                                                                                                    require(success);
                                                                                                    (bool success, bytes memory ret0) = address(0x04).Unresolved_00000000{ gas: 0x12 + (0x20 + var_n) / 0x0a, value: 0 }(var_aj); // call
                                                                                                    require(success);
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
                                                        }
                                                    }
                                                }
                                            }
                                        }
                                    }
                                } else {
                                    require(arg0 < 0x010000000000000000000000000000000000000000);
                                    require(arg2 < 0x010000000000000000000000000000000000000000);
                                    require(arg4 < 0x010000000000000000000000000000000000000000);
                                    uint256 var_h = msg.data[0x04 + arg5:0x04 + arg5 + 0x0204];
                                    require(msg.data[0x04 + arg5] <= 0x01e4);
                                    require(msg.data[0x04 + arg6] <= 0x41);
                                    require(arg1 > 0);
                                    uint256 var_bq = var_bq + 0x20;
                                    if (var_bq >= 0x0440) {
                                        (bool success, bytes memory ret0) = address(0x04).Unresolved_00000000{ gas: 0x12 + (0x20 + var_h) / 0x0a, value: 0 }(var_ah); // call
                                        require(success);
                                        var_bs = keccak256(memory[0x04c0:0x04c0 + 0x80]);
                                        (bool success, bytes memory ret0) = address(0x04).Unresolved_00000000{ gas: 0x42, value: 0 }(var_bz, var_ca, var_av, var_aw, var_ax, var_ay, var_az, var_ba, var_bb); // call
                                        (bool success, bytes memory ret0) = address(0x04).Unresolved_00000000{ gas: 0x12 + (0x20 + (0x20 + var_by)) / 0x0a, value: 0 }(var_cb, var_cc); // call
                                        require(success);
                                        (bool success, bytes memory ret0) = address(0x04).Unresolved_00000000{ gas: 0x45, value: 0 }(var_bk, var_ce, var_cf, var_cg, var_ch, var_ci, var_cj, var_ck, var_cl); // call
                                        uint256 var_cm = 0x20 + var_cn;
                                    } else {
                                        uint256 var_bq = var_bq + 0x20;
                                        if (var_bq >= 0x0440) {
                                            (bool success, bytes memory ret0) = address(0x04).Unresolved_00000000{ gas: 0x12 + (0x20 + arg0) / 0x0a, value: 0 }(var_ah); // call
                                            require(success);
                                        } else {
                                            uint256 var_bq = var_bq + 0x20;
                                            if (var_bq >= 0x0440) {
                                                (bool success, bytes memory ret0) = address(0x04).Unresolved_00000000{ gas: 0x12 + (0x20 + arg0) / 0x0a, value: 0 }(var_ah); // call
                                                require(success);
                                            } else {
                                                uint256 var_bq = var_bq + 0x20;
                                                if (var_bq >= 0x0440) {
                                                    (bool success, bytes memory ret0) = address(0x04).Unresolved_00000000{ gas: 0x12 + (0x20 + arg0) / 0x0a, value: 0 }(var_ah); // call
                                                    require(success);
                                                } else {
                                                    uint256 var_bq = var_bq + 0x20;
                                                    if (var_bq >= 0x0440) {
                                                        (bool success, bytes memory ret0) = address(0x04).Unresolved_00000000{ gas: 0x12 + (0x20 + arg0) / 0x0a, value: 0 }(var_ah); // call
                                                        require(success);
                                                    } else {
                                                        uint256 var_bq = var_bq + 0x20;
                                                        if (var_bq >= 0x0440) {
                                                            (bool success, bytes memory ret0) = address(0x04).Unresolved_00000000{ gas: 0x12 + (0x20 + arg0) / 0x0a, value: 0 }(var_ah); // call
                                                            require(success);
                                                        } else {
                                                            uint256 var_bq = var_bq + 0x20;
                                                            if (var_bq >= 0x0440) {
                                                                (bool success, bytes memory ret0) = address(0x04).Unresolved_00000000{ gas: 0x12 + (0x20 + arg0) / 0x0a, value: 0 }(var_ah); // call
                                                                require(success);
                                                            } else {
                                                                uint256 var_bq = var_bq + 0x20;
                                                                if (var_bq >= 0x0440) {
                                                                    (bool success, bytes memory ret0) = address(0x04).Unresolved_00000000{ gas: 0x12 + (0x20 + arg0) / 0x0a, value: 0 }(var_ah); // call
                                                                    require(success);
                                                                } else {
                                                                    uint256 var_bq = var_bq + 0x20;
                                                                    if (var_bq >= 0x0440) {
                                                                        (bool success, bytes memory ret0) = address(0x04).Unresolved_00000000{ gas: 0x12 + (0x20 + arg0) / 0x0a, value: 0 }(var_ah); // call
                                                                        require(success);
                                                                    } else {
                                                                        uint256 var_bq = var_bq + 0x20;
                                                                        if (var_bq >= 0x0440) {
                                                                            (bool success, bytes memory ret0) = address(0x04).Unresolved_00000000{ gas: 0x12 + (0x20 + arg0) / 0x0a, value: 0 }(var_ah); // call
                                                                            require(success);
                                                                        } else {
                                                                            uint256 var_bq = var_bq + 0x20;
                                                                            if (var_bq >= 0x0440) {
                                                                                (bool success, bytes memory ret0) = address(0x04).Unresolved_00000000{ gas: 0x12 + (0x20 + arg0) / 0x0a, value: 0 }(var_ah); // call
                                                                                require(success);
                                                                            } else {
                                                                                uint256 var_bq = var_bq + 0x20;
                                                                                if (var_bq >= 0x0440) {
                                                                                    (bool success, bytes memory ret0) = address(0x04).Unresolved_00000000{ gas: 0x12 + (0x20 + arg0) / 0x0a, value: 0 }(var_ah); // call
                                                                                    require(success);
                                                                                } else {
                                                                                    uint256 var_bq = var_bq + 0x20;
                                                                                    if (var_bq >= 0x0440) {
                                                                                        (bool success, bytes memory ret0) = address(0x04).Unresolved_00000000{ gas: 0x12 + (0x20 + arg0) / 0x0a, value: 0 }(var_ah); // call
                                                                                        require(success);
                                                                                    } else {
                                                                                        uint256 var_bq = var_bq + 0x20;
                                                                                        if (var_bq >= 0x0440) {
                                                                                            (bool success, bytes memory ret0) = address(0x04).Unresolved_00000000{ gas: 0x12 + (0x20 + arg0) / 0x0a, value: 0 }(var_ah); // call
                                                                                            require(success);
                                                                                        } else {
                                                                                            uint256 var_bq = var_bq + 0x20;
                                                                                            if (var_bq >= 0x0440) {
                                                                                                (bool success, bytes memory ret0) = address(0x04).Unresolved_00000000{ gas: 0x12 + (0x20 + arg0) / 0x0a, value: 0 }(var_ah); // call
                                                                                                require(success);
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
                                                    }
                                                }
                                            }
                                        }
                                    }
                                }
                            } else {
                                require(arg0 < 0x010000000000000000000000000000000000000000);
                                require(arg1 < 0x010000000000000000000000000000000000000000);
                                require(arg2 < 0x010000000000000000000000000000000000000000);
                                require(arg3 < 0x010000000000000000000000000000000000000000);
                                require(arg8 < 0x010000000000000000000000000000000000000000);
                                uint256 var_h = msg.data[0x04 + arg9:0x04 + arg9 + 0x0204];
                                require(msg.data[0x04 + arg9] <= 0x01e4);
                                require(msg.data[0x04 + arg10] <= 0x41);
                                uint256 var_bq = var_bq + 0x20;
                                if (var_bq >= 0x0440) {
                                    (bool success, bytes memory ret0) = address(0x04).Unresolved_00000000{ gas: 0x12 + (0x20 + var_h) / 0x0a, value: 0 }(var_ah); // call
                                    require(success);
                                } else {
                                    uint256 var_bq = var_bq + 0x20;
                                    if (var_bq >= 0x0440) {
                                        (bool success, bytes memory ret0) = address(0x04).Unresolved_00000000{ gas: 0x12 + (0x20 + arg0) / 0x0a, value: 0 }(var_ah); // call
                                        require(success);
                                    } else {
                                        uint256 var_bq = var_bq + 0x20;
                                        if (var_bq >= 0x0440) {
                                            (bool success, bytes memory ret0) = address(0x04).Unresolved_00000000{ gas: 0x12 + (0x20 + arg0) / 0x0a, value: 0 }(var_ah); // call
                                            require(success);
                                        } else {
                                            uint256 var_bq = var_bq + 0x20;
                                            if (var_bq >= 0x0440) {
                                                (bool success, bytes memory ret0) = address(0x04).Unresolved_00000000{ gas: 0x12 + (0x20 + arg0) / 0x0a, value: 0 }(var_ah); // call
                                                require(success);
                                            } else {
                                                uint256 var_bq = var_bq + 0x20;
                                                if (var_bq >= 0x0440) {
                                                    (bool success, bytes memory ret0) = address(0x04).Unresolved_00000000{ gas: 0x12 + (0x20 + arg0) / 0x0a, value: 0 }(var_ah); // call
                                                    require(success);
                                                } else {
                                                    uint256 var_bq = var_bq + 0x20;
                                                    if (var_bq >= 0x0440) {
                                                        (bool success, bytes memory ret0) = address(0x04).Unresolved_00000000{ gas: 0x12 + (0x20 + arg0) / 0x0a, value: 0 }(var_ah); // call
                                                        require(success);
                                                    } else {
                                                        uint256 var_bq = var_bq + 0x20;
                                                        if (var_bq >= 0x0440) {
                                                            (bool success, bytes memory ret0) = address(0x04).Unresolved_00000000{ gas: 0x12 + (0x20 + arg0) / 0x0a, value: 0 }(var_ah); // call
                                                            require(success);
                                                        } else {
                                                            uint256 var_bq = var_bq + 0x20;
                                                            if (var_bq >= 0x0440) {
                                                                (bool success, bytes memory ret0) = address(0x04).Unresolved_00000000{ gas: 0x12 + (0x20 + arg0) / 0x0a, value: 0 }(var_ah); // call
                                                                require(success);
                                                            } else {
                                                                uint256 var_bq = var_bq + 0x20;
                                                                if (var_bq >= 0x0440) {
                                                                    (bool success, bytes memory ret0) = address(0x04).Unresolved_00000000{ gas: 0x12 + (0x20 + arg0) / 0x0a, value: 0 }(var_ah); // call
                                                                    require(success);
                                                                } else {
                                                                    uint256 var_bq = var_bq + 0x20;
                                                                    if (var_bq >= 0x0440) {
                                                                        (bool success, bytes memory ret0) = address(0x04).Unresolved_00000000{ gas: 0x12 + (0x20 + arg0) / 0x0a, value: 0 }(var_ah); // call
                                                                        require(success);
                                                                    } else {
                                                                        uint256 var_bq = var_bq + 0x20;
                                                                        if (var_bq >= 0x0440) {
                                                                            (bool success, bytes memory ret0) = address(0x04).Unresolved_00000000{ gas: 0x12 + (0x20 + arg0) / 0x0a, value: 0 }(var_ah); // call
                                                                            require(success);
                                                                        } else {
                                                                            uint256 var_bq = var_bq + 0x20;
                                                                            if (var_bq >= 0x0440) {
                                                                                (bool success, bytes memory ret0) = address(0x04).Unresolved_00000000{ gas: 0x12 + (0x20 + arg0) / 0x0a, value: 0 }(var_ah); // call
                                                                                require(success);
                                                                            } else {
                                                                                uint256 var_bq = var_bq + 0x20;
                                                                                if (var_bq >= 0x0440) {
                                                                                    (bool success, bytes memory ret0) = address(0x04).Unresolved_00000000{ gas: 0x12 + (0x20 + arg0) / 0x0a, value: 0 }(var_ah); // call
                                                                                    require(success);
                                                                                } else {
                                                                                    uint256 var_bq = var_bq + 0x20;
                                                                                    if (var_bq >= 0x0440) {
                                                                                        (bool success, bytes memory ret0) = address(0x04).Unresolved_00000000{ gas: 0x12 + (0x20 + arg0) / 0x0a, value: 0 }(var_ah); // call
                                                                                        require(success);
                                                                                    } else {
                                                                                        uint256 var_bq = var_bq + 0x20;
                                                                                        if (var_bq >= 0x0440) {
                                                                                            (bool success, bytes memory ret0) = address(0x04).Unresolved_00000000{ gas: 0x12 + (0x20 + arg0) / 0x0a, value: 0 }(var_ah); // call
                                                                                            require(success);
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
                                                }
                                            }
                                        }
                                    }
                                }
                            }
                        } else {
                            require(arg0 < 0x010000000000000000000000000000000000000000);
                            require(arg1 < 0x010000000000000000000000000000000000000000);
                            require(arg2 < 0x010000000000000000000000000000000000000000);
                            require(arg4 < 0x010000000000000000000000000000000000000000);
                            uint256 var_h = msg.data[0x04 + arg6:0x04 + arg6 + 0x0204];
                            require(msg.data[0x04 + arg6] <= 0x01e4);
                            uint256 var_n = msg.data[0x04 + arg7:0x04 + arg7 + 0x0204];
                            require(msg.data[0x04 + arg7] <= 0x01e4);
                            uint256 var_x = var_x + 0x20;
                            if (var_x >= 0x05c0) {
                                (bool success, bytes memory ret0) = address(0x04).Unresolved_00000000{ gas: 0x12 + (0x20 + var_h) / 0x0a, value: 0 }(var_ah); // call
                                require(success);
                                uint256 var_ab = 0x20 + (0x0100 + var_h + 0x1f - (0x0100 + var_h - 0x01) % 0x20);
                                (bool success, bytes memory ret0) = address(0x04).Unresolved_00000000{ gas: 0x12 + (0x20 + var_n) / 0x0a, value: 0 }(var_aj); // call
                                require(success);
                                if (0x0600 + var_ab + (var_cz + 0x1f - (var_cz - 0x01) % 0x20) >= 0x0700) {
                                    uint256 var_cy = var_cy - 0x20;
                                    if (var_cy >= 0x0700) {
                                        (bool success, bytes memory ret0) = address(0x04).Unresolved_00000000{ gas: 0x42, value: 0 }(var_av, var_aw, var_ax, var_ay, var_az, var_ba, var_bb, var_db, var_aj); // call
                                        var_ai = keccak256(memory[0x07e0:0x07e0 + (0xa0 + var_da)]);
                                        (bool success, bytes memory ret0) = address(0x04).Unresolved_00000000{ gas: 0x52, value: 0 }(var_be, var_bf, var_bg, var_bh, var_bi, var_bj, var_bk, var_ce, var_cf, var_cg, var_ch, var_ci, var_cj, var_ck, var_cl, var_dc, var_dd, var_de, var_df, var_dg, var_dh); // call
                                        var_bm = keccak256(memory[0x0ae0:0x0ae0 + (0x20 + var_da)]);
                                    } else {
                                        (bool success, bytes memory ret0) = address(0x04).Unresolved_00000000{ gas: 0x42, value: 0 }(var_av, var_aw, var_ax, var_ay, var_az, var_ba, var_bb, var_db, var_aj); // call
                                        var_ai = keccak256(memory[0x07e0:0x07e0 + (0xa0 + var_da)]);
                                        (bool success, bytes memory ret0) = address(0x04).Unresolved_00000000{ gas: 0x52, value: 0 }(var_be, var_bf, var_bg, var_bh, var_bi, var_bj, var_bk, var_ce, var_cf, var_cg, var_ch, var_ci, var_cj, var_ck, var_cl, var_dc, var_dd, var_de, var_df, var_dg, var_dh); // call
                                        var_bm = keccak256(memory[0x0ae0:0x0ae0 + (0x20 + var_di)]);
                                    }
                                }
                            } else {
                                uint256 var_x = var_x + 0x20;
                                if (var_x >= 0x05c0) {
                                    (bool success, bytes memory ret0) = address(0x04).Unresolved_00000000{ gas: 0x12 + (0x20 + arg0) / 0x0a, value: 0 }(var_ah); // call
                                    require(success);
                                    (bool success, bytes memory ret0) = address(0x04).Unresolved_00000000{ gas: 0x12 + (0x20 + var_n) / 0x0a, value: 0 }(var_aj); // call
                                    require(success);
                                } else {
                                    uint256 var_x = var_x + 0x20;
                                    if (var_x >= 0x05c0) {
                                        (bool success, bytes memory ret0) = address(0x04).Unresolved_00000000{ gas: 0x12 + (0x20 + arg0) / 0x0a, value: 0 }(var_ah); // call
                                        require(success);
                                        (bool success, bytes memory ret0) = address(0x04).Unresolved_00000000{ gas: 0x12 + (0x20 + var_n) / 0x0a, value: 0 }(var_aj); // call
                                        require(success);
                                    } else {
                                        uint256 var_x = var_x + 0x20;
                                        if (var_x >= 0x05c0) {
                                            (bool success, bytes memory ret0) = address(0x04).Unresolved_00000000{ gas: 0x12 + (0x20 + arg0) / 0x0a, value: 0 }(var_ah); // call
                                            require(success);
                                            (bool success, bytes memory ret0) = address(0x04).Unresolved_00000000{ gas: 0x12 + (0x20 + var_n) / 0x0a, value: 0 }(var_aj); // call
                                            require(success);
                                        } else {
                                            uint256 var_x = var_x + 0x20;
                                            if (var_x >= 0x05c0) {
                                                (bool success, bytes memory ret0) = address(0x04).Unresolved_00000000{ gas: 0x12 + (0x20 + arg0) / 0x0a, value: 0 }(var_ah); // call
                                                require(success);
                                                (bool success, bytes memory ret0) = address(0x04).Unresolved_00000000{ gas: 0x12 + (0x20 + var_n) / 0x0a, value: 0 }(var_aj); // call
                                                require(success);
                                            } else {
                                                uint256 var_x = var_x + 0x20;
                                                if (var_x >= 0x05c0) {
                                                    (bool success, bytes memory ret0) = address(0x04).Unresolved_00000000{ gas: 0x12 + (0x20 + arg0) / 0x0a, value: 0 }(var_ah); // call
                                                    require(success);
                                                    (bool success, bytes memory ret0) = address(0x04).Unresolved_00000000{ gas: 0x12 + (0x20 + var_n) / 0x0a, value: 0 }(var_aj); // call
                                                    require(success);
                                                } else {
                                                    uint256 var_x = var_x + 0x20;
                                                    if (var_x >= 0x05c0) {
                                                        (bool success, bytes memory ret0) = address(0x04).Unresolved_00000000{ gas: 0x12 + (0x20 + arg0) / 0x0a, value: 0 }(var_ah); // call
                                                        require(success);
                                                        (bool success, bytes memory ret0) = address(0x04).Unresolved_00000000{ gas: 0x12 + (0x20 + var_n) / 0x0a, value: 0 }(var_aj); // call
                                                        require(success);
                                                    } else {
                                                        uint256 var_x = var_x + 0x20;
                                                        if (var_x >= 0x05c0) {
                                                            (bool success, bytes memory ret0) = address(0x04).Unresolved_00000000{ gas: 0x12 + (0x20 + arg0) / 0x0a, value: 0 }(var_ah); // call
                                                            require(success);
                                                            (bool success, bytes memory ret0) = address(0x04).Unresolved_00000000{ gas: 0x12 + (0x20 + var_n) / 0x0a, value: 0 }(var_aj); // call
                                                            require(success);
                                                        } else {
                                                            uint256 var_x = var_x + 0x20;
                                                            if (var_x >= 0x05c0) {
                                                                (bool success, bytes memory ret0) = address(0x04).Unresolved_00000000{ gas: 0x12 + (0x20 + arg0) / 0x0a, value: 0 }(var_ah); // call
                                                                require(success);
                                                                (bool success, bytes memory ret0) = address(0x04).Unresolved_00000000{ gas: 0x12 + (0x20 + var_n) / 0x0a, value: 0 }(var_aj); // call
                                                                require(success);
                                                            } else {
                                                                uint256 var_x = var_x + 0x20;
                                                                if (var_x >= 0x05c0) {
                                                                    (bool success, bytes memory ret0) = address(0x04).Unresolved_00000000{ gas: 0x12 + (0x20 + arg0) / 0x0a, value: 0 }(var_ah); // call
                                                                    require(success);
                                                                    (bool success, bytes memory ret0) = address(0x04).Unresolved_00000000{ gas: 0x12 + (0x20 + var_n) / 0x0a, value: 0 }(var_aj); // call
                                                                    require(success);
                                                                } else {
                                                                    uint256 var_x = var_x + 0x20;
                                                                    if (var_x >= 0x05c0) {
                                                                        (bool success, bytes memory ret0) = address(0x04).Unresolved_00000000{ gas: 0x12 + (0x20 + arg0) / 0x0a, value: 0 }(var_ah); // call
                                                                        require(success);
                                                                        (bool success, bytes memory ret0) = address(0x04).Unresolved_00000000{ gas: 0x12 + (0x20 + var_n) / 0x0a, value: 0 }(var_aj); // call
                                                                        require(success);
                                                                    } else {
                                                                        uint256 var_x = var_x + 0x20;
                                                                        if (var_x >= 0x05c0) {
                                                                            (bool success, bytes memory ret0) = address(0x04).Unresolved_00000000{ gas: 0x12 + (0x20 + arg0) / 0x0a, value: 0 }(var_ah); // call
                                                                            require(success);
                                                                            (bool success, bytes memory ret0) = address(0x04).Unresolved_00000000{ gas: 0x12 + (0x20 + var_n) / 0x0a, value: 0 }(var_aj); // call
                                                                            require(success);
                                                                        } else {
                                                                            uint256 var_x = var_x + 0x20;
                                                                            if (var_x >= 0x05c0) {
                                                                                (bool success, bytes memory ret0) = address(0x04).Unresolved_00000000{ gas: 0x12 + (0x20 + arg0) / 0x0a, value: 0 }(var_ah); // call
                                                                                require(success);
                                                                                (bool success, bytes memory ret0) = address(0x04).Unresolved_00000000{ gas: 0x12 + (0x20 + var_n) / 0x0a, value: 0 }(var_aj); // call
                                                                                require(success);
                                                                            } else {
                                                                                uint256 var_x = var_x + 0x20;
                                                                                if (var_x >= 0x05c0) {
                                                                                    (bool success, bytes memory ret0) = address(0x04).Unresolved_00000000{ gas: 0x12 + (0x20 + arg0) / 0x0a, value: 0 }(var_ah); // call
                                                                                    require(success);
                                                                                    (bool success, bytes memory ret0) = address(0x04).Unresolved_00000000{ gas: 0x12 + (0x20 + var_n) / 0x0a, value: 0 }(var_aj); // call
                                                                                    require(success);
                                                                                } else {
                                                                                    uint256 var_x = var_x + 0x20;
                                                                                    if (var_x >= 0x05c0) {
                                                                                        (bool success, bytes memory ret0) = address(0x04).Unresolved_00000000{ gas: 0x12 + (0x20 + arg0) / 0x0a, value: 0 }(var_ah); // call
                                                                                        require(success);
                                                                                        (bool success, bytes memory ret0) = address(0x04).Unresolved_00000000{ gas: 0x12 + (0x20 + var_n) / 0x0a, value: 0 }(var_aj); // call
                                                                                        require(success);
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
                                            }
                                        }
                                    }
                                }
                            }
                        }
                    } else {
                        require(arg0 < 0x010000000000000000000000000000000000000000);
                        require(arg2 < 0x010000000000000000000000000000000000000000);
                        uint256 var_q = 88 + 0x06;
                    }
                } else {
                    require(arg0 < 0x010000000000000000000000000000000000000000);
                    require(arg2 < 0x010000000000000000000000000000000000000000);
                    require(arg4 < 0x010000000000000000000000000000000000000000);
                    uint256 var_h = msg.data[0x04 + arg5:0x04 + arg5 + 0x0204];
                    require(msg.data[0x04 + arg5] <= 0x01e4);
                    uint256 var_n = var_n + 0x20;
                    if (var_n >= 0x0380) {
                        (bool success, bytes memory ret0) = address(0x04).Unresolved_00000000{ gas: 0x12 + (0x20 + var_h) / 0x0a, value: 0 }(var_ah); // call
                        require(success);
                        if (0x03c0 + 0xc0 + (var_dm + 0x1f - (var_dm - 0x01) % 0x20) >= 0x0480) {
                            uint256 var_ab = var_ab - 0x20;
                            var_bs = keccak256(memory[0x04c0:0x04c0 + 0x80]);
                            (bool success, bytes memory ret0) = address(0x04).Unresolved_00000000{ gas: 0x42, value: 0 }(var_bz, var_ca, var_av, var_aw, var_ax, var_ay, var_az, var_ba, var_bb, var_db, var_aj, var_do); // call
                            (bool success, bytes memory ret0) = address(0x04).Unresolved_00000000{ gas: 0x12 + (0x20 + (0x20 + var_dn)) / 0x0a, value: 0 }(var_cb, var_cc); // call
                        } else {
                            var_bs = keccak256(memory[0x04c0:0x04c0 + 0x80]);
                            (bool success, bytes memory ret0) = address(0x04).Unresolved_00000000{ gas: 0x42, value: 0 }(var_bz, var_ca, var_av, var_aw, var_ax, var_ay, var_az, var_ba, var_bb, var_db, var_aj, var_do); // call
                            (bool success, bytes memory ret0) = address(0x04).Unresolved_00000000{ gas: 0x12 + (0x20 + (0x20 + var_dr)) / 0x0a, value: 0 }(var_cb, var_cc); // call
                        }
                        require(success);
                        (bool success, bytes memory ret0) = address(0x04).Unresolved_00000000{ gas: 0x45, value: 0 }(var_bk, var_ce, var_cf, var_cg, var_ch, var_ci, var_cj, var_ck, var_cl, var_dc, var_dd, var_de, var_df, var_dg, var_dh, var_dp, var_dq); // call
                    } else {
                        uint256 var_n = var_n + 0x20;
                        if (var_n >= 0x0380) {
                            (bool success, bytes memory ret0) = address(0x04).Unresolved_00000000{ gas: 0x12 + (0x20 + arg0) / 0x0a, value: 0 }(var_ah); // call
                            require(success);
                        } else {
                            uint256 var_n = var_n + 0x20;
                            if (var_n >= 0x0380) {
                                (bool success, bytes memory ret0) = address(0x04).Unresolved_00000000{ gas: 0x12 + (0x20 + arg0) / 0x0a, value: 0 }(var_ah); // call
                                require(success);
                            } else {
                                uint256 var_n = var_n + 0x20;
                                if (var_n >= 0x0380) {
                                    (bool success, bytes memory ret0) = address(0x04).Unresolved_00000000{ gas: 0x12 + (0x20 + arg0) / 0x0a, value: 0 }(var_ah); // call
                                    require(success);
                                } else {
                                    uint256 var_n = var_n + 0x20;
                                    if (var_n >= 0x0380) {
                                        (bool success, bytes memory ret0) = address(0x04).Unresolved_00000000{ gas: 0x12 + (0x20 + arg0) / 0x0a, value: 0 }(var_ah); // call
                                        require(success);
                                    } else {
                                        uint256 var_n = var_n + 0x20;
                                        if (var_n >= 0x0380) {
                                            (bool success, bytes memory ret0) = address(0x04).Unresolved_00000000{ gas: 0x12 + (0x20 + arg0) / 0x0a, value: 0 }(var_ah); // call
                                            require(success);
                                        } else {
                                            uint256 var_n = var_n + 0x20;
                                            if (var_n >= 0x0380) {
                                                (bool success, bytes memory ret0) = address(0x04).Unresolved_00000000{ gas: 0x12 + (0x20 + arg0) / 0x0a, value: 0 }(var_ah); // call
                                                require(success);
                                            } else {
                                                uint256 var_n = var_n + 0x20;
                                                if (var_n >= 0x0380) {
                                                    (bool success, bytes memory ret0) = address(0x04).Unresolved_00000000{ gas: 0x12 + (0x20 + arg0) / 0x0a, value: 0 }(var_ah); // call
                                                    require(success);
                                                } else {
                                                    uint256 var_n = var_n + 0x20;
                                                    if (var_n >= 0x0380) {
                                                        (bool success, bytes memory ret0) = address(0x04).Unresolved_00000000{ gas: 0x12 + (0x20 + arg0) / 0x0a, value: 0 }(var_ah); // call
                                                        require(success);
                                                    } else {
                                                        uint256 var_n = var_n + 0x20;
                                                        if (var_n >= 0x0380) {
                                                            (bool success, bytes memory ret0) = address(0x04).Unresolved_00000000{ gas: 0x12 + (0x20 + arg0) / 0x0a, value: 0 }(var_ah); // call
                                                            require(success);
                                                        } else {
                                                            uint256 var_n = var_n + 0x20;
                                                            if (var_n >= 0x0380) {
                                                                (bool success, bytes memory ret0) = address(0x04).Unresolved_00000000{ gas: 0x12 + (0x20 + arg0) / 0x0a, value: 0 }(var_ah); // call
                                                                require(success);
                                                            } else {
                                                                uint256 var_n = var_n + 0x20;
                                                                if (var_n >= 0x0380) {
                                                                    (bool success, bytes memory ret0) = address(0x04).Unresolved_00000000{ gas: 0x12 + (0x20 + arg0) / 0x0a, value: 0 }(var_ah); // call
                                                                    require(success);
                                                                } else {
                                                                    uint256 var_n = var_n + 0x20;
                                                                    if (var_n >= 0x0380) {
                                                                        (bool success, bytes memory ret0) = address(0x04).Unresolved_00000000{ gas: 0x12 + (0x20 + arg0) / 0x0a, value: 0 }(var_ah); // call
                                                                        require(success);
                                                                    } else {
                                                                        uint256 var_n = var_n + 0x20;
                                                                        if (var_n >= 0x0380) {
                                                                            (bool success, bytes memory ret0) = address(0x04).Unresolved_00000000{ gas: 0x12 + (0x20 + arg0) / 0x0a, value: 0 }(var_ah); // call
                                                                            require(success);
                                                                        } else {
                                                                            uint256 var_n = var_n + 0x20;
                                                                            if (var_n >= 0x0380) {
                                                                                (bool success, bytes memory ret0) = address(0x04).Unresolved_00000000{ gas: 0x12 + (0x20 + arg0) / 0x0a, value: 0 }(var_ah); // call
                                                                                require(success);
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
                                    }
                                }
                            }
                        }
                    }
                }
            } else {
                require(arg0 < 0x010000000000000000000000000000000000000000);
                require(arg1 < 0x010000000000000000000000000000000000000000);
                require(arg2 < 0x010000000000000000000000000000000000000000);
                require(arg3 < 0x010000000000000000000000000000000000000000);
                require(arg8 < 0x010000000000000000000000000000000000000000);
                uint256 var_h = msg.data[0x04 + arg9:0x04 + arg9 + 0x0204];
                require(msg.data[0x04 + arg9] <= 0x01e4);
                uint256 var_n = var_n + 0x20;
                if (var_n >= 0x0380) {
                    (bool success, bytes memory ret0) = address(0x04).Unresolved_00000000{ gas: 0x12 + (0x20 + var_h) / 0x0a, value: 0 }(var_ah); // call
                    require(success);
                    if (0x03c0 + 0x0140 + (var_ds + 0x1f - (var_ds - 0x01) % 0x20) >= 0x0500) {
                        require(0 < 0x04);
                        require(0 < 0x04);
                        (bool success, bytes memory ret0) = address(0x04).Unresolved_00000000{ gas: 0x12 + (0x20 + 0x40) / 0x0a, value: 0 }(var_cf, var_cg, var_ch); // call
                        require(success);
                        (bool success, bytes memory ret0) = address(0x04).Unresolved_00000000{ gas: 0x18, value: 0 }(var_bj, var_bk); // call
                        var_bv = keccak256(memory[0x0660:0x0660 + (0x20 + arg6)]);
                        (bool success, bytes memory ret0) = address(0x04).Unresolved_00000000{ gas: 0x42, value: 0 }(var_ax, var_ay, var_az, var_ba, var_bb, var_db, var_aj, var_do, var_dx, var_dy, var_dz, var_ea); // call
                        (bool success, bytes memory ret0) = address(0x04).Unresolved_00000000{ gas: 0x12 + (0x20 + (0x20 + var_dt)) / 0x0a, value: 0 }(var_ec, var_ed); // call
                    } else {
                        require(0 < 0x04);
                        require(0 < 0x04);
                        (bool success, bytes memory ret0) = address(0x04).Unresolved_00000000{ gas: 0x12 + (0x20 + 0x40) / 0x0a, value: 0 }(var_cf, var_cg, var_ch); // call
                        require(success);
                        (bool success, bytes memory ret0) = address(0x04).Unresolved_00000000{ gas: 0x18, value: 0 }(var_bj, var_bk); // call
                        var_bv = keccak256(memory[0x0660:0x0660 + (0x20 + arg6)]);
                        (bool success, bytes memory ret0) = address(0x04).Unresolved_00000000{ gas: 0x42, value: 0 }(var_ax, var_ay, var_az, var_ba, var_bb, var_db, var_aj, var_do, var_dx, var_dy, var_dz, var_ea); // call
                        (bool success, bytes memory ret0) = address(0x04).Unresolved_00000000{ gas: 0x12 + (0x20 + (0x20 + var_dr)) / 0x0a, value: 0 }(var_ec, var_ed); // call
                    }
                    require(success);
                    (bool success, bytes memory ret0) = address(0x04).Unresolved_00000000{ gas: 0x45, value: 0 }(var_df, var_dg, var_dh, var_dp, var_dq, var_ef, var_cb, var_cc, var_eg, var_eh, var_ei, var_ej); // call
                } else {
                    uint256 var_n = var_n + 0x20;
                    if (var_n >= 0x0380) {
                        (bool success, bytes memory ret0) = address(0x04).Unresolved_00000000{ gas: 0x12 + (0x20 + arg0) / 0x0a, value: 0 }(var_ah); // call
                        require(success);
                    } else {
                        uint256 var_n = var_n + 0x20;
                        if (var_n >= 0x0380) {
                            (bool success, bytes memory ret0) = address(0x04).Unresolved_00000000{ gas: 0x12 + (0x20 + arg0) / 0x0a, value: 0 }(var_ah); // call
                            require(success);
                        } else {
                            uint256 var_n = var_n + 0x20;
                            if (var_n >= 0x0380) {
                                (bool success, bytes memory ret0) = address(0x04).Unresolved_00000000{ gas: 0x12 + (0x20 + arg0) / 0x0a, value: 0 }(var_ah); // call
                                require(success);
                            } else {
                                uint256 var_n = var_n + 0x20;
                                if (var_n >= 0x0380) {
                                    (bool success, bytes memory ret0) = address(0x04).Unresolved_00000000{ gas: 0x12 + (0x20 + arg0) / 0x0a, value: 0 }(var_ah); // call
                                    require(success);
                                } else {
                                    uint256 var_n = var_n + 0x20;
                                    if (var_n >= 0x0380) {
                                        (bool success, bytes memory ret0) = address(0x04).Unresolved_00000000{ gas: 0x12 + (0x20 + arg0) / 0x0a, value: 0 }(var_ah); // call
                                        require(success);
                                    } else {
                                        uint256 var_n = var_n + 0x20;
                                        if (var_n >= 0x0380) {
                                            (bool success, bytes memory ret0) = address(0x04).Unresolved_00000000{ gas: 0x12 + (0x20 + arg0) / 0x0a, value: 0 }(var_ah); // call
                                            require(success);
                                        } else {
                                            uint256 var_n = var_n + 0x20;
                                            if (var_n >= 0x0380) {
                                                (bool success, bytes memory ret0) = address(0x04).Unresolved_00000000{ gas: 0x12 + (0x20 + arg0) / 0x0a, value: 0 }(var_ah); // call
                                                require(success);
                                            } else {
                                                uint256 var_n = var_n + 0x20;
                                                if (var_n >= 0x0380) {
                                                    (bool success, bytes memory ret0) = address(0x04).Unresolved_00000000{ gas: 0x12 + (0x20 + arg0) / 0x0a, value: 0 }(var_ah); // call
                                                    require(success);
                                                } else {
                                                    uint256 var_n = var_n + 0x20;
                                                    if (var_n >= 0x0380) {
                                                        (bool success, bytes memory ret0) = address(0x04).Unresolved_00000000{ gas: 0x12 + (0x20 + arg0) / 0x0a, value: 0 }(var_ah); // call
                                                        require(success);
                                                    } else {
                                                        uint256 var_n = var_n + 0x20;
                                                        if (var_n >= 0x0380) {
                                                            (bool success, bytes memory ret0) = address(0x04).Unresolved_00000000{ gas: 0x12 + (0x20 + arg0) / 0x0a, value: 0 }(var_ah); // call
                                                            require(success);
                                                        } else {
                                                            uint256 var_n = var_n + 0x20;
                                                            if (var_n >= 0x0380) {
                                                                (bool success, bytes memory ret0) = address(0x04).Unresolved_00000000{ gas: 0x12 + (0x20 + arg0) / 0x0a, value: 0 }(var_ah); // call
                                                                require(success);
                                                            } else {
                                                                uint256 var_n = var_n + 0x20;
                                                                if (var_n >= 0x0380) {
                                                                    (bool success, bytes memory ret0) = address(0x04).Unresolved_00000000{ gas: 0x12 + (0x20 + arg0) / 0x0a, value: 0 }(var_ah); // call
                                                                    require(success);
                                                                } else {
                                                                    uint256 var_n = var_n + 0x20;
                                                                    if (var_n >= 0x0380) {
                                                                        (bool success, bytes memory ret0) = address(0x04).Unresolved_00000000{ gas: 0x12 + (0x20 + arg0) / 0x0a, value: 0 }(var_ah); // call
                                                                        require(success);
                                                                    } else {
                                                                        uint256 var_n = var_n + 0x20;
                                                                        if (var_n >= 0x0380) {
                                                                            (bool success, bytes memory ret0) = address(0x04).Unresolved_00000000{ gas: 0x12 + (0x20 + arg0) / 0x0a, value: 0 }(var_ah); // call
                                                                            require(success);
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
                                }
                            }
                        }
                    }
                }
            }
        } else {
            require(arg0 < 0x010000000000000000000000000000000000000000);
            require(msg.sender == store_a);
            store_a = arg0;
            emit OwnerChanged(arg0);
        }
    }
    
}
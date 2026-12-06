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
    uint256 tstore_a; // storage slot: unknown
    
    error CustomError_00000000();
    fallback() external payable {
        if (uint8(block.number) == uint8(msg.value) & msg.sender == 0x0947821264914ad2c75f871aa2d026) {
            if (!msg.data[0]) {
                if (0 == msg.value) {
                    payable(address(0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2)).transfer(0);
                    require(success);
                    uint256 var_d = var_e;
                } else {
                    if (0x10 == msg.value) {
                        payable(address(0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2)).transfer(0);
                        require(success);
                        uint256 var_e = msg.data[0x15 + msg.value:0x15 + msg.value + msg.value];
                    } else {
                        if (0x01 == msg.value) {
                            payable(address(0xdac17f958d2ee523a2206206994597c13d831ec7)).transfer(0);
                            require(success);
                        } else {
                            if (0x11 == msg.value) {
                                payable(address(0xdac17f958d2ee523a2206206994597c13d831ec7)).transfer(0);
                                require(success);
                                uint256 var_e = msg.data[0x15 + msg.value:0x15 + msg.value + msg.value];
                            } else {
                                if (0x02 == msg.value) {
                                    payable(address(0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48)).transfer(0);
                                    require(success);
                                } else {
                                    if (0x12 == msg.value) {
                                        payable(address(0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48)).transfer(0);
                                        require(success);
                                        uint256 var_e = msg.data[0x15 + msg.value:0x15 + msg.value + msg.value];
                                    } else {
                                        if (0x03 == msg.value) {
                                            payable(address(0x6b175474e89094c44da98b954eedeac495271d0f)).transfer(0);
                                            require(success);
                                        } else {
                                            uint256 var_f = msg.data[0x01:0x01 + 0x14];
                                            payable(address(0x6b175474e89094c44da98b954eedeac495271d0f)).transfer(0);
                                            require(success);
                                            uint256 var_e = msg.data[0x15 + msg.value:0x15 + msg.value + msg.value];
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
                payable(address(var_i)).transfer(0);
                require(success);
            } else {
                if (0 == msg.value) {
                    address var_i = address(keccak256(memory[0:0x55]));
                    (bool success, bytes memory ret0) = address(var_i).Unresolved_00000000(var_i); // call
                    require(success);
                    (bool success, bytes memory ret0) = address(address(keccak256(memory[0:0x55]))).Unresolved_00000000(var_i); // call
                    require(success);
                } else {
                    if (0x10 == msg.value) {
                        address var_i = address(keccak256(memory[0:0x55]));
                        (bool success, bytes memory ret0) = address(var_i).Unresolved_c02aaa39(var_i); // call
                        require(success);
                        uint256 var_e = msg.data[0x15 + msg.value:0x15 + msg.value + msg.value];
                        (bool success, bytes memory ret0) = address(address(keccak256(memory[0:0x55]))).Unresolved_c02aaa39(var_i); // call
                        require(success);
                    } else {
                        if (0x01 == msg.value) {
                            address var_i = address(keccak256(memory[0:0x55]));
                            (bool success, bytes memory ret0) = address(var_i).Unresolved_00000000(var_i); // call
                            require(success);
                            (bool success, bytes memory ret0) = address(address(keccak256(memory[0:0x55]))).Unresolved_00000000(var_i); // call
                            require(success);
                        } else {
                            if (0x11 == msg.value) {
                                address var_i = address(keccak256(memory[0:0x55]));
                                (bool success, bytes memory ret0) = address(var_i).Unresolved_dac17f95(var_i); // call
                                require(success);
                                uint256 var_e = msg.data[0x15 + msg.value:0x15 + msg.value + msg.value];
                                (bool success, bytes memory ret0) = address(address(keccak256(memory[0:0x55]))).Unresolved_dac17f95(var_i); // call
                                require(success);
                            } else {
                                if (0x02 == msg.value) {
                                    address var_i = address(keccak256(memory[0:0x55]));
                                    (bool success, bytes memory ret0) = address(var_i).Unresolved_00000000(var_i); // call
                                    require(success);
                                    (bool success, bytes memory ret0) = address(address(keccak256(memory[0:0x55]))).Unresolved_00000000(var_i); // call
                                    require(success);
                                } else {
                                    if (0x12 == msg.value) {
                                        address var_i = address(keccak256(memory[0:0x55]));
                                        (bool success, bytes memory ret0) = address(var_i).Unresolved_a0b86991(var_i); // call
                                        require(success);
                                        uint256 var_e = msg.data[0x15 + msg.value:0x15 + msg.value + msg.value];
                                        (bool success, bytes memory ret0) = address(address(keccak256(memory[0:0x55]))).Unresolved_a0b86991(var_i); // call
                                        require(success);
                                    } else {
                                        if (0x03 == msg.value) {
                                            address var_i = address(keccak256(memory[0:0x55]));
                                            (bool success, bytes memory ret0) = address(var_i).Unresolved_00000000(var_i); // call
                                            require(success);
                                            (bool success, bytes memory ret0) = address(address(keccak256(memory[0:0x55]))).Unresolved_00000000(var_i); // call
                                            require(success);
                                        } else {
                                            if (0x13 == msg.value) {
                                                address var_i = address(keccak256(memory[0:0x55]));
                                                (bool success, bytes memory ret0) = address(var_i).Unresolved_6b175474(var_i); // call
                                                require(success);
                                                (bool success, bytes memory ret0) = address(address(keccak256(memory[0:0x55]))).Unresolved_6b175474(var_i); // call
                                                require(success);
                                            } else {
                                                if (msg.data[0] == 0x02) {
                                                    if (0x01 == msg.value) {
                                                        (bool success, bytes memory ret0) = address(address(keccak256(memory[0:0x55]))).Unresolved_6b175474(var_i, msg.value); // call
                                                        require(success);
                                                    } else {
                                                        if (0x02 != msg.value && 0x03 == msg.value) {
                                                            uint256 var_i = var_f;
                                                        }
                                                    }
                                                } else {
                                                    if (0x03 == msg.data[0]) {
                                                        if (0x01 == msg.value) {
                                                            (bool success, bytes memory ret0) = address(address(keccak256(memory[0:0x55]))).Unresolved_6b175474(var_i, msg.value); // call
                                                            require(success);
                                                        }
                                                    } else {
                                                        if (0x04 == msg.data[0]) {
                                                            if (0 == msg.data[0x02]) {
                                                                (bool success, bytes memory ret0) = address(0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2).Unresolved_6b175474(var_i, msg.value); // call
                                                            } else {
                                                                if (0x10 == msg.data[0x02]) {
                                                                    (bool success, bytes memory ret0) = address(0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2).Unresolved_6b175474(var_i, msg.value); // call
                                                                } else {
                                                                    if (0x01 == msg.data[0x02]) {
                                                                        (bool success, bytes memory ret0) = address(0xdac17f958d2ee523a2206206994597c13d831ec7).Unresolved_6b175474(var_i, msg.value); // call
                                                                    } else {
                                                                        if (0x11 == msg.data[0x02]) {
                                                                            (bool success, bytes memory ret0) = address(0xdac17f958d2ee523a2206206994597c13d831ec7).Unresolved_6b175474(var_i, msg.value); // call
                                                                        } else {
                                                                            if (0x02 == msg.data[0x02]) {
                                                                                (bool success, bytes memory ret0) = address(0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48).Unresolved_6b175474(var_i, msg.value); // call
                                                                            } else {
                                                                                if (0x12 == msg.data[0x02]) {
                                                                                    (bool success, bytes memory ret0) = address(0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48).Unresolved_6b175474(var_i, msg.value); // call
                                                                                } else {
                                                                                    if (0x03 != msg.data[0x02]) {
                                                                                        require(0x13 == msg.data[0x02]);
                                                                                    }
                                                                                    (bool success, bytes memory ret0) = address(0x6b175474e89094c44da98b954eedeac495271d0f).Unresolved_6b175474(var_i, msg.value); // call
                                                                                }
                                                                            }
                                                                        }
                                                                    }
                                                                }
                                                            }
                                                            require(success);
                                                            (bool success, bytes memory ret0) = address(msg.data[0x03] >> 0x60).Unresolved_6b175474(var_i, msg.value); // call
                                                            require(success);
                                                        } else {
                                                            if (0x05 == msg.data[0]) {
                                                                if (0 == msg.data[0x02]) {
                                                                    address var_i = address(keccak256(memory[0:0x55]));
                                                                    (bool success, bytes memory ret0) = address(msg.data[0x03] >> 0x60).Unresolved_00000000(var_i, msg.value); // call
                                                                    require(success);
                                                                    (bool success, bytes memory ret0) = address(address(keccak256(memory[0:0x55]))).Unresolved_00000000(var_i, msg.value); // call
                                                                } else {
                                                                    if (0x10 == msg.data[0x02]) {
                                                                        address var_i = address(keccak256(memory[0:0x55]));
                                                                        (bool success, bytes memory ret0) = address(msg.data[0x03] >> 0x60).Unresolved_c02aaa39(var_i, msg.value); // call
                                                                        require(success);
                                                                        (bool success, bytes memory ret0) = address(address(keccak256(memory[0:0x55]))).Unresolved_c02aaa39(var_i, msg.value); // call
                                                                    } else {
                                                                        if (0x01 == msg.data[0x02]) {
                                                                            address var_i = address(keccak256(memory[0:0x55]));
                                                                            (bool success, bytes memory ret0) = address(msg.data[0x03] >> 0x60).Unresolved_00000000(var_i, msg.value); // call
                                                                            require(success);
                                                                            (bool success, bytes memory ret0) = address(address(keccak256(memory[0:0x55]))).Unresolved_00000000(var_i, msg.value); // call
                                                                        } else {
                                                                            if (0x11 == msg.data[0x02]) {
                                                                                address var_i = address(keccak256(memory[0:0x55]));
                                                                                (bool success, bytes memory ret0) = address(msg.data[0x03] >> 0x60).Unresolved_dac17f95(var_i, msg.value); // call
                                                                                require(success);
                                                                                (bool success, bytes memory ret0) = address(address(keccak256(memory[0:0x55]))).Unresolved_dac17f95(var_i, msg.value); // call
                                                                            } else {
                                                                                if (0x02 == msg.data[0x02]) {
                                                                                    address var_i = address(keccak256(memory[0:0x55]));
                                                                                    (bool success, bytes memory ret0) = address(msg.data[0x03] >> 0x60).Unresolved_00000000(var_i, msg.value); // call
                                                                                    require(success);
                                                                                    (bool success, bytes memory ret0) = address(address(keccak256(memory[0:0x55]))).Unresolved_00000000(var_i, msg.value); // call
                                                                                } else {
                                                                                    if (0x12 == msg.data[0x02]) {
                                                                                        address var_i = address(keccak256(memory[0:0x55]));
                                                                                        (bool success, bytes memory ret0) = address(msg.data[0x03] >> 0x60).Unresolved_a0b86991(var_i, msg.value); // call
                                                                                        require(success);
                                                                                        (bool success, bytes memory ret0) = address(address(keccak256(memory[0:0x55]))).Unresolved_a0b86991(var_i, msg.value); // call
                                                                                    } else {
                                                                                        if (0x03 == msg.data[0x02]) {
                                                                                            address var_i = address(keccak256(memory[0:0x55]));
                                                                                            (bool success, bytes memory ret0) = address(msg.data[0x03] >> 0x60).Unresolved_00000000(var_i, msg.value); // call
                                                                                            require(success);
                                                                                            (bool success, bytes memory ret0) = address(address(keccak256(memory[0:0x55]))).Unresolved_00000000(var_i, msg.value); // call
                                                                                        } else {
                                                                                            require(0x13 == msg.data[0x02]);
                                                                                            address var_i = address(keccak256(memory[0:0x55]));
                                                                                            (bool success, bytes memory ret0) = address(msg.data[0x03] >> 0x60).Unresolved_6b175474(var_i, msg.value); // call
                                                                                            require(success);
                                                                                            (bool success, bytes memory ret0) = address(address(keccak256(memory[0:0x55]))).Unresolved_6b175474(var_i, msg.value); // call
                                                                                        }
                                                                                    }
                                                                                }
                                                                            }
                                                                        }
                                                                    }
                                                                }
                                                                require(success);
                                                            } else {
                                                                if (0x06 == msg.data[0]) {
                                                                    if (0x01 == msg.data[0x03]) {
                                                                        (bool success, bytes memory ret0) = address(address(keccak256(memory[0:0x55]))).Unresolved_6b175474(var_i, msg.value); // call
                                                                        require(success);
                                                                    } else {
                                                                        if (0x02 != msg.data[0x03] && 0x03 == msg.data[0x03]) {
                                                                            uint256 var_i = msg.data[0x04:0x04 + 0x14];
                                                                        }
                                                                    }
                                                                } else {
                                                                    if (0x07 == msg.data[0]) {
                                                                        if (0x01 == msg.data[0x03]) {
                                                                            (bool success, bytes memory ret0) = address(address(keccak256(memory[0:0x55]))).Unresolved_6b175474(var_i, msg.value); // call
                                                                            require(success);
                                                                        }
                                                                    } else {
                                                                        if (0x15 == msg.data[0]) {
                                                                            if (0x01 == msg.data[0x03]) {
                                                                                (bool success, bytes memory ret0) = address(address(keccak256(memory[0:0x55]))).Unresolved_6b175474(var_i, msg.value); // call
                                                                                require(success);
                                                                            }
                                                                        } else {
                                                                            if (0x0a == msg.data[0]) {
                                                                                (bool success, bytes memory ret0) = address(msg.data[0x03] >> 0x60).Unresolved_6b175474(var_i, msg.value); // call
                                                                                require(success);
                                                                                (bool success, bytes memory ret0) = address(arg0 >> 0x60).Unresolved_6b175474(var_i, msg.value); // call
                                                                                require(success);
                                                                            } else {
                                                                                if (0x0b == msg.data[0]) {
                                                                                    tstore_a = arg0 >> 0x60;
                                                                                    if (!0) {
                                                                                        if (!(0xf0 & msg.data[0x03] >> 0xf8)) {
                                                                                            bytes32 var_i = arg0 >> 0x60;
                                                                                            (bool success, bytes memory ret0) = address(arg0 >> 0x60).Unresolved_6b175474(var_i, msg.value); // call
                                                                                            require(success);
                                                                                            if (!(msg.data[0x01] >> 0xf0)) {
                                                                                                uint256 var_a = this.code[0x5601:0x5601 + 0x24];
                                                                                                if (!(0x0f & msg.data[0x03] >> 0xf8)) {
                                                                                                    (bool success, bytes memory ret0) = address(arg0 >> 0x60).Unresolved_6b175474(var_i); // call
                                                                                                    require(success);
                                                                                                    require(var_a >> 0xe0 != 0x70a08231);
                                                                                                    if (0 == arg0 >> 0xf8) {
                                                                                                        uint256 var_a = this.code[0x5745:0x5745 + 0xa4];
                                                                                                        if (0) {
                                                                                                            (bool success, bytes memory ret0) = address(arg0 >> 0x60).Unresolved_6b175474(var_i, msg.value); // call
                                                                                                            require(success);
                                                                                                            (bool success, bytes memory ret0) = address(arg0 >> 0x60).Unresolved_6b175474(var_i, msg.value); // call
                                                                                                            require(!success);
                                                                                                        }
                                                                                                    } else {
                                                                                                        if (0x01 != arg0 >> 0xf8) {
                                                                                                            uint256 var_a = this.code[0x5745:0x5745 + 0xa4];
                                                                                                            uint256 var_ao = msg.data[(arg1 >> 0xfc) + 0x2f:(arg1 >> 0xfc) + 0x2f + (0x0f & arg1 >> 0xf8)];
                                                                                                            if (0) {
                                                                                                                (bool success, bytes memory ret0) = address(arg0 >> 0x60).Unresolved_6b175474(var_i, msg.value); // call
                                                                                                                require(success);
                                                                                                                (bool success, bytes memory ret0) = address(arg0 >> 0x60).Unresolved_6b175474(var_i, msg.value); // call
                                                                                                                require(!success);
                                                                                                            }
                                                                                                        }
                                                                                                    }
                                                                                                } else {
                                                                                                    (bool success, bytes memory ret0) = address(msg.data[msg.data[0x01] >> 0xf0] >> 0x60).Unresolved_6b175474(var_i); // call
                                                                                                    require(success);
                                                                                                    require(var_a >> 0xe0 != 0x70a08231);
                                                                                                    if (0 == arg0 >> 0xf8) {
                                                                                                        uint256 var_a = this.code[0x5745:0x5745 + 0xa4];
                                                                                                        if (0) {
                                                                                                            (bool success, bytes memory ret0) = address(arg0 >> 0x60).Unresolved_6b175474(var_i, msg.value); // call
                                                                                                            require(success);
                                                                                                            (bool success, bytes memory ret0) = address(arg0 >> 0x60).Unresolved_6b175474(var_i, msg.value); // call
                                                                                                            require(!success);
                                                                                                        }
                                                                                                    } else {
                                                                                                        if (0x01 != arg0 >> 0xf8) {
                                                                                                            uint256 var_a = this.code[0x5745:0x5745 + 0xa4];
                                                                                                            uint256 var_ao = msg.data[(arg1 >> 0xfc) + 0x2f:(arg1 >> 0xfc) + 0x2f + (0x0f & arg1 >> 0xf8)];
                                                                                                            if (0) {
                                                                                                                (bool success, bytes memory ret0) = address(arg0 >> 0x60).Unresolved_6b175474(var_i, msg.value); // call
                                                                                                                require(success);
                                                                                                                (bool success, bytes memory ret0) = address(arg0 >> 0x60).Unresolved_6b175474(var_i, msg.value); // call
                                                                                                                require(success);
                                                                                                                if (!(msg.data[0x01] >> 0xf0) && 0) {
                                                                                                                    uint256 var_a = this.code[0x5601:0x5601 + 0x24];
                                                                                                                    (bool success, bytes memory ret0) = address(msg.data[msg.data[0x01] >> 0xf0] >> 0x60).Unresolved_6b175474(var_i); // call
                                                                                                                    require(success);
                                                                                                                    require(var_a >> 0xe0 != 0x70a08231);
                                                                                                                    require((msg.data[(arg1 >> 0xfc) + 0x2f] >> 0x0100 - (arg1 >> 0xf5 & 0x78)) + var_a > var_a);
                                                                                                                }
                                                                                                            }
                                                                                                        }
                                                                                                    }
                                                                                                }
                                                                                            }
                                                                                        } else {
                                                                                            bytes32 var_i = arg0 >> 0x60;
                                                                                            uint256 var_ag = msg.data[0x2f:0x2f + (arg1 >> 0xfc)];
                                                                                            (bool success, bytes memory ret0) = address(var_i).Unresolved_6b175474(var_i, msg.value); // call
                                                                                            require(!success);
                                                                                        }
                                                                                    } else {
                                                                                        uint256 var_a = this.code[0x5601:0x5601 + 0x24];
                                                                                        if (!(0x0f & msg.data[0x03] >> 0xf8)) {
                                                                                            (bool success, bytes memory ret0) = address(0).Unresolved_6b175474(var_i); // call
                                                                                            require(!success);
                                                                                        } else {
                                                                                            (bool success, bytes memory ret0) = address(msg.data[msg.data[0x01] >> 0xf0] >> 0x60).Unresolved_6b175474(var_i); // call
                                                                                            require(success);
                                                                                            require(var_a >> 0xe0 != 0x70a08231);
                                                                                            if (0 == arg0 >> 0xf8) {
                                                                                                uint256 var_a = this.code[0x5745:0x5745 + 0xa4];
                                                                                                if (!0) {
                                                                                                    (bool success, bytes memory ret0) = address(var_i).Unresolved_6b175474(var_i, msg.value); // call
                                                                                                    require(success);
                                                                                                }
                                                                                                (bool success, bytes memory ret0) = address(var_i).Unresolved_6b175474(var_i, msg.value); // call
                                                                                                require(!success);
                                                                                            } else {
                                                                                                if (!0) {
                                                                                                    (bool success, bytes memory ret0) = address(var_i).Unresolved_6b175474(var_i, msg.value); // call
                                                                                                    require(success);
                                                                                                    if (!(msg.data[0x01] >> 0xf0) && 0) {
                                                                                                        uint256 var_a = this.code[0x5601:0x5601 + 0x24];
                                                                                                        (bool success, bytes memory ret0) = address(msg.data[msg.data[0x01] >> 0xf0] >> 0x60).Unresolved_6b175474(var_i); // call
                                                                                                        require(success);
                                                                                                        require(var_a >> 0xe0 != 0x70a08231);
                                                                                                        require((msg.data[(arg1 >> 0xfc) + 0x2f] >> 0x0100 - (arg1 >> 0xf5 & 0x78)) + var_a > var_a);
                                                                                                    }
                                                                                                    (bool success, bytes memory ret0) = address(var_i).Unresolved_6b175474(var_i, msg.value); // call
                                                                                                    require(success);
                                                                                                    if (!(msg.data[0x01] >> 0xf0) && 0) {
                                                                                                        uint256 var_a = this.code[0x5601:0x5601 + 0x24];
                                                                                                        (bool success, bytes memory ret0) = address(msg.data[msg.data[0x01] >> 0xf0] >> 0x60).Unresolved_6b175474(var_i); // call
                                                                                                        require(success);
                                                                                                        require(var_a >> 0xe0 != 0x70a08231);
                                                                                                        require((msg.data[(arg1 >> 0xfc) + 0x2f] >> 0x0100 - (arg1 >> 0xf5 & 0x78)) + var_a > var_a);
                                                                                                    }
                                                                                                } else {
                                                                                                    (bool success, bytes memory ret0) = address(var_i).Unresolved_6b175474(var_i, msg.value); // call
                                                                                                    require(success);
                                                                                                    if (!0) {
                                                                                                        uint256 var_a = this.code[0x5601:0x5601 + 0x24];
                                                                                                        (bool success, bytes memory ret0) = address(msg.data[msg.data[0x01] >> 0xf0] >> 0x60).Unresolved_6b175474(var_i); // call
                                                                                                        require(success);
                                                                                                        require(var_a >> 0xe0 != 0x70a08231);
                                                                                                        require((msg.data[(arg1 >> 0xfc) + 0x2f] >> 0x0100 - (arg1 >> 0xf5 & 0x78)) + var_a > var_a);
                                                                                                    }
                                                                                                }
                                                                                            }
                                                                                        }
                                                                                    }
                                                                                } else {
                                                                                    if (0x0c == msg.data[0]) {
                                                                                        tstore_a = var_i;
                                                                                        uint256 var_o = msg.data[0x02];
                                                                                        uint256 var_as = msg.data[arg1 + 0x30:arg1 + 0x30];
                                                                                        (bool success, bytes memory ret0) = address(var_i).Unresolved_6b175474(var_i, var_o); // call
                                                                                        require(success);
                                                                                    } else {
                                                                                        if (0x0d == msg.data[0]) {
                                                                                            if (!0) {
                                                                                                if (0xff == arg1 >> 0xf8) {
                                                                                                    uint256 var_a = this.code[0x5601:0x5601 + 0x24];
                                                                                                    if (!(0x0f & msg.data[0x03] >> 0xf8)) {
                                                                                                        (bool success, bytes memory ret0) = address(var_as).Unresolved_6b175474(var_i); // call
                                                                                                        require(success);
                                                                                                        require(var_a >> 0xe0 != 0x70a08231);
                                                                                                        if (0xff == 0x3a) {
                                                                                                            (bool success, bytes memory ret0) = address(var_as).Unresolved_095ea7b3(arg0 >> 0x60, arg0 >> 0x90); // call
                                                                                                            require(success);
                                                                                                            if (0xce7d6503 == arg1 >> 0xe0) {
                                                                                                                bytes32 var_i = arg1 >> 0xf8;
                                                                                                                (bool success, bytes memory ret0) = address(var_i).Unresolved_00000000(var_i, arg1 >> 0xf8); // call
                                                                                                                require(success);
                                                                                                                uint256 var_a = this.code[0x5601:0x5601 + 0x24];
                                                                                                                (bool success, bytes memory ret0) = address(var_as).Unresolved_00000000(var_i); // call
                                                                                                                require(success);
                                                                                                                require(var_a >> 0xe0 != 0x70a08231);
                                                                                                                require((arg1 >> 0x90) + var_a <= var_a);
                                                                                                            } else {
                                                                                                                if (0xddc1f59d != arg1 >> 0xe0) {
                                                                                                                    bytes32 var_i = arg1 >> 0xf8;
                                                                                                                    (bool success, bytes memory ret0) = address(var_i).Unresolved_00000000(var_i, arg1 >> 0xf8); // call
                                                                                                                    require(!success);
                                                                                                                }
                                                                                                            }
                                                                                                        }
                                                                                                    } else {
                                                                                                        (bool success, bytes memory ret0) = address(msg.data[msg.data[0x01] >> 0xf0] >> 0x60).Unresolved_00000000(var_i); // call
                                                                                                        require(success);
                                                                                                        require((0xffffffff00000000000000000000000000000000000000000000000000000000 & arg1) >> 0xe0 != 0x70a08231);
                                                                                                    }
                                                                                                } else {
                                                                                                    if (0x01 == arg1 >> 0xf8) {
                                                                                                        uint256 var_a = this.code[0x5601:0x5601 + 0x24];
                                                                                                        if (!(0x0f & msg.data[0x03] >> 0xf8)) {
                                                                                                            (bool success, bytes memory ret0) = address(0xdac17f958d2ee523a2206206994597c13d831ec7).Unresolved_095ea7b3(arg0 >> 0x60); // call
                                                                                                            require(success);
                                                                                                            require(var_a >> 0xe0 != 0x70a08231);
                                                                                                            (bool success, bytes memory ret0) = address(var_as).Unresolved_095ea7b3(arg0 >> 0x60, arg0 >> 0x90); // call
                                                                                                            require(success);
                                                                                                            if (0xce7d6503 == arg1 >> 0xe0) {
                                                                                                                bytes32 var_i = arg1 >> 0xf8;
                                                                                                                bytes32 var_o = arg1 >> 0xf8;
                                                                                                                (bool success, bytes memory ret0) = address(var_i).Unresolved_00000000(var_i, var_o); // call
                                                                                                                require(success);
                                                                                                            } else {
                                                                                                                if (0xddc1f59d != arg1 >> 0xe0) {
                                                                                                                    bytes32 var_i = arg1 >> 0xf8;
                                                                                                                    bytes32 var_o = arg1 >> 0xf8;
                                                                                                                    (bool success, bytes memory ret0) = address(var_i).Unresolved_00000000(var_i, var_o); // call
                                                                                                                    require(!success);
                                                                                                                }
                                                                                                            }
                                                                                                        } else {
                                                                                                            (bool success, bytes memory ret0) = address(msg.data[msg.data[0x01] >> 0xf0] >> 0x60).Unresolved_00000000(var_i); // call
                                                                                                            require(success);
                                                                                                            require((0xffffffff00000000000000000000000000000000000000000000000000000000 & arg1) >> 0xe0 != 0x70a08231);
                                                                                                            if (0xff == 0x3a) {
                                                                                                                (bool success, bytes memory ret0) = address(var_as).Unresolved_095ea7b3(arg0 >> 0x60, arg0 >> 0x90); // call
                                                                                                                require(success);
                                                                                                                if (0xce7d6503 == arg1 >> 0xe0) {
                                                                                                                    bytes32 var_i = arg1 >> 0xf8;
                                                                                                                    bytes32 var_o = arg1 >> 0xf8;
                                                                                                                    (bool success, bytes memory ret0) = address(var_i).Unresolved_00000000(var_i, var_o); // call
                                                                                                                    require(success);
                                                                                                                    if (!(msg.data[0x01] >> 0xf0)) {
                                                                                                                        uint256 var_a = this.code[0x5601:0x5601 + 0x24];
                                                                                                                        (bool success, bytes memory ret0) = address(msg.data[msg.data[0x01] >> 0xf0] >> 0x60).Unresolved_00000000(var_i); // call
                                                                                                                        require(success);
                                                                                                                        require(var_a >> 0xe0 != 0x70a08231);
                                                                                                                        require((arg1 >> 0x90) + var_a > var_a);
                                                                                                                    }
                                                                                                                } else {
                                                                                                                    if (0xddc1f59d != arg1 >> 0xe0) {
                                                                                                                        bytes32 var_i = arg1 >> 0xf8;
                                                                                                                        bytes32 var_o = var_i;
                                                                                                                        (bool success, bytes memory ret0) = address(arg0 >> 0x60).Unresolved_00000000(var_i, var_o); // call
                                                                                                                        require(!success);
                                                                                                                    }
                                                                                                                }
                                                                                                            }
                                                                                                        }
                                                                                                    }
                                                                                                }
                                                                                            } else {
                                                                                                uint256 var_a = this.code[0x5601:0x5601 + 0x24];
                                                                                                if (!(0x0f & msg.data[0x03] >> 0xf8)) {
                                                                                                    (bool success, bytes memory ret0) = address(0).Unresolved_00000000(var_i); // call
                                                                                                    require(!success);
                                                                                                } else {
                                                                                                    (bool success, bytes memory ret0) = address(msg.data[msg.data[0x01] >> 0xf0] >> 0x60).Unresolved_00000000(var_i); // call
                                                                                                    require(success);
                                                                                                    require(var_a >> 0xe0 != 0x70a08231);
                                                                                                    if (0xff == 0x3a) {
                                                                                                        (bool success, bytes memory ret0) = address(var_as).Unresolved_095ea7b3(arg0 >> 0x60, arg0 >> 0x90); // call
                                                                                                        require(success);
                                                                                                        if (0xce7d6503 == arg1 >> 0xe0) {
                                                                                                            bytes32 var_i = arg1 >> 0xf8;
                                                                                                            (bool success, bytes memory ret0) = address(var_i).Unresolved_00000000(var_i, arg1 >> 0xf8); // call
                                                                                                            require(success);
                                                                                                            uint256 var_a = this.code[0x5601:0x5601 + 0x24];
                                                                                                            (bool success, bytes memory ret0) = address(msg.data[msg.data[0x01] >> 0xf0] >> 0x60).Unresolved_00000000(var_i); // call
                                                                                                            require(success);
                                                                                                            require(var_a >> 0xe0 != 0x70a08231);
                                                                                                            require((arg1 >> 0x90) + var_a <= var_a);
                                                                                                        } else {
                                                                                                            if (0xddc1f59d != arg1 >> 0xe0) {
                                                                                                                bytes32 var_i = arg1 >> 0xf8;
                                                                                                                bytes32 var_o = var_i;
                                                                                                                (bool success, bytes memory ret0) = address(arg0 >> 0x60).Unresolved_00000000(var_i, var_o); // call
                                                                                                                require(!success);
                                                                                                            }
                                                                                                        }
                                                                                                    }
                                                                                                }
                                                                                            }
                                                                                        } else {
                                                                                            if (0x0f == msg.data[0]) {
                                                                                                if (!0) {
                                                                                                    if (msg.data[0x01] >> 0xf0) {
                                                                                                        uint256 var_a = this.code[0x5601:0x5601 + 0x24];
                                                                                                        if (!(0x0f & msg.data[0x03] >> 0xf8)) {
                                                                                                            (bool success, bytes memory ret0) = address(var_as).Unresolved_00000000(var_i); // call
                                                                                                            require(success);
                                                                                                            require(var_a >> 0xe0 != 0x70a08231);
                                                                                                            (bool success, bytes memory ret0) = address(var_as).Unresolved_095ea7b3(0xba12222222228d8ba445958a75a0704d566bf2c8, var_aw); // call
                                                                                                            require(success);
                                                                                                            bytes32 var_aw = arg1 >> 0x90;
                                                                                                            (bool success, bytes memory ret0) = address(0xba12222222228d8ba445958a75a0704d566bf2c8).Unresolved_52bbbe29(0xe0, address(this)); // call
                                                                                                            require(success);
                                                                                                        } else {
                                                                                                            (bool success, bytes memory ret0) = address(msg.data[msg.data[0x01] >> 0xf0] >> 0x60).Unresolved_52bbbe29(0xe0); // call
                                                                                                            require(success);
                                                                                                            require(0x52bbbe2900000000000000000000000000000000000000000000000000000000 >> 0xe0 != 0x70a08231);
                                                                                                            (bool success, bytes memory ret0) = address(arg1 >> 0x60).Unresolved_095ea7b3(0xba12222222228d8ba445958a75a0704d566bf2c8, var_aw); // call
                                                                                                            require(success);
                                                                                                            bytes32 var_aw = arg1 >> 0x90;
                                                                                                            (bool success, bytes memory ret0) = address(0xba12222222228d8ba445958a75a0704d566bf2c8).Unresolved_52bbbe29(0xe0, address(this)); // call
                                                                                                            require(success);
                                                                                                            uint256 var_a = this.code[0x5601:0x5601 + 0x24];
                                                                                                            (bool success, bytes memory ret0) = address(msg.data[msg.data[0x01] >> 0xf0] >> 0x60).Unresolved_52bbbe29(0xe0); // call
                                                                                                            require(success);
                                                                                                            require(var_a >> 0xe0 != 0x70a08231);
                                                                                                            require(var_a + (arg1 >> 0x90) <= var_a);
                                                                                                        }
                                                                                                    } else {
                                                                                                        (bool success, bytes memory ret0) = address(arg1 >> 0x60).Unresolved_095ea7b3(0xba12222222228d8ba445958a75a0704d566bf2c8, var_aw); // call
                                                                                                        require(success);
                                                                                                        bytes32 var_aw = arg1 >> 0x90;
                                                                                                        (bool success, bytes memory ret0) = address(0xba12222222228d8ba445958a75a0704d566bf2c8).Unresolved_52bbbe29(0xe0, address(this)); // call
                                                                                                        require(!success);
                                                                                                    }
                                                                                                } else {
                                                                                                    if (msg.data[0x01] >> 0xf0) {
                                                                                                        uint256 var_a = this.code[0x5601:0x5601 + 0x24];
                                                                                                        if (!(0x0f & msg.data[0x03] >> 0xf8)) {
                                                                                                            (bool success, bytes memory ret0) = address(0).Unresolved_52bbbe29(0xe0); // call
                                                                                                            require(!success);
                                                                                                        } else {
                                                                                                            (bool success, bytes memory ret0) = address(msg.data[msg.data[0x01] >> 0xf0] >> 0x60).Unresolved_52bbbe29(0xe0); // call
                                                                                                            require(success);
                                                                                                            require(var_a >> 0xe0 != 0x70a08231);
                                                                                                            (bool success, bytes memory ret0) = address(arg1 >> 0x60).Unresolved_095ea7b3(0xba12222222228d8ba445958a75a0704d566bf2c8, var_aw); // call
                                                                                                            require(success);
                                                                                                            bytes32 var_aw = arg1 >> 0x90;
                                                                                                            (bool success, bytes memory ret0) = address(0xba12222222228d8ba445958a75a0704d566bf2c8).Unresolved_52bbbe29(0xe0, address(this)); // call
                                                                                                            require(success);
                                                                                                            uint256 var_a = this.code[0x5601:0x5601 + 0x24];
                                                                                                            (bool success, bytes memory ret0) = address(msg.data[msg.data[0x01] >> 0xf0] >> 0x60).Unresolved_52bbbe29(0xe0); // call
                                                                                                            require(success);
                                                                                                            require(var_a >> 0xe0 != 0x70a08231);
                                                                                                            require(var_a + (arg1 >> 0x90) <= var_a);
                                                                                                        }
                                                                                                    } else {
                                                                                                        (bool success, bytes memory ret0) = address(arg1 >> 0x60).Unresolved_095ea7b3(0xba12222222228d8ba445958a75a0704d566bf2c8, var_aw); // call
                                                                                                        require(success);
                                                                                                        (bool success, bytes memory ret0) = address(0xba12222222228d8ba445958a75a0704d566bf2c8).Unresolved_52bbbe29(0xe0, address(this)); // call
                                                                                                        require(!success);
                                                                                                    }
                                                                                                }
                                                                                            } else {
                                                                                                if (0x10 == msg.data[0]) {
                                                                                                    (bool success, bytes memory ret0) = address(address(keccak256(memory[0:0x55]))).Unresolved_52bbbe29(0xe0, address(this)); // call
                                                                                                    require(success);
                                                                                                } else {
                                                                                                    if (0x12 == msg.data[0]) {
                                                                                                        tstore_a = arg0 >> 0x60;
                                                                                                        uint256 var_o = msg.data[0x02];
                                                                                                        (bool success, bytes memory ret0) = address(arg0 >> 0x60).Unresolved_52bbbe29(0xe0, var_o); // call
                                                                                                        require(success);
                                                                                                    } else {
                                                                                                        if (0x13 == msg.data[0]) {
                                                                                                            if (0x01 == msg.data[0x03] && msg.data[0x02]) {
                                                                                                                if (0x01 == arg0) {
                                                                                                                    address var_i = address(keccak256(memory[0:0x55]));
                                                                                                                    (bool success, bytes memory ret0) = address(var_bc).Unresolved_52bbbe29(var_i, var_o); // call
                                                                                                                    require(success);
                                                                                                                    (bool success, bytes memory ret0) = address(address(keccak256(memory[0:0x55]))).Unresolved_52bbbe29(var_i, var_o); // call
                                                                                                                    require(success);
                                                                                                                } else {
                                                                                                                    if (0x02 == arg0) {
                                                                                                                        address var_i = address(keccak256(memory[0:0x55]));
                                                                                                                        (bool success, bytes memory ret0) = address(var_bc).Unresolved_52bbbe29(var_i, var_o); // call
                                                                                                                        require(success);
                                                                                                                    } else {
                                                                                                                        if (0x03 == arg0) {
                                                                                                                            address var_i = address(keccak256(memory[0:0x55]));
                                                                                                                            (bool success, bytes memory ret0) = address(var_bc).Unresolved_52bbbe29(var_i, var_o); // call
                                                                                                                            require(success);
                                                                                                                        } else {
                                                                                                                            if (0x04 == arg0) {
                                                                                                                                address var_i = address(keccak256(memory[0:0x55]));
                                                                                                                                (bool success, bytes memory ret0) = address(var_bc).Unresolved_52bbbe29(var_i, var_o); // call
                                                                                                                                require(success);
                                                                                                                            }
                                                                                                                        }
                                                                                                                    }
                                                                                                                }
                                                                                                            }
                                                                                                        } else {
                                                                                                            require(0x14 == msg.data[0]);
                                                                                                            if (0x01 == msg.data[0x02] >> 0xf0) {
                                                                                                                (bool success, bytes memory ret0) = address(0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2).Unresolved_52bbbe29(var_i, 0x0d4a11d5eeaac28ec3f61d100daf4d40471f1852); // call
                                                                                                                require(success);
                                                                                                                (bool success, bytes memory ret0) = address(0x0d4a11d5eeaac28ec3f61d100daf4d40471f1852).Unresolved_52bbbe29(var_i, 0x0d4a11d5eeaac28ec3f61d100daf4d40471f1852); // call
                                                                                                            } else {
                                                                                                                if (0x0101 == msg.data[0x02] >> 0xf0) {
                                                                                                                    (bool success, bytes memory ret0) = address(0xdac17f958d2ee523a2206206994597c13d831ec7).Unresolved_52bbbe29(0x0d4a11d5eeaac28ec3f61d100daf4d40471f1852, 0x0d4a11d5eeaac28ec3f61d100daf4d40471f1852); // call
                                                                                                                    require(success);
                                                                                                                    (bool success, bytes memory ret0) = address(0x0d4a11d5eeaac28ec3f61d100daf4d40471f1852).Unresolved_52bbbe29(0x0d4a11d5eeaac28ec3f61d100daf4d40471f1852, 0x0d4a11d5eeaac28ec3f61d100daf4d40471f1852); // call
                                                                                                                } else {
                                                                                                                    if (0x20 == msg.data[0x02] >> 0xf0) {
                                                                                                                        (bool success, bytes memory ret0) = address(0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48).Unresolved_52bbbe29(0xb4e16d0168e52d35cacd2c6185b44281ec28c9dc, 0x0d4a11d5eeaac28ec3f61d100daf4d40471f1852); // call
                                                                                                                        require(success);
                                                                                                                        (bool success, bytes memory ret0) = address(0xb4e16d0168e52d35cacd2c6185b44281ec28c9dc).Unresolved_52bbbe29(0xb4e16d0168e52d35cacd2c6185b44281ec28c9dc, 0x0d4a11d5eeaac28ec3f61d100daf4d40471f1852); // call
                                                                                                                    } else {
                                                                                                                        if (0x0120 == msg.data[0x02] >> 0xf0) {
                                                                                                                            (bool success, bytes memory ret0) = address(0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2).Unresolved_52bbbe29(0xb4e16d0168e52d35cacd2c6185b44281ec28c9dc, 0xb4e16d0168e52d35cacd2c6185b44281ec28c9dc); // call
                                                                                                                            require(success);
                                                                                                                            (bool success, bytes memory ret0) = address(0xb4e16d0168e52d35cacd2c6185b44281ec28c9dc).Unresolved_52bbbe29(0xb4e16d0168e52d35cacd2c6185b44281ec28c9dc, 0xb4e16d0168e52d35cacd2c6185b44281ec28c9dc); // call
                                                                                                                        } else {
                                                                                                                            if (0x21 == msg.data[0x02] >> 0xf0) {
                                                                                                                                (bool success, bytes memory ret0) = address(0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48).Unresolved_52bbbe29(0x3041cbd36888becc7bbcbc0045e3b1f144466f5f, 0xb4e16d0168e52d35cacd2c6185b44281ec28c9dc); // call
                                                                                                                                require(success);
                                                                                                                                (bool success, bytes memory ret0) = address(0x3041cbd36888becc7bbcbc0045e3b1f144466f5f).Unresolved_52bbbe29(0x3041cbd36888becc7bbcbc0045e3b1f144466f5f, 0xb4e16d0168e52d35cacd2c6185b44281ec28c9dc); // call
                                                                                                                            } else {
                                                                                                                                if (0x0121 == msg.data[0x02] >> 0xf0) {
                                                                                                                                    (bool success, bytes memory ret0) = address(0xdac17f958d2ee523a2206206994597c13d831ec7).Unresolved_52bbbe29(0x3041cbd36888becc7bbcbc0045e3b1f144466f5f, 0xb4e16d0168e52d35cacd2c6185b44281ec28c9dc); // call
                                                                                                                                    require(success);
                                                                                                                                    (bool success, bytes memory ret0) = address(0x3041cbd36888becc7bbcbc0045e3b1f144466f5f).Unresolved_52bbbe29(0x3041cbd36888becc7bbcbc0045e3b1f144466f5f, 0xb4e16d0168e52d35cacd2c6185b44281ec28c9dc); // call
                                                                                                                                } else {
                                                                                                                                    if (0x30 == msg.data[0x02] >> 0xf0) {
                                                                                                                                        (bool success, bytes memory ret0) = address(0x6b175474e89094c44da98b954eedeac495271d0f).Unresolved_52bbbe29(0xa478c2975ab1ea89e8196811f51a7b7ade33eb11, 0xb4e16d0168e52d35cacd2c6185b44281ec28c9dc); // call
                                                                                                                                        require(success);
                                                                                                                                        (bool success, bytes memory ret0) = address(0xa478c2975ab1ea89e8196811f51a7b7ade33eb11).Unresolved_52bbbe29(0xa478c2975ab1ea89e8196811f51a7b7ade33eb11, 0xb4e16d0168e52d35cacd2c6185b44281ec28c9dc); // call
                                                                                                                                    } else {
                                                                                                                                        if (0x0130 == msg.data[0x02] >> 0xf0) {
                                                                                                                                            (bool success, bytes memory ret0) = address(0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2).Unresolved_52bbbe29(0xa478c2975ab1ea89e8196811f51a7b7ade33eb11, 0xa478c2975ab1ea89e8196811f51a7b7ade33eb11); // call
                                                                                                                                            require(success);
                                                                                                                                            (bool success, bytes memory ret0) = address(0xa478c2975ab1ea89e8196811f51a7b7ade33eb11).Unresolved_52bbbe29(0xa478c2975ab1ea89e8196811f51a7b7ade33eb11, 0xa478c2975ab1ea89e8196811f51a7b7ade33eb11); // call
                                                                                                                                        } else {
                                                                                                                                            if (0x32 == msg.data[0x02] >> 0xf0) {
                                                                                                                                                (bool success, bytes memory ret0) = address(0x6b175474e89094c44da98b954eedeac495271d0f).Unresolved_52bbbe29(0xae461ca67b15dc8dc81ce7615e0320da1a9ab8d5, 0xa478c2975ab1ea89e8196811f51a7b7ade33eb11); // call
                                                                                                                                                require(success);
                                                                                                                                                (bool success, bytes memory ret0) = address(0xae461ca67b15dc8dc81ce7615e0320da1a9ab8d5).Unresolved_52bbbe29(0xae461ca67b15dc8dc81ce7615e0320da1a9ab8d5, 0xa478c2975ab1ea89e8196811f51a7b7ade33eb11); // call
                                                                                                                                            } else {
                                                                                                                                                if (0x0132 == msg.data[0x02] >> 0xf0) {
                                                                                                                                                    (bool success, bytes memory ret0) = address(0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48).Unresolved_52bbbe29(0xae461ca67b15dc8dc81ce7615e0320da1a9ab8d5, 0xa478c2975ab1ea89e8196811f51a7b7ade33eb11); // call
                                                                                                                                                    require(success);
                                                                                                                                                    (bool success, bytes memory ret0) = address(0xae461ca67b15dc8dc81ce7615e0320da1a9ab8d5).Unresolved_52bbbe29(0xae461ca67b15dc8dc81ce7615e0320da1a9ab8d5, 0xa478c2975ab1ea89e8196811f51a7b7ade33eb11); // call
                                                                                                                                                } else {
                                                                                                                                                    if (0x31 == msg.data[0x02] >> 0xf0) {
                                                                                                                                                        (bool success, bytes memory ret0) = address(0x6b175474e89094c44da98b954eedeac495271d0f).Unresolved_52bbbe29(0xb20bd5d04be54f870d5c0d3ca85d82b34b836405, 0xa478c2975ab1ea89e8196811f51a7b7ade33eb11); // call
                                                                                                                                                    } else {
                                                                                                                                                        require(0x0131 == msg.data[0x02] >> 0xf0);
                                                                                                                                                        (bool success, bytes memory ret0) = address(0xdac17f958d2ee523a2206206994597c13d831ec7).Unresolved_52bbbe29(0xb20bd5d04be54f870d5c0d3ca85d82b34b836405, 0xa478c2975ab1ea89e8196811f51a7b7ade33eb11); // call
                                                                                                                                                    }
                                                                                                                                                    require(success);
                                                                                                                                                    (bool success, bytes memory ret0) = address(0xb20bd5d04be54f870d5c0d3ca85d82b34b836405).Unresolved_52bbbe29(0xb20bd5d04be54f870d5c0d3ca85d82b34b836405, 0xa478c2975ab1ea89e8196811f51a7b7ade33eb11); // call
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
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
        } else {
            if (tx.origin == 0x0947821264914ad2c75f871aa2d026) {
                if (0x0201 == arg4) {
                    require(arg8 > arg0);
                    require(msg.sender == address(keccak256(memory[0:0x55])));
                    if (arg10 == 0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2) {
                        address var_o = address(keccak256(memory[0:0x55]));
                        (bool success, bytes memory ret0) = address(0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2).Unresolved_52bbbe29(0xb20bd5d04be54f870d5c0d3ca85d82b34b836405, var_o); // call
                        require(success, CustomError_23b872dd());
                    } else {
                        address var_i = address(keccak256(memory[0:0x55]));
                        uint256 var_o = msg.data[0x04:0x04 + 0x20];
                        (bool success, bytes memory ret0) = address(arg10).Unresolved_52bbbe29(var_i, var_o); // call
                        require(success, CustomError_a9059cbb());
                    }
                } else {
                    if (0x0202 == arg4) {
                        require(~arg0 + 0x02 > arg8);
                        require(msg.sender == address(keccak256(memory[0:0x55])));
                        if (arg10 == 0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2) {
                            address var_o = address(keccak256(memory[0:0x55]));
                            (bool success, bytes memory ret0) = address(0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2).Unresolved_52bbbe29(var_i, var_o); // call
                            require(success, CustomError_23b872dd());
                        } else {
                            address var_i = address(keccak256(memory[0:0x55]));
                            uint256 var_o = msg.data[0x24:0x24 + 0x20];
                            (bool success, bytes memory ret0) = address(arg10).Unresolved_52bbbe29(var_i, var_o); // call
                            require(success, CustomError_a9059cbb());
                        }
                    } else {
                        if (0x0203 == arg4) {
                            require(arg8 > arg0);
                            require(msg.sender == address(keccak256(memory[0:0x55])));
                            if (arg10 == 0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2) {
                                address var_o = address(keccak256(memory[0:0x55]));
                                (bool success, bytes memory ret0) = address(0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2).Unresolved_52bbbe29(var_i, var_o); // call
                                require(success);
                            } else {
                                address var_i = address(keccak256(memory[0:0x55]));
                                uint256 var_o = msg.data[0x04:0x04 + 0x20];
                                (bool success, bytes memory ret0) = address(arg10).Unresolved_52bbbe29(var_i, var_o); // call
                                require(success, CustomError_a9059cbb());
                            }
                        } else {
                            if (0x0204 == arg4) {
                                require(~arg0 + 0x02 > arg8);
                                require(msg.sender == address(keccak256(memory[0:0x55])));
                                if (arg10 == 0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2) {
                                    address var_o = address(keccak256(memory[0:0x55]));
                                    (bool success, bytes memory ret0) = address(0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2).Unresolved_52bbbe29(var_i, var_o); // call
                                    require(success);
                                } else {
                                    address var_i = address(keccak256(memory[0:0x55]));
                                    uint256 var_o = msg.data[0x24:0x24 + 0x20];
                                    (bool success, bytes memory ret0) = address(arg10).Unresolved_52bbbe29(var_i, var_o); // call
                                    require(success, CustomError_a9059cbb());
                                }
                            } else {
                                if (0x8888 == arg4) {
                                    require(!(msg.sender - tstore_a));
                                    if (arg4 > arg0) {
                                        if (0x0b == arg7 >> 0xf8) {
                                            uint256 var_a = this.code[0x5601:0x5601 + 0x24];
                                            if (!(0x0f & arg7 >> 0xf8)) {
                                                (bool success, bytes memory ret0) = address(arg6).Unresolved_52bbbe29(var_i); // call
                                                require(success);
                                                require(var_a >> 0xe0 != 0x70a08231);
                                                if (0 != (0x0f & arg7 >> 0xf8) && (0x01 != (0x0f & arg7 >> 0xf8) && 0xf0 & arg7 >> 0xf8)) {
                                                    uint256 var_a = this.code[0x55bd:0x55bd + 0x44];
                                                    (bool success, bytes memory ret0) = address(tstore_a).Unresolved_52bbbe29(tstore_a, var_o); // call
                                                    require(!success);
                                                }
                                            } else {
                                                (bool success, bytes memory ret0) = address(msg.data[0xe4 + (arg7 >> 0xf0)] >> 0x60).Unresolved_52bbbe29(tstore_a); // call
                                                require(success);
                                                require(var_a >> 0xe0 != 0x70a08231);
                                                if (0 == (0x0f & arg7 >> 0xf8)) {
                                                    if (0xf0 & arg7 >> 0xf8) {
                                                        (bool success, bytes memory ret0) = address(tstore_a).Unresolved_52bbbe29(tstore_a, var_o); // call
                                                        require(!success);
                                                    }
                                                } else {
                                                    if (0x01 == (0x0f & arg7 >> 0xf8)) {
                                                        if (!(0xf0 & arg7 >> 0xf8)) {
                                                            (bool success, bytes memory ret0) = address(tstore_a).Unresolved_52bbbe29(tstore_a, var_o); // call
                                                            require(!success);
                                                        } else {
                                                            if (0 == arg7 >> 0xf8) {
                                                                (bool success, bytes memory ret0) = address(tstore_a).Unresolved_52bbbe29(tstore_a, var_o); // call
                                                                require(!success);
                                                            } else {
                                                                (bool success, bytes memory ret0) = address(tstore_a).Unresolved_52bbbe29(tstore_a, var_o); // call
                                                                require(success);
                                                                uint256 var_a = this.code[0x5601:0x5601 + 0x24];
                                                                (bool success, bytes memory ret0) = address(msg.data[0xe4 + (arg7 >> 0xf0)] >> 0x60).Unresolved_52bbbe29(tstore_a); // call
                                                                require(success);
                                                                require(var_a >> 0xe0 != 0x70a08231);
                                                                require((msg.data[0xe4 + (arg8 >> 0xfc) + 0x2f] >> 0x0100 - (arg8 >> 0xf5 & 0x78)) + var_a <= var_a);
                                                            }
                                                        }
                                                    } else {
                                                        if (!(0xf0 & arg7 >> 0xf8)) {
                                                            (bool success, bytes memory ret0) = address(tstore_a).Unresolved_52bbbe29(tstore_a, var_o); // call
                                                            require(!success);
                                                        }
                                                    }
                                                }
                                            }
                                        } else {
                                            if (0x0c == arg7 >> 0xf8) {
                                                if (0x01 == (0x0f & arg7)) {
                                                    tstore_a = arg7 >> 0x60;
                                                    bytes32 var_i = msg.data[0xe4 + arg8 + 0x49] >> 0x60;
                                                    (bool success, bytes memory ret0) = address(tstore_a).Unresolved_52bbbe29(var_i, arg7); // call
                                                    require(success);
                                                } else {
                                                    tstore_a = arg7 >> 0x60;
                                                }
                                            } else {
                                                if (0x0d == arg7 >> 0xf8) {
                                                    if (arg8 >> 0xf8 == 0xff) {
                                                        uint256 var_a = this.code[0x5601:0x5601 + 0x24];
                                                        if (!(0x0f & arg7 >> 0xf8)) {
                                                            (bool success, bytes memory ret0) = address(arg6).Unresolved_52bbbe29(var_i); // call
                                                            require(success);
                                                            require(var_a >> 0xe0 != 0x70a08231);
                                                        } else {
                                                            (bool success, bytes memory ret0) = address(msg.data[0xe4 + (arg7 >> 0xf0)] >> 0x60).Unresolved_095ea7b3(tstore_a); // call
                                                            require(success);
                                                            require(0x095ea7b300000000000000000000000000000000000000000000000000000000 >> 0xe0 != 0x70a08231);
                                                            if (0xff == 0x011e) {
                                                                (bool success, bytes memory ret0) = address(arg8 >> 0x60).Unresolved_095ea7b3(tstore_a, arg7 >> 0x90); // call
                                                                require(success);
                                                                if (0x01 == (0x0f & arg7)) {
                                                                    if (0xce7d6503 == arg8 >> 0xe0) {
                                                                        bytes32 var_i = arg8 >> 0xf8;
                                                                        bytes32 var_o = arg8 >> 0xf8;
                                                                        (bool success, bytes memory ret0) = address(tstore_a).Unresolved_00000000(var_i, var_o); // call
                                                                        require(success);
                                                                        uint256 var_a = this.code[0x5601:0x5601 + 0x24];
                                                                        (bool success, bytes memory ret0) = address(msg.data[0xe4 + (arg7 >> 0xf0)] >> 0x60).Unresolved_00000000(var_i); // call
                                                                        require(success);
                                                                        require(var_a >> 0xe0 != 0x70a08231);
                                                                        require((arg8 >> 0x90) + var_a <= var_a);
                                                                    } else {
                                                                        if (0xddc1f59d != arg8 >> 0xe0) {
                                                                            bytes32 var_i = arg8 >> 0xf8;
                                                                            bytes32 var_o = var_i;
                                                                            (bool success, bytes memory ret0) = address(tstore_a).Unresolved_00000000(var_i, var_o); // call
                                                                            require(!success);
                                                                        }
                                                                    }
                                                                }
                                                            }
                                                        }
                                                    } else {
                                                        uint256 var_a = this.code[0x5601:0x5601 + 0x24];
                                                        if (!(0x0f & arg7 >> 0xf8)) {
                                                            (bool success, bytes memory ret0) = address(arg6).Unresolved_00000000(var_i); // call
                                                            require(success);
                                                            require(var_a >> 0xe0 != 0x70a08231);
                                                            if (0xff == 0x011e) {
                                                                (bool success, bytes memory ret0) = address(arg8 >> 0x60).Unresolved_095ea7b3(tstore_a, arg7 >> 0x90); // call
                                                                require(success);
                                                                if (0x01 == (0x0f & arg7)) {
                                                                    if (0xce7d6503 == arg8 >> 0xe0) {
                                                                        bytes32 var_i = arg8 >> 0xf8;
                                                                        bytes32 var_o = var_i;
                                                                        (bool success, bytes memory ret0) = address(tstore_a).Unresolved_00000000(var_i, var_o); // call
                                                                        require(success);
                                                                        if (!(arg7 >> 0xf0)) {
                                                                            uint256 var_a = this.code[0x5601:0x5601 + 0x24];
                                                                            (bool success, bytes memory ret0) = address(arg6).Unresolved_00000000(var_i); // call
                                                                            require(success);
                                                                            require(var_a >> 0xe0 != 0x70a08231);
                                                                            require((arg8 >> 0x90) + var_a > var_a);
                                                                        }
                                                                    } else {
                                                                        if (0xddc1f59d != arg8 >> 0xe0) {
                                                                            bytes32 var_i = arg8 >> 0xf8;
                                                                            bytes32 var_o = var_i;
                                                                            (bool success, bytes memory ret0) = address(tstore_a).Unresolved_00000000(var_i, var_o); // call
                                                                            require(!success);
                                                                        }
                                                                    }
                                                                }
                                                            }
                                                        } else {
                                                            (bool success, bytes memory ret0) = address(msg.data[0xe4 + (arg7 >> 0xf0)] >> 0x60).Unresolved_00000000(var_i); // call
                                                            require(success);
                                                            require((0xffffffff00000000000000000000000000000000000000000000000000000000 & arg8) >> 0xe0 != 0x70a08231);
                                                            if (0xff == 0x011e) {
                                                                (bool success, bytes memory ret0) = address(arg8 >> 0x60).Unresolved_095ea7b3(tstore_a, arg7 >> 0x90); // call
                                                                require(success);
                                                                if (0x01 == (0x0f & arg7)) {
                                                                    if (0xce7d6503 == arg8 >> 0xe0) {
                                                                        (bool success, bytes memory ret0) = address(tstore_a).Unresolved_00000000(arg8 >> 0xf8, arg8 >> 0xf8); // call
                                                                        require(!success);
                                                                    } else {
                                                                        if (0xddc1f59d != arg8 >> 0xe0) {
                                                                            bytes32 var_i = arg8 >> 0xf8;
                                                                            bytes32 var_m = arg8 >> 0x90;
                                                                            bytes32 var_ai = arg9 >> 0x60;
                                                                            (bool success, bytes memory ret0) = address(tstore_a).Unresolved_00000000(var_i, arg8 >> 0xf8); // call
                                                                            require(!success);
                                                                        }
                                                                    }
                                                                }
                                                            }
                                                        }
                                                    }
                                                } else {
                                                    uint256 var_a = this.code[0x5601:0x5601 + 0x24];
                                                    if (!(0x0f & arg7 >> 0xf8)) {
                                                        (bool success, bytes memory ret0) = address(arg6).Unresolved_00000000(var_i); // call
                                                        require(success);
                                                        require(var_a >> 0xe0 != 0x70a08231);
                                                        if (0 == (0x0f & arg7 >> 0xf8)) {
                                                            (bool success, bytes memory ret0) = address(var_ai).Unresolved_095ea7b3(0xba12222222228d8ba445958a75a0704d566bf2c8, var_m); // call
                                                            require(!success);
                                                        } else {
                                                            if (0x01 == (0x0f & arg7 >> 0xf8)) {
                                                                (bool success, bytes memory ret0) = address(var_ai).Unresolved_095ea7b3(0xba12222222228d8ba445958a75a0704d566bf2c8, var_m); // call
                                                                require(success);
                                                                bytes32 var_m = arg11 >> 0x60;
                                                                (bool success, bytes memory ret0) = address(0xba12222222228d8ba445958a75a0704d566bf2c8).Unresolved_52bbbe29(0xe0, address(this)); // call
                                                                require(success);
                                                            } else {
                                                                (bool success, bytes memory ret0) = address(0).Unresolved_095ea7b3(0xba12222222228d8ba445958a75a0704d566bf2c8, var_m); // call
                                                                require(!success);
                                                            }
                                                        }
                                                    } else {
                                                        (bool success, bytes memory ret0) = address(msg.data[0xe4 + (arg7 >> 0xf0)] >> 0x60).Unresolved_095ea7b3(0xba12222222228d8ba445958a75a0704d566bf2c8); // call
                                                        require(success);
                                                        require(0x095ea7b300000000000000000000000000000000000000000000000000000000 >> 0xe0 != 0x70a08231);
                                                        if (0 == (0x0f & arg7 >> 0xf8)) {
                                                            (bool success, bytes memory ret0) = address(0).Unresolved_095ea7b3(0xba12222222228d8ba445958a75a0704d566bf2c8, var_m); // call
                                                            require(!success);
                                                        } else {
                                                            if (0x01 == (0x0f & arg7 >> 0xf8)) {
                                                                (bool success, bytes memory ret0) = address(0).Unresolved_095ea7b3(0xba12222222228d8ba445958a75a0704d566bf2c8, var_m); // call
                                                                require(success);
                                                                bytes32 var_m = arg11 >> 0x60;
                                                                (bool success, bytes memory ret0) = address(0xba12222222228d8ba445958a75a0704d566bf2c8).Unresolved_52bbbe29(0xe0, address(this)); // call
                                                                require(success);
                                                                uint256 var_a = this.code[0x5601:0x5601 + 0x24];
                                                                (bool success, bytes memory ret0) = address(msg.data[0xe4 + (arg7 >> 0xf0)] >> 0x60).Unresolved_52bbbe29(0xe0); // call
                                                                require(success);
                                                                require(var_a >> 0xe0 != 0x70a08231);
                                                                require((arg8 >> 0x90) + var_a <= var_a);
                                                            } else {
                                                                bytes32 var_o = var_m;
                                                                (bool success, bytes memory ret0) = address(0).Unresolved_095ea7b3(0xba12222222228d8ba445958a75a0704d566bf2c8, var_o); // call
                                                                require(!success);
                                                            }
                                                        }
                                                    }
                                                }
                                            }
                                        }
                                    }
                                } else {
                                    require(!(msg.sender - tstore_a));
                                    if (0x7777 == arg5 >> 0xf0) {
                                        require(!(msg.sender - tstore_a));
                                        uint256 var_a = this.code[0x5601:0x5601 + 0x24];
                                        (bool success, bytes memory ret0) = address(arg6 >> 0x60).Unresolved_095ea7b3(0xba12222222228d8ba445958a75a0704d566bf2c8); // call
                                        require(success);
                                        require(var_a >> 0xe0 != 0x70a08231);
                                        require((arg6 >> 0x90) + (arg1 + arg2) <= var_a);
                                        if (0x0b == arg7 >> 0xf8) {
                                            uint256 var_a = this.code[0x5601:0x5601 + 0x24];
                                            if (!(0x0f & arg7 >> 0xf8)) {
                                                (bool success, bytes memory ret0) = address(arg5 >> 0x60).Unresolved_095ea7b3(0xba12222222228d8ba445958a75a0704d566bf2c8); // call
                                                require(success);
                                                require(var_a >> 0xe0 != 0x70a08231);
                                                if (0 != (0x0f & arg7 >> 0xf8) && (0x01 != (0x0f & arg7 >> 0xf8) && 0xf0 & arg7 >> 0xf8)) {
                                                    uint256 var_a = this.code[0x55bd:0x55bd + 0x44];
                                                    (bool success, bytes memory ret0) = address(tstore_a).Unresolved_095ea7b3(tstore_a, var_o); // call
                                                    require(!success);
                                                }
                                            } else {
                                                (bool success, bytes memory ret0) = address(msg.data[0xea + (arg7 >> 0xf0)] >> 0x60).Unresolved_095ea7b3(tstore_a); // call
                                                require(success);
                                                require(var_a >> 0xe0 != 0x70a08231);
                                                if (0 == (0x0f & arg7 >> 0xf8)) {
                                                    if (0xf0 & arg7 >> 0xf8) {
                                                        (bool success, bytes memory ret0) = address(tstore_a).Unresolved_095ea7b3(tstore_a, var_o); // call
                                                        require(!success);
                                                    }
                                                } else {
                                                    if (0x01 == (0x0f & arg7 >> 0xf8)) {
                                                        if (!(0xf0 & arg7 >> 0xf8)) {
                                                            (bool success, bytes memory ret0) = address(tstore_a).Unresolved_095ea7b3(tstore_a, var_o); // call
                                                            require(!success);
                                                        } else {
                                                            if (0 == arg7 >> 0xf8) {
                                                                (bool success, bytes memory ret0) = address(tstore_a).Unresolved_095ea7b3(tstore_a, var_o); // call
                                                                require(!success);
                                                            } else {
                                                                (bool success, bytes memory ret0) = address(tstore_a).Unresolved_095ea7b3(tstore_a, var_o); // call
                                                                require(success);
                                                                uint256 var_a = this.code[0x5601:0x5601 + 0x24];
                                                                (bool success, bytes memory ret0) = address(msg.data[0xea + (arg7 >> 0xf0)] >> 0x60).Unresolved_095ea7b3(tstore_a); // call
                                                                require(success);
                                                                require(var_a >> 0xe0 != 0x70a08231);
                                                                require((msg.data[0xea + (arg8 >> 0xfc) + 0x2f] >> 0x0100 - (arg8 >> 0xf5 & 0x78)) + var_a <= var_a);
                                                            }
                                                        }
                                                    } else {
                                                        if (!(0xf0 & arg7 >> 0xf8)) {
                                                            (bool success, bytes memory ret0) = address(tstore_a).Unresolved_095ea7b3(tstore_a, var_o); // call
                                                            require(!success);
                                                        }
                                                    }
                                                }
                                            }
                                        } else {
                                            if (0x0c == arg7 >> 0xf8) {
                                                if (0x01 == (0x0f & arg7)) {
                                                    tstore_a = arg7 >> 0x60;
                                                    bytes32 var_i = msg.data[0xea + arg8 + 0x49] >> 0x60;
                                                    (bool success, bytes memory ret0) = address(tstore_a).Unresolved_095ea7b3(var_i, arg7); // call
                                                    require(success);
                                                } else {
                                                    tstore_a = arg7 >> 0x60;
                                                }
                                            } else {
                                                if (0x0d == arg7 >> 0xf8) {
                                                    if (arg9 >> 0xf8 == 0xff) {
                                                        uint256 var_a = this.code[0x5601:0x5601 + 0x24];
                                                        if (!(0x0f & arg7 >> 0xf8)) {
                                                            (bool success, bytes memory ret0) = address(arg5 >> 0x60).Unresolved_095ea7b3(var_i); // call
                                                            require(success);
                                                            require(var_a >> 0xe0 != 0x70a08231);
                                                        } else {
                                                            (bool success, bytes memory ret0) = address(msg.data[0xea + (arg7 >> 0xf0)] >> 0x60).Unresolved_095ea7b3(tstore_a); // call
                                                            require(success);
                                                            require(0x095ea7b300000000000000000000000000000000000000000000000000000000 >> 0xe0 != 0x70a08231);
                                                            if (0xff == 0x0124) {
                                                                (bool success, bytes memory ret0) = address(0).Unresolved_095ea7b3(tstore_a, arg7 >> 0x90); // call
                                                                require(success);
                                                                if (0x01 == (0x0f & arg7)) {
                                                                    if (0xce7d6503 == arg8 >> 0xe0) {
                                                                        bytes32 var_i = arg8 >> 0xf8;
                                                                        bytes32 var_o = arg8 >> 0xf8;
                                                                        (bool success, bytes memory ret0) = address(tstore_a).Unresolved_00000000(var_i, var_o); // call
                                                                        require(success);
                                                                        uint256 var_a = this.code[0x5601:0x5601 + 0x24];
                                                                        (bool success, bytes memory ret0) = address(msg.data[0xea + (arg7 >> 0xf0)] >> 0x60).Unresolved_00000000(var_i); // call
                                                                        require(success);
                                                                        require(var_a >> 0xe0 != 0x70a08231);
                                                                        require((arg8 >> 0x90) + var_a <= var_a);
                                                                    } else {
                                                                        if (0xddc1f59d != arg8 >> 0xe0) {
                                                                            bytes32 var_i = arg8 >> 0xf8;
                                                                            bytes32 var_o = var_i;
                                                                            (bool success, bytes memory ret0) = address(tstore_a).Unresolved_00000000(var_i, var_o); // call
                                                                            require(!success);
                                                                        }
                                                                    }
                                                                }
                                                            }
                                                        }
                                                    } else {
                                                        uint256 var_a = this.code[0x5601:0x5601 + 0x24];
                                                        if (!(0x0f & arg7 >> 0xf8)) {
                                                            (bool success, bytes memory ret0) = address(arg5 >> 0x60).Unresolved_00000000(var_i); // call
                                                            require(success);
                                                            require(var_a >> 0xe0 != 0x70a08231);
                                                            if (0xff == 0x0124) {
                                                                (bool success, bytes memory ret0) = address(arg9 >> 0x60).Unresolved_095ea7b3(tstore_a, arg7 >> 0x90); // call
                                                                require(success);
                                                                if (0x01 == (0x0f & arg7)) {
                                                                    if (0xce7d6503 == arg8 >> 0xe0) {
                                                                        bytes32 var_i = arg8 >> 0xf8;
                                                                        bytes32 var_o = var_i;
                                                                        (bool success, bytes memory ret0) = address(tstore_a).Unresolved_00000000(var_i, var_o); // call
                                                                        require(success);
                                                                        if (!(arg7 >> 0xf0)) {
                                                                            uint256 var_a = this.code[0x5601:0x5601 + 0x24];
                                                                            (bool success, bytes memory ret0) = address(arg5 >> 0x60).Unresolved_00000000(var_i); // call
                                                                            require(success);
                                                                            require(var_a >> 0xe0 != 0x70a08231);
                                                                            require((arg8 >> 0x90) + var_a > var_a);
                                                                        }
                                                                    } else {
                                                                        if (0xddc1f59d != arg8 >> 0xe0) {
                                                                            bytes32 var_i = arg8 >> 0xf8;
                                                                            bytes32 var_o = var_i;
                                                                            (bool success, bytes memory ret0) = address(tstore_a).Unresolved_00000000(var_i, var_o); // call
                                                                            require(!success);
                                                                        }
                                                                    }
                                                                }
                                                            }
                                                        } else {
                                                            (bool success, bytes memory ret0) = address(msg.data[0xea + (arg7 >> 0xf0)] >> 0x60).Unresolved_00000000(var_i); // call
                                                            require(success);
                                                            require((0xffffffff00000000000000000000000000000000000000000000000000000000 & arg8) >> 0xe0 != 0x70a08231);
                                                            if (0xff == 0x0124) {
                                                                (bool success, bytes memory ret0) = address(arg9 >> 0x60).Unresolved_095ea7b3(tstore_a, arg7 >> 0x90); // call
                                                                require(success);
                                                                if (0x01 == (0x0f & arg7)) {
                                                                    if (0xce7d6503 == arg8 >> 0xe0) {
                                                                        (bool success, bytes memory ret0) = address(tstore_a).Unresolved_00000000(arg8 >> 0xf8, arg8 >> 0xf8); // call
                                                                        require(!success);
                                                                    } else {
                                                                        if (0xddc1f59d != arg8 >> 0xe0) {
                                                                            bytes32 var_i = arg8 >> 0xf8;
                                                                            bytes32 var_m = arg8 >> 0x90;
                                                                            bytes32 var_ai = arg9 >> 0x60;
                                                                            (bool success, bytes memory ret0) = address(tstore_a).Unresolved_00000000(var_i, arg8 >> 0xf8); // call
                                                                            require(!success);
                                                                        }
                                                                    }
                                                                }
                                                            }
                                                        }
                                                    }
                                                } else {
                                                    uint256 var_a = this.code[0x5601:0x5601 + 0x24];
                                                    if (!(0x0f & arg7 >> 0xf8)) {
                                                        (bool success, bytes memory ret0) = address(arg5 >> 0x60).Unresolved_00000000(var_i); // call
                                                        require(success);
                                                        require(var_a >> 0xe0 != 0x70a08231);
                                                        if (0 == (0x0f & arg7 >> 0xf8)) {
                                                            (bool success, bytes memory ret0) = address(var_ai).Unresolved_095ea7b3(0xba12222222228d8ba445958a75a0704d566bf2c8, var_m); // call
                                                            require(!success);
                                                        } else {
                                                            if (0x01 == (0x0f & arg7 >> 0xf8)) {
                                                                (bool success, bytes memory ret0) = address(var_ai).Unresolved_095ea7b3(0xba12222222228d8ba445958a75a0704d566bf2c8, var_m); // call
                                                                require(success);
                                                                bytes32 var_m = arg11 >> 0x60;
                                                                (bool success, bytes memory ret0) = address(0xba12222222228d8ba445958a75a0704d566bf2c8).Unresolved_52bbbe29(0xe0, address(this)); // call
                                                                require(success);
                                                            } else {
                                                                (bool success, bytes memory ret0) = address(0).Unresolved_095ea7b3(0xba12222222228d8ba445958a75a0704d566bf2c8, var_m); // call
                                                                require(!success);
                                                            }
                                                        }
                                                    } else {
                                                        (bool success, bytes memory ret0) = address(msg.data[0xea + (arg7 >> 0xf0)] >> 0x60).Unresolved_095ea7b3(0xba12222222228d8ba445958a75a0704d566bf2c8); // call
                                                        require(success);
                                                        require(0x095ea7b300000000000000000000000000000000000000000000000000000000 >> 0xe0 != 0x70a08231);
                                                        if (0 == (0x0f & arg7 >> 0xf8)) {
                                                            (bool success, bytes memory ret0) = address(0).Unresolved_095ea7b3(0xba12222222228d8ba445958a75a0704d566bf2c8, var_m); // call
                                                            require(!success);
                                                        } else {
                                                            if (0x01 == (0x0f & arg7 >> 0xf8)) {
                                                                (bool success, bytes memory ret0) = address(0).Unresolved_095ea7b3(0xba12222222228d8ba445958a75a0704d566bf2c8, var_m); // call
                                                                require(success);
                                                                bytes32 var_m = arg11 >> 0x60;
                                                                (bool success, bytes memory ret0) = address(0xba12222222228d8ba445958a75a0704d566bf2c8).Unresolved_52bbbe29(0xe0, address(this)); // call
                                                                require(success);
                                                                uint256 var_a = this.code[0x5601:0x5601 + 0x24];
                                                                (bool success, bytes memory ret0) = address(msg.data[0xea + (arg7 >> 0xf0)] >> 0x60).Unresolved_52bbbe29(0xe0); // call
                                                                require(success);
                                                                require(var_a >> 0xe0 != 0x70a08231);
                                                                require((arg8 >> 0x90) + var_a <= var_a);
                                                            } else {
                                                                (bool success, bytes memory ret0) = address(0).Unresolved_095ea7b3(0xba12222222228d8ba445958a75a0704d566bf2c8, var_m); // call
                                                                require(!success);
                                                            }
                                                        }
                                                    }
                                                }
                                            }
                                        }
                                    } else {
                                        if (0x0301 == arg4) {
                                            require(arg6 > arg0);
                                            require(msg.sender == tstore_a);
                                            if (arg5 == 0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2) {
                                                (bool success, bytes memory ret0) = address(0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2).Unresolved_095ea7b3(0xba12222222228d8ba445958a75a0704d566bf2c8, tstore_a); // call
                                                require(success, CustomError_23b872dd());
                                            } else {
                                                uint256 var_o = msg.data[0x04:0x04 + 0x20];
                                                (bool success, bytes memory ret0) = address(arg5).Unresolved_095ea7b3(tstore_a, var_o); // call
                                                require(success, CustomError_a9059cbb());
                                            }
                                        } else {
                                            require(0x0302 == arg4);
                                            require(~arg0 + 0x02 > arg6);
                                            require(msg.sender == tstore_a);
                                            if (arg5 == 0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2) {
                                                (bool success, bytes memory ret0) = address(0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2).Unresolved_095ea7b3(tstore_a, tstore_a); // call
                                                require(success, CustomError_23b872dd());
                                            } else {
                                                uint256 var_o = msg.data[0x24:0x24 + 0x20];
                                                (bool success, bytes memory ret0) = address(arg5).Unresolved_095ea7b3(tstore_a, var_o); // call
                                                require(success, CustomError_a9059cbb());
                                            }
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            } else {
                if (msg.sender == 0xf61df1c4506a62ef85abb7ae90607bc28704bd37) {
                    if (0 == msg.data[0]) {
                        (bool success, bytes memory ret0) = address(0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2).Unresolved_2e1a7d4d(tstore_a); // call
                        require(success, CustomError_0());
                    } else {
                        if (0x03 == msg.data[0]) {
                            payable(address(0x0947821264914ad2c75f871aa2d026)).transfer(msg.data[0x01] >> 0xb8);
                            require(success);
                        } else {
                            require(0x01 == msg.data[0]);
                            (bool success, bytes memory ret0) = address(0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2).Unresolved_d0e30db0{ value: msg.data[0x01] >> 0xb8 }(tstore_a); // call
                            require(success);
                            require(msg.data.length == 0x0a);
                        }
                    }
                } else {
                    if (0x0201 == arg4) {
                        require(arg8 > arg0);
                        require(msg.sender == address(keccak256(memory[0:0x55])));
                        if (arg10 == 0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2) {
                            address var_o = address(keccak256(memory[0:0x55]));
                            uint256 var_at = msg.data[arg9:arg9 + 0x20];
                            (bool success, bytes memory ret0) = address(0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2).Unresolved_d0e30db0(tstore_a, var_o); // call
                            require(success, CustomError_23b872dd());
                        } else {
                            address var_i = address(keccak256(memory[0:0x55]));
                            uint256 var_o = msg.data[arg9:arg9 + 0x20];
                            (bool success, bytes memory ret0) = address(arg10).Unresolved_d0e30db0(var_i, var_o); // call
                            require(success, CustomError_a9059cbb());
                        }
                    } else {
                        if (0x0202 - arg4) {
                            if (msg.data[0]) {
                                require(msg.sender == 0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2);
                            } else {
                                address var_a = ecrecover(keccak256(memory[0:0x30]), arg0 >> 0xf8, arg0, arg1);
                                require(memory[0x20]);
                                require(!(var_a - 0x14400c746c6137268317f8017bf7560756e9c961));
                                bytes32 var_i = msg.data[0x01] >> 0x60;
                                (bool success, bytes memory ret0) = address(0).Unresolved_33af8c12(var_i, arg3 >> 0x90, var_at); // call
                                require(success);
                                if (0x78 != msg.data.length) {
                                    bytes32 var_i = msg.data[0x01] >> 0x60;
                                    (bool success, bytes memory ret0) = address(arg3 >> 0x60).Unresolved_33af8c12(var_i, arg4 >> 0x90, var_at); // call
                                    require(!success);
                                }
                            }
                        } else {
                            require(~arg0 > arg8);
                            require(msg.sender == address(keccak256(memory[0:0x55])));
                            if (arg10 == 0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2) {
                                address var_o = address(keccak256(memory[0:0x55]));
                                uint256 var_at = msg.data[arg9:arg9 + 0x20];
                                (bool success, bytes memory ret0) = address(0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2).Unresolved_33af8c12(var_i, var_o, var_at, var_m); // call
                                require(success, CustomError_23b872dd());
                            } else {
                                address var_i = address(keccak256(memory[0:0x55]));
                                uint256 var_o = msg.data[arg9:arg9 + 0x20];
                                (bool success, bytes memory ret0) = address(arg10).Unresolved_33af8c12(var_i, var_o, var_at); // call
                                require(success, CustomError_a9059cbb());
                            }
                        }
                    }
                }
            }
        }
    }
    
}
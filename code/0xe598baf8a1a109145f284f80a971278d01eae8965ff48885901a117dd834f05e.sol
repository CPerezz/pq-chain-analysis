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
        if ((block.number ^ block.timestamp) == msg.value & msg.sender == 0x0947821264914ad2c75f871aa2d026) {
            if (!msg.data[0]) {
                if (0 != msg.value) {
                    if (0x10 == msg.value) {
                        uint256 var_a = var_a;
                        (bool success, bytes memory ret0) = address(var_a).Unresolved_23b872dd(var_d); // call
                        require(!success);
                        uint256 var_a = this.code[0x56aa:0x56aa + 0x44];
                        uint256 var_e = msg.data[0x01:0x01 + 0x14];
                        uint256 var_f = msg.data[0x15:0x15 + msg.value];
                        (bool success, bytes memory ret0) = address(var_a).Unresolved_23b872dd(var_d); // call
                        require(success);
                        (bool success, bytes memory ret0) = address(msg.data[0x01] >> 0x60).Unresolved_23b872dd(var_d); // call
                        require(success);
                    } else {
                        if (0x01 == msg.value) {
                            uint256 var_a = var_a;
                            (bool success, bytes memory ret0) = address(var_a).Unresolved_23b872dd(var_d); // call
                            require(!success);
                            uint256 var_a = this.code[0x56aa:0x56aa + 0x44];
                            uint256 var_e = msg.data[0x01:0x01 + 0x14];
                            (bool success, bytes memory ret0) = address(var_a).Unresolved_23b872dd(var_d); // call
                            require(!success);
                        }
                    }
                }
            } else {
                if (msg.data[0] == 0x01) {
                    if (0 == msg.value) {
                        uint256 var_a = var_a;
                        address var_d = address(keccak256(memory[0:0x55]));
                        (bool success, bytes memory ret0) = address(msg.data[0x01] >> 0x60).Unresolved_00000000(var_d); // call
                        require(!success);
                    } else {
                        if (0x10 == msg.value) {
                            address var_d = address(keccak256(memory[0:0x55]));
                            (bool success, bytes memory ret0) = address(msg.data[0x01] >> 0x60).Unresolved_c02aaa39(var_d); // call
                            require(success);
                            (bool success, bytes memory ret0) = address(address(keccak256(memory[0:0x55]))).Unresolved_c02aaa39(var_d); // call
                            require(success);
                        } else {
                            if (0x01 == msg.value) {
                                uint256 var_a = var_a;
                                address var_d = address(keccak256(memory[0:0x55]));
                                (bool success, bytes memory ret0) = address(msg.data[0x01] >> 0x60).Unresolved_00000000(var_d); // call
                            } else {
                                if (0x11 == msg.value) {
                                    address var_d = address(keccak256(memory[0:0x55]));
                                    (bool success, bytes memory ret0) = address(msg.data[0x01] >> 0x60).Unresolved_dac17f95(var_d); // call
                                } else {
                                    if (0x02 == msg.value) {
                                        uint256 var_a = var_a;
                                        address var_d = address(keccak256(memory[0:0x55]));
                                        (bool success, bytes memory ret0) = address(msg.data[0x01] >> 0x60).Unresolved_00000000(var_d); // call
                                    } else {
                                        if (0x12 == msg.value) {
                                            address var_d = address(keccak256(memory[0:0x55]));
                                            (bool success, bytes memory ret0) = address(msg.data[0x01] >> 0x60).Unresolved_a0b86991(var_d); // call
                                        } else {
                                            address var_d = address(keccak256(memory[0:0x55]));
                                            (bool success, bytes memory ret0) = address(0).Unresolved_a0b86991(var_d); // call
                                        }
                                    }
                                }
                            }
                            require(!success);
                        }
                    }
                } else {
                    if (msg.data[0] == 0x02) {
                        if (msg.value) {
                            if (0x01 == msg.value) {
                                (bool success, bytes memory ret0) = address(var_d).Unresolved_a0b86991(var_d, msg.value); // call
                                require(success);
                            } else {
                                if (0x02 != msg.value) {
                                    (bool success, bytes memory ret0) = address(var_d).Unresolved_a0b86991(var_d, msg.value); // call
                                    require(success);
                                }
                            }
                        }
                    } else {
                        if (msg.data[0] != 0x03) {
                            if (0x04 == msg.data[0]) {
                                if (0 == msg.data[0x02]) {
                                    uint256 var_a = var_a;
                                    (bool success, bytes memory ret0) = address(var_a).Unresolved_23b872dd(var_d, msg.value); // call
                                    require(success);
                                    (bool success, bytes memory ret0) = address(msg.data[0x03] >> 0x60).Unresolved_23b872dd(var_d, msg.value); // call
                                } else {
                                    if (0x10 == msg.data[0x02]) {
                                        uint256 var_a = var_a;
                                        (bool success, bytes memory ret0) = address(var_a).Unresolved_23b872dd(var_d, msg.value); // call
                                        require(success);
                                        (bool success, bytes memory ret0) = address(msg.data[0x03] >> 0x60).Unresolved_23b872dd(var_d, msg.value); // call
                                    } else {
                                        if (0x01 != msg.data[0x02] && (0x11 != msg.data[0x02] && 0x02 != msg.data[0x02])) {
                                            require(0x12 == msg.data[0x02]);
                                        }
                                        uint256 var_a = var_a;
                                        (bool success, bytes memory ret0) = address(var_a).Unresolved_a9059cbb(var_d, msg.value); // call
                                        require(success);
                                        (bool success, bytes memory ret0) = address(msg.data[0x03] >> 0x60).Unresolved_a9059cbb(var_d, msg.value); // call
                                    }
                                }
                                require(success);
                            } else {
                                if (0x05 == msg.data[0]) {
                                    if (0 == msg.data[0x02]) {
                                        uint256 var_a = var_a;
                                        address var_d = address(keccak256(memory[0:0x55]));
                                        (bool success, bytes memory ret0) = address(msg.data[0x03] >> 0x60).Unresolved_00000000(var_d, msg.value); // call
                                        require(success);
                                        (bool success, bytes memory ret0) = address(var_d).Unresolved_00000000(var_d, msg.value); // call
                                    } else {
                                        if (0x10 == msg.data[0x02]) {
                                            address var_d = address(keccak256(memory[0:0x55]));
                                            (bool success, bytes memory ret0) = address(msg.data[0x03] >> 0x60).Unresolved_c02aaa39(var_d, msg.value); // call
                                            require(success);
                                            (bool success, bytes memory ret0) = address(var_d).Unresolved_c02aaa39(var_d, msg.value); // call
                                        } else {
                                            if (0x01 == msg.data[0x02]) {
                                                uint256 var_a = var_a;
                                                address var_d = address(keccak256(memory[0:0x55]));
                                                (bool success, bytes memory ret0) = address(msg.data[0x03] >> 0x60).Unresolved_00000000(var_d, msg.value); // call
                                                require(success);
                                                (bool success, bytes memory ret0) = address(var_d).Unresolved_00000000(var_d, msg.value); // call
                                            } else {
                                                if (0x11 == msg.data[0x02]) {
                                                    address var_d = address(keccak256(memory[0:0x55]));
                                                    (bool success, bytes memory ret0) = address(msg.data[0x03] >> 0x60).Unresolved_dac17f95(var_d, msg.value); // call
                                                    require(success);
                                                    (bool success, bytes memory ret0) = address(var_d).Unresolved_dac17f95(var_d, msg.value); // call
                                                } else {
                                                    if (0x02 == msg.data[0x02]) {
                                                        uint256 var_a = var_a;
                                                        address var_d = address(keccak256(memory[0:0x55]));
                                                        (bool success, bytes memory ret0) = address(msg.data[0x03] >> 0x60).Unresolved_00000000(var_d, msg.value); // call
                                                        require(success);
                                                        (bool success, bytes memory ret0) = address(var_d).Unresolved_00000000(var_d, msg.value); // call
                                                    } else {
                                                        require(0x12 == msg.data[0x02]);
                                                        address var_d = address(keccak256(memory[0:0x55]));
                                                        (bool success, bytes memory ret0) = address(msg.data[0x03] >> 0x60).Unresolved_a0b86991(var_d, msg.value); // call
                                                        require(success);
                                                        (bool success, bytes memory ret0) = address(var_d).Unresolved_a0b86991(var_d, msg.value); // call
                                                    }
                                                }
                                            }
                                        }
                                    }
                                    require(success);
                                } else {
                                    if (0x06 == msg.data[0]) {
                                        if (msg.data[0x03]) {
                                            if (0x01 == msg.data[0x03]) {
                                                (bool success, bytes memory ret0) = address(var_d).Unresolved_a0b86991(var_d, msg.value); // call
                                                require(success);
                                            } else {
                                                if (0x02 != msg.data[0x03]) {
                                                    (bool success, bytes memory ret0) = address(var_d).Unresolved_a0b86991(var_d, msg.value); // call
                                                    require(success);
                                                }
                                            }
                                        }
                                    } else {
                                        if (0x07 != msg.data[0]) {
                                            if (0x15 == msg.data[0]) {
                                                if (0x01 == msg.data[0x03]) {
                                                    (bool success, bytes memory ret0) = address(var_d).Unresolved_a0b86991(var_d, msg.value); // call
                                                    require(success);
                                                }
                                            } else {
                                                if (0x0a == msg.data[0]) {
                                                    uint256 var_e = msg.data[0x17:0x17 + 0x14];
                                                    (bool success, bytes memory ret0) = address(msg.data[0x03] >> 0x60).Unresolved_a0b86991(var_d, msg.value); // call
                                                    require(success);
                                                    (bool success, bytes memory ret0) = address(arg0 >> 0x60).Unresolved_a0b86991(var_d, msg.value); // call
                                                    require(success);
                                                } else {
                                                    if (0x0b == msg.data[0]) {
                                                        tstore_a = arg0 >> 0x60;
                                                        if (!0) {
                                                            if (!(0xf0 & msg.data[0x03] >> 0xf8)) {
                                                                if (!(arg1 >> 0xf8)) {
                                                                    bytes32 var_d = arg0 >> 0x60;
                                                                    (bool success, bytes memory ret0) = address(arg0 >> 0x60).Unresolved_a0b86991(var_d, msg.value); // call
                                                                    require(!success);
                                                                } else {
                                                                    uint256 var_a = this.code[0x4cfc:0x4cfc + 0x24];
                                                                    if (!(msg.data[0x03] >> 0xf8 & 0x0f)) {
                                                                        (bool success, bytes memory ret0) = address(arg0 >> 0x60).Unresolved_a0b86991(var_d); // staticcall
                                                                        require(success);
                                                                        require(var_a >> 0xe0 != 0x70a08231);
                                                                        if (!(arg0 >> 0xf8)) {
                                                                            uint256 var_a = this.code[0x5cda:0x5cda + 0xa4];
                                                                        } else {
                                                                            uint256 var_a = this.code[0x5cda:0x5cda + 0xa4];
                                                                            (bool success, bytes memory ret0) = address(arg0 >> 0x60).Unresolved_a0b86991(var_d, msg.value); // call
                                                                            require(success);
                                                                        }
                                                                        (bool success, bytes memory ret0) = address(arg0 >> 0x60).Unresolved_a0b86991(var_d, msg.value); // call
                                                                        require(success);
                                                                    } else {
                                                                        (bool success, bytes memory ret0) = address(msg.data[msg.data[0x01] >> 0xf0] >> 0x60).Unresolved_a0b86991(var_d); // staticcall
                                                                        require(success);
                                                                        require(var_a >> 0xe0 != 0x70a08231);
                                                                        if (!(arg0 >> 0xf8)) {
                                                                            uint256 var_a = this.code[0x5cda:0x5cda + 0xa4];
                                                                            if (0) {
                                                                                (bool success, bytes memory ret0) = address(arg0 >> 0x60).Unresolved_a0b86991(var_d, msg.value); // call
                                                                                require(success);
                                                                                if (!(0 - (msg.data[0x01] >> 0xf0))) {
                                                                                    uint256 var_a = this.code[0x4cfc:0x4cfc + 0x24];
                                                                                    (bool success, bytes memory ret0) = address(msg.data[msg.data[0x01] >> 0xf0] >> 0x60).Unresolved_a0b86991(var_d); // staticcall
                                                                                    require(success);
                                                                                    require(var_a >> 0xe0 != 0x70a08231);
                                                                                    require((msg.data[0x2f + (arg1 >> 0xf8 >> 0x04)] >> 0x0100 - 0x08 * (0x0f & arg1 >> 0xf8)) + var_a > var_a);
                                                                                }
                                                                            }
                                                                        } else {
                                                                            if (0x01 != arg0 >> 0xf8 && 0) {
                                                                                (bool success, bytes memory ret0) = address(arg0 >> 0x60).Unresolved_a0b86991(var_d, msg.value); // call
                                                                                require(success);
                                                                                if (!(0 - (msg.data[0x01] >> 0xf0))) {
                                                                                    uint256 var_a = this.code[0x4cfc:0x4cfc + 0x24];
                                                                                    (bool success, bytes memory ret0) = address(msg.data[msg.data[0x01] >> 0xf0] >> 0x60).Unresolved_a0b86991(var_d); // staticcall
                                                                                    require(success);
                                                                                    require(var_a >> 0xe0 != 0x70a08231);
                                                                                    require((msg.data[0x2f + (arg1 >> 0xf8 >> 0x04)] >> 0x0100 - 0x08 * (0x0f & arg1 >> 0xf8)) + var_a > var_a);
                                                                                }
                                                                                (bool success, bytes memory ret0) = address(arg0 >> 0x60).Unresolved_a0b86991(var_d, msg.value); // call
                                                                                require(success);
                                                                                if (!(0 - (msg.data[0x01] >> 0xf0))) {
                                                                                    uint256 var_a = this.code[0x4cfc:0x4cfc + 0x24];
                                                                                    (bool success, bytes memory ret0) = address(msg.data[msg.data[0x01] >> 0xf0] >> 0x60).Unresolved_a0b86991(var_d); // staticcall
                                                                                    require(success);
                                                                                    require(var_a >> 0xe0 != 0x70a08231);
                                                                                    require((msg.data[0x2f + (arg1 >> 0xf8 >> 0x04)] >> 0x0100 - 0x08 * (0x0f & arg1 >> 0xf8)) + var_a > var_a);
                                                                                }
                                                                            }
                                                                        }
                                                                    }
                                                                }
                                                            } else {
                                                                if (!(arg1 >> 0xf8)) {
                                                                    bytes32 var_d = arg0 >> 0x60;
                                                                    (bool success, bytes memory ret0) = address(arg0 >> 0x60).Unresolved_a0b86991(var_d, msg.value); // call
                                                                    require(!success);
                                                                } else {
                                                                    uint256 var_a = this.code[0x4cfc:0x4cfc + 0x24];
                                                                    if (!(msg.data[0x03] >> 0xf8 & 0x0f)) {
                                                                        (bool success, bytes memory ret0) = address(0).Unresolved_a0b86991(var_d); // staticcall
                                                                        require(!success);
                                                                    } else {
                                                                        (bool success, bytes memory ret0) = address(msg.data[msg.data[0x01] >> 0xf0] >> 0x60).Unresolved_a0b86991(var_d); // staticcall
                                                                        require(success);
                                                                        require(var_a >> 0xe0 != 0x70a08231);
                                                                    }
                                                                }
                                                            }
                                                        } else {
                                                            uint256 var_a = this.code[0x4cfc:0x4cfc + 0x24];
                                                            if (!(msg.data[0x03] >> 0xf8 & 0x0f)) {
                                                                (bool success, bytes memory ret0) = address(0).Unresolved_a0b86991(var_d); // staticcall
                                                                require(!success);
                                                            } else {
                                                                (bool success, bytes memory ret0) = address(msg.data[msg.data[0x01] >> 0xf0] >> 0x60).Unresolved_a0b86991(var_d); // staticcall
                                                                require(success);
                                                                require(var_a >> 0xe0 != 0x70a08231);
                                                                if (arg0 >> 0xf8) {
                                                                    if (!0) {
                                                                        (bool success, bytes memory ret0) = address(arg0 >> 0x60).Unresolved_a0b86991(var_d, msg.value); // call
                                                                        require(success);
                                                                        if (!(0 - (msg.data[0x01] >> 0xf0))) {
                                                                            uint256 var_a = this.code[0x4cfc:0x4cfc + 0x24];
                                                                            (bool success, bytes memory ret0) = address(msg.data[msg.data[0x01] >> 0xf0] >> 0x60).Unresolved_a0b86991(var_d); // staticcall
                                                                            require(success);
                                                                            require(var_a >> 0xe0 != 0x70a08231);
                                                                            require((msg.data[0x2f + (arg1 >> 0xf8 >> 0x04)] >> 0x0100 - 0x08 * (0x0f & arg1 >> 0xf8)) + var_a > var_a);
                                                                        }
                                                                        (bool success, bytes memory ret0) = address(arg0 >> 0x60).Unresolved_a0b86991(var_d, msg.value); // call
                                                                        require(success);
                                                                        if (!(0 - (msg.data[0x01] >> 0xf0))) {
                                                                            uint256 var_a = this.code[0x4cfc:0x4cfc + 0x24];
                                                                            (bool success, bytes memory ret0) = address(msg.data[msg.data[0x01] >> 0xf0] >> 0x60).Unresolved_a0b86991(var_d); // staticcall
                                                                            require(success);
                                                                            require(var_a >> 0xe0 != 0x70a08231);
                                                                            require((msg.data[0x2f + (arg1 >> 0xf8 >> 0x04)] >> 0x0100 - 0x08 * (0x0f & arg1 >> 0xf8)) + var_a > var_a);
                                                                        }
                                                                    } else {
                                                                        (bool success, bytes memory ret0) = address(arg0 >> 0x60).Unresolved_a0b86991(var_d, msg.value); // call
                                                                        require(success);
                                                                        uint256 var_a = this.code[0x4cfc:0x4cfc + 0x24];
                                                                        (bool success, bytes memory ret0) = address(msg.data[msg.data[0x01] >> 0xf0] >> 0x60).Unresolved_a0b86991(var_d); // staticcall
                                                                        require(success);
                                                                        require(var_a >> 0xe0 != 0x70a08231);
                                                                        require((msg.data[0x2f + (arg1 >> 0xf8 >> 0x04)] >> 0x0100 - 0x08 * (0x0f & arg1 >> 0xf8)) + var_a > var_a);
                                                                    }
                                                                }
                                                            }
                                                        }
                                                    } else {
                                                        if (0x0c == msg.data[0]) {
                                                            tstore_a = arg0 >> 0x60;
                                                            uint256 var_o = msg.data[0x02];
                                                            (bool success, bytes memory ret0) = address(arg0 >> 0x60).Unresolved_a0b86991(var_d, var_o); // call
                                                            require(success);
                                                        } else {
                                                            if (0x0d == msg.data[0]) {
                                                                if (arg1 >> 0xf8 == 0xff) {
                                                                    uint256 var_a = this.code[0x4cfc:0x4cfc + 0x24];
                                                                    if (!(msg.data[0x03] >> 0xf8 & 0x0f)) {
                                                                        (bool success, bytes memory ret0) = address(arg1 >> 0x60).Unresolved_a0b86991(var_d); // staticcall
                                                                        require(success);
                                                                        require(var_a >> 0xe0 != 0x70a08231);
                                                                        if (!(arg1 >> 0xf8)) {
                                                                            if (arg1 >> 0xf8 == 0xff) {
                                                                                (bool success, bytes memory ret0) = address(arg1 >> 0x60).Unresolved_095ea7b3(arg0 >> 0x60, arg0 >> 0x90); // call
                                                                                require(success);
                                                                            }
                                                                        } else {
                                                                            if (0x01 == (0x0f & msg.data[0x03])) {
                                                                                uint256 var_a = var_a;
                                                                                (bool success, bytes memory ret0) = address(var_a).Unresolved_2e1a7d4d(arg0 >> 0x90); // call
                                                                                require(success);
                                                                                tstore_a = arg0 >> 0x60;
                                                                                if (0xce7d6503 == arg1 >> 0xe0) {
                                                                                    bytes32 var_d = arg1 >> 0xf8;
                                                                                    (bool success, bytes memory ret0) = address(arg0 >> 0x60).Unresolved_00000000{ value: arg0 >> 0x90 }(var_d, arg1 >> 0xf8); // call
                                                                                    require(success);
                                                                                    uint256 var_a = var_a;
                                                                                    (bool success, bytes memory ret0) = address(var_a).Unresolved_d0e30db0{ value: arg1 >> 0x90 }(var_d); // call
                                                                                    require(success);
                                                                                    uint256 var_a = this.code[0x4cfc:0x4cfc + 0x24];
                                                                                    (bool success, bytes memory ret0) = address(arg1 >> 0x60).Unresolved_d0e30db0(var_d); // staticcall
                                                                                    require(success);
                                                                                    require(var_a >> 0xe0 != 0x70a08231);
                                                                                    require((arg1 >> 0x90) + var_a <= var_a);
                                                                                } else {
                                                                                    if (0xddc1f59d != arg1 >> 0xe0) {
                                                                                        bytes32 var_d = arg1 >> 0xf8;
                                                                                        bytes32 var_o = var_d;
                                                                                        bytes32 var_ah = arg0 >> 0x90;
                                                                                        if (arg1 >> 0xf8 != 0x01) {
                                                                                            (bool success, bytes memory ret0) = address(arg0 >> 0x60).Unresolved_00000000{ value: var_ah }(var_d, var_o); // call
                                                                                            require(!success);
                                                                                        }
                                                                                    }
                                                                                }
                                                                            } else {
                                                                                uint256 var_a = var_a;
                                                                                (bool success, bytes memory ret0) = address(var_a).Unresolved_2e1a7d4d(var_ah); // call
                                                                                require(success);
                                                                                tstore_a = arg0 >> 0x60;
                                                                            }
                                                                        }
                                                                    } else {
                                                                        (bool success, bytes memory ret0) = address(msg.data[msg.data[0x01] >> 0xf0] >> 0x60).Unresolved_2e1a7d4d(var_ah); // staticcall
                                                                        require(success);
                                                                        require(var_a >> 0xe0 != 0x70a08231);
                                                                        if (arg1 >> 0xf8) {
                                                                            uint256 var_a = var_a;
                                                                            (bool success, bytes memory ret0) = address(var_a).Unresolved_2e1a7d4d(var_ah); // call
                                                                            require(success);
                                                                        }
                                                                    }
                                                                } else {
                                                                    if (0x01 == arg1 >> 0xf8 && !(msg.data[0x01] >> 0xf0)) {
                                                                        uint256 var_a = this.code[0x4cfc:0x4cfc + 0x24];
                                                                        if (!(msg.data[0x03] >> 0xf8 & 0x0f)) {
                                                                            (bool success, bytes memory ret0) = address(var_a).Unresolved_00000000(var_ah); // staticcall
                                                                        } else {
                                                                            (bool success, bytes memory ret0) = address(msg.data[msg.data[0x01] >> 0xf0] >> 0x60).Unresolved_00000000(var_ah); // staticcall
                                                                        }
                                                                        require(!success);
                                                                    }
                                                                }
                                                                uint256 var_a = this.code[0x4cfc:0x4cfc + 0x24];
                                                                if (!(msg.data[0x03] >> 0xf8 & 0x0f)) {
                                                                    (bool success, bytes memory ret0) = address(0).Unresolved_00000000(var_ah); // staticcall
                                                                    require(!success);
                                                                } else {
                                                                    (bool success, bytes memory ret0) = address(msg.data[msg.data[0x01] >> 0xf0] >> 0x60).Unresolved_00000000(var_ah); // staticcall
                                                                    require(success);
                                                                    require(var_a >> 0xe0 != 0x70a08231);
                                                                    if (!(arg1 >> 0xf8)) {
                                                                        if (arg1 >> 0xf8 == 0xff) {
                                                                            (bool success, bytes memory ret0) = address(arg1 >> 0x60).Unresolved_095ea7b3(arg0 >> 0x60, var_ah); // call
                                                                            require(success);
                                                                        }
                                                                    } else {
                                                                        if (0x01 == (0x0f & msg.data[0x03])) {
                                                                            uint256 var_a = var_a;
                                                                            (bool success, bytes memory ret0) = address(var_a).Unresolved_2e1a7d4d(var_ah); // call
                                                                            require(success);
                                                                            tstore_a = arg0 >> 0x60;
                                                                            if (0xce7d6503 == arg1 >> 0xe0) {
                                                                                bytes32 var_d = arg1 >> 0xf8;
                                                                                (bool success, bytes memory ret0) = address(arg0 >> 0x60).Unresolved_00000000{ value: arg0 >> 0x90 }(var_d, arg1 >> 0xf8); // call
                                                                                require(success);
                                                                                uint256 var_a = var_a;
                                                                                (bool success, bytes memory ret0) = address(var_a).Unresolved_d0e30db0{ value: arg1 >> 0x90 }(var_d); // call
                                                                                require(success);
                                                                                uint256 var_a = this.code[0x4cfc:0x4cfc + 0x24];
                                                                                (bool success, bytes memory ret0) = address(msg.data[msg.data[0x01] >> 0xf0] >> 0x60).Unresolved_d0e30db0(var_d); // staticcall
                                                                                require(success);
                                                                                require(var_a >> 0xe0 != 0x70a08231);
                                                                                require((arg1 >> 0x90) + var_a <= var_a);
                                                                            } else {
                                                                                if (0xddc1f59d != arg1 >> 0xe0) {
                                                                                    bytes32 var_d = arg1 >> 0xf8;
                                                                                    bytes32 var_o = var_d;
                                                                                    bytes32 var_ah = arg0 >> 0x90;
                                                                                    if (arg1 >> 0xf8 != 0x01) {
                                                                                        (bool success, bytes memory ret0) = address(arg0 >> 0x60).Unresolved_00000000{ value: var_ah }(var_d, var_o); // call
                                                                                        require(!success);
                                                                                    }
                                                                                }
                                                                            }
                                                                        } else {
                                                                            uint256 var_a = var_a;
                                                                            (bool success, bytes memory ret0) = address(var_a).Unresolved_2e1a7d4d(var_ah); // call
                                                                            require(success);
                                                                            tstore_a = arg0 >> 0x60;
                                                                        }
                                                                    }
                                                                }
                                                            } else {
                                                                if (0x0f == msg.data[0]) {
                                                                    if (!0) {
                                                                        uint256 var_a = this.code[0x4cfc:0x4cfc + 0x24];
                                                                        if (!(msg.data[0x03] >> 0xf8 & 0x0f)) {
                                                                            (bool success, bytes memory ret0) = address(arg1 >> 0x60).Unresolved_2e1a7d4d(var_ah); // staticcall
                                                                            require(success);
                                                                            require(var_a >> 0xe0 != 0x70a08231);
                                                                            if (0x01 == (0x0f & msg.data[0x03] >> 0xf8)) {
                                                                                (bool success, bytes memory ret0) = address(arg1 >> 0x60).Unresolved_095ea7b3(0xba12222222228d8ba445958a75a0704d566bf2c8, arg1 >> 0x90); // call
                                                                                require(success);
                                                                                (bool success, bytes memory ret0) = address(0xba12222222228d8ba445958a75a0704d566bf2c8).Unresolved_52bbbe29(0xe0, address(this)); // call
                                                                                require(success);
                                                                            } else {
                                                                                (bool success, bytes memory ret0) = address(arg1 >> 0x60).Unresolved_095ea7b3(0xba12222222228d8ba445958a75a0704d566bf2c8, arg1 >> 0x90); // call
                                                                                require(!success);
                                                                            }
                                                                        } else {
                                                                            (bool success, bytes memory ret0) = address(msg.data[msg.data[0x01] >> 0xf0] >> 0x60).Unresolved_095ea7b3(0xba12222222228d8ba445958a75a0704d566bf2c8); // staticcall
                                                                            require(success);
                                                                            require(0x095ea7b300000000000000000000000000000000000000000000000000000000 >> 0xe0 != 0x70a08231);
                                                                            if (0x01 == (0x0f & msg.data[0x03] >> 0xf8)) {
                                                                                (bool success, bytes memory ret0) = address(arg1 >> 0x60).Unresolved_095ea7b3(0xba12222222228d8ba445958a75a0704d566bf2c8, arg1 >> 0x90); // call
                                                                                require(success);
                                                                                (bool success, bytes memory ret0) = address(0xba12222222228d8ba445958a75a0704d566bf2c8).Unresolved_52bbbe29(0xe0, address(this)); // call
                                                                                require(success);
                                                                                uint256 var_a = this.code[0x4cfc:0x4cfc + 0x24];
                                                                                (bool success, bytes memory ret0) = address(msg.data[msg.data[0x01] >> 0xf0] >> 0x60).Unresolved_52bbbe29(0xe0); // staticcall
                                                                                require(success);
                                                                                require(var_a >> 0xe0 != 0x70a08231);
                                                                                require((arg1 >> 0x90) + var_a <= var_a);
                                                                            } else {
                                                                                (bool success, bytes memory ret0) = address(arg1 >> 0x60).Unresolved_095ea7b3(0xba12222222228d8ba445958a75a0704d566bf2c8, arg1 >> 0x90); // call
                                                                                require(!success);
                                                                            }
                                                                        }
                                                                    } else {
                                                                        uint256 var_a = this.code[0x4cfc:0x4cfc + 0x24];
                                                                        if (!(msg.data[0x03] >> 0xf8 & 0x0f)) {
                                                                            (bool success, bytes memory ret0) = address(0).Unresolved_095ea7b3(0xba12222222228d8ba445958a75a0704d566bf2c8); // staticcall
                                                                            require(!success);
                                                                        } else {
                                                                            (bool success, bytes memory ret0) = address(msg.data[msg.data[0x01] >> 0xf0] >> 0x60).Unresolved_095ea7b3(0xba12222222228d8ba445958a75a0704d566bf2c8); // staticcall
                                                                            require(success);
                                                                            require(var_a >> 0xe0 != 0x70a08231);
                                                                            if (0x01 == (0x0f & msg.data[0x03] >> 0xf8)) {
                                                                                (bool success, bytes memory ret0) = address(arg1 >> 0x60).Unresolved_095ea7b3(0xba12222222228d8ba445958a75a0704d566bf2c8, arg1 >> 0x90); // call
                                                                                require(success);
                                                                                (bool success, bytes memory ret0) = address(0xba12222222228d8ba445958a75a0704d566bf2c8).Unresolved_52bbbe29(0xe0, address(this)); // call
                                                                                require(success);
                                                                                uint256 var_a = this.code[0x4cfc:0x4cfc + 0x24];
                                                                                (bool success, bytes memory ret0) = address(msg.data[msg.data[0x01] >> 0xf0] >> 0x60).Unresolved_52bbbe29(0xe0); // staticcall
                                                                                require(success);
                                                                                require(var_a >> 0xe0 != 0x70a08231);
                                                                                require((arg1 >> 0x90) + var_a <= var_a);
                                                                            } else {
                                                                                bytes32 var_o = arg1 >> 0x90;
                                                                                (bool success, bytes memory ret0) = address(arg1 >> 0x60).Unresolved_095ea7b3(0xba12222222228d8ba445958a75a0704d566bf2c8, var_o); // call
                                                                                require(!success);
                                                                            }
                                                                        }
                                                                    }
                                                                } else {
                                                                    if (0x10 == msg.data[0]) {
                                                                        uint256 var_r = msg.data[0x03:0x03 + 0x14];
                                                                        (bool success, bytes memory ret0) = address(address(keccak256(memory[0:0x55]))).Unresolved_095ea7b3(0xba12222222228d8ba445958a75a0704d566bf2c8, var_o); // call
                                                                        require(success);
                                                                    } else {
                                                                        if (0x12 == msg.data[0]) {
                                                                            if (0x01 == (0x0f & msg.data[0x01])) {
                                                                                tstore_a = arg0 >> 0x60;
                                                                                bytes32 var_d = msg.data[0x19 + (0x30 + arg1)] >> 0x60;
                                                                                uint256 var_o = msg.data[0x02];
                                                                                (bool success, bytes memory ret0) = address(arg0 >> 0x60).Unresolved_095ea7b3(var_d, var_o); // call
                                                                                require(success);
                                                                            } else {
                                                                                tstore_a = arg0 >> 0x60;
                                                                            }
                                                                        } else {
                                                                            if (0x16 == msg.data[0]) {
                                                                                tstore_a = arg0 >> 0x60;
                                                                                (bool success, bytes memory ret0) = address(arg0 >> 0x60).Unresolved_095ea7b3(var_d, type(uint256).max); // call
                                                                                require(success);
                                                                            } else {
                                                                                if (0x17 == msg.data[0]) {
                                                                                    (bool success, bytes memory ret0) = address(arg0 >> 0x60).Unresolved_a34123a7(type(uint256).max, type(uint256).max); // call
                                                                                    require(success);
                                                                                    uint256 var_a = this.code[0x4ed9:0x4ed9 + 0xa4];
                                                                                    (bool success, bytes memory ret0) = address(arg0 >> 0x60).Unresolved_a34123a7(type(uint256).max, type(uint256).max); // call
                                                                                    require(success);
                                                                                    require(var_bk >= arg0 >> 0xe8 << (arg0 - 0x03) * 0x08);
                                                                                    require(var_a >= arg0 >> 0xe8 << (arg0 - 0x03) * 0x08);
                                                                                    require((var_a < arg0 >> 0xe8 << (arg0 - 0x03) * 0x08 | var_bk < arg0 >> 0xe8 << (arg0 - 0x03) * 0x08) != 0x01);
                                                                                } else {
                                                                                    if (0x18 == msg.data[0]) {
                                                                                        if (0x10 == arg0) {
                                                                                            tstore_a = address(keccak256(memory[0:0x55]));
                                                                                            if (0x10 == (0xf0 & arg0)) {
                                                                                                (bool success, bytes memory ret0) = address(address(keccak256(memory[0:0x55]))).Unresolved_a34123a7(type(uint256).max, type(uint256).max); // call
                                                                                                require(success);
                                                                                            }
                                                                                        } else {
                                                                                            if (0x11 == arg0) {
                                                                                                tstore_a = address(keccak256(memory[0:0x55]));
                                                                                                uint256 var_at = msg.data[0x0b:0x0b + 0x14];
                                                                                            } else {
                                                                                                if (0x01 == arg0) {
                                                                                                    tstore_a = address(keccak256(memory[0:0x55]));
                                                                                                } else {
                                                                                                    if (0x12 == arg0) {
                                                                                                        tstore_a = address(keccak256(memory[0:0x55]));
                                                                                                    }
                                                                                                }
                                                                                            }
                                                                                        }
                                                                                    } else {
                                                                                        if (0x19 == msg.data[0]) {
                                                                                            uint256 var_a = var_a;
                                                                                            (bool success, bytes memory ret0) = address(var_a).Unresolved_2e1a7d4d(type(uint256).max); // call
                                                                                            require(success);
                                                                                            payable(address(block.coinbase)).transfer(type(uint256).max);
                                                                                            require(success);
                                                                                            require(0x02 + msg.data[0x01] == msg.data.length);
                                                                                        } else {
                                                                                            if (0x1c == msg.data[0]) {
                                                                                                (bool success, bytes memory ret0) = address(0xba12222222228d8ba445958a75a0704d566bf2c8).Unresolved_2e1a7d4d(type(uint256).max, type(uint256).max); // call
                                                                                                require(success);
                                                                                            } else {
                                                                                                if (0x1b == msg.data[0]) {
                                                                                                    if (!0) {
                                                                                                        if (!(msg.data[0x03] >> 0xf8 & 0xf0) && !(msg.data[0x01] >> 0xf0)) {
                                                                                                            uint256 var_a = this.code[0x4cfc:0x4cfc + 0x24];
                                                                                                            if (!(msg.data[0x03] >> 0xf8 & 0x0f)) {
                                                                                                                (bool success, bytes memory ret0) = address(arg0 >> 0x60).Unresolved_2e1a7d4d(type(uint256).max); // staticcall
                                                                                                                require(success);
                                                                                                                require(var_a >> 0xe0 != 0x70a08231);
                                                                                                                if (arg2 >> 0xf8) {
                                                                                                                    (bool success, bytes memory ret0) = address(arg0 >> 0x60).Unresolved_095ea7b3(0xeef417e1d5cc832e619ae18d2f140de2999dd4fb, type(uint256).max); // call
                                                                                                                    require(!success);
                                                                                                                }
                                                                                                            } else {
                                                                                                                (bool success, bytes memory ret0) = address(msg.data[msg.data[0x01] >> 0xf0] >> 0x60).Unresolved_095ea7b3(0xeef417e1d5cc832e619ae18d2f140de2999dd4fb); // staticcall
                                                                                                                require(success);
                                                                                                                require(0x095ea7b300000000000000000000000000000000000000000000000000000000 >> 0xe0 != 0x70a08231);
                                                                                                                if (!(arg2 >> 0xf8)) {
                                                                                                                    (bool success, bytes memory ret0) = address(arg0 >> 0x60).Unresolved_095ea7b3(0xeef417e1d5cc832e619ae18d2f140de2999dd4fb, type(uint256).max); // call
                                                                                                                    require(!success);
                                                                                                                } else {
                                                                                                                    if (0x01 != (0x0f & msg.data[0x03]) && (arg2 >> 0xf8 && arg2 >> 0xf8 != 0x01)) {
                                                                                                                        uint256 var_a = var_a;
                                                                                                                        (bool success, bytes memory ret0) = address(var_a).Unresolved_2e1a7d4d(type(uint256).max); // call
                                                                                                                        require(!success);
                                                                                                                    }
                                                                                                                }
                                                                                                            }
                                                                                                        }
                                                                                                    } else {
                                                                                                        uint256 var_a = this.code[0x4cfc:0x4cfc + 0x24];
                                                                                                        if (!(msg.data[0x03] >> 0xf8 & 0x0f)) {
                                                                                                            (bool success, bytes memory ret0) = address(0).Unresolved_2e1a7d4d(type(uint256).max); // staticcall
                                                                                                            require(!success);
                                                                                                        } else {
                                                                                                            (bool success, bytes memory ret0) = address(msg.data[msg.data[0x01] >> 0xf0] >> 0x60).Unresolved_2e1a7d4d(type(uint256).max); // staticcall
                                                                                                            require(success);
                                                                                                            require(var_a >> 0xe0 != 0x70a08231);
                                                                                                            if (!(arg2 >> 0xf8)) {
                                                                                                                (bool success, bytes memory ret0) = address(arg0 >> 0x60).Unresolved_095ea7b3(0xeef417e1d5cc832e619ae18d2f140de2999dd4fb, type(uint256).max); // call
                                                                                                                require(!success);
                                                                                                            } else {
                                                                                                                if (!(arg2 >> 0xf8)) {
                                                                                                                    uint256 var_a = var_a;
                                                                                                                    (bool success, bytes memory ret0) = address(var_a).Unresolved_2e1a7d4d(type(uint256).max); // call
                                                                                                                    require(success);
                                                                                                                    tstore_a = 0x649765821d9f64198c905ec0b2b037a4a52bc373;
                                                                                                                } else {
                                                                                                                    uint256 var_a = var_a;
                                                                                                                    (bool success, bytes memory ret0) = address(var_a).Unresolved_2e1a7d4d(type(uint256).max); // call
                                                                                                                    require(success);
                                                                                                                    tstore_a = 0x649765821d9f64198c905ec0b2b037a4a52bc373;
                                                                                                                    uint256 var_a = this.code[0x5b16:0x5b16 + 0xc4];
                                                                                                                    uint256 var_d = var_a;
                                                                                                                    bytes32 var_ah = arg0 >> 0x90;
                                                                                                                    (bool success, bytes memory ret0) = address(0xeef417e1d5cc832e619ae18d2f140de2999dd4fb).Unresolved_2e1a7d4d{ value: var_ah }(var_d, type(uint256).max); // call
                                                                                                                    require(success);
                                                                                                                    if (arg2 >> 0xf8 == 0x01) {
                                                                                                                        uint256 var_a = var_a;
                                                                                                                        (bool success, bytes memory ret0) = address(var_a).Unresolved_d0e30db0{ value: var_ah }(var_d); // call
                                                                                                                        require(success);
                                                                                                                        uint256 var_a = this.code[0x4cfc:0x4cfc + 0x24];
                                                                                                                        (bool success, bytes memory ret0) = address(msg.data[msg.data[0x01] >> 0xf0] >> 0x60).Unresolved_d0e30db0(var_d); // staticcall
                                                                                                                        require(success);
                                                                                                                        require(var_a >> 0xe0 != 0x70a08231);
                                                                                                                        require((arg0 >> 0x90) + var_a <= var_a);
                                                                                                                    }
                                                                                                                }
                                                                                                            }
                                                                                                        }
                                                                                                    }
                                                                                                } else {
                                                                                                    if (0x1d == msg.data[0]) {
                                                                                                        if (!(msg.data[0x03] >> 0xf8 & 0xf0) && !(msg.data[0x01] >> 0xf0)) {
                                                                                                            uint256 var_a = this.code[0x4cfc:0x4cfc + 0x24];
                                                                                                            if (!(msg.data[0x03] >> 0xf8 & 0x0f)) {
                                                                                                                (bool success, bytes memory ret0) = address(arg0 >> 0x60).Unresolved_00000000(var_d); // staticcall
                                                                                                                require(success);
                                                                                                                require(var_a >> 0xe0 != 0x70a08231);
                                                                                                                if (arg3 >> 0xf8) {
                                                                                                                    (bool success, bytes memory ret0) = address(arg0 >> 0x60).Unresolved_095ea7b3(0x095ea7b300000000000000000000000000000000000000000000000000000000, var_ah); // call
                                                                                                                    require(!success);
                                                                                                                }
                                                                                                            } else {
                                                                                                                (bool success, bytes memory ret0) = address(msg.data[msg.data[0x01] >> 0xf0] >> 0x60).Unresolved_095ea7b3(0x095ea7b300000000000000000000000000000000000000000000000000000000); // staticcall
                                                                                                                require(success);
                                                                                                                require(0x095ea7b300000000000000000000000000000000000000000000000000000000 >> 0xe0 != 0x70a08231);
                                                                                                                if (!(arg3 >> 0xf8)) {
                                                                                                                    (bool success, bytes memory ret0) = address(arg0 >> 0x60).Unresolved_095ea7b3(0x095ea7b300000000000000000000000000000000000000000000000000000000, var_ah); // call
                                                                                                                    require(!success);
                                                                                                                } else {
                                                                                                                    if (0x01 != (0x0f & msg.data[0x03]) && (arg3 >> 0xf8 && arg3 >> 0xf8 != 0x01)) {
                                                                                                                        uint256 var_a = var_a;
                                                                                                                        (bool success, bytes memory ret0) = address(var_a).Unresolved_2e1a7d4d(var_ah); // call
                                                                                                                        require(!success);
                                                                                                                    }
                                                                                                                }
                                                                                                            }
                                                                                                        }
                                                                                                        uint256 var_a = this.code[0x4cfc:0x4cfc + 0x24];
                                                                                                        if (!(msg.data[0x03] >> 0xf8 & 0x0f)) {
                                                                                                            (bool success, bytes memory ret0) = address(0).Unresolved_2e1a7d4d(var_ah); // staticcall
                                                                                                            require(!success);
                                                                                                        } else {
                                                                                                            (bool success, bytes memory ret0) = address(msg.data[msg.data[0x01] >> 0xf0] >> 0x60).Unresolved_2e1a7d4d(var_ah); // staticcall
                                                                                                            require(success);
                                                                                                            require(var_a >> 0xe0 != 0x70a08231);
                                                                                                            if (!(arg3 >> 0xf8)) {
                                                                                                                (bool success, bytes memory ret0) = address(arg0 >> 0x60).Unresolved_095ea7b3(0x095ea7b300000000000000000000000000000000000000000000000000000000, var_ah); // call
                                                                                                                require(!success);
                                                                                                            } else {
                                                                                                                if (!(arg3 >> 0xf8)) {
                                                                                                                    uint256 var_a = var_a;
                                                                                                                    (bool success, bytes memory ret0) = address(var_a).Unresolved_2e1a7d4d(var_ah); // call
                                                                                                                    require(success);
                                                                                                                } else {
                                                                                                                    if (arg3 >> 0xf8 != 0x01) {
                                                                                                                        uint256 var_a = var_a;
                                                                                                                        (bool success, bytes memory ret0) = address(var_a).Unresolved_2e1a7d4d(var_ah); // call
                                                                                                                        require(success);
                                                                                                                        if (arg3 >> 0xf8 != 0x01) {
                                                                                                                            tstore_a = 0;
                                                                                                                            if (arg3 >> 0xf8 != 0x01) {
                                                                                                                                uint256 var_a = var_a;
                                                                                                                                (bool success, bytes memory ret0) = address(var_a).Unresolved_b77d239b{ value: var_ah }(var_ah, var_ah); // call
                                                                                                                                require(success);
                                                                                                                                if (arg3 >> 0xf8 != 0x01) {
                                                                                                                                    uint256 var_a = var_a;
                                                                                                                                    (bool success, bytes memory ret0) = address(var_a).Unresolved_d0e30db0{ value: var_ah }(var_ah); // call
                                                                                                                                    require(success);
                                                                                                                                    if (!(msg.data[0x01] >> 0xf0)) {
                                                                                                                                        uint256 var_a = this.code[0x4cfc:0x4cfc + 0x24];
                                                                                                                                        (bool success, bytes memory ret0) = address(msg.data[msg.data[0x01] >> 0xf0] >> 0x60).Unresolved_d0e30db0(var_ah); // staticcall
                                                                                                                                        require(success);
                                                                                                                                        require(var_a >> 0xe0 != 0x70a08231);
                                                                                                                                        require((arg0 >> 0x90) + var_a > var_a);
                                                                                                                                    }
                                                                                                                                }
                                                                                                                            }
                                                                                                                        }
                                                                                                                    }
                                                                                                                }
                                                                                                            }
                                                                                                        }
                                                                                                    } else {
                                                                                                        if (0x20 == msg.data[0]) {
                                                                                                            if (msg.data[0x01] >> 0xf8 == 0xff) {
                                                                                                                uint256 var_a = this.code[0x4cfc:0x4cfc + 0x24];
                                                                                                                (bool success, bytes memory ret0) = address(msg.data[0x02] >> 0x60).Unresolved_d0e30db0(var_ah); // staticcall
                                                                                                                require(success);
                                                                                                                require(var_a >> 0xe0 != 0x70a08231);
                                                                                                                require(0 <= 0);
                                                                                                            } else {
                                                                                                                if (msg.data[0x01] >> 0xf8) {
                                                                                                                    if (0x01 == msg.data[0x01] >> 0xf8) {
                                                                                                                        uint256 var_a = this.code[0x4cfc:0x4cfc + 0x24];
                                                                                                                        (bool success, bytes memory ret0) = address(var_a).Unresolved_00000000(var_ah); // staticcall
                                                                                                                        require(success);
                                                                                                                        require(var_a >> 0xe0 != 0x70a08231);
                                                                                                                        require(0 > 0);
                                                                                                                    } else {
                                                                                                                        if (0x02 != msg.data[0x01] >> 0xf8) {
                                                                                                                            (bool success, bytes memory ret0) = address(0).Unresolved_00000000(var_ah); // staticcall
                                                                                                                            require(!success);
                                                                                                                        }
                                                                                                                    }
                                                                                                                }
                                                                                                            }
                                                                                                        } else {
                                                                                                            if (0x21 == msg.data[0]) {
                                                                                                                if (0x0101 == (arg0 | arg2 << 0x10 | arg2 << 0x08) && arg0) {
                                                                                                                    if (!arg2) {
                                                                                                                        if (!(msg.data[0x03] >> 0xf8 & 0xf0) && (!(arg0 >> 0x60) && !(msg.data[0x01] >> 0xf0))) {
                                                                                                                            uint256 var_a = this.code[0x4cfc:0x4cfc + 0x24];
                                                                                                                            if (!(msg.data[0x03] >> 0xf8 & 0x0f)) {
                                                                                                                                (bool success, bytes memory ret0) = address(var_a).Unresolved_00000000(var_ah); // staticcall
                                                                                                                            } else {
                                                                                                                                (bool success, bytes memory ret0) = address(msg.data[msg.data[0x01] >> 0xf0] >> 0x60).Unresolved_00000000(var_ah); // staticcall
                                                                                                                            }
                                                                                                                            require(!success);
                                                                                                                        }
                                                                                                                    } else {
                                                                                                                        if (!(msg.data[0x03] >> 0xf8 & 0xf0)) {
                                                                                                                            if (arg0 >> 0x60) {
                                                                                                                                if (!(msg.data[0x01] >> 0xf0)) {
                                                                                                                                    uint256 var_a = this.code[0x4cfc:0x4cfc + 0x24];
                                                                                                                                    if (!(msg.data[0x03] >> 0xf8 & 0x0f)) {
                                                                                                                                        (bool success, bytes memory ret0) = address(arg0 >> 0x60).Unresolved_00000000(var_ah); // staticcall
                                                                                                                                    } else {
                                                                                                                                        (bool success, bytes memory ret0) = address(msg.data[msg.data[0x01] >> 0xf0] >> 0x60).Unresolved_00000000(var_ah); // staticcall
                                                                                                                                    }
                                                                                                                                    require(success);
                                                                                                                                    require(var_a >> 0xe0 == 0x70a08231);
                                                                                                                                }
                                                                                                                            } else {
                                                                                                                                if (!(msg.data[0x01] >> 0xf0)) {
                                                                                                                                    uint256 var_a = this.code[0x4cfc:0x4cfc + 0x24];
                                                                                                                                    if (!(msg.data[0x03] >> 0xf8 & 0x0f)) {
                                                                                                                                        (bool success, bytes memory ret0) = address(var_a).Unresolved_00000000(var_ah); // staticcall
                                                                                                                                    } else {
                                                                                                                                        (bool success, bytes memory ret0) = address(msg.data[msg.data[0x01] >> 0xf0] >> 0x60).Unresolved_00000000(var_ah); // staticcall
                                                                                                                                    }
                                                                                                                                    require(!success);
                                                                                                                                }
                                                                                                                            }
                                                                                                                        }
                                                                                                                        uint256 var_a = this.code[0x4cfc:0x4cfc + 0x24];
                                                                                                                        if (!(msg.data[0x03] >> 0xf8 & 0x0f)) {
                                                                                                                            (bool success, bytes memory ret0) = address(0).Unresolved_00000000(var_ah); // staticcall
                                                                                                                            require(!success);
                                                                                                                        } else {
                                                                                                                            (bool success, bytes memory ret0) = address(msg.data[msg.data[0x01] >> 0xf0] >> 0x60).Unresolved_00000000(var_ah); // staticcall
                                                                                                                            require(success);
                                                                                                                            require(var_a >> 0xe0 != 0x70a08231);
                                                                                                                            (bool success, bytes memory ret0) = address(0x22d473030f116ddee9f6b43ac78ba3).Unresolved_87517c45(arg0 >> 0x60, 0x66a9893cc07d91d95644aedd05d03f95e1dba8af); // call
                                                                                                                            require(success);
                                                                                                                            (bool success, bytes memory ret0) = address(0x22d473030f116ddee9f6b43ac78ba3).Unresolved_095ea7b3(0x22d473030f116ddee9f6b43ac78ba3, arg1 >> 0x90); // call
                                                                                                                            require(success);
                                                                                                                            tstore_a = 0x04444c5dc75cb358380d2e3de08a90;
                                                                                                                            (bool success, bytes memory ret0) = address(0x66a9893cc07d91d95644aedd05d03f95e1dba8af).Unresolved_24856bc3(0x40, 0x80); // call
                                                                                                                            require(success);
                                                                                                                            uint256 var_a = this.code[0x4cfc:0x4cfc + 0x24];
                                                                                                                            (bool success, bytes memory ret0) = address(msg.data[msg.data[0x01] >> 0xf0] >> 0x60).Unresolved_24856bc3(0x40); // staticcall
                                                                                                                            require(success);
                                                                                                                            require(var_a >> 0xe0 != 0x70a08231);
                                                                                                                            require((arg1 >> 0x90) + var_a <= var_a);
                                                                                                                        }
                                                                                                                    }
                                                                                                                }
                                                                                                            } else {
                                                                                                                require(0x22 == msg.data[0]);
                                                                                                                if (!(msg.data[0x03] >> 0xf8 & 0xf0) && !(msg.data[0x01] >> 0xf0)) {
                                                                                                                    uint256 var_a = this.code[0x4cfc:0x4cfc + 0x24];
                                                                                                                    if (!(msg.data[0x03] >> 0xf8 & 0x0f)) {
                                                                                                                        (bool success, bytes memory ret0) = address(0x40).Unresolved_00000000(0x40); // staticcall
                                                                                                                        require(success);
                                                                                                                        require(var_a >> 0xe0 != 0x70a08231);
                                                                                                                        if (arg2 >> 0xf8) {
                                                                                                                            (bool success, bytes memory ret0) = address(0x095ea7b300000000000000000000000000000000000000000000000000000000).Unresolved_095ea7b3(0x095ea7b300000000000000000000000000000000000000000000000000000000, arg0 >> 0x90); // call
                                                                                                                            require(!success);
                                                                                                                        }
                                                                                                                    } else {
                                                                                                                        (bool success, bytes memory ret0) = address(msg.data[msg.data[0x01] >> 0xf0] >> 0x60).Unresolved_095ea7b3(0x095ea7b300000000000000000000000000000000000000000000000000000000); // staticcall
                                                                                                                        require(success);
                                                                                                                        require(0x095ea7b300000000000000000000000000000000000000000000000000000000 >> 0xe0 != 0x70a08231);
                                                                                                                        if (!(arg2 >> 0xf8)) {
                                                                                                                            (bool success, bytes memory ret0) = address(0x095ea7b300000000000000000000000000000000000000000000000000000000).Unresolved_095ea7b3(0x095ea7b300000000000000000000000000000000000000000000000000000000, arg0 >> 0x90); // call
                                                                                                                            require(!success);
                                                                                                                        } else {
                                                                                                                            if (0x01 != (0x0f & msg.data[0x03]) && (arg2 >> 0xf8 && arg2 >> 0xf8 != 0x01)) {
                                                                                                                                bytes32 var_d = arg0 >> 0x90;
                                                                                                                                uint256 var_a = var_a;
                                                                                                                                (bool success, bytes memory ret0) = address(var_a).Unresolved_2e1a7d4d(var_d); // call
                                                                                                                                require(!success);
                                                                                                                            }
                                                                                                                        }
                                                                                                                    }
                                                                                                                }
                                                                                                                uint256 var_a = this.code[0x4cfc:0x4cfc + 0x24];
                                                                                                                if (!(msg.data[0x03] >> 0xf8 & 0x0f)) {
                                                                                                                    (bool success, bytes memory ret0) = address(0).Unresolved_2e1a7d4d(var_d); // staticcall
                                                                                                                    require(!success);
                                                                                                                } else {
                                                                                                                    (bool success, bytes memory ret0) = address(msg.data[msg.data[0x01] >> 0xf0] >> 0x60).Unresolved_2e1a7d4d(var_d); // staticcall
                                                                                                                    require(success);
                                                                                                                    require(var_a >> 0xe0 != 0x70a08231);
                                                                                                                    if (!(arg2 >> 0xf8)) {
                                                                                                                        (bool success, bytes memory ret0) = address(arg0 >> 0x60).Unresolved_095ea7b3(0x095ea7b300000000000000000000000000000000000000000000000000000000, 0x095ea7b300000000000000000000000000000000000000000000000000000000); // call
                                                                                                                        require(!success);
                                                                                                                    } else {
                                                                                                                        if (!(arg2 >> 0xf8)) {
                                                                                                                            uint256 var_a = var_a;
                                                                                                                            (bool success, bytes memory ret0) = address(var_a).Unresolved_2e1a7d4d(arg0 >> 0x90); // call
                                                                                                                            require(success);
                                                                                                                        } else {
                                                                                                                            bytes32 var_d = arg0 >> 0x90;
                                                                                                                            uint256 var_a = var_a;
                                                                                                                            (bool success, bytes memory ret0) = address(var_a).Unresolved_2e1a7d4d(var_d); // call
                                                                                                                            require(success);
                                                                                                                            tstore_a = arg2 >> 0x60;
                                                                                                                            uint256 var_a = var_a;
                                                                                                                            (bool success, bytes memory ret0) = address(var_a).Unresolved_b77d239b{ value: var_d }(var_d, var_d); // call
                                                                                                                            require(success);
                                                                                                                            uint256 var_a = this.code[0x4cfc:0x4cfc + 0x24];
                                                                                                                            (bool success, bytes memory ret0) = address(msg.data[msg.data[0x01] >> 0xf0] >> 0x60).Unresolved_b77d239b(var_d); // staticcall
                                                                                                                            require(success);
                                                                                                                            require(var_a >> 0xe0 != 0x70a08231);
                                                                                                                            require((arg0 >> 0x90) + var_a <= var_a);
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
                        }
                    }
                }
            }
        } else {
            uint256 var_a = var_a;
            if (msg.sender != var_a) {
                if (tx.origin == 0x0947821264914ad2c75f871aa2d026) {
                    if (0x0201 == arg4) {
                        require(arg8 > arg0);
                        require(address(keccak256(memory[0:0x55])) == msg.sender, CustomError_0());
                        uint256 var_a = var_a;
                        if (arg10 == var_a) {
                            address var_o = address(keccak256(memory[0:0x55]));
                            uint256 var_a = var_a;
                            (bool success, bytes memory ret0) = address(var_a).Unresolved_23b872dd(var_d, var_o); // call
                        } else {
                            address var_d = address(keccak256(memory[0:0x55]));
                            uint256 var_o = msg.data[0x04:0x04 + 0x20];
                            (bool success, bytes memory ret0) = address(arg10).Unresolved_23b872dd(var_d, var_o); // call
                        }
                        require(success);
                    } else {
                        if (0x0202 == arg4) {
                            require(~arg0 + 0x02 > arg8);
                            require(address(keccak256(memory[0:0x55])) == msg.sender, CustomError_0());
                            uint256 var_a = var_a;
                            if (arg10 == var_a) {
                                address var_o = address(keccak256(memory[0:0x55]));
                                uint256 var_a = var_a;
                                (bool success, bytes memory ret0) = address(var_a).Unresolved_23b872dd(var_d, var_o); // call
                                require(success, CustomError_23b872dd());
                            } else {
                                address var_d = address(keccak256(memory[0:0x55]));
                                uint256 var_o = msg.data[0x24:0x24 + 0x20];
                                (bool success, bytes memory ret0) = address(arg10).Unresolved_23b872dd(var_d, var_o); // call
                                require(success, CustomError_a9059cbb());
                            }
                        } else {
                            if (0x8888 == arg4) {
                                require(!(msg.sender - tstore_a));
                                require(!(uint112(arg1) - (arg5 >> 0x90)));
                                require(arg5 > arg0);
                                if (0x0b == arg7 >> 0xf8) {
                                    uint256 var_a = this.code[0x4cfc:0x4cfc + 0x24];
                                    if (!(arg7 >> 0xf8 & 0x0f)) {
                                        (bool success, bytes memory ret0) = address(arg6).Unresolved_00000000(var_d); // staticcall
                                        require(success);
                                        require(var_a >> 0xe0 != 0x70a08231);
                                    } else {
                                        (bool success, bytes memory ret0) = address(msg.data[(arg7 >> 0xf0) + 0xe4] >> 0x60).Unresolved_00000000(var_d); // staticcall
                                        require(success);
                                        require(var_a >> 0xe0 != 0x70a08231);
                                        if (!(0x0f & arg7 >> 0xf8)) {
                                            if (arg8 >> 0xf8) {
                                                (bool success, bytes memory ret0) = address(arg7 >> 0x60).Unresolved_00000000(arg7 >> 0x60, var_o); // call
                                                require(!success);
                                            }
                                        } else {
                                            if (0x01 == (0x0f & arg7 >> 0xf8)) {
                                                if (!(arg8 >> 0xf8)) {
                                                    bytes32 var_d = arg7 >> 0x60;
                                                    (bool success, bytes memory ret0) = address(arg7 >> 0x60).Unresolved_00000000(var_d, var_o); // call
                                                    require(!success);
                                                } else {
                                                    if (0 == arg7 >> 0xf8) {
                                                        (bool success, bytes memory ret0) = address(arg7 >> 0x60).Unresolved_00000000(var_d, var_o); // call
                                                        require(!success);
                                                    } else {
                                                        (bool success, bytes memory ret0) = address(arg7 >> 0x60).Unresolved_00000000(var_d, var_o); // call
                                                        require(success);
                                                        uint256 var_a = this.code[0x4cfc:0x4cfc + 0x24];
                                                        (bool success, bytes memory ret0) = address(msg.data[(arg7 >> 0xf0) + 0xe4] >> 0x60).Unresolved_00000000(var_d); // staticcall
                                                        require(success);
                                                        require(var_a >> 0xe0 != 0x70a08231);
                                                        require((msg.data[0xe4 + (0x2f + (arg8 >> 0xf8 >> 0x04))] >> 0x0100 - 0x08 * (0x0f & arg8 >> 0xf8)) + var_a <= var_a);
                                                        require(!0);
                                                    }
                                                }
                                            } else {
                                                if (!(arg8 >> 0xf8)) {
                                                    (bool success, bytes memory ret0) = address(arg7 >> 0x60).Unresolved_00000000(arg7 >> 0x60, var_o); // call
                                                    require(!success);
                                                }
                                            }
                                        }
                                    }
                                } else {
                                    if (0x0c == arg7 >> 0xf8) {
                                        if (0x01 == (0x0f & arg7)) {
                                            tstore_a = arg7 >> 0x60;
                                            bytes32 var_d = msg.data[0xe4 + (0x30 + arg8) + 0x19] >> 0x60;
                                            (bool success, bytes memory ret0) = address(arg7 >> 0x60).Unresolved_00000000(var_d, arg7); // call
                                            require(success);
                                        } else {
                                            tstore_a = arg7 >> 0x60;
                                        }
                                    } else {
                                        if (0x0d == arg7 >> 0xf8) {
                                            if (arg8 >> 0xf8 == 0xff) {
                                                uint256 var_a = this.code[0x4cfc:0x4cfc + 0x24];
                                                if (!(arg7 >> 0xf8 & 0x0f)) {
                                                    (bool success, bytes memory ret0) = address(arg6).Unresolved_00000000(var_d); // staticcall
                                                    require(success);
                                                    require(var_a >> 0xe0 != 0x70a08231);
                                                } else {
                                                    (bool success, bytes memory ret0) = address(msg.data[(arg7 >> 0xf0) + 0xe4] >> 0x60).Unresolved_095ea7b3(arg7 >> 0x60); // staticcall
                                                    require(success);
                                                    require(0x095ea7b300000000000000000000000000000000000000000000000000000000 >> 0xe0 != 0x70a08231);
                                                    if (!(arg8 >> 0xf8)) {
                                                        if (arg8 >> 0xf8 == 0xff) {
                                                            (bool success, bytes memory ret0) = address(arg8 >> 0x60).Unresolved_095ea7b3(arg7 >> 0x60, arg7 >> 0x90); // call
                                                            require(success);
                                                        }
                                                    } else {
                                                        if (0x01 == (0x0f & arg7)) {
                                                            if (arg8 >> 0xf8) {
                                                                tstore_a = arg7 >> 0x60;
                                                                if (0xce7d6503 == arg8 >> 0xe0) {
                                                                    bytes32 var_d = arg8 >> 0xf8;
                                                                    (bool success, bytes memory ret0) = address(arg7 >> 0x60).Unresolved_00000000{ value: arg7 >> 0x90 }(var_d, arg8 >> 0xf8); // call
                                                                    require(success);
                                                                    uint256 var_a = var_a;
                                                                    (bool success, bytes memory ret0) = address(var_a).Unresolved_d0e30db0{ value: arg8 >> 0x90 }(var_d); // call
                                                                    require(success);
                                                                    uint256 var_a = this.code[0x4cfc:0x4cfc + 0x24];
                                                                    (bool success, bytes memory ret0) = address(msg.data[(arg7 >> 0xf0) + 0xe4] >> 0x60).Unresolved_d0e30db0(var_d); // staticcall
                                                                    require(success);
                                                                    require(var_a >> 0xe0 != 0x70a08231);
                                                                    require((arg8 >> 0x90) + var_a <= var_a);
                                                                    if (!(0x0f & arg7) && 0x01 != arg8 >> 0xf8) {
                                                                        uint256 var_a = var_a;
                                                                        (bool success, bytes memory ret0) = address(var_a).Unresolved_23b872dd(var_d, msg.sender); // call
                                                                        require(!success);
                                                                    }
                                                                } else {
                                                                    if (0xddc1f59d != arg8 >> 0xe0) {
                                                                        bytes32 var_d = arg8 >> 0xf8;
                                                                        bytes32 var_o = var_d;
                                                                        bytes32 var_ah = arg7 >> 0x90;
                                                                        if (arg8 >> 0xf8 != 0x01) {
                                                                            (bool success, bytes memory ret0) = address(arg7 >> 0x60).Unresolved_00000000{ value: var_ah }(var_d, var_o); // call
                                                                            require(!success);
                                                                        }
                                                                    }
                                                                }
                                                            } else {
                                                                tstore_a = arg7 >> 0x60;
                                                            }
                                                        }
                                                    }
                                                }
                                            } else {
                                                uint256 var_a = this.code[0x4cfc:0x4cfc + 0x24];
                                                if (!(arg7 >> 0xf8 & 0x0f)) {
                                                    (bool success, bytes memory ret0) = address(arg6).Unresolved_00000000(var_d); // staticcall
                                                    require(success);
                                                    require(var_a >> 0xe0 != 0x70a08231);
                                                    if (!(arg8 >> 0xf8)) {
                                                        if (arg8 >> 0xf8 == 0xff) {
                                                            (bool success, bytes memory ret0) = address(arg8 >> 0x60).Unresolved_095ea7b3(arg7 >> 0x60, var_ah); // call
                                                            require(success);
                                                        }
                                                    } else {
                                                        if (0x01 == (0x0f & arg7)) {
                                                            if (arg8 >> 0xf8) {
                                                                tstore_a = arg7 >> 0x60;
                                                                if (0xce7d6503 != arg8 >> 0xe0) {
                                                                    bytes32 var_d = arg8 >> 0xf8;
                                                                }
                                                            } else {
                                                                tstore_a = arg7 >> 0x60;
                                                            }
                                                        } else {
                                                            tstore_a = arg7 >> 0x60;
                                                        }
                                                    }
                                                } else {
                                                    (bool success, bytes memory ret0) = address(msg.data[(arg7 >> 0xf0) + 0xe4] >> 0x60).Unresolved_00000000(var_d); // staticcall
                                                    require(success);
                                                    require(arg8 >> 0xe0 << 0xe0 >> 0xe0 != 0x70a08231);
                                                    if (!(arg8 >> 0xf8)) {
                                                        if (arg8 >> 0xf8 == 0xff) {
                                                            (bool success, bytes memory ret0) = address(arg8 >> 0x60).Unresolved_095ea7b3(arg7 >> 0x60, arg7 >> 0x90); // call
                                                            require(success);
                                                        }
                                                    } else {
                                                        if (0x01 == (0x0f & arg7) && (arg8 >> 0xf8 && arg8 >> 0xf8 != 0x01) && arg8 >> 0xf8 != 0x01) {
                                                            tstore_a = arg7 >> 0x60;
                                                            if (0xce7d6503 == arg8 >> 0xe0) {
                                                                bytes32 var_d = arg8 >> 0xf8;
                                                                bytes32 var_o = var_d;
                                                                if (arg8 >> 0xf8 != 0x01) {
                                                                    (bool success, bytes memory ret0) = address(arg7 >> 0x60).Unresolved_00000000{ value: arg7 >> 0x90 }(var_d, var_o); // call
                                                                    require(!success);
                                                                }
                                                            } else {
                                                                if (0xddc1f59d != arg8 >> 0xe0) {
                                                                    bytes32 var_d = arg8 >> 0xf8;
                                                                    bytes32 var_o = var_d;
                                                                    if (arg8 >> 0xf8 != 0x01) {
                                                                        (bool success, bytes memory ret0) = address(arg7 >> 0x60).Unresolved_00000000{ value: arg7 >> 0x90 }(var_d, var_o); // call
                                                                        require(!success);
                                                                    }
                                                                }
                                                            }
                                                        }
                                                    }
                                                }
                                            }
                                        } else {
                                            if (0x0f == arg7 >> 0xf8) {
                                                uint256 var_a = this.code[0x4cfc:0x4cfc + 0x24];
                                                if (!(arg7 >> 0xf8 & 0x0f)) {
                                                    (bool success, bytes memory ret0) = address(arg6).Unresolved_00000000(var_d); // staticcall
                                                    require(success);
                                                    require(var_a >> 0xe0 != 0x70a08231);
                                                } else {
                                                    (bool success, bytes memory ret0) = address(msg.data[(arg7 >> 0xf0) + 0xe4] >> 0x60).Unresolved_00000000(var_d); // staticcall
                                                    require(success);
                                                    require(var_a >> 0xe0 != 0x70a08231);
                                                    if (!(0x0f & arg7 >> 0xf8)) {
                                                        (bool success, bytes memory ret0) = address(arg9 >> 0x60).Unresolved_095ea7b3(0xba12222222228d8ba445958a75a0704d566bf2c8, arg8 >> 0x90); // call
                                                        require(!success);
                                                    } else {
                                                        if (0x01 == (0x0f & arg7 >> 0xf8)) {
                                                            (bool success, bytes memory ret0) = address(arg9 >> 0x60).Unresolved_095ea7b3(0xba12222222228d8ba445958a75a0704d566bf2c8, arg8 >> 0x90); // call
                                                            require(success);
                                                            (bool success, bytes memory ret0) = address(0xba12222222228d8ba445958a75a0704d566bf2c8).Unresolved_52bbbe29(0xe0, address(this)); // call
                                                            require(success);
                                                            uint256 var_a = this.code[0x4cfc:0x4cfc + 0x24];
                                                            (bool success, bytes memory ret0) = address(msg.data[(arg7 >> 0xf0) + 0xe4] >> 0x60).Unresolved_52bbbe29(0xe0); // staticcall
                                                            require(success);
                                                            require(var_a >> 0xe0 != 0x70a08231);
                                                            require((arg8 >> 0x90) + var_a <= var_a);
                                                        } else {
                                                            (bool success, bytes memory ret0) = address(arg9 >> 0x60).Unresolved_095ea7b3(0xba12222222228d8ba445958a75a0704d566bf2c8, arg8 >> 0x90); // call
                                                            require(!success);
                                                        }
                                                    }
                                                }
                                            } else {
                                                if (0x1b == arg7 >> 0xf8) {
                                                    uint256 var_a = this.code[0x4cfc:0x4cfc + 0x24];
                                                    if (!(arg7 & 0x0f)) {
                                                        (bool success, bytes memory ret0) = address(arg6).Unresolved_095ea7b3(0xba12222222228d8ba445958a75a0704d566bf2c8); // staticcall
                                                        require(success);
                                                        require(var_a >> 0xe0 != 0x70a08231);
                                                    } else {
                                                        (bool success, bytes memory ret0) = address(msg.data[(arg7 >> 0xf0) + 0xe4] >> 0x60).Unresolved_095ea7b3(0xba12222222228d8ba445958a75a0704d566bf2c8); // staticcall
                                                        require(success);
                                                        require(var_a >> 0xe0 != 0x70a08231);
                                                        if (arg7 & 0x0f) {
                                                            if (arg9 >> 0xf8) {
                                                                if (!(arg9 >> 0xf8)) {
                                                                    (bool success, bytes memory ret0) = address(arg8 >> 0x60).Unresolved_095ea7b3(0xeef417e1d5cc832e619ae18d2f140de2999dd4fb, 0); // call
                                                                    require(!success);
                                                                } else {
                                                                    if (arg9 >> 0xf8 != 0x01 && arg9 >> 0xf8 != 0x01) {
                                                                        tstore_a = 0x649765821d9f64198c905ec0b2b037a4a52bc373;
                                                                        if (arg9 >> 0xf8 != 0x01) {
                                                                            uint256 var_a = this.code[0x5b16:0x5b16 + 0xc4];
                                                                            uint256 var_d = var_a;
                                                                            uint256 var_b = msg.data[0x0118:0x0118 + 0x14];
                                                                            bytes32 var_ah = arg7 >> 0x90;
                                                                            uint256 var_bo = msg.data[0xf6:0xf6 + 0x0e];
                                                                            (bool success, bytes memory ret0) = address(0xeef417e1d5cc832e619ae18d2f140de2999dd4fb).Unresolved_70a08231{ value: var_ah }(var_d, 0); // call
                                                                            require(success);
                                                                            if (arg9 >> 0xf8 != 0x01) {
                                                                                uint256 var_a = var_a;
                                                                                (bool success, bytes memory ret0) = address(var_a).Unresolved_d0e30db0{ value: var_ah }(var_d); // call
                                                                                require(success);
                                                                                if (!(arg7 >> 0xf0)) {
                                                                                    uint256 var_a = this.code[0x4cfc:0x4cfc + 0x24];
                                                                                    (bool success, bytes memory ret0) = address(msg.data[(arg7 >> 0xf0) + 0xe4] >> 0x60).Unresolved_d0e30db0(var_d); // staticcall
                                                                                    require(success);
                                                                                    require(var_a >> 0xe0 != 0x70a08231);
                                                                                    require((arg7 >> 0x90) + var_a <= var_a);
                                                                                    if (0x0f & arg7 && 0x01 != arg9 >> 0xf8) {
                                                                                        bytes32 var_ah = arg7 >> 0x90;
                                                                                        uint256 var_a = var_a;
                                                                                        (bool success, bytes memory ret0) = address(var_a).Unresolved_23b872dd(var_d, msg.sender); // call
                                                                                        require(!success);
                                                                                    }
                                                                                }
                                                                            }
                                                                        }
                                                                    }
                                                                }
                                                            } else {
                                                                if (!(arg9 >> 0xf8)) {
                                                                    (bool success, bytes memory ret0) = address(arg8 >> 0x60).Unresolved_095ea7b3(0xeef417e1d5cc832e619ae18d2f140de2999dd4fb, var_ah); // call
                                                                    require(!success);
                                                                } else {
                                                                    tstore_a = 0x649765821d9f64198c905ec0b2b037a4a52bc373;
                                                                }
                                                            }
                                                        }
                                                    }
                                                } else {
                                                    if (0x1d == arg7 >> 0xf8) {
                                                        uint256 var_a = this.code[0x4cfc:0x4cfc + 0x24];
                                                        if (!(arg7 & 0x0f)) {
                                                            (bool success, bytes memory ret0) = address(arg6).Unresolved_00000000(0xeef417e1d5cc832e619ae18d2f140de2999dd4fb); // staticcall
                                                            require(success);
                                                            require(var_a >> 0xe0 != 0x70a08231);
                                                        } else {
                                                            (bool success, bytes memory ret0) = address(msg.data[(arg7 >> 0xf0) + 0xe4] >> 0x60).Unresolved_00000000(0xeef417e1d5cc832e619ae18d2f140de2999dd4fb); // staticcall
                                                            require(success);
                                                            require(var_a >> 0xe0 != 0x70a08231);
                                                            if (0x01 == (0x0f & arg7)) {
                                                                if (arg10 >> 0xf8) {
                                                                    if (!(arg10 >> 0xf8)) {
                                                                        (bool success, bytes memory ret0) = address(arg8 >> 0x60).Unresolved_095ea7b3(0x095ea7b300000000000000000000000000000000000000000000000000000000, var_ah); // call
                                                                        require(!success);
                                                                    } else {
                                                                        bytes32 var_d = var_ah;
                                                                        uint256 var_a = var_a;
                                                                        (bool success, bytes memory ret0) = address(var_a).Unresolved_2e1a7d4d(var_d); // call
                                                                        require(success);
                                                                        tstore_a = arg10 >> 0x60;
                                                                        uint256 var_a = var_a;
                                                                        (bool success, bytes memory ret0) = address(var_a).Unresolved_b77d239b{ value: var_ah }(var_d, var_ah); // call
                                                                        require(success);
                                                                        uint256 var_a = this.code[0x4cfc:0x4cfc + 0x24];
                                                                        (bool success, bytes memory ret0) = address(msg.data[(arg7 >> 0xf0) + 0xe4] >> 0x60).Unresolved_b77d239b(var_d); // staticcall
                                                                        require(success);
                                                                        require(var_a >> 0xe0 != 0x70a08231);
                                                                        require((arg7 >> 0x90) + var_a <= var_a);
                                                                        if (0 == (0x0f & arg7) && 0x01 != arg10 >> 0xf8) {
                                                                            bytes32 var_ah = arg7 >> 0x90;
                                                                            uint256 var_a = var_a;
                                                                            (bool success, bytes memory ret0) = address(var_a).Unresolved_23b872dd(var_d, msg.sender); // call
                                                                            require(!success);
                                                                        }
                                                                    }
                                                                } else {
                                                                    if (!(arg10 >> 0xf8)) {
                                                                        (bool success, bytes memory ret0) = address(arg8 >> 0x60).Unresolved_095ea7b3(0x095ea7b300000000000000000000000000000000000000000000000000000000, var_ah); // call
                                                                        require(!success);
                                                                    } else {
                                                                        uint256 var_a = var_a;
                                                                        (bool success, bytes memory ret0) = address(var_a).Unresolved_2e1a7d4d(var_ah); // call
                                                                        require(success);
                                                                    }
                                                                }
                                                            }
                                                        }
                                                    } else {
                                                        if (0x21 == arg7 >> 0xf8) {
                                                            if (0x0101 == (arg7 | arg9 << 0x10 | arg9 << 0x08) && arg7 && 0x01 == (0x0f & arg7)) {
                                                                if (arg9) {
                                                                    uint256 var_a = this.code[0x4cfc:0x4cfc + 0x24];
                                                                    if (!(arg7 & 0x0f)) {
                                                                        (bool success, bytes memory ret0) = address(arg6).Unresolved_2e1a7d4d(var_ah); // staticcall
                                                                        require(success);
                                                                        require(var_a >> 0xe0 != 0x70a08231);
                                                                        (bool success, bytes memory ret0) = address(0x22d473030f116ddee9f6b43ac78ba3).Unresolved_87517c45(arg7 >> 0x60, 0x66a9893cc07d91d95644aedd05d03f95e1dba8af); // call
                                                                        require(success);
                                                                        (bool success, bytes memory ret0) = address(arg7 >> 0x60).Unresolved_095ea7b3(0x22d473030f116ddee9f6b43ac78ba3, arg8 >> 0x90); // call
                                                                        require(success);
                                                                        tstore_a = 0x04444c5dc75cb358380d2e3de08a90;
                                                                        (bool success, bytes memory ret0) = address(0x66a9893cc07d91d95644aedd05d03f95e1dba8af).Unresolved_24856bc3(0x40, 0x80); // call
                                                                        require(success);
                                                                    } else {
                                                                        (bool success, bytes memory ret0) = address(msg.data[0xe4 + (arg7 >> 0xf0)] >> 0x60).Unresolved_24856bc3(0x40); // staticcall
                                                                        require(success);
                                                                        require(0x24856bc300000000000000000000000000000000000000000000000000000000 >> 0xe0 != 0x70a08231);
                                                                        (bool success, bytes memory ret0) = address(0x22d473030f116ddee9f6b43ac78ba3).Unresolved_87517c45(arg7 >> 0x60, 0x66a9893cc07d91d95644aedd05d03f95e1dba8af); // call
                                                                        require(success);
                                                                        (bool success, bytes memory ret0) = address(0x22d473030f116ddee9f6b43ac78ba3).Unresolved_095ea7b3(0x22d473030f116ddee9f6b43ac78ba3, arg8 >> 0x90); // call
                                                                        require(success);
                                                                        tstore_a = 0x04444c5dc75cb358380d2e3de08a90;
                                                                        (bool success, bytes memory ret0) = address(0x66a9893cc07d91d95644aedd05d03f95e1dba8af).Unresolved_24856bc3(0x40, 0x80); // call
                                                                        require(success);
                                                                        uint256 var_a = this.code[0x4cfc:0x4cfc + 0x24];
                                                                        (bool success, bytes memory ret0) = address(msg.data[0xe4 + (arg7 >> 0xf0)] >> 0x60).Unresolved_24856bc3(0x40); // staticcall
                                                                        require(success);
                                                                        require(var_a >> 0xe0 != 0x70a08231);
                                                                        require((arg9 >> 0x90) + var_a <= var_a);
                                                                        if (0 == (0x0f & arg7) && !(arg9 - 0x01)) {
                                                                            uint256 var_a = var_a;
                                                                            (bool success, bytes memory ret0) = address(var_a).Unresolved_23b872dd(0x40, msg.sender); // call
                                                                            require(!success);
                                                                        }
                                                                    }
                                                                } else {
                                                                    if (!(arg7 >> 0xf0)) {
                                                                        uint256 var_a = this.code[0x4cfc:0x4cfc + 0x24];
                                                                        if (!(arg7 & 0x0f)) {
                                                                            (bool success, bytes memory ret0) = address(arg6).Unresolved_23b872dd(0x40); // staticcall
                                                                            require(success);
                                                                            require(var_a >> 0xe0 != 0x70a08231);
                                                                        } else {
                                                                            (bool success, bytes memory ret0) = address(msg.data[0xe4 + (arg7 >> 0xf0)] >> 0x60).Unresolved_87517c45(var_d); // staticcall
                                                                            require(success);
                                                                            require(0x87517c4500000000000000000000000000000000000000000000000000000000 >> 0xe0 != 0x70a08231);
                                                                        }
                                                                        if (!(arg7 >> 0x60) && arg8 != 0x01) {
                                                                            bytes32 var_d = arg7 >> 0x60;
                                                                            (bool success, bytes memory ret0) = address(0x22d473030f116ddee9f6b43ac78ba3).Unresolved_87517c45(var_d, 0x66a9893cc07d91d95644aedd05d03f95e1dba8af); // call
                                                                            require(success);
                                                                        }
                                                                    }
                                                                }
                                                            }
                                                        } else {
                                                            uint256 var_a = this.code[0x4cfc:0x4cfc + 0x24];
                                                            if (!(arg7 & 0x0f)) {
                                                                (bool success, bytes memory ret0) = address(arg6).Unresolved_87517c45(var_d); // staticcall
                                                                require(success);
                                                                require(var_a >> 0xe0 != 0x70a08231);
                                                            } else {
                                                                (bool success, bytes memory ret0) = address(msg.data[(arg7 >> 0xf0) + 0xe4] >> 0x60).Unresolved_87517c45(var_d); // staticcall
                                                                require(success);
                                                                require(var_a >> 0xe0 != 0x70a08231);
                                                                if (0x01 == (0x0f & arg7)) {
                                                                    if (arg9 >> 0xf8) {
                                                                        if (!(arg9 >> 0xf8)) {
                                                                            uint256 var_a = var_a;
                                                                            uint256 var_d = var_a;
                                                                            (bool success, bytes memory ret0) = address(arg8 >> 0x60).Unresolved_095ea7b3(var_d, arg7 >> 0x90); // call
                                                                            require(success);
                                                                        } else {
                                                                            tstore_a = arg9 >> 0x60;
                                                                            uint256 var_a = var_a;
                                                                            uint256 var_a = var_a;
                                                                            (bool success, bytes memory ret0) = address(var_a).Unresolved_b77d239b{ value: arg7 >> 0x90 }(var_d, arg7 >> 0x90); // call
                                                                            require(success);
                                                                            uint256 var_a = this.code[0x4cfc:0x4cfc + 0x24];
                                                                            (bool success, bytes memory ret0) = address(msg.data[(arg7 >> 0xf0) + 0xe4] >> 0x60).Unresolved_b77d239b(var_d); // staticcall
                                                                            require(success);
                                                                            require(var_a >> 0xe0 != 0x70a08231);
                                                                            require((arg7 >> 0x90) + var_a <= var_a);
                                                                            if (0 == (0x0f & arg7) && !((arg9 >> 0xf8) - 0x01)) {
                                                                                uint256 var_a = var_a;
                                                                                (bool success, bytes memory ret0) = address(var_a).Unresolved_23b872dd(var_d, msg.sender); // call
                                                                                require(!success);
                                                                            }
                                                                        }
                                                                    } else {
                                                                        if (!(arg9 >> 0xf8)) {
                                                                            uint256 var_a = var_a;
                                                                            uint256 var_d = var_a;
                                                                            (bool success, bytes memory ret0) = address(arg8 >> 0x60).Unresolved_095ea7b3(var_d, arg7 >> 0x90); // call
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
                            } else {
                                if (0x9999 == arg4) {
                                    require(!(msg.sender - tstore_a), CustomError_0());
                                    require(~arg0 + 0x02 > arg5);
                                } else {
                                    if (0x5555 == arg4) {
                                        require(!(msg.sender - tstore_a), CustomError_0());
                                        require(!((arg7 > arg0) + (arg8 > arg1) - 0x02));
                                        uint256 var_o = msg.data[0x04:0x04 + 0x20];
                                        (bool success, bytes memory ret0) = address(arg5).Unresolved_00000000(tstore_a, var_o); // call
                                        require(success);
                                        uint256 var_o = msg.data[0x24:0x24 + 0x20];
                                        (bool success, bytes memory ret0) = address(arg6).Unresolved_00000000(tstore_a, var_o); // call
                                        require(success);
                                    } else {
                                        if (0x7777 == arg5 >> 0xf0) {
                                            require(!(msg.sender - tstore_a), CustomError_0());
                                            uint256 var_a = this.code[0x4cfc:0x4cfc + 0x24];
                                            (bool success, bytes memory ret0) = address(arg6 >> 0x60).Unresolved_00000000(tstore_a); // staticcall
                                            require(success);
                                            require(var_a >> 0xe0 != 0x70a08231);
                                            require(var_a < arg1 + arg2 + (arg6 >> 0x90));
                                        } else {
                                            if (0x0301 == arg4) {
                                                require(arg6 > arg0);
                                                require(msg.sender == tstore_a, CustomError_0());
                                                uint256 var_a = var_a;
                                                if (arg5 == var_a) {
                                                    uint256 var_a = var_a;
                                                    (bool success, bytes memory ret0) = address(var_a).Unresolved_23b872dd(tstore_a, tstore_a); // call
                                                    require(success, CustomError_23b872dd());
                                                } else {
                                                    uint256 var_o = msg.data[0x04:0x04 + 0x20];
                                                    (bool success, bytes memory ret0) = address(arg5).Unresolved_23b872dd(tstore_a, var_o); // call
                                                    require(success, CustomError_a9059cbb());
                                                }
                                            } else {
                                                if (0x0302 == arg4) {
                                                    require(~arg0 + 0x02 > arg6);
                                                    require(msg.sender == tstore_a, CustomError_0());
                                                    uint256 var_o = msg.data[0x24:0x24 + 0x20];
                                                    (bool success, bytes memory ret0) = address(arg5).Unresolved_00000000(tstore_a, var_o); // call
                                                    require(success, CustomError_a9059cbb());
                                                } else {
                                                    if (0x9999 == arg11 >> 0xf0) {
                                                        require(msg.sender == 0xba12222222228d8ba445958a75a0704d566bf2c8);
                                                        if (0x0b == arg15 >> 0xf8) {
                                                            uint256 var_a = this.code[0x4cfc:0x4cfc + 0x24];
                                                            if (!(arg15 >> 0xf8 & 0x0f)) {
                                                                (bool success, bytes memory ret0) = address(arg5).Unresolved_00000000(tstore_a); // staticcall
                                                                require(success);
                                                                require(var_a >> 0xe0 != 0x70a08231);
                                                            } else {
                                                                (bool success, bytes memory ret0) = address(msg.data[(arg15 >> 0xf0) + 0x01e4] >> 0x60).Unresolved_00000000(tstore_a); // staticcall
                                                                require(success);
                                                                require(var_a >> 0xe0 != 0x70a08231);
                                                                if (!(0x0f & arg15 >> 0xf8)) {
                                                                    if (arg16 >> 0xf8) {
                                                                        (bool success, bytes memory ret0) = address(arg15 >> 0x60).Unresolved_00000000(arg15 >> 0x60, var_o); // call
                                                                        require(!success);
                                                                    }
                                                                } else {
                                                                    if (0x01 == (0x0f & arg15 >> 0xf8)) {
                                                                        if (!(arg16 >> 0xf8)) {
                                                                            bytes32 var_d = arg15 >> 0x60;
                                                                            (bool success, bytes memory ret0) = address(arg15 >> 0x60).Unresolved_00000000(var_d, var_o); // call
                                                                            require(!success);
                                                                        } else {
                                                                            if (0 == arg15 >> 0xf8) {
                                                                                (bool success, bytes memory ret0) = address(arg15 >> 0x60).Unresolved_00000000(var_d, var_o); // call
                                                                                require(!success);
                                                                            } else {
                                                                                (bool success, bytes memory ret0) = address(arg15 >> 0x60).Unresolved_00000000(var_d, var_o); // call
                                                                                require(success);
                                                                                uint256 var_a = this.code[0x4cfc:0x4cfc + 0x24];
                                                                                (bool success, bytes memory ret0) = address(msg.data[(arg15 >> 0xf0) + 0x01e4] >> 0x60).Unresolved_00000000(var_d); // staticcall
                                                                                require(success);
                                                                                require(var_a >> 0xe0 != 0x70a08231);
                                                                                require((msg.data[0x01e4 + (0x2f + (arg16 >> 0xf8 >> 0x04))] >> 0x0100 - 0x08 * (0x0f & arg16 >> 0xf8)) + var_a <= var_a);
                                                                                if (0x01) {
                                                                                    (bool success, bytes memory ret0) = address(arg5).Unresolved_00000000(0xba12222222228d8ba445958a75a0704d566bf2c8, arg13); // call
                                                                                    require(success);
                                                                                }
                                                                            }
                                                                        }
                                                                    } else {
                                                                        if (!(arg16 >> 0xf8)) {
                                                                            (bool success, bytes memory ret0) = address(arg15 >> 0x60).Unresolved_00000000(arg15 >> 0x60, arg13); // call
                                                                            require(!success);
                                                                        }
                                                                    }
                                                                }
                                                            }
                                                        } else {
                                                            if (0x0c == arg15 >> 0xf8) {
                                                                if (0x01 == (0x0f & arg15)) {
                                                                    tstore_a = arg15 >> 0x60;
                                                                    bytes32 var_d = msg.data[0x01e4 + (0x30 + arg16) + 0x19] >> 0x60;
                                                                    (bool success, bytes memory ret0) = address(arg15 >> 0x60).Unresolved_00000000(var_d, arg15); // call
                                                                    require(success);
                                                                } else {
                                                                    tstore_a = arg15 >> 0x60;
                                                                }
                                                            } else {
                                                                if (0x0d == arg15 >> 0xf8) {
                                                                    if (arg16 >> 0xf8 == 0xff) {
                                                                        uint256 var_a = this.code[0x4cfc:0x4cfc + 0x24];
                                                                        if (!(arg15 >> 0xf8 & 0x0f)) {
                                                                            (bool success, bytes memory ret0) = address(arg5).Unresolved_00000000(var_d); // staticcall
                                                                            require(success);
                                                                            require(var_a >> 0xe0 != 0x70a08231);
                                                                        } else {
                                                                            (bool success, bytes memory ret0) = address(msg.data[(arg15 >> 0xf0) + 0x01e4] >> 0x60).Unresolved_095ea7b3(arg15 >> 0x60); // staticcall
                                                                            require(success);
                                                                            require(0x095ea7b300000000000000000000000000000000000000000000000000000000 >> 0xe0 != 0x70a08231);
                                                                            if (!(arg16 >> 0xf8)) {
                                                                                if (arg16 >> 0xf8 == 0xff) {
                                                                                    (bool success, bytes memory ret0) = address(arg16 >> 0x60).Unresolved_095ea7b3(arg15 >> 0x60, arg15 >> 0x90); // call
                                                                                    require(success);
                                                                                }
                                                                            } else {
                                                                                if (0x01 == (0x0f & arg15)) {
                                                                                    if (arg16 >> 0xf8) {
                                                                                        tstore_a = arg15 >> 0x60;
                                                                                        if (0xce7d6503 == arg16 >> 0xe0) {
                                                                                            bytes32 var_d = arg16 >> 0xf8;
                                                                                            (bool success, bytes memory ret0) = address(arg15 >> 0x60).Unresolved_00000000{ value: arg15 >> 0x90 }(var_d, arg16 >> 0xf8); // call
                                                                                            require(success);
                                                                                            uint256 var_a = var_a;
                                                                                            (bool success, bytes memory ret0) = address(var_a).Unresolved_d0e30db0{ value: arg16 >> 0x90 }(var_d); // call
                                                                                            require(success);
                                                                                            uint256 var_a = this.code[0x4cfc:0x4cfc + 0x24];
                                                                                            (bool success, bytes memory ret0) = address(msg.data[(arg15 >> 0xf0) + 0x01e4] >> 0x60).Unresolved_d0e30db0(var_d); // staticcall
                                                                                            require(success);
                                                                                            require(var_a >> 0xe0 != 0x70a08231);
                                                                                            require((arg16 >> 0x90) + var_a <= var_a);
                                                                                            if (!(0x0f & arg15)) {
                                                                                                uint256 var_a = var_a;
                                                                                                (bool success, bytes memory ret0) = address(var_a).Unresolved_23b872dd(var_d, msg.sender); // call
                                                                                                require(success);
                                                                                            }
                                                                                        } else {
                                                                                            if (0xddc1f59d != arg16 >> 0xe0) {
                                                                                                bytes32 var_d = arg16 >> 0xf8;
                                                                                                bytes32 var_o = var_d;
                                                                                                bytes32 var_ah = arg15 >> 0x90;
                                                                                                if (arg16 >> 0xf8 != 0x01) {
                                                                                                    (bool success, bytes memory ret0) = address(arg15 >> 0x60).Unresolved_00000000{ value: var_ah }(var_d, var_o); // call
                                                                                                    require(!success);
                                                                                                }
                                                                                            }
                                                                                        }
                                                                                    } else {
                                                                                        tstore_a = arg15 >> 0x60;
                                                                                    }
                                                                                }
                                                                            }
                                                                        }
                                                                    } else {
                                                                        uint256 var_a = this.code[0x4cfc:0x4cfc + 0x24];
                                                                        if (!(arg15 >> 0xf8 & 0x0f)) {
                                                                            (bool success, bytes memory ret0) = address(arg5).Unresolved_00000000(var_d); // staticcall
                                                                            require(success);
                                                                            require(var_a >> 0xe0 != 0x70a08231);
                                                                            if (!(arg16 >> 0xf8)) {
                                                                                bytes32 var_d = arg15 >> 0x60;
                                                                                if (arg16 >> 0xf8 == 0xff) {
                                                                                    (bool success, bytes memory ret0) = address(arg16 >> 0x60).Unresolved_095ea7b3(var_d, var_ah); // call
                                                                                    require(success);
                                                                                }
                                                                            }
                                                                        } else {
                                                                            (bool success, bytes memory ret0) = address(msg.data[(arg15 >> 0xf0) + 0x01e4] >> 0x60).Unresolved_095ea7b3(var_d); // staticcall
                                                                            require(success);
                                                                            require(0x095ea7b300000000000000000000000000000000000000000000000000000000 >> 0xe0 != 0x70a08231);
                                                                            if (!(arg16 >> 0xf8)) {
                                                                                if (arg16 >> 0xf8 == 0xff) {
                                                                                    (bool success, bytes memory ret0) = address(arg16 >> 0x60).Unresolved_095ea7b3(arg15 >> 0x60, var_ah); // call
                                                                                    require(success);
                                                                                }
                                                                            } else {
                                                                                if (0x01 == (0x0f & arg15) && !(arg16 >> 0xf8) && (arg16 >> 0xf8 != 0x01 && arg16 >> 0xf8 != 0x01)) {
                                                                                    tstore_a = arg15 >> 0x60;
                                                                                    if (0xce7d6503 == arg16 >> 0xe0) {
                                                                                        bytes32 var_d = arg16 >> 0xf8;
                                                                                        bytes32 var_o = var_d;
                                                                                        if (arg16 >> 0xf8 != 0x01) {
                                                                                            (bool success, bytes memory ret0) = address(arg15 >> 0x60).Unresolved_00000000{ value: arg15 >> 0x90 }(var_d, var_o); // call
                                                                                            require(!success);
                                                                                        }
                                                                                    } else {
                                                                                        if (0xddc1f59d != arg16 >> 0xe0) {
                                                                                            bytes32 var_d = arg16 >> 0xf8;
                                                                                            bytes32 var_o = var_d;
                                                                                            if (arg16 >> 0xf8 != 0x01) {
                                                                                                (bool success, bytes memory ret0) = address(arg15 >> 0x60).Unresolved_00000000{ value: arg15 >> 0x90 }(var_d, var_o); // call
                                                                                                require(!success);
                                                                                            }
                                                                                        }
                                                                                    }
                                                                                }
                                                                            }
                                                                        }
                                                                    }
                                                                } else {
                                                                    if (0x0f == arg15 >> 0xf8) {
                                                                        uint256 var_a = this.code[0x4cfc:0x4cfc + 0x24];
                                                                        if (!(arg15 >> 0xf8 & 0x0f)) {
                                                                            (bool success, bytes memory ret0) = address(arg5).Unresolved_00000000(var_d); // staticcall
                                                                            require(success);
                                                                            require(var_a >> 0xe0 != 0x70a08231);
                                                                        } else {
                                                                            (bool success, bytes memory ret0) = address(msg.data[(arg15 >> 0xf0) + 0x01e4] >> 0x60).Unresolved_00000000(var_d); // staticcall
                                                                            require(success);
                                                                            require(var_a >> 0xe0 != 0x70a08231);
                                                                            if (!(0x0f & arg15 >> 0xf8)) {
                                                                                (bool success, bytes memory ret0) = address(arg17 >> 0x60).Unresolved_095ea7b3(0xba12222222228d8ba445958a75a0704d566bf2c8, arg16 >> 0x90); // call
                                                                                require(!success);
                                                                            } else {
                                                                                if (0x01 == (0x0f & arg15 >> 0xf8)) {
                                                                                    (bool success, bytes memory ret0) = address(arg17 >> 0x60).Unresolved_095ea7b3(0xba12222222228d8ba445958a75a0704d566bf2c8, arg16 >> 0x90); // call
                                                                                    require(success);
                                                                                    (bool success, bytes memory ret0) = address(0xba12222222228d8ba445958a75a0704d566bf2c8).Unresolved_52bbbe29(0xe0, address(this)); // call
                                                                                    require(success);
                                                                                    uint256 var_a = this.code[0x4cfc:0x4cfc + 0x24];
                                                                                    (bool success, bytes memory ret0) = address(msg.data[(arg15 >> 0xf0) + 0x01e4] >> 0x60).Unresolved_52bbbe29(0xe0); // staticcall
                                                                                    require(success);
                                                                                    require(var_a >> 0xe0 != 0x70a08231);
                                                                                    require((arg16 >> 0x90) + var_a <= var_a);
                                                                                } else {
                                                                                    (bool success, bytes memory ret0) = address(arg17 >> 0x60).Unresolved_095ea7b3(0xba12222222228d8ba445958a75a0704d566bf2c8, arg16 >> 0x90); // call
                                                                                    require(!success);
                                                                                }
                                                                            }
                                                                        }
                                                                    } else {
                                                                        if (0x1b == arg15 >> 0xf8) {
                                                                            uint256 var_a = this.code[0x4cfc:0x4cfc + 0x24];
                                                                            if (!(arg15 & 0x0f)) {
                                                                                (bool success, bytes memory ret0) = address(arg5).Unresolved_095ea7b3(0xba12222222228d8ba445958a75a0704d566bf2c8); // staticcall
                                                                                require(success);
                                                                                require(var_a >> 0xe0 != 0x70a08231);
                                                                            } else {
                                                                                (bool success, bytes memory ret0) = address(msg.data[(arg15 >> 0xf0) + 0x01e4] >> 0x60).Unresolved_095ea7b3(0xba12222222228d8ba445958a75a0704d566bf2c8); // staticcall
                                                                                require(success);
                                                                                require(var_a >> 0xe0 != 0x70a08231);
                                                                                if (arg15 & 0x0f) {
                                                                                    if (arg17 >> 0xf8) {
                                                                                        if (!(arg17 >> 0xf8)) {
                                                                                            (bool success, bytes memory ret0) = address(arg16 >> 0x60).Unresolved_095ea7b3(0xeef417e1d5cc832e619ae18d2f140de2999dd4fb, 0); // call
                                                                                            require(!success);
                                                                                        } else {
                                                                                            if (arg17 >> 0xf8 != 0x01) {
                                                                                                uint256 var_a = var_a;
                                                                                                (bool success, bytes memory ret0) = address(var_a).Unresolved_2e1a7d4d(0); // call
                                                                                                require(success);
                                                                                                if (arg17 >> 0xf8 != 0x01) {
                                                                                                    tstore_a = 0x649765821d9f64198c905ec0b2b037a4a52bc373;
                                                                                                    if (arg17 >> 0xf8 != 0x01) {
                                                                                                        uint256 var_a = this.code[0x5b16:0x5b16 + 0xc4];
                                                                                                        uint256 var_d = var_a;
                                                                                                        uint256 var_b = msg.data[0x0218:0x0218 + 0x14];
                                                                                                        bytes32 var_ah = arg15 >> 0x90;
                                                                                                        uint256 var_bo = msg.data[0x01f6:0x01f6 + 0x0e];
                                                                                                        (bool success, bytes memory ret0) = address(0xeef417e1d5cc832e619ae18d2f140de2999dd4fb).Unresolved_2e1a7d4d{ value: var_ah }(var_d, 0); // call
                                                                                                        require(success);
                                                                                                        if (arg17 >> 0xf8 != 0x01) {
                                                                                                            uint256 var_a = var_a;
                                                                                                            (bool success, bytes memory ret0) = address(var_a).Unresolved_d0e30db0{ value: var_ah }(var_d); // call
                                                                                                            require(success);
                                                                                                            if (!(arg15 >> 0xf0)) {
                                                                                                                uint256 var_a = this.code[0x4cfc:0x4cfc + 0x24];
                                                                                                                (bool success, bytes memory ret0) = address(msg.data[(arg15 >> 0xf0) + 0x01e4] >> 0x60).Unresolved_d0e30db0(var_d); // staticcall
                                                                                                                require(success);
                                                                                                                require(var_a >> 0xe0 != 0x70a08231);
                                                                                                                require((arg15 >> 0x90) + var_a <= var_a);
                                                                                                                if (0x0f & arg15 && 0x01 != arg17 >> 0xf8) {
                                                                                                                    bytes32 var_ah = arg15 >> 0x90;
                                                                                                                    uint256 var_a = var_a;
                                                                                                                    (bool success, bytes memory ret0) = address(var_a).Unresolved_23b872dd(var_d, msg.sender); // call
                                                                                                                    require(!success);
                                                                                                                }
                                                                                                            }
                                                                                                        }
                                                                                                    }
                                                                                                }
                                                                                            }
                                                                                        }
                                                                                    } else {
                                                                                        if (!(arg17 >> 0xf8)) {
                                                                                            (bool success, bytes memory ret0) = address(arg16 >> 0x60).Unresolved_095ea7b3(0xeef417e1d5cc832e619ae18d2f140de2999dd4fb, var_ah); // call
                                                                                            require(!success);
                                                                                        } else {
                                                                                            uint256 var_a = var_a;
                                                                                            (bool success, bytes memory ret0) = address(var_a).Unresolved_2e1a7d4d(var_ah); // call
                                                                                            require(success);
                                                                                            tstore_a = 0x649765821d9f64198c905ec0b2b037a4a52bc373;
                                                                                        }
                                                                                    }
                                                                                }
                                                                            }
                                                                        } else {
                                                                            if (0x1d == arg15 >> 0xf8) {
                                                                                uint256 var_a = this.code[0x4cfc:0x4cfc + 0x24];
                                                                                if (!(arg15 & 0x0f)) {
                                                                                    (bool success, bytes memory ret0) = address(arg5).Unresolved_00000000(var_ah); // staticcall
                                                                                    require(success);
                                                                                    require(var_a >> 0xe0 != 0x70a08231);
                                                                                } else {
                                                                                    (bool success, bytes memory ret0) = address(msg.data[(arg15 >> 0xf0) + 0x01e4] >> 0x60).Unresolved_00000000(var_ah); // staticcall
                                                                                    require(success);
                                                                                    require(var_a >> 0xe0 != 0x70a08231);
                                                                                    if (0x01 == (0x0f & arg15)) {
                                                                                        if (arg18 >> 0xf8) {
                                                                                            if (!(arg18 >> 0xf8)) {
                                                                                                (bool success, bytes memory ret0) = address(arg16 >> 0x60).Unresolved_095ea7b3(0x095ea7b300000000000000000000000000000000000000000000000000000000, var_ah); // call
                                                                                                require(!success);
                                                                                            } else {
                                                                                                bytes32 var_d = var_ah;
                                                                                                uint256 var_a = var_a;
                                                                                                (bool success, bytes memory ret0) = address(var_a).Unresolved_2e1a7d4d(var_d); // call
                                                                                                require(success);
                                                                                                tstore_a = arg18 >> 0x60;
                                                                                                uint256 var_a = var_a;
                                                                                                (bool success, bytes memory ret0) = address(var_a).Unresolved_b77d239b{ value: var_ah }(var_d, var_ah); // call
                                                                                                require(success);
                                                                                                uint256 var_a = this.code[0x4cfc:0x4cfc + 0x24];
                                                                                                (bool success, bytes memory ret0) = address(msg.data[(arg15 >> 0xf0) + 0x01e4] >> 0x60).Unresolved_b77d239b(var_d); // staticcall
                                                                                                require(success);
                                                                                                require(var_a >> 0xe0 != 0x70a08231);
                                                                                                require((arg15 >> 0x90) + var_a <= var_a);
                                                                                                if (0 == (0x0f & arg15) && 0x01 != arg18 >> 0xf8) {
                                                                                                    bytes32 var_ah = arg15 >> 0x90;
                                                                                                    uint256 var_a = var_a;
                                                                                                    (bool success, bytes memory ret0) = address(var_a).Unresolved_23b872dd(var_d, msg.sender); // call
                                                                                                    require(!success);
                                                                                                }
                                                                                            }
                                                                                        } else {
                                                                                            if (!(arg18 >> 0xf8)) {
                                                                                                (bool success, bytes memory ret0) = address(arg16 >> 0x60).Unresolved_095ea7b3(0x095ea7b300000000000000000000000000000000000000000000000000000000, var_ah); // call
                                                                                                require(!success);
                                                                                            } else {
                                                                                                uint256 var_a = var_a;
                                                                                                (bool success, bytes memory ret0) = address(var_a).Unresolved_2e1a7d4d(var_ah); // call
                                                                                                require(success);
                                                                                            }
                                                                                        }
                                                                                    }
                                                                                }
                                                                            } else {
                                                                                if (0x21 == arg15 >> 0xf8) {
                                                                                    if (0x0101 == (arg15 | arg17 << 0x10 | arg17 << 0x08) && arg15 && 0x01 == (0x0f & arg15)) {
                                                                                        if (arg17) {
                                                                                            uint256 var_a = this.code[0x4cfc:0x4cfc + 0x24];
                                                                                            if (!(arg15 & 0x0f)) {
                                                                                                (bool success, bytes memory ret0) = address(arg5).Unresolved_2e1a7d4d(var_ah); // staticcall
                                                                                                require(success);
                                                                                                require(var_a >> 0xe0 != 0x70a08231);
                                                                                                (bool success, bytes memory ret0) = address(0x22d473030f116ddee9f6b43ac78ba3).Unresolved_87517c45(arg15 >> 0x60, 0x66a9893cc07d91d95644aedd05d03f95e1dba8af); // call
                                                                                                require(success);
                                                                                                (bool success, bytes memory ret0) = address(arg15 >> 0x60).Unresolved_095ea7b3(0x22d473030f116ddee9f6b43ac78ba3, arg16 >> 0x90); // call
                                                                                                require(success);
                                                                                                tstore_a = 0x04444c5dc75cb358380d2e3de08a90;
                                                                                                (bool success, bytes memory ret0) = address(0x66a9893cc07d91d95644aedd05d03f95e1dba8af).Unresolved_24856bc3(0x40, 0x80); // call
                                                                                                require(success);
                                                                                            } else {
                                                                                                (bool success, bytes memory ret0) = address(msg.data[0x01e4 + (arg15 >> 0xf0)] >> 0x60).Unresolved_24856bc3(0x40); // staticcall
                                                                                                require(success);
                                                                                                require(0x24856bc300000000000000000000000000000000000000000000000000000000 >> 0xe0 != 0x70a08231);
                                                                                                (bool success, bytes memory ret0) = address(0x22d473030f116ddee9f6b43ac78ba3).Unresolved_87517c45(arg15 >> 0x60, 0x66a9893cc07d91d95644aedd05d03f95e1dba8af); // call
                                                                                                require(success);
                                                                                                (bool success, bytes memory ret0) = address(0x22d473030f116ddee9f6b43ac78ba3).Unresolved_095ea7b3(0x22d473030f116ddee9f6b43ac78ba3, arg16 >> 0x90); // call
                                                                                                require(success);
                                                                                                tstore_a = 0x04444c5dc75cb358380d2e3de08a90;
                                                                                                (bool success, bytes memory ret0) = address(0x66a9893cc07d91d95644aedd05d03f95e1dba8af).Unresolved_24856bc3(0x40, 0x80); // call
                                                                                                require(success);
                                                                                                uint256 var_a = this.code[0x4cfc:0x4cfc + 0x24];
                                                                                                (bool success, bytes memory ret0) = address(msg.data[0x01e4 + (arg15 >> 0xf0)] >> 0x60).Unresolved_24856bc3(0x40); // staticcall
                                                                                                require(success);
                                                                                                require(var_a >> 0xe0 != 0x70a08231);
                                                                                                require((arg17 >> 0x90) + var_a <= var_a);
                                                                                                if (0 == (0x0f & arg15) && !(arg17 - 0x01)) {
                                                                                                    uint256 var_a = var_a;
                                                                                                    (bool success, bytes memory ret0) = address(var_a).Unresolved_23b872dd(0x40, msg.sender); // call
                                                                                                    require(!success);
                                                                                                }
                                                                                            }
                                                                                        } else {
                                                                                            if (!(arg15 >> 0xf0)) {
                                                                                                uint256 var_a = this.code[0x4cfc:0x4cfc + 0x24];
                                                                                                if (!(arg15 & 0x0f)) {
                                                                                                    (bool success, bytes memory ret0) = address(arg5).Unresolved_23b872dd(0x40); // staticcall
                                                                                                    require(success);
                                                                                                    require(var_a >> 0xe0 == 0x70a08231);
                                                                                                } else {
                                                                                                    (bool success, bytes memory ret0) = address(msg.data[0x01e4 + (arg15 >> 0xf0)] >> 0x60).Unresolved_23b872dd(0x40); // staticcall
                                                                                                    require(success);
                                                                                                    require(var_a >> 0xe0 != 0x70a08231);
                                                                                                    if (!(arg15 >> 0x60) && arg16 != 0x01) {
                                                                                                        bytes32 var_d = arg15 >> 0x60;
                                                                                                        (bool success, bytes memory ret0) = address(0x22d473030f116ddee9f6b43ac78ba3).Unresolved_87517c45(var_d, 0x66a9893cc07d91d95644aedd05d03f95e1dba8af); // call
                                                                                                        require(success);
                                                                                                    }
                                                                                                }
                                                                                            }
                                                                                        }
                                                                                    }
                                                                                } else {
                                                                                    uint256 var_a = this.code[0x4cfc:0x4cfc + 0x24];
                                                                                    if (!(arg15 & 0x0f)) {
                                                                                        (bool success, bytes memory ret0) = address(arg5).Unresolved_87517c45(var_d); // staticcall
                                                                                        require(success);
                                                                                        require(var_a >> 0xe0 != 0x70a08231);
                                                                                    } else {
                                                                                        (bool success, bytes memory ret0) = address(msg.data[(arg15 >> 0xf0) + 0x01e4] >> 0x60).Unresolved_87517c45(var_d); // staticcall
                                                                                        require(success);
                                                                                        require(var_a >> 0xe0 != 0x70a08231);
                                                                                        if (0x01 == (0x0f & arg15)) {
                                                                                            if (arg17 >> 0xf8) {
                                                                                                if (!(arg17 >> 0xf8)) {
                                                                                                    uint256 var_a = var_a;
                                                                                                    uint256 var_d = var_a;
                                                                                                    (bool success, bytes memory ret0) = address(arg16 >> 0x60).Unresolved_095ea7b3(var_d, arg15 >> 0x90); // call
                                                                                                    require(success);
                                                                                                } else {
                                                                                                    tstore_a = arg17 >> 0x60;
                                                                                                    uint256 var_a = var_a;
                                                                                                    uint256 var_a = var_a;
                                                                                                    (bool success, bytes memory ret0) = address(var_a).Unresolved_b77d239b{ value: arg15 >> 0x90 }(var_d, arg15 >> 0x90); // call
                                                                                                    require(success);
                                                                                                    uint256 var_a = this.code[0x4cfc:0x4cfc + 0x24];
                                                                                                    (bool success, bytes memory ret0) = address(msg.data[(arg15 >> 0xf0) + 0x01e4] >> 0x60).Unresolved_b77d239b(var_d); // staticcall
                                                                                                    require(success);
                                                                                                    require(var_a >> 0xe0 != 0x70a08231);
                                                                                                    require((arg15 >> 0x90) + var_a <= var_a);
                                                                                                    if (0 == (0x0f & arg15) && !((arg17 >> 0xf8) - 0x01)) {
                                                                                                        uint256 var_a = var_a;
                                                                                                        (bool success, bytes memory ret0) = address(var_a).Unresolved_23b872dd(var_d, msg.sender); // call
                                                                                                        require(!success);
                                                                                                    }
                                                                                                }
                                                                                            } else {
                                                                                                if (!(arg17 >> 0xf8)) {
                                                                                                    uint256 var_a = var_a;
                                                                                                    uint256 var_d = var_a;
                                                                                                    bytes32 var_o = arg15 >> 0x90;
                                                                                                    (bool success, bytes memory ret0) = address(arg16 >> 0x60).Unresolved_095ea7b3(var_d, var_o); // call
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
                                                    } else {
                                                        require(msg.sender == tstore_a);
                                                        tstore_a = 0;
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
                    if (msg.sender == 0xf61df1c4506a62ef85abb7ae90607bc28704bd37) {
                        if (0x15 == msg.data[0]) {
                            (bool success, bytes memory ret0) = address(address(keccak256(memory[0:0x55]))).Unresolved_095ea7b3(var_d, var_o); // call
                            require(success);
                        } else {
                            if (0x03 == msg.data[0]) {
                                payable(address(0x0947821264914ad2c75f871aa2d026)).transfer(msg.data[0x01] >> 0xb8);
                                require(success);
                            } else {
                                require(0x01 == msg.data[0]);
                            }
                        }
                    } else {
                        if (tx.origin == 0xf61df1c4506a62ef85abb7ae90607bc28704bd37) {
                            if (0x0201 == arg4) {
                                require(arg8 > arg0);
                                require(address(keccak256(memory[0:0x55])) == msg.sender);
                            } else {
                                require(0x0202 == arg4);
                                require(~arg0 + 0x02 > arg8);
                                require(address(keccak256(memory[0:0x55])) == msg.sender);
                                uint256 var_a = var_a;
                                if (arg10 == var_a) {
                                    address var_o = address(keccak256(memory[0:0x55]));
                                    uint256 var_ah = msg.data[0x24:0x24 + 0x20];
                                    uint256 var_a = var_a;
                                    (bool success, bytes memory ret0) = address(var_a).Unresolved_23b872dd(var_d, var_o); // call
                                } else {
                                    address var_d = address(keccak256(memory[0:0x55]));
                                    uint256 var_o = msg.data[0x24:0x24 + 0x20];
                                    (bool success, bytes memory ret0) = address(arg10).Unresolved_23b872dd(var_d, var_o); // call
                                }
                                require(success);
                            }
                        } else {
                            require(msg.sender == 0x0febccc5473b307f159b8901a3d633629fe54b9d);
                            require(!msg.data[0]);
                            address var_a = ecrecover(keccak256(memory[0:0x30]), arg0 >> 0xf8, arg0, arg1);
                            require(memory[0x20]);
                            require(!(var_a - 0x14400c746c6137268317f8017bf7560756e9c961));
                            bytes32 var_d = msg.data[0x01] >> 0x60;
                            (bool success, bytes memory ret0) = address(arg2 >> 0x60).Unresolved_33af8c12(var_d, arg3 >> 0x90, var_ah); // call
                            require(success);
                            if (0x78 != msg.data.length) {
                                bytes32 var_d = msg.data[0x01] >> 0x60;
                                (bool success, bytes memory ret0) = address(arg3 >> 0x60).Unresolved_33af8c12(var_d, arg4 >> 0x90, var_ah); // call
                                require(!success);
                            }
                        }
                    }
                }
            }
        }
    }
    
}
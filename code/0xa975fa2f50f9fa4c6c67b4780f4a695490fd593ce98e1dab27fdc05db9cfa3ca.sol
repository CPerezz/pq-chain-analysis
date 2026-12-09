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
    uint256 public unresolved_affed0e0; // storage slot: 0x00
    
    error CustomError_00000000();
    event BatchExecuted(uint256, (address,uint256,bytes)[]);
    
    /// @custom:selector    0x3f707e6b
    /// @custom:signature   Unresolved_3f707e6b(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    function Unresolved_3f707e6b(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3) public payable {
        require(0x04 + (msg.data.length - 0x04) - 0x04 >= 0x20);
        require(arg0 <= 0xffffffffffffffff);
        require(0x04 + arg0 + 0x1f < 0x04 + (msg.data.length - 0x04));
        require(msg.data[0x04 + arg0] <= 0xffffffffffffffff);
        require(0x04 + arg0 + 0x20 + msg.data[0x04 + arg0] * 0x20 <= 0x04 + (msg.data.length - 0x04));
        require(msg.sender == address(this), "Invalid authority");
        if (unresolved_affed0e0 - type(uint256).max) {
            unresolved_affed0e0 += 0x01;
            if (0 >= msg.data[0x04 + arg0]) {
                if (0 >= msg.data[0x04 + arg0]) {
                    emit BatchExecuted(unresolved_affed0e0, var_b + 0x20 - var_b, msg.data[0x04 + arg0]);
                } else {
                    if (msg.data[0x04 + arg0 + 0x20] < msg.data.length - (0x04 + arg0 + 0x20) - 0x5f && msg.data[msg.data[0x04 + arg0 + 0x20] + (0x04 + arg0 + 0x20)] == address(msg.data[msg.data[0x04 + arg0 + 0x20] + (0x04 + arg0 + 0x20)])) {
                        require(msg.data[msg.data[0x04 + arg0 + 0x20] + (0x04 + arg0 + 0x20) + 0x40] < msg.data.length - (msg.data[0x04 + arg0 + 0x20] + (0x04 + arg0 + 0x20)) - 0x1f);
                        require(msg.data[msg.data[msg.data[0x04 + arg0 + 0x20] + (0x04 + arg0 + 0x20) + 0x40] + (msg.data[0x04 + arg0 + 0x20] + (0x04 + arg0 + 0x20))] <= 0xffffffffffffffff);
                        require(msg.data[msg.data[0x04 + arg0 + 0x20] + (0x04 + arg0 + 0x20) + 0x40] + (msg.data[0x04 + arg0 + 0x20] + (0x04 + arg0 + 0x20)) + 0x20 <= msg.data.length - msg.data[msg.data[msg.data[0x04 + arg0 + 0x20] + (0x04 + arg0 + 0x20) + 0x40] + (msg.data[0x04 + arg0 + 0x20] + (0x04 + arg0 + 0x20))]);
                    }
                    revert();
                }
            } else {
                if (0 < msg.data[0x04 + arg0]) {
                    require(msg.data[0x04 + arg0 + 0x20] < msg.data.length - (0x04 + arg0 + 0x20) - 0x5f);
                    require(0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20] + 0x20 - (0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20]) >= 0x20);
                    require(msg.data[0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20]] == address(msg.data[0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20]]));
                    require(msg.data[0x40 + (0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20])] < msg.data.length - (0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20]) - 0x1f);
                    require(msg.data[0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20] + msg.data[0x40 + (0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20])]] <= 0xffffffffffffffff);
                    require(0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20] + msg.data[0x40 + (0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20])] + 0x20 <= msg.data.length - msg.data[0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20] + msg.data[0x40 + (0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20])]]);
                    uint256 var_f = msg.data[0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20] + msg.data[0x40 + (0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20])] + 0x20:0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20] + msg.data[0x40 + (0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20])] + 0x20 + msg.data[0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20] + msg.data[0x40 + (0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20])]]];
                    payable(address(address(msg.data[0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20]]))).transfer(msg.data[0x20 + (0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20])]);
                    if (ret0.length == 0) {
                        if (success) {
                            require(0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20] + 0x20 - (0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20]) >= 0x20);
                            require(msg.data[0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20]] == address(msg.data[0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20]]));
                            require(msg.data[0x40 + (0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20])] < msg.data.length - (0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20]) - 0x1f);
                            require(msg.data[0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20] + msg.data[0x40 + (0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20])]] <= 0xffffffffffffffff);
                            require(0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20] + msg.data[0x40 + (0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20])] + 0x20 <= msg.data.length - msg.data[0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20] + msg.data[0x40 + (0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20])]]);
                        } else {
                            require(var_g <= 0);
                            uint256 var_h = 0x04 + var_b + 0x20 - (0x04 + var_b);
                            revert("Call reverted without reason");
                        }
                    } else {
                        uint256 var_b = var_b + (ret0.length + 0x3f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
                        if (success) {
                            require(0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20] + 0x20 - (0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20]) >= 0x20);
                            require(msg.data[0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20]] == address(msg.data[0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20]]));
                            require(msg.data[0x40 + (0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20])] < msg.data.length - (0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20]) - 0x1f);
                            require(msg.data[0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20] + msg.data[0x40 + (0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20])]] <= 0xffffffffffffffff);
                            require(0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20] + msg.data[0x40 + (0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20])] + 0x20 <= msg.data.length - msg.data[0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20] + msg.data[0x40 + (0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20])]]);
                        } else {
                            require(var_f > 0, "Call reverted without reason");
                        }
                    }
                }
            }
        }
    }
    
    /// @custom:selector    0x6171d1c9
    /// @custom:signature   Unresolved_6171d1c9(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    function Unresolved_6171d1c9(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3) public payable {
        require(0x04 + (msg.data.length - 0x04) - 0x04 >= 0x40);
        require(arg0 <= 0xffffffffffffffff);
        require(0x04 + arg0 + 0x1f < 0x04 + (msg.data.length - 0x04));
        require(msg.data[0x04 + arg0] <= 0xffffffffffffffff);
        require(0x04 + arg0 + 0x20 + msg.data[0x04 + arg0] * 0x20 <= 0x04 + (msg.data.length - 0x04));
        require(arg1 <= 0xffffffffffffffff);
        require(0x04 + arg1 + 0x1f < 0x04 + (msg.data.length - 0x04));
        require(msg.data[0x04 + arg1] <= 0xffffffffffffffff);
        require(0x04 + arg1 + 0x20 + msg.data[0x04 + arg1] <= 0x04 + (msg.data.length - 0x04));
        if (0 >= msg.data[0x04 + arg0]) {
            uint256 var_d = 0x20 + var_d + 0x20 + var_e;
            if (var_k <= 0x7fffffffffffffffffffffffffffffff5d576e7357a4501ddfe92f46681b20a0) {
                uint256 var_d = 0x20 + var_d;
                require(memory[0x20]);
            } else {
                if (0 <= 0x03 && 0x03 <= 0x03) {
                    if (!0x03) {
                        require(0 == address(this), "Invalid signature");
                        if (unresolved_affed0e0 - type(uint256).max) {
                            unresolved_affed0e0 += 0x01;
                            if (0 >= msg.data[0x04 + arg0]) {
                                if (0 >= msg.data[0x04 + arg0]) {
                                    emit BatchExecuted(unresolved_affed0e0, var_d + 0x20 - var_d, msg.data[0x04 + arg0]);
                                } else {
                                    if (msg.data[0x04 + arg0 + 0x20] < msg.data.length - (0x04 + arg0 + 0x20) - 0x5f && msg.data[msg.data[0x04 + arg0 + 0x20] + (0x04 + arg0 + 0x20)] == address(msg.data[msg.data[0x04 + arg0 + 0x20] + (0x04 + arg0 + 0x20)])) {
                                        require(msg.data[msg.data[0x04 + arg0 + 0x20] + (0x04 + arg0 + 0x20) + 0x40] < msg.data.length - (msg.data[0x04 + arg0 + 0x20] + (0x04 + arg0 + 0x20)) - 0x1f);
                                        require(msg.data[msg.data[msg.data[0x04 + arg0 + 0x20] + (0x04 + arg0 + 0x20) + 0x40] + (msg.data[0x04 + arg0 + 0x20] + (0x04 + arg0 + 0x20))] <= 0xffffffffffffffff);
                                        require(msg.data[msg.data[0x04 + arg0 + 0x20] + (0x04 + arg0 + 0x20) + 0x40] + (msg.data[0x04 + arg0 + 0x20] + (0x04 + arg0 + 0x20)) + 0x20 <= msg.data.length - msg.data[msg.data[msg.data[0x04 + arg0 + 0x20] + (0x04 + arg0 + 0x20) + 0x40] + (msg.data[0x04 + arg0 + 0x20] + (0x04 + arg0 + 0x20))]);
                                    }
                                    revert();
                                }
                            } else {
                                if (0 < msg.data[0x04 + arg0]) {
                                    require(msg.data[0x04 + arg0 + 0x20] < msg.data.length - (0x04 + arg0 + 0x20) - 0x5f);
                                    require(0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20] + 0x20 - (0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20]) >= 0x20);
                                    require(msg.data[0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20]] == address(msg.data[0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20]]));
                                    require(msg.data[0x40 + (0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20])] < msg.data.length - (0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20]) - 0x1f);
                                    require(msg.data[0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20] + msg.data[0x40 + (0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20])]] <= 0xffffffffffffffff);
                                    require(0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20] + msg.data[0x40 + (0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20])] + 0x20 <= msg.data.length - msg.data[0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20] + msg.data[0x40 + (0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20])]]);
                                    uint256 var_h = msg.data[0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20] + msg.data[0x40 + (0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20])] + 0x20:0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20] + msg.data[0x40 + (0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20])] + 0x20 + msg.data[0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20] + msg.data[0x40 + (0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20])]]];
                                    payable(address(address(msg.data[0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20]]))).transfer(msg.data[0x20 + (0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20])]);
                                    if (ret0.length == 0) {
                                        if (success) {
                                            require(0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20] + 0x20 - (0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20]) >= 0x20);
                                            require(msg.data[0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20]] == address(msg.data[0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20]]));
                                            require(msg.data[0x40 + (0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20])] < msg.data.length - (0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20]) - 0x1f);
                                            require(msg.data[0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20] + msg.data[0x40 + (0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20])]] <= 0xffffffffffffffff);
                                            require(0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20] + msg.data[0x40 + (0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20])] + 0x20 <= msg.data.length - msg.data[0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20] + msg.data[0x40 + (0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20])]]);
                                        } else {
                                            require(var_e <= 0);
                                            uint256 var_s = 0x04 + var_d + 0x20 - (0x04 + var_d);
                                            revert("Call reverted without reason");
                                        }
                                    } else {
                                        uint256 var_d = var_d + (ret0.length + 0x3f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
                                        if (success) {
                                            require(0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20] + 0x20 - (0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20]) >= 0x20);
                                            require(msg.data[0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20]] == address(msg.data[0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20]]));
                                            require(msg.data[0x40 + (0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20])] < msg.data.length - (0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20]) - 0x1f);
                                            require(msg.data[0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20] + msg.data[0x40 + (0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20])]] <= 0xffffffffffffffff);
                                            require(0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20] + msg.data[0x40 + (0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20])] + 0x20 <= msg.data.length - msg.data[0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20] + msg.data[0x40 + (0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20])]]);
                                        } else {
                                            require(var_h > 0, "Call reverted without reason");
                                        }
                                    }
                                }
                            }
                        }
                    } else {
                        if (0x01 <= 0x03 && 0x03 <= 0x03) {
                            if (0x02 <= 0x03 && 0x03 <= 0x03) {
                                if (0x03 <= 0x03) {
                                    require(0x03 > 0x03, CustomError_d78bce0c());
                                }
                                revert CustomError_fce698f7();
                            }
                            revert CustomError_f645eedf();
                        }
                    }
                }
            }
        } else {
            if (0 < msg.data[0x04 + arg0]) {
                require(msg.data[0x04 + arg0 + 0x20] < msg.data.length - (0x04 + arg0 + 0x20) - 0x5f);
                require(0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20] + 0x20 - (0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20]) >= 0x20);
                require(msg.data[0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20]] == address(msg.data[0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20]]));
                if (0 < msg.data[0x04 + arg0]) {
                    require(msg.data[0x04 + arg0 + 0x20] < msg.data.length - (0x04 + arg0 + 0x20) - 0x5f);
                    if (0 < msg.data[0x04 + arg0]) {
                        require(msg.data[0x04 + arg0 + 0x20] < msg.data.length - (0x04 + arg0 + 0x20) - 0x5f);
                        require(msg.data[0x40 + (0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20])] < msg.data.length - (0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20]) - 0x1f);
                        require(msg.data[0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20] + msg.data[0x40 + (0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20])]] <= 0xffffffffffffffff);
                        require(0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20] + msg.data[0x40 + (0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20])] + 0x20 <= msg.data.length - msg.data[0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20] + msg.data[0x40 + (0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20])]]);
                    }
                }
            }
        }
    }
}
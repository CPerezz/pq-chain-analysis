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
    bytes public constant unresolved_29496b55 = 0000000000000000000000009f318458ae4973a8eb189c482b0447a2d6ae6492000000000000000000000000862304f5d061828b8bbfa293a686ae57a9e7597b000000000000000000000000ebc0bce785039c599ae0c052bb318c8987ae3434000000000000000000000000d4459b3ff15762cb051b76da7f9b9cd07a4700c00000000000000000000000001535788c45ec6e805a9b256b905299f5d60fdeca;
    uint256 public constant unresolved_8da5cb5b = 1365474491266344363090443765562068249741316744528;
    uint256 public constant whitelistedCaller = 908833798073976821079590122085714513560825914514;
    
    error CustomError_00000000();
    
    /// @custom:selector    0x10a890af
    /// @custom:signature   Unresolved_10a890af(uint256 arg0, uint256 arg1, uint256 arg2) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    function Unresolved_10a890af(uint256 arg0, uint256 arg1, uint256 arg2) public payable {
        require(msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc >= 0x20);
        require(arg0 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg0] <= 0xffffffffffffffff);
        require(!(msg.sender - 0xef2dfe6cb055fa0de1bd903db2b8b2cedbda6550), CustomError_30cd7471());
        require(!(msg.data[0x04 + arg0] % 0x48), CustomError_34bba28e());
        if (0 < msg.data[0x04 + arg0]) {
            bytes32 var_c = msg.data[0x04 + arg0 + 0x20 + 0x14] >> 0x60;
            (bool success, bytes memory ret0) = address(msg.data[0x04 + arg0 + 0x20] >> 0x60).Unresolved_a9059cbb(var_c); // call
            revert CustomError_fb7f5079();
        }
    }
    
    /// @custom:selector    0x1626ba7e
    /// @custom:signature   Unresolved_1626ba7e(uint256 arg0, uint256 arg1) public payable returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_1626ba7e(uint256 arg0, uint256 arg1) public payable returns (uint256) {
        require(msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc >= 0x40);
        require(arg1 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg1] <= 0xffffffffffffffff);
        if (msg.data[0x04 + arg1] <= 0xffffffffffffffff && !(var_c + ((msg.data[0x04 + arg1] + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) + 0x20 + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) > 0xffffffffffffffff | var_c + ((msg.data[0x04 + arg1] + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) + 0x20 + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < var_c)) {
            uint256 var_d = msg.data[0x04 + arg1];
            uint256 var_e = msg.data[0x04 + arg1 + 0x20:0x04 + arg1 + 0x20 + var_d];
            if (var_g > 0x7fffffffffffffffffffffffffffffff5d576e7357a4501ddfe92f46681b20a0) {
                require(0x03 >= 0x04, CustomError_d78bce0c());
            } else {
                require(memory[0x20]);
            }
        }
    }
    
    /// @custom:selector    0x1fbc9bad
    /// @custom:signature   Unresolved_1fbc9bad(uint256 arg0, address arg1, uint256 arg2, uint256 arg3, uint256 arg4, uint256 arg5, uint256 arg6, uint0 arg7, uint256 arg8, uint256 arg9, uint248 arg10, uint256 arg11, uint256 arg12, address arg13, uint256 arg14, uint256 arg15) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    /// @param              arg5 ["uint256", "bytes32", "int256"]
    /// @param              arg6 ["uint256", "bytes32", "int256"]
    /// @param              arg7 ["uint0", "bytes0", "int0"]
    /// @param              arg8 ["uint256", "bytes32", "int256"]
    /// @param              arg9 ["uint256", "bytes32", "int256"]
    /// @param              arg10 ["uint248", "bytes31", "int248"]
    /// @param              arg11 ["uint256", "bytes32", "int256"]
    /// @param              arg12 ["uint256", "bytes32", "int256"]
    /// @param              arg13 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg14 ["uint256", "bytes32", "int256"]
    /// @param              arg15 ["uint256", "bytes32", "int256"]
    function Unresolved_1fbc9bad(uint256 arg0, address arg1, uint256 arg2, uint256 arg3, uint256 arg4, uint256 arg5, uint256 arg6, uint0 arg7, uint256 arg8, uint256 arg9, uint248 arg10, uint256 arg11, uint256 arg12, address arg13, uint256 arg14, uint256 arg15) public payable {
        require(msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc >= 0x0200);
        require(0x0100 <= msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc);
        require(arg12 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg12] <= 0xffffffffffffffff);
        require(!(arg13 - arg13));
        require(msg.sender == 0x9f318458ae4973a8eb189c482b0447a2d6ae6492, CustomError_8c6e5d71());
        if (!arg13) {
            if (0x01 == (arg7 & 0x8000000000000000000000000000000000000000000000000000000000000000 | !(arg7 & 0x4000000000000000000000000000000000000000000000000000000000000000))) {
                (bool success, bytes memory ret0) = address(0x111111125421ca6dc452d289314280a0f8842a65).Unresolved_143e86a7(arg1); // staticcall
                require(!success, CustomError_9ab8f758());
            } else {
                (bool success, bytes memory ret0) = address(0x111111125421ca6dc452d289314280a0f8842a65).Unresolved_802b2ef1(arg1); // staticcall
                require(success);
                (bool success, bytes memory ret0) = address(0x111111125421ca6dc452d289314280a0f8842a65).Unresolved_c2a40753(arg1); // staticcall
                require(success);
                require(type(uint256).max != var_g, CustomError_9ab8f758());
                uint256 var_s = msg.data[0x04 + arg12];
                (bool success, bytes memory ret0) = address(0x111111125421ca6dc452d289314280a0f8842a65).Unresolved_f497df75(arg0); // call
                require(success);
                if (!success) {
                    if (0 - (0x7fffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff & arg10)) {
                        revert CustomError_a2ac2106();
                    } else {
                        revert CustomError_a38607ca();
                    }
                }
            }
        } else {
            (bool success, bytes memory ret0) = address(arg13).Unresolved_70a08231(address(this)); // staticcall
            require(success);
            if (0x01 == (arg7 & 0x8000000000000000000000000000000000000000000000000000000000000000 | !(arg7 & 0x4000000000000000000000000000000000000000000000000000000000000000))) {
                (bool success, bytes memory ret0) = address(0x111111125421ca6dc452d289314280a0f8842a65).Unresolved_143e86a7(arg1); // staticcall
                require(!success, CustomError_9ab8f758());
            } else {
                (bool success, bytes memory ret0) = address(0x111111125421ca6dc452d289314280a0f8842a65).Unresolved_802b2ef1(arg1); // staticcall
                require(success);
                (bool success, bytes memory ret0) = address(0x111111125421ca6dc452d289314280a0f8842a65).Unresolved_c2a40753(arg1); // staticcall
                require(success);
                require(type(uint256).max != var_g, CustomError_9ab8f758());
                uint256 var_s = msg.data[0x04 + arg12];
                (bool success, bytes memory ret0) = address(0x111111125421ca6dc452d289314280a0f8842a65).Unresolved_f497df75(arg0); // call
                require(success);
                if (success) {
                    if (!(var_e + 0x60 > 0xffffffffffffffff | var_e + 0x60 < var_e)) {
                        uint256 var_e = var_e + 0x60;
                        require(var_e + 0x60 - var_e < 0x60, CustomError_a2ac2106());
                    }
                } else {
                    require(!(0 - (0x7fffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff & arg10)), CustomError_a2ac2106());
                    require(!arg13, CustomError_a38607ca());
                }
            }
        }
    }
    
    /// @custom:selector    0x23a69e75
    /// @custom:signature   Unresolved_23a69e75(uint256 arg0, uint256 arg1, uint256 arg2, address arg3) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_23a69e75(uint256 arg0, uint256 arg1, uint256 arg2, address arg3) public payable {
        require(msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc >= 0x60);
        require(arg2 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg2] <= 0xffffffffffffffff);
        (bool success, bytes memory ret0) = address(msg.sender).Unresolved_0dfe1681(var_b); // staticcall
        require(success);
        (bool success, bytes memory ret0) = address(msg.sender).Unresolved_(memory[var_c + 0x04:var_c + 0x04 + 0x04]); // staticcall
        require(success);
        (bool success, bytes memory ret0) = address(msg.sender).Unresolved_(memory[var_c + 0x08:var_c + 0x08 + 0x04]); // staticcall
        require(success);
        require(!(address(keccak256(memory[var_c + 0x10:var_c + 0x10 + 0x55])) ^ msg.sender), CustomError_926a9554());
        if (!msg.data[0x04 + arg2]) {
            (bool success, bytes memory ret0) = address(var_i).Unresolved_a9059cbb(msg.sender); // call
            if (success) {
                require(ret0.length > 0x1f & 0x926a955400000000000000000000000000000000000000000000000000000000 == 0x01, CustomError_fb7f5079());
            } else {
                require(success, CustomError_fb7f5079());
            }
        } else {
            require(0x20 <= msg.data[0x04 + arg2]);
            if (0x02 > msg.data[0x04 + arg2 + 0x20] >> 0xfd && (0x02 > msg.data[0x04 + arg2 + 0x20] >> 0xfd && 0x02 > msg.data[0x04 + arg2 + 0x20] >> 0xfd)) {
                require(!((msg.data[0x04 + arg2 + 0x20] >> 0xfd) - 0x01), CustomError_464c2214());
                (bool success, bytes memory ret0) = address(address(msg.data[0x04 + arg2 + 0x20])).Unresolved_0902f1ac(msg.sender); // staticcall
                require(success);
                require(!(ret0.length + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffa0), CustomError_81f6fb3c());
                if (!(msg.data[0x04 + arg2] + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0)) {
                    (bool success, bytes memory ret0) = address(address(msg.data[0x04 + arg2 + 0x20])).Unresolved_00000000(var_k); // staticcall
                    require(success);
                    address var_b = address(msg.data[0x04 + arg2 + 0x20]);
                    (bool success, bytes memory ret0) = address(0x81f6fb3c00000000000000000000000000000000000000000000000000000000).Unresolved_a9059cbb(var_b); // call
                    require(success);
                    require(!ret0.length, CustomError_0f4d4bb0());
                    uint256 var_b = arg0 * !(msg.data[0x04 + arg2 + 0x20] >> 0xf7 & 0x01);
                    (bool success, bytes memory ret0) = address(address(msg.data[0x04 + arg2 + 0x20])).Unresolved_022c0d9f(var_b); // call
                    require(success);
                } else {
                    require(0x20 <= msg.data[0x04 + arg2] + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
                    require(msg.data[0x04 + arg2] + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 <= msg.data[0x04 + arg2] + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
                    if (msg.data[0x04 + arg2 + 0x20 + 0x20] >> 0xfd < 0x02 && (0x02 > msg.data[0x04 + arg2 + 0x20 + 0x20] >> 0xfd && 0x02 > msg.data[0x04 + arg2 + 0x20 + 0x20] >> 0xfd)) {
                        require(!((msg.data[0x04 + arg2 + 0x20 + 0x20] >> 0xfd) - 0x01), CustomError_464c2214());
                        (bool success, bytes memory ret0) = address(var_b).Unresolved_0902f1ac(var_b); // staticcall
                        require(success);
                        require(!(ret0.length + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffa0), CustomError_81f6fb3c());
                        if (!(msg.data[0x04 + arg2 + 0x20 + 0x20] >> 0xf7 & 0x01)) {
                            require(0x20 <= 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 + (msg.data[0x04 + arg2] + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0));
                            require(0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 + (msg.data[0x04 + arg2] + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) <= 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 + (msg.data[0x04 + arg2] + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0));
                        } else {
                            if (!(0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 + (msg.data[0x04 + arg2] + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0))) {
                                (bool success, bytes memory ret0) = address(var_b).Unresolved_00000000(var_k); // staticcall
                                if (success) {
                                    address var_b = address(msg.data[0x04 + arg2 + 0x20 + 0x20]);
                                    (bool success, bytes memory ret0) = address(0x4e487b7100000000000000000000000000000000000000000000000000000000).Unresolved_a9059cbb(var_b); // call
                                    if (success) {
                                        require(!ret0.length, CustomError_0f4d4bb0());
                                        uint256 var_b = (var_l * arg0 * 0x03e8 / ((var_m - arg0) * uint32(msg.data[0x04 + arg2 + 0x20] >> 0xa0)) + 0x01) * !(msg.data[0x04 + arg2 + 0x20 + 0x20] >> 0xf7 & 0x01);
                                        (bool success, bytes memory ret0) = address(var_b).Unresolved_022c0d9f(var_b); // call
                                    }
                                }
                                revert();
                            } else {
                                require(0x20 <= 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 + (msg.data[0x04 + arg2] + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0));
                                require(0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 + (msg.data[0x04 + arg2] + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) <= 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 + (msg.data[0x04 + arg2] + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0));
                                if (msg.data[0x20 + (0x04 + arg2 + 0x20 + 0x20)] >> 0xfd < 0x02 && 0x02 > msg.data[0x20 + (0x04 + arg2 + 0x20 + 0x20)] >> 0xfd) {
                                    if (msg.data[0x20 + (0x04 + arg2 + 0x20 + 0x20)] >> 0xfd) {
                                        if (0x02 > msg.data[0x20 + (0x04 + arg2 + 0x20 + 0x20)] >> 0xfd) {
                                            require(!((msg.data[0x20 + (0x04 + arg2 + 0x20 + 0x20)] >> 0xfd) - 0x01), CustomError_464c2214());
                                            if (0 == ((msg.data[0x20 + (0x04 + arg2 + 0x20 + 0x20)] >> 0xf8 & 0x01) == 0x01)) {
                                                if (!uint32(msg.data[0x20 + (0x04 + arg2 + 0x20 + 0x20)] >> 0xa0)) {
                                                    (bool success, bytes memory ret0) = address(address(msg.data[0x20 + (0x04 + arg2 + 0x20 + 0x20)])).Unresolved_0902f1ac(var_b); // staticcall
                                                    require(success);
                                                    require(!(ret0.length + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffa0), CustomError_81f6fb3c());
                                                    if (!(msg.data[0x20 + (0x04 + arg2 + 0x20 + 0x20)] >> 0xf7 & 0x01)) {
                                                        (bool success, bytes memory ret0) = address(address(msg.data[0x20 + (0x04 + arg2 + 0x20 + 0x20)])).Unresolved_00000000(var_k); // staticcall
                                                        require(success);
                                                        address var_b = address(msg.data[0x20 + (0x04 + arg2 + 0x20 + 0x20)]);
                                                        (bool success, bytes memory ret0) = address(0x81f6fb3c00000000000000000000000000000000000000000000000000000000).Unresolved_a9059cbb(var_b); // call
                                                    } else {
                                                        (bool success, bytes memory ret0) = address(address(msg.data[0x20 + (0x04 + arg2 + 0x20 + 0x20)])).Unresolved_00000000(var_k); // staticcall
                                                        require(success);
                                                        address var_b = address(msg.data[0x20 + (0x04 + arg2 + 0x20 + 0x20)]);
                                                        (bool success, bytes memory ret0) = address(0x0f4d4bb000000000000000000000000000000000000000000000000000000000).Unresolved_a9059cbb(var_b); // call
                                                    }
                                                    require(!success, CustomError_0f4d4bb0());
                                                } else {
                                                    (bool success, bytes memory ret0) = address(address(msg.data[0x20 + (0x04 + arg2 + 0x20 + 0x20)])).Unresolved_0902f1ac(var_b); // staticcall
                                                    require(success);
                                                    require(!(ret0.length + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffa0), CustomError_81f6fb3c());
                                                    if (!(msg.data[0x20 + (0x04 + arg2 + 0x20 + 0x20)] >> 0xf7 & 0x01)) {
                                                        (bool success, bytes memory ret0) = address(address(msg.data[0x20 + (0x04 + arg2 + 0x20 + 0x20)])).Unresolved_00000000(var_k); // staticcall
                                                        require(success);
                                                        address var_b = address(msg.data[0x20 + (0x04 + arg2 + 0x20 + 0x20)]);
                                                        (bool success, bytes memory ret0) = address(0x81f6fb3c00000000000000000000000000000000000000000000000000000000).Unresolved_a9059cbb(var_b); // call
                                                        require(!success, CustomError_0f4d4bb0());
                                                    } else {
                                                        (bool success, bytes memory ret0) = address(address(msg.data[0x20 + (0x04 + arg2 + 0x20 + 0x20)])).Unresolved_00000000(var_k); // staticcall
                                                        if (success) {
                                                            address var_b = address(msg.data[0x20 + (0x04 + arg2 + 0x20 + 0x20)]);
                                                            uint256 var_h = var_l * (var_l * arg0 * 0x03e8 / ((var_m - arg0) * uint32(msg.data[0x04 + arg2 + 0x20] >> 0xa0)) + 0x01) * 0x03e8 / ((var_m - (var_l * arg0 * 0x03e8 / ((var_m - arg0) * uint32(msg.data[0x04 + arg2 + 0x20] >> 0xa0)) + 0x01)) * uint32(msg.data[0x04 + arg2 + 0x20 + 0x20] >> 0xa0)) + 0x01;
                                                            (bool success, bytes memory ret0) = address(0x0f4d4bb000000000000000000000000000000000000000000000000000000000).Unresolved_a9059cbb(var_b); // call
                                                            if (success) {
                                                                require(!ret0.length, CustomError_0f4d4bb0());
                                                                uint256 var_b = var_h * uint32(msg.data[0x20 + (0x04 + arg2 + 0x20 + 0x20)] >> 0xa0) * var_m / (var_l * 0x03e8 + var_h * uint32(msg.data[0x20 + (0x04 + arg2 + 0x20 + 0x20)] >> 0xa0)) * !(msg.data[0x20 + (0x04 + arg2 + 0x20 + 0x20)] >> 0xf7 & 0x01);
                                                                address var_n = address(msg.data[0x04 + arg2 + 0x20 + 0x20]);
                                                                (bool success, bytes memory ret0) = address(address(msg.data[0x20 + (0x04 + arg2 + 0x20 + 0x20)])).Unresolved_022c0d9f(var_b); // call
                                                            }
                                                        }
                                                        revert();
                                                    }
                                                }
                                            } else {
                                                (bool success, bytes memory ret0) = address(address(msg.data[0x20 + (0x04 + arg2 + 0x20 + 0x20)])).Unresolved_0902f1ac(var_b); // staticcall
                                                require(success);
                                                require(!(ret0.length + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffa0), CustomError_81f6fb3c());
                                            }
                                        }
                                    } else {
                                        address var_b = var_n;
                                        if (0x01 == (msg.data[0x20 + (0x04 + arg2 + 0x20 + 0x20)] >> 0xf7 & 0x01)) {
                                            (bool success, bytes memory ret0) = address(address(msg.data[0x20 + (0x04 + arg2 + 0x20 + 0x20)])).Unresolved_128acb08(var_b); // call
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
    
    /// @custom:selector    0x546ba87d
    /// @custom:signature   Unresolved_546ba87d(uint256 arg0, address arg1, uint256 arg2, uint256 arg3, uint256 arg4, uint256 arg5, uint256 arg6, uint0 arg7, uint256 arg8, uint248 arg9, uint256 arg10, uint256 arg11, address arg12, uint256 arg13, uint256 arg14) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    /// @param              arg5 ["uint256", "bytes32", "int256"]
    /// @param              arg6 ["uint256", "bytes32", "int256"]
    /// @param              arg7 ["uint0", "bytes0", "int0"]
    /// @param              arg8 ["uint256", "bytes32", "int256"]
    /// @param              arg9 ["uint248", "bytes31", "int248"]
    /// @param              arg10 ["uint256", "bytes32", "int256"]
    /// @param              arg11 ["uint256", "bytes32", "int256"]
    /// @param              arg12 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg13 ["uint256", "bytes32", "int256"]
    /// @param              arg14 ["uint256", "bytes32", "int256"]
    function Unresolved_546ba87d(uint256 arg0, address arg1, uint256 arg2, uint256 arg3, uint256 arg4, uint256 arg5, uint256 arg6, uint0 arg7, uint256 arg8, uint248 arg9, uint256 arg10, uint256 arg11, address arg12, uint256 arg13, uint256 arg14) public payable {
        require(msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc >= 0x01e0);
        require(0x0100 <= msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc);
        require(arg8 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg8] <= 0xffffffffffffffff);
        require(arg11 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg11] <= 0xffffffffffffffff);
        require(!(arg12 - arg12));
        require(msg.sender == 0x9f318458ae4973a8eb189c482b0447a2d6ae6492, CustomError_8c6e5d71());
        if (!arg12) {
            if (0x01 == (arg7 & 0x8000000000000000000000000000000000000000000000000000000000000000 | !(arg7 & 0x4000000000000000000000000000000000000000000000000000000000000000))) {
                (bool success, bytes memory ret0) = address(0x111111125421ca6dc452d289314280a0f8842a65).Unresolved_143e86a7(arg1); // staticcall
                require(!success, CustomError_9ab8f758());
            } else {
                (bool success, bytes memory ret0) = address(0x111111125421ca6dc452d289314280a0f8842a65).Unresolved_802b2ef1(arg1); // staticcall
                require(success);
                (bool success, bytes memory ret0) = address(0x111111125421ca6dc452d289314280a0f8842a65).Unresolved_c2a40753(arg1); // staticcall
                require(success);
                require(type(uint256).max != var_g, CustomError_9ab8f758());
                uint256 var_o = msg.data[0x04 + arg8];
                uint256 var_q = msg.data[0x04 + arg11];
                (bool success, bytes memory ret0) = address(0x111111125421ca6dc452d289314280a0f8842a65).Unresolved_56a75868(arg0); // call
                require(success);
                if (!success) {
                    if (0 - (0x7fffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff & arg9)) {
                        revert CustomError_a2ac2106();
                    } else {
                        revert CustomError_a38607ca();
                    }
                }
            }
        } else {
            (bool success, bytes memory ret0) = address(arg12).Unresolved_70a08231(address(this)); // staticcall
            require(success);
            if (0x01 == (arg7 & 0x8000000000000000000000000000000000000000000000000000000000000000 | !(arg7 & 0x4000000000000000000000000000000000000000000000000000000000000000))) {
                (bool success, bytes memory ret0) = address(0x111111125421ca6dc452d289314280a0f8842a65).Unresolved_143e86a7(arg1); // staticcall
                require(!success, CustomError_9ab8f758());
            } else {
                (bool success, bytes memory ret0) = address(0x111111125421ca6dc452d289314280a0f8842a65).Unresolved_802b2ef1(arg1); // staticcall
                require(success);
                (bool success, bytes memory ret0) = address(0x111111125421ca6dc452d289314280a0f8842a65).Unresolved_c2a40753(arg1); // staticcall
                require(success);
                require(type(uint256).max != var_g, CustomError_9ab8f758());
                uint256 var_o = msg.data[0x04 + arg8];
                uint256 var_q = msg.data[0x04 + arg11];
                (bool success, bytes memory ret0) = address(0x111111125421ca6dc452d289314280a0f8842a65).Unresolved_56a75868(arg0); // call
                require(success);
                if (success) {
                    if (!(var_e + 0x60 > 0xffffffffffffffff | var_e + 0x60 < var_e)) {
                        uint256 var_e = var_e + 0x60;
                        require(var_e + 0x60 - var_e < 0x60, CustomError_a2ac2106());
                    }
                } else {
                    require(!(0 - (0x7fffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff & arg9)), CustomError_a2ac2106());
                    require(!arg12, CustomError_a38607ca());
                }
            }
        }
    }
    
    /// @custom:selector    0x7aa72039
    /// @custom:signature   Unresolved_7aa72039(uint256 arg0, address arg1, uint256 arg2, uint256 arg3, uint256 arg4, uint256 arg5, uint256 arg6, uint0 arg7, uint256 arg8, uint248 arg9, uint256 arg10, uint256 arg11) public payable returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    /// @param              arg5 ["uint256", "bytes32", "int256"]
    /// @param              arg6 ["uint256", "bytes32", "int256"]
    /// @param              arg7 ["uint0", "bytes0", "int0"]
    /// @param              arg8 ["uint256", "bytes32", "int256"]
    /// @param              arg9 ["uint248", "bytes31", "int248"]
    /// @param              arg10 ["uint256", "bytes32", "int256"]
    /// @param              arg11 ["uint256", "bytes32", "int256"]
    function Unresolved_7aa72039(uint256 arg0, address arg1, uint256 arg2, uint256 arg3, uint256 arg4, uint256 arg5, uint256 arg6, uint0 arg7, uint256 arg8, uint248 arg9, uint256 arg10, uint256 arg11) public payable returns (uint256) {
        require(msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc >= 0x0180);
        require(0x0100 <= msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc);
        require(arg8 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg8] <= 0xffffffffffffffff);
        require(arg11 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg11] <= 0xffffffffffffffff);
        require(msg.sender == 0x9f318458ae4973a8eb189c482b0447a2d6ae6492, CustomError_8c6e5d71());
        if (0x01 == (arg7 & 0x8000000000000000000000000000000000000000000000000000000000000000 | !(arg7 & 0x4000000000000000000000000000000000000000000000000000000000000000))) {
            (bool success, bytes memory ret0) = address(0x111111125421ca6dc452d289314280a0f8842a65).Unresolved_143e86a7(arg1); // staticcall
            require(!success, CustomError_9ab8f758());
        } else {
            (bool success, bytes memory ret0) = address(0x111111125421ca6dc452d289314280a0f8842a65).Unresolved_802b2ef1(arg1); // staticcall
            require(success);
            (bool success, bytes memory ret0) = address(0x111111125421ca6dc452d289314280a0f8842a65).Unresolved_c2a40753(arg1); // staticcall
            require(success);
            require(type(uint256).max != var_g, CustomError_9ab8f758());
            uint256 var_o = msg.data[0x04 + arg8];
            uint256 var_q = msg.data[0x04 + arg11];
            (bool success, bytes memory ret0) = address(0x111111125421ca6dc452d289314280a0f8842a65).Unresolved_56a75868(arg0); // call
            require(success);
            if (success) {
                if (!(var_e + 0x60 > 0xffffffffffffffff | var_e + 0x60 < var_e)) {
                    uint256 var_e = var_e + 0x60;
                    require(var_e + 0x60 - var_e >= 0x60);
                    require(!(var_g - (0x7fffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff & arg9)), CustomError_a2ac2106());
                    return ;
                }
            } else {
                require(!(0 - (0x7fffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff & arg9)), CustomError_a2ac2106());
                return ;
            }
        }
    }
    
    /// @custom:selector    0xadf38ba1
    /// @custom:signature   Unresolved_adf38ba1(uint256 arg0, uint256 arg1, address arg2, uint256 arg3) public pure
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg8 ["uint256", "bytes32", "int256"]
    /// @param              arg10 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg14 ["uint256", "bytes32", "int256"]
    function Unresolved_adf38ba1(uint256 arg0, uint256 arg1, address arg2, uint256 arg3) public pure {
        require(msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc >= 0x01e0);
        require(0x0100 <= msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc);
        require(arg8 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg8] <= 0xffffffffffffffff);
        require(!(arg10 - arg10));
        require(arg14 > 0xffffffffffffffff);
    }
    
    /// @custom:selector    0xc1041818
    /// @custom:signature   Unresolved_c1041818(uint256 arg0, uint256 arg1, uint256 arg2) public payable returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    function Unresolved_c1041818(uint256 arg0, uint256 arg1, uint256 arg2) public payable returns (uint256) {
        require(msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc >= 0x20);
        require(arg0 <= 0xffffffffffffffff);
        require(arg0 + 0x23 < msg.data.length);
        require(msg.data[0x04 + arg0] <= 0xffffffffffffffff);
        require(arg0 + (msg.data[0x04 + arg0] << 0x05) + 0x24 <= msg.data.length);
        require(!(msg.sender - 0xef2dfe6cb055fa0de1bd903db2b8b2cedbda6550), CustomError_30cd7471());
        if (0 >= msg.data[0x04 + arg0]) {
            return ;
        } else {
            if (msg.data[arg0 + 0x24] < msg.data.length - (arg0 + 0x24) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe1 && (msg.data[arg0 + 0x24 + msg.data[arg0 + 0x24]] <= 0xffffffffffffffff && arg0 + 0x24 + msg.data[arg0 + 0x24] + 0x20 <= msg.data.length - msg.data[arg0 + 0x24 + msg.data[arg0 + 0x24]])) {
                payable(address(msg.data[arg0 + 0x24 + msg.data[arg0 + 0x24] + 0x20] >> 0x60)).transfer(0);
            }
            revert();
        }
    }
    
    /// @custom:selector    0xd9caed12
    /// @custom:signature   Unresolved_d9caed12(address arg0, address arg1, uint256 arg2) public payable returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    function Unresolved_d9caed12(address arg0, address arg1, uint256 arg2) public payable returns (uint256) {
        require(msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc >= 0x60);
        require(!(arg0 - arg0));
        require(!(arg1 - arg1));
        require(!(msg.sender - 0xef2dfe6cb055fa0de1bd903db2b8b2cedbda6550), CustomError_30cd7471());
        (bool success, bytes memory ret0) = address(arg0).Unresolved_a9059cbb(arg1); // call
        if (!(0x30cd747100000000000000000000000000000000000000000000000000000000 == 0x01 & ret0.length > 0x1f) & success) {
            require(!(ret0.length | !arg0.code.length), "TRANSFER_FAILED");
        } else {
            require(success, "TRANSFER_FAILED");
        }
        return ;
    }
    
    /// @custom:selector    0xda64f0f7
    /// @custom:signature   Unresolved_da64f0f7(uint256 arg0, address arg1, uint256 arg2, uint256 arg3, uint256 arg4, uint256 arg5, uint256 arg6, uint0 arg7, uint256 arg8, uint256 arg9, uint248 arg10, uint256 arg11, uint256 arg12, address arg13, uint256 arg14, uint256 arg15, address arg16) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    /// @param              arg5 ["uint256", "bytes32", "int256"]
    /// @param              arg6 ["uint256", "bytes32", "int256"]
    /// @param              arg7 ["uint0", "bytes0", "int0"]
    /// @param              arg8 ["uint256", "bytes32", "int256"]
    /// @param              arg9 ["uint256", "bytes32", "int256"]
    /// @param              arg10 ["uint248", "bytes31", "int248"]
    /// @param              arg11 ["uint256", "bytes32", "int256"]
    /// @param              arg12 ["uint256", "bytes32", "int256"]
    /// @param              arg13 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg14 ["uint256", "bytes32", "int256"]
    /// @param              arg15 ["uint256", "bytes32", "int256"]
    /// @param              arg16 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_da64f0f7(uint256 arg0, address arg1, uint256 arg2, uint256 arg3, uint256 arg4, uint256 arg5, uint256 arg6, uint0 arg7, uint256 arg8, uint256 arg9, uint248 arg10, uint256 arg11, uint256 arg12, address arg13, uint256 arg14, uint256 arg15, address arg16) public payable {
        require(msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc >= 0x0220);
        require(0x0100 <= msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc);
        require(arg12 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg12] <= 0xffffffffffffffff);
        require(!(arg13 - arg13));
        require(!(arg16 - arg16));
        require(msg.sender == 0x9f318458ae4973a8eb189c482b0447a2d6ae6492, CustomError_8c6e5d71());
        if (!arg13) {
            if (0x01 == (arg7 & 0x8000000000000000000000000000000000000000000000000000000000000000 | !(arg7 & 0x4000000000000000000000000000000000000000000000000000000000000000))) {
                (bool success, bytes memory ret0) = address(0x111111125421ca6dc452d289314280a0f8842a65).Unresolved_143e86a7(arg1); // staticcall
                require(!success, CustomError_9ab8f758());
            } else {
                (bool success, bytes memory ret0) = address(0x111111125421ca6dc452d289314280a0f8842a65).Unresolved_802b2ef1(arg1); // staticcall
                require(success);
                (bool success, bytes memory ret0) = address(0x111111125421ca6dc452d289314280a0f8842a65).Unresolved_c2a40753(arg1); // staticcall
                require(success);
                require(type(uint256).max != var_g, CustomError_9ab8f758());
                uint256 var_s = msg.data[0x04 + arg12];
                (bool success, bytes memory ret0) = address(0x111111125421ca6dc452d289314280a0f8842a65).Unresolved_f497df75(arg0); // call
                require(success);
                if (!success) {
                    require(!(0 - (0x7fffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff & arg10)), CustomError_a2ac2106());
                    payable(address(arg16)).transfer(msg.value);
                    if (!success) {
                        revert CustomError_35001860();
                    } else {
                        revert CustomError_a38607ca();
                    }
                }
            }
        } else {
            (bool success, bytes memory ret0) = address(arg13).Unresolved_70a08231(address(this)); // staticcall
            require(success);
            if (0x01 == (arg7 & 0x8000000000000000000000000000000000000000000000000000000000000000 | !(arg7 & 0x4000000000000000000000000000000000000000000000000000000000000000))) {
                (bool success, bytes memory ret0) = address(0x111111125421ca6dc452d289314280a0f8842a65).Unresolved_143e86a7(arg1); // staticcall
                require(!success, CustomError_9ab8f758());
            } else {
                (bool success, bytes memory ret0) = address(0x111111125421ca6dc452d289314280a0f8842a65).Unresolved_802b2ef1(arg1); // staticcall
                require(success);
                (bool success, bytes memory ret0) = address(0x111111125421ca6dc452d289314280a0f8842a65).Unresolved_c2a40753(arg1); // staticcall
                require(success);
                require(type(uint256).max != var_g, CustomError_9ab8f758());
                uint256 var_s = msg.data[0x04 + arg12];
                (bool success, bytes memory ret0) = address(0x111111125421ca6dc452d289314280a0f8842a65).Unresolved_f497df75(arg0); // call
                require(success);
                if (success) {
                    if (!(var_e + 0x60 > 0xffffffffffffffff | var_e + 0x60 < var_e)) {
                        uint256 var_e = var_e + 0x60;
                        require(var_e + 0x60 - var_e < 0x60, CustomError_a2ac2106());
                    }
                } else {
                    require(!(0 - (0x7fffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff & arg10)), CustomError_a2ac2106());
                    payable(address(arg16)).transfer(msg.value);
                    require(success, CustomError_35001860());
                    require(!arg13, CustomError_a38607ca());
                }
            }
        }
    }
    
    /// @custom:selector    0xf7ba87d9
    /// @custom:signature   Unresolved_f7ba87d9(uint256 arg0, address arg1, uint256 arg2, uint256 arg3, uint256 arg4, uint256 arg5, uint256 arg6, uint0 arg7, uint256 arg8, uint248 arg9, uint256 arg10, uint256 arg11, address arg12, uint256 arg13, uint256 arg14, address arg15) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    /// @param              arg5 ["uint256", "bytes32", "int256"]
    /// @param              arg6 ["uint256", "bytes32", "int256"]
    /// @param              arg7 ["uint0", "bytes0", "int0"]
    /// @param              arg8 ["uint256", "bytes32", "int256"]
    /// @param              arg9 ["uint248", "bytes31", "int248"]
    /// @param              arg10 ["uint256", "bytes32", "int256"]
    /// @param              arg11 ["uint256", "bytes32", "int256"]
    /// @param              arg12 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg13 ["uint256", "bytes32", "int256"]
    /// @param              arg14 ["uint256", "bytes32", "int256"]
    /// @param              arg15 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_f7ba87d9(uint256 arg0, address arg1, uint256 arg2, uint256 arg3, uint256 arg4, uint256 arg5, uint256 arg6, uint0 arg7, uint256 arg8, uint248 arg9, uint256 arg10, uint256 arg11, address arg12, uint256 arg13, uint256 arg14, address arg15) public payable {
        require(msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc >= 0x0200);
        require(0x0100 <= msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc);
        require(arg8 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg8] <= 0xffffffffffffffff);
        require(arg11 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg11] <= 0xffffffffffffffff);
        require(!(arg12 - arg12));
        require(!(arg15 - arg15));
        require(msg.sender == 0x9f318458ae4973a8eb189c482b0447a2d6ae6492, CustomError_8c6e5d71());
        if (!arg12) {
            if (0x01 == (arg7 & 0x8000000000000000000000000000000000000000000000000000000000000000 | !(arg7 & 0x4000000000000000000000000000000000000000000000000000000000000000))) {
                (bool success, bytes memory ret0) = address(0x111111125421ca6dc452d289314280a0f8842a65).Unresolved_143e86a7(arg1); // staticcall
                require(!success, CustomError_9ab8f758());
            } else {
                (bool success, bytes memory ret0) = address(0x111111125421ca6dc452d289314280a0f8842a65).Unresolved_802b2ef1(arg1); // staticcall
                require(success);
                (bool success, bytes memory ret0) = address(0x111111125421ca6dc452d289314280a0f8842a65).Unresolved_c2a40753(arg1); // staticcall
                require(success);
                require(type(uint256).max != var_g, CustomError_9ab8f758());
                uint256 var_o = msg.data[0x04 + arg8];
                uint256 var_q = msg.data[0x04 + arg11];
                (bool success, bytes memory ret0) = address(0x111111125421ca6dc452d289314280a0f8842a65).Unresolved_56a75868(arg0); // call
                require(success);
                if (!success) {
                    require(!(0 - (0x7fffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff & arg9)), CustomError_a2ac2106());
                    payable(address(arg15)).transfer(msg.value);
                    if (!success) {
                        revert CustomError_35001860();
                    } else {
                        revert CustomError_a38607ca();
                    }
                }
            }
        } else {
            (bool success, bytes memory ret0) = address(arg12).Unresolved_70a08231(address(this)); // staticcall
            require(success);
            if (0x01 == (arg7 & 0x8000000000000000000000000000000000000000000000000000000000000000 | !(arg7 & 0x4000000000000000000000000000000000000000000000000000000000000000))) {
                (bool success, bytes memory ret0) = address(0x111111125421ca6dc452d289314280a0f8842a65).Unresolved_143e86a7(arg1); // staticcall
                require(!success, CustomError_9ab8f758());
            } else {
                (bool success, bytes memory ret0) = address(0x111111125421ca6dc452d289314280a0f8842a65).Unresolved_802b2ef1(arg1); // staticcall
                require(success);
                (bool success, bytes memory ret0) = address(0x111111125421ca6dc452d289314280a0f8842a65).Unresolved_c2a40753(arg1); // staticcall
                require(success);
                require(type(uint256).max != var_g, CustomError_9ab8f758());
                uint256 var_o = msg.data[0x04 + arg8];
                uint256 var_q = msg.data[0x04 + arg11];
                (bool success, bytes memory ret0) = address(0x111111125421ca6dc452d289314280a0f8842a65).Unresolved_56a75868(arg0); // call
                require(success);
                if (success) {
                    if (!(var_e + 0x60 > 0xffffffffffffffff | var_e + 0x60 < var_e)) {
                        uint256 var_e = var_e + 0x60;
                        require(var_e + 0x60 - var_e < 0x60, CustomError_a2ac2106());
                    }
                } else {
                    require(!(0 - (0x7fffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff & arg9)), CustomError_a2ac2106());
                    payable(address(arg15)).transfer(msg.value);
                    require(success, CustomError_35001860());
                    require(!arg12, CustomError_a38607ca());
                }
            }
        }
    }
    
    /// @custom:selector    0xfa461e33
    /// @custom:signature   Unresolved_fa461e33(uint256 arg0, uint256 arg1, uint256 arg2, address arg3) public payable returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_fa461e33(uint256 arg0, uint256 arg1, uint256 arg2, address arg3) public payable returns (uint256) {
        require(msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc >= 0x60);
        require(arg2 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg2] <= 0xffffffffffffffff);
        (bool success, bytes memory ret0) = address(msg.sender).Unresolved_0dfe1681(var_b); // staticcall
        require(success);
        (bool success, bytes memory ret0) = address(msg.sender).Unresolved_(memory[var_c + 0x04:var_c + 0x04 + 0x04]); // staticcall
        require(success);
        (bool success, bytes memory ret0) = address(msg.sender).Unresolved_(memory[var_c + 0x08:var_c + 0x08 + 0x04]); // staticcall
        require(success);
        require(!(address(keccak256(memory[var_c + 0x10:var_c + 0x10 + 0x55])) ^ msg.sender), CustomError_926a9554());
        if (!msg.data[0x04 + arg2]) {
            (bool success, bytes memory ret0) = address(var_i).Unresolved_a9059cbb(msg.sender); // call
            if (success) {
                require(ret0.length > 0x1f & 0x926a955400000000000000000000000000000000000000000000000000000000 == 0x01, CustomError_fb7f5079());
            } else {
                require(success, CustomError_fb7f5079());
            }
            return ;
        } else {
            require(0x20 <= msg.data[0x04 + arg2]);
            if (0x02 > msg.data[0x04 + arg2 + 0x20] >> 0xfd && (0x02 > msg.data[0x04 + arg2 + 0x20] >> 0xfd && 0x02 > msg.data[0x04 + arg2 + 0x20] >> 0xfd)) {
                require(!((msg.data[0x04 + arg2 + 0x20] >> 0xfd) - 0x01), CustomError_464c2214());
                (bool success, bytes memory ret0) = address(address(msg.data[0x04 + arg2 + 0x20])).Unresolved_0902f1ac(msg.sender); // staticcall
                require(success);
                require(!(ret0.length + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffa0), CustomError_81f6fb3c());
                if (!(msg.data[0x04 + arg2] + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0)) {
                    (bool success, bytes memory ret0) = address(address(msg.data[0x04 + arg2 + 0x20])).Unresolved_00000000(var_k); // staticcall
                    require(success);
                    address var_b = address(msg.data[0x04 + arg2 + 0x20]);
                    (bool success, bytes memory ret0) = address(0x81f6fb3c00000000000000000000000000000000000000000000000000000000).Unresolved_a9059cbb(var_b); // call
                    require(success);
                    require(!ret0.length, CustomError_0f4d4bb0());
                    uint256 var_b = arg0 * !(msg.data[0x04 + arg2 + 0x20] >> 0xf7 & 0x01);
                    (bool success, bytes memory ret0) = address(address(msg.data[0x04 + arg2 + 0x20])).Unresolved_022c0d9f(var_b); // call
                    require(success);
                    return ;
                } else {
                    require(0x20 <= msg.data[0x04 + arg2] + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
                    require(msg.data[0x04 + arg2] + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 <= msg.data[0x04 + arg2] + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
                    if (msg.data[0x04 + arg2 + 0x20 + 0x20] >> 0xfd < 0x02 && (0x02 > msg.data[0x04 + arg2 + 0x20 + 0x20] >> 0xfd && 0x02 > msg.data[0x04 + arg2 + 0x20 + 0x20] >> 0xfd)) {
                        require(!((msg.data[0x04 + arg2 + 0x20 + 0x20] >> 0xfd) - 0x01), CustomError_464c2214());
                        (bool success, bytes memory ret0) = address(var_b).Unresolved_0902f1ac(var_b); // staticcall
                        require(success);
                        require(!(ret0.length + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffa0), CustomError_81f6fb3c());
                        if (!(msg.data[0x04 + arg2 + 0x20 + 0x20] >> 0xf7 & 0x01)) {
                            require(0x20 <= 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 + (msg.data[0x04 + arg2] + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0));
                            require(0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 + (msg.data[0x04 + arg2] + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) <= 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 + (msg.data[0x04 + arg2] + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0));
                        } else {
                            if (!(0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 + (msg.data[0x04 + arg2] + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0))) {
                                (bool success, bytes memory ret0) = address(var_b).Unresolved_00000000(var_k); // staticcall
                                if (success) {
                                    address var_b = address(msg.data[0x04 + arg2 + 0x20 + 0x20]);
                                    (bool success, bytes memory ret0) = address(0x4e487b7100000000000000000000000000000000000000000000000000000000).Unresolved_a9059cbb(var_b); // call
                                    if (success) {
                                        require(!ret0.length, CustomError_0f4d4bb0());
                                        uint256 var_b = (var_l * arg0 * 0x03e8 / ((var_m - arg0) * uint32(msg.data[0x04 + arg2 + 0x20] >> 0xa0)) + 0x01) * !(msg.data[0x04 + arg2 + 0x20 + 0x20] >> 0xf7 & 0x01);
                                        (bool success, bytes memory ret0) = address(var_b).Unresolved_022c0d9f(var_b); // call
                                    }
                                }
                                revert();
                            } else {
                                require(0x20 <= 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 + (msg.data[0x04 + arg2] + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0));
                                require(0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 + (msg.data[0x04 + arg2] + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) <= 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 + (msg.data[0x04 + arg2] + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0));
                                if (msg.data[0x20 + (0x04 + arg2 + 0x20 + 0x20)] >> 0xfd < 0x02 && 0x02 > msg.data[0x20 + (0x04 + arg2 + 0x20 + 0x20)] >> 0xfd) {
                                    if (msg.data[0x20 + (0x04 + arg2 + 0x20 + 0x20)] >> 0xfd) {
                                        if (0x02 > msg.data[0x20 + (0x04 + arg2 + 0x20 + 0x20)] >> 0xfd) {
                                            require(!((msg.data[0x20 + (0x04 + arg2 + 0x20 + 0x20)] >> 0xfd) - 0x01), CustomError_464c2214());
                                            if (0 == ((msg.data[0x20 + (0x04 + arg2 + 0x20 + 0x20)] >> 0xf8 & 0x01) == 0x01)) {
                                                if (!uint32(msg.data[0x20 + (0x04 + arg2 + 0x20 + 0x20)] >> 0xa0)) {
                                                    (bool success, bytes memory ret0) = address(address(msg.data[0x20 + (0x04 + arg2 + 0x20 + 0x20)])).Unresolved_0902f1ac(var_b); // staticcall
                                                    require(success);
                                                    require(!(ret0.length + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffa0), CustomError_81f6fb3c());
                                                    if (!(msg.data[0x20 + (0x04 + arg2 + 0x20 + 0x20)] >> 0xf7 & 0x01)) {
                                                        (bool success, bytes memory ret0) = address(address(msg.data[0x20 + (0x04 + arg2 + 0x20 + 0x20)])).Unresolved_00000000(var_k); // staticcall
                                                        require(success);
                                                        address var_b = address(msg.data[0x20 + (0x04 + arg2 + 0x20 + 0x20)]);
                                                        (bool success, bytes memory ret0) = address(0x81f6fb3c00000000000000000000000000000000000000000000000000000000).Unresolved_a9059cbb(var_b); // call
                                                    } else {
                                                        (bool success, bytes memory ret0) = address(address(msg.data[0x20 + (0x04 + arg2 + 0x20 + 0x20)])).Unresolved_00000000(var_k); // staticcall
                                                        require(success);
                                                        address var_b = address(msg.data[0x20 + (0x04 + arg2 + 0x20 + 0x20)]);
                                                        (bool success, bytes memory ret0) = address(0x0f4d4bb000000000000000000000000000000000000000000000000000000000).Unresolved_a9059cbb(var_b); // call
                                                    }
                                                    require(!success, CustomError_0f4d4bb0());
                                                } else {
                                                    (bool success, bytes memory ret0) = address(address(msg.data[0x20 + (0x04 + arg2 + 0x20 + 0x20)])).Unresolved_0902f1ac(var_b); // staticcall
                                                    require(success);
                                                    require(!(ret0.length + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffa0), CustomError_81f6fb3c());
                                                    if (!(msg.data[0x20 + (0x04 + arg2 + 0x20 + 0x20)] >> 0xf7 & 0x01)) {
                                                        (bool success, bytes memory ret0) = address(address(msg.data[0x20 + (0x04 + arg2 + 0x20 + 0x20)])).Unresolved_00000000(var_k); // staticcall
                                                        require(success);
                                                        address var_b = address(msg.data[0x20 + (0x04 + arg2 + 0x20 + 0x20)]);
                                                        (bool success, bytes memory ret0) = address(0x81f6fb3c00000000000000000000000000000000000000000000000000000000).Unresolved_a9059cbb(var_b); // call
                                                        require(!success, CustomError_0f4d4bb0());
                                                    } else {
                                                        (bool success, bytes memory ret0) = address(address(msg.data[0x20 + (0x04 + arg2 + 0x20 + 0x20)])).Unresolved_00000000(var_k); // staticcall
                                                        if (success) {
                                                            address var_b = address(msg.data[0x20 + (0x04 + arg2 + 0x20 + 0x20)]);
                                                            uint256 var_h = var_l * (var_l * arg0 * 0x03e8 / ((var_m - arg0) * uint32(msg.data[0x04 + arg2 + 0x20] >> 0xa0)) + 0x01) * 0x03e8 / ((var_m - (var_l * arg0 * 0x03e8 / ((var_m - arg0) * uint32(msg.data[0x04 + arg2 + 0x20] >> 0xa0)) + 0x01)) * uint32(msg.data[0x04 + arg2 + 0x20 + 0x20] >> 0xa0)) + 0x01;
                                                            (bool success, bytes memory ret0) = address(0x0f4d4bb000000000000000000000000000000000000000000000000000000000).Unresolved_a9059cbb(var_b); // call
                                                            if (success) {
                                                                require(!ret0.length, CustomError_0f4d4bb0());
                                                                uint256 var_b = var_h * uint32(msg.data[0x20 + (0x04 + arg2 + 0x20 + 0x20)] >> 0xa0) * var_m / (var_l * 0x03e8 + var_h * uint32(msg.data[0x20 + (0x04 + arg2 + 0x20 + 0x20)] >> 0xa0)) * !(msg.data[0x20 + (0x04 + arg2 + 0x20 + 0x20)] >> 0xf7 & 0x01);
                                                                address var_n = address(msg.data[0x04 + arg2 + 0x20 + 0x20]);
                                                                (bool success, bytes memory ret0) = address(address(msg.data[0x20 + (0x04 + arg2 + 0x20 + 0x20)])).Unresolved_022c0d9f(var_b); // call
                                                            }
                                                        }
                                                        revert();
                                                    }
                                                }
                                            } else {
                                                (bool success, bytes memory ret0) = address(address(msg.data[0x20 + (0x04 + arg2 + 0x20 + 0x20)])).Unresolved_0902f1ac(var_b); // staticcall
                                                require(success);
                                                require(!(ret0.length + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffa0), CustomError_81f6fb3c());
                                            }
                                        }
                                    } else {
                                        address var_b = var_n;
                                        if (0x01 == (msg.data[0x20 + (0x04 + arg2 + 0x20 + 0x20)] >> 0xf7 & 0x01)) {
                                            (bool success, bytes memory ret0) = address(address(msg.data[0x20 + (0x04 + arg2 + 0x20 + 0x20)])).Unresolved_128acb08(var_b); // call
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
    
    /// @custom:selector    0xfabc2caf
    /// @custom:signature   Unresolved_fabc2caf(uint256 arg0, address arg1, uint256 arg2, uint256 arg3, uint256 arg4, uint256 arg5, uint256 arg6, uint0 arg7, uint256 arg8, uint256 arg9, uint248 arg10, uint256 arg11, uint256 arg12) public payable returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    /// @param              arg5 ["uint256", "bytes32", "int256"]
    /// @param              arg6 ["uint256", "bytes32", "int256"]
    /// @param              arg7 ["uint0", "bytes0", "int0"]
    /// @param              arg8 ["uint256", "bytes32", "int256"]
    /// @param              arg9 ["uint256", "bytes32", "int256"]
    /// @param              arg10 ["uint248", "bytes31", "int248"]
    /// @param              arg11 ["uint256", "bytes32", "int256"]
    /// @param              arg12 ["uint256", "bytes32", "int256"]
    function Unresolved_fabc2caf(uint256 arg0, address arg1, uint256 arg2, uint256 arg3, uint256 arg4, uint256 arg5, uint256 arg6, uint0 arg7, uint256 arg8, uint256 arg9, uint248 arg10, uint256 arg11, uint256 arg12) public payable returns (uint256) {
        require(msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc >= 0x01a0);
        require(0x0100 <= msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc);
        require(arg12 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg12] <= 0xffffffffffffffff);
        require(msg.sender == 0x9f318458ae4973a8eb189c482b0447a2d6ae6492, CustomError_8c6e5d71());
        if (0x01 == (arg7 & 0x8000000000000000000000000000000000000000000000000000000000000000 | !(arg7 & 0x4000000000000000000000000000000000000000000000000000000000000000))) {
            (bool success, bytes memory ret0) = address(0x111111125421ca6dc452d289314280a0f8842a65).Unresolved_143e86a7(arg1); // staticcall
            require(!success, CustomError_9ab8f758());
        } else {
            (bool success, bytes memory ret0) = address(0x111111125421ca6dc452d289314280a0f8842a65).Unresolved_802b2ef1(arg1); // staticcall
            require(success);
            (bool success, bytes memory ret0) = address(0x111111125421ca6dc452d289314280a0f8842a65).Unresolved_c2a40753(arg1); // staticcall
            require(success);
            require(type(uint256).max != var_g, CustomError_9ab8f758());
            uint256 var_s = msg.data[0x04 + arg12];
            (bool success, bytes memory ret0) = address(0x111111125421ca6dc452d289314280a0f8842a65).Unresolved_f497df75(arg0); // call
            require(success);
            if (success) {
                if (!(var_e + 0x60 > 0xffffffffffffffff | var_e + 0x60 < var_e)) {
                    uint256 var_e = var_e + 0x60;
                    require(var_e + 0x60 - var_e >= 0x60);
                    require(!(var_g - (0x7fffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff & arg10)), CustomError_a2ac2106());
                    return ;
                }
            } else {
                require(!(0 - (0x7fffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff & arg10)), CustomError_a2ac2106());
                return ;
            }
        }
    }
    
    /// @custom:selector    0x7787633d
    /// @custom:signature   unwrapWeth(address arg0) public payable returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function unwrapWeth(address arg0) public payable returns (uint256) {
        require(msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc >= 0x20);
        require(!(arg0 - arg0));
        require(!(msg.sender - 0xef2dfe6cb055fa0de1bd903db2b8b2cedbda6550), CustomError_30cd7471());
        (bool success, bytes memory ret0) = address(0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2).Unresolved_70a08231(address(this)); // staticcall
        require(success);
        if (success) {
            if (!(var_d + 0x20 > 0xffffffffffffffff | var_d + 0x20 < var_d)) {
                uint256 var_d = var_d + 0x20;
                require(var_d + 0x20 - var_d >= 0x20);
                require(address(0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2).code.length);
                (bool success, bytes memory ret0) = address(0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2).Unresolved_2e1a7d4d(var_h); // call
                require(success);
            }
        } else {
            require(address(0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2).code.length);
            (bool success, bytes memory ret0) = address(0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2).Unresolved_2e1a7d4d(0, var_h); // call
            require(success);
            if (!success) {
                payable(address(arg0)).transfer(address(this).balance);
                require(success, "ETH_TRANSFER_FAILED");
                return ;
            }
        }
    }
    
    /// @custom:selector    0x25e16063
    /// @custom:signature   withdrawEth(address arg0) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function withdrawEth(address arg0) public payable {
        require(msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc >= 0x20);
        require(!(arg0 - arg0));
        require(!(msg.sender - 0xef2dfe6cb055fa0de1bd903db2b8b2cedbda6550), CustomError_30cd7471());
        payable(address(arg0)).transfer(address(this).balance);
        require(success, "ETH_TRANSFER_FAILED");
    }
}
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
    uint256 public constant unresolved_582abd12 = 670937144687184015821392809939309106522930279995;
    address public constant unresolved_d737d0c7 = 0xAddress(0x0000000000000000000000000000000000000000);
    
    error CustomError_00000000();
    
    /// @custom:selector    0x62c06767
    /// @custom:signature   sweep(address arg0, address arg1, uint256 arg2) public view
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    function sweep(address arg0, address arg1, uint256 arg2) public view {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x60);
        require(!(arg0 - arg0));
        require(!(arg1 - arg1));
        uint256 var_a = var_a;
        require(!(msg.sender - var_a), CustomError_9a8b812a());
    }
    
    /// @custom:selector    0x0565bb67
    /// @custom:signature   Unresolved_0565bb67(address arg0, uint256 arg1, uint256 arg2) public payable returns (bytes memory)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    function Unresolved_0565bb67(address arg0, uint256 arg1, uint256 arg2) public payable returns (bytes memory) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x60);
        require(!(arg0 - arg0));
        require(arg2 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg2] <= 0xffffffffffffffff);
        uint256 var_a = var_a;
        require(!(msg.sender - var_a), CustomError_9a8b812a());
        uint256 var_c = msg.data[0x04 + arg2 + 0x20:0x04 + arg2 + 0x20 + msg.data[0x04 + arg2]];
        payable(address(arg0)).transfer(arg1);
        if (!ret0.length) {
            require(success);
            return abi.encodePacked(0x20, var_f);
        } else {
            if (ret0.length <= 0xffffffffffffffff && !(var_b + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + ret0.length) + 0x1f) < var_b | var_b + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + ret0.length) + 0x1f) > 0xffffffffffffffff)) {
                require(success);
                return abi.encodePacked(0x20, var_c);
            }
        }
    }
    
    /// @custom:selector    0x19822f7c
    /// @custom:signature   Unresolved_19822f7c(uint256 arg0, uint256 arg1, uint256 arg2, bool arg3, uint256 arg4) public payable returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["bool", "uint8", "bytes1", "int8"]
    /// @param              arg8 ["uint256", "bytes32", "int256"]
    function Unresolved_19822f7c(uint256 arg0, uint256 arg1, uint256 arg2, bool arg3, uint256 arg4) public payable returns (uint256) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x60);
        require(arg0 <= 0xffffffffffffffff);
        require(msg.data.length - arg0 + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc >= 0x0120);
        uint256 var_a = var_a;
        require(!(msg.sender - var_a), CustomError_9a8b812a());
        require(msg.data[arg0 + 0x0104] < 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffdd + (msg.data.length - arg0));
        require(msg.data[arg0 + msg.data[arg0 + 0x0104] + 0x04] <= 0xffffffffffffffff);
        require(0x24 + (arg0 + msg.data[arg0 + 0x0104]) <= msg.data.length - msg.data[arg0 + msg.data[arg0 + 0x0104] + 0x04]);
        require(0x20 <= msg.data[arg0 + msg.data[arg0 + 0x0104] + 0x04]);
        if (0x20 < 0x20) {
            require(0x40 <= msg.data[arg0 + msg.data[arg0 + 0x0104] + 0x04]);
            if (0x20 < 0x20 && 0x40 < msg.data[arg0 + msg.data[arg0 + 0x0104] + 0x04]) {
                if (msg.data[0x20 + (0x24 + (arg0 + msg.data[arg0 + 0x0104]))] > 0x7fffffffffffffffffffffffffffffff5d576e7357a4501ddfe92f46681b20a0) {
                    if (arg2) {
                        uint256 var_a = var_a;
                        payable(address(var_a)).transfer(arg2);
                        if (!ret0.length) {
                            return 0x01;
                        } else {
                            if (ret0.length <= 0xffffffffffffffff && !(var_d + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + ret0.length) + 0x1f) < var_d | var_d + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + ret0.length) + 0x1f) > 0xffffffffffffffff)) {
                                return 0x01;
                            }
                        }
                    } else {
                        return 0x01;
                    }
                } else {
                    if (uint8((0xff00000000000000000000000000000000000000000000000000000000000000 & msg.data[0x40 + (0x24 + (arg0 + msg.data[arg0 + 0x0104]))]) >> 0xf8) >= 0x1b) {
                        uint8 var_f = uint8((0xff00000000000000000000000000000000000000000000000000000000000000 & msg.data[0x40 + (0x24 + (arg0 + msg.data[arg0 + 0x0104]))]) >> 0xf8);
                        uint256 var_e = msg.data[0x24 + (arg0 + msg.data[arg0 + 0x0104])];
                        uint256 var_g = msg.data[0x20 + (0x24 + (arg0 + msg.data[arg0 + 0x0104]))];
                        revert();
                    }
                }
            }
        } else {
            require(0x40 <= msg.data[arg0 + msg.data[arg0 + 0x0104] + 0x04]);
        }
    }
    
    /// @custom:selector    0x2869d5a8
    /// @custom:signature   Unresolved_2869d5a8(address arg0, address arg1, uint256 arg2, uint256 arg3, uint256 arg4, address arg5, uint256 arg6) public view
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg5 ["uint256", "bytes32", "int256"]
    /// @param              arg6 ["uint256", "bytes32", "int256"]
    /// @param              arg7 ["uint256", "bytes32", "int256"]
    /// @param              arg8 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg9 ["uint256", "bytes32", "int256"]
    function Unresolved_2869d5a8(address arg0, address arg1, uint256 arg2, uint256 arg3, uint256 arg4, address arg5, uint256 arg6) public view {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x0140);
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0xa0);
        require(!(arg5 - arg5));
        require(!(arg8 - arg8));
        require(!(arg9 - arg9));
        uint256 var_a = var_a;
        require(!(msg.sender - var_a), CustomError_9a8b812a());
        require(!(arg1 - arg1));
        require(arg1, CustomError_7746a1fd());
        uint256 var_a = var_a;
        require(arg1 == var_a, CustomError_7746a1fd());
        require(arg0 - arg0);
    }
    
    /// @custom:selector    0x91dd7346
    /// @custom:signature   Unresolved_91dd7346(uint256 arg0, bool arg1, uint256 arg2) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["bool", "uint8", "bytes1", "int8"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    function Unresolved_91dd7346(uint256 arg0, bool arg1, uint256 arg2) public payable {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x20);
        require(arg0 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg0] <= 0xffffffffffffffff);
        require(!(msg.sender - 0x04444c5dc75cb358380d2e3de08a90), CustomError_d8219e05());
        require(0x04 + arg0 + 0x20 + msg.data[0x04 + arg0] - (0x04 + arg0 + 0x20) >= 0x40);
        require(!(msg.data[0x04 + arg0 + 0x20] - uint8(msg.data[0x04 + arg0 + 0x20])));
        require(msg.data[0x04 + arg0 + 0x20 + 0x20] <= 0xffffffffffffffff);
        require(0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20 + 0x20] + 0x1f < 0x04 + arg0 + 0x20 + msg.data[0x04 + arg0]);
        if (msg.data[0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20 + 0x20]] <= 0xffffffffffffffff && !(var_c + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + msg.data[0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20 + 0x20]]) + 0x1f) < var_c | var_c + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + msg.data[0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20 + 0x20]]) + 0x1f) > 0xffffffffffffffff)) {
            uint256 var_c = var_c + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + var_d) + 0x1f);
            uint256 var_d = msg.data[0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20 + 0x20]];
            require(0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20 + 0x20] + msg.data[0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20 + 0x20]] + 0x20 <= 0x04 + arg0 + 0x20 + msg.data[0x04 + arg0]);
            uint256 var_e = msg.data[0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20 + 0x20] + 0x20:0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20 + 0x20] + 0x20 + var_d];
            if (uint8(msg.data[0x04 + arg0 + 0x20]) == 0x01) {
                require(var_c + var_g + 0x20 - (var_c + 0x20) >= 0x0180);
                require(var_c + var_g + 0x20 - (var_c + 0x20) >= 0xa0);
                if (!(var_c + 0xa0 < var_c | var_c + 0xa0 > 0xffffffffffffffff)) {
                    uint256 var_c = var_c + 0xa0;
                    require(address(var_e) - var_e);
                }
            } else {
                if (uint8(msg.data[0x04 + arg0 + 0x20]) == 0x02) {
                    require(var_c + var_g + 0x20 - (var_c + 0x20) < 0x0100);
                } else {
                    if (0x04 == uint8(msg.data[0x04 + arg0 + 0x20])) {
                        require(var_c + var_g + 0x20 - (var_c + 0x20) >= 0x20);
                        require(address(0x04444c5dc75cb358380d2e3de08a90).code.length);
                        (bool success, bytes memory ret0) = address(0x04444c5dc75cb358380d2e3de08a90).Unresolved_a5841194(0); // call
                        require(success);
                        (bool success, bytes memory ret0) = address(0x04444c5dc75cb358380d2e3de08a90).settle{ value: var_e }(); // call
                        require(success);
                        if (!success) {
                            require(address(0x04444c5dc75cb358380d2e3de08a90).code.length);
                            (bool success, bytes memory ret0) = address(0x04444c5dc75cb358380d2e3de08a90).Unresolved_156e29f6(address(this)); // call
                            require(success);
                        }
                    } else {
                        require(var_c + var_g + 0x20 - (var_c + 0x20) < 0x60);
                    }
                }
            }
        }
    }
    
    /// @custom:selector    0x95afc1c8
    /// @custom:signature   Unresolved_95afc1c8(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3, uint256 arg4, uint16 arg5, address arg6, uint256 arg7) public view
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg5 ["uint256", "bytes32", "int256"]
    /// @param              arg6 ["uint256", "bytes32", "int256"]
    /// @param              arg7 ["uint256", "bytes32", "int256"]
    /// @param              arg8 ["uint256", "bytes32", "int256"]
    /// @param              arg9 ["uint16", "bytes2", "int16"]
    /// @param              arg10 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg11 ["uint256", "bytes32", "int256"]
    function Unresolved_95afc1c8(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3, uint256 arg4, uint16 arg5, address arg6, uint256 arg7) public view {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x0180);
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0xa0);
        require(!(arg5 - arg5));
        require(arg8 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg8] <= 0xffffffffffffffff);
        require(!(arg9 - arg9));
        require(!(arg10 - arg10));
        require(!(arg11 - arg11));
        uint256 var_a = var_a;
        require(!(msg.sender - var_a), CustomError_9a8b812a());
        require(arg9 > 0x2710, CustomError_537a924c());
        require(arg9 <= 0x2710, CustomError_537a924c());
        require(!(address(arg0) - arg0));
        require(address(arg0), CustomError_7746a1fd());
        uint256 var_a = var_a;
        require(address(arg0) == var_a, CustomError_7746a1fd());
        require(address(arg0) - arg0);
    }
    
    /// @custom:selector    0xe93c116d
    /// @custom:signature   Unresolved_e93c116d(uint256 arg0, uint256 arg1) public view
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_e93c116d(uint256 arg0, uint256 arg1) public view {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x40);
        require(!(msg.sender + 0xffffffffffffffffffffffffbcc8f7b261daa00f8fdb9e30776a3161c4a00ef8), CustomError_9a8b812a());
    }
}
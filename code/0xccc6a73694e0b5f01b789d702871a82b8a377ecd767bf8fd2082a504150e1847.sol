// heimdall 0.9.2 decompile of 0x693cdb922c25202a6e0c5e80c98ce7b0f40671bd, runtime code read at block 26,588,000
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
    bytes public constant publicKey = 000000000000000000000000000000000d1fec758c921cc22b0e17e63aaf4bcb5ed66304de9cf809bd274ca73bab4af5a6e9c76a4bc09e76eae8991ef5ece45a0000000000000000000000000000000003cf0f2896adee7eb8b5f01fcad3912212c437e0073e911fb90022d3e760183c8c4b450b6a0a6c3ac6a5776a2d106451000000000000000000000000000000000e5db2b6bfbb01c867749cadffca88b36c24f3012ba09fc4d3022c5c37dce0f977d3adb5d183c7477c442b1f045152730000000000000000000000000000000001a714f2edb74119a2f2b0d5a7c75ba902d163700a61bc224ededd8e63aef7be1aaf8e93d7a9718b047ccddb3eb5d68b;
    uint256 public constant GENESIS = 1692803367;
    uint256 public constant PERIOD = 3;
    
    error CustomError_00000000();
    
    /// @custom:selector    0x85852ce4
    /// @custom:signature   Unresolved_85852ce4(uint256 arg0, uint256 arg1) public payable returns (bool)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_85852ce4(uint256 arg0, uint256 arg1) public payable returns (bool) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x40);
        require(arg1 > 0xffffffffffffffff);
        require(arg1 > 0xffffffffffffffff);
        require(arg0);
        require(!arg0 > 0xffffffffffffffff);
        require(arg0 > 0xffffffffffffffff);
        return 0;
        require(bytes1((arg1 + 0x20) >> 0xfd));
        require(bytes1((arg1 + 0x20) >> 0xfd));
        require(!0);
        var_b = var_b;
        require(0 == (var_b < 0));
        require(((var_c + 0x0320) > 0xffffffffffffffff) | ((var_c + 0x0320) < var_c));
        uint256 var_c = var_c + 0x0320;
        require(((var_c + 0xa0) > 0xffffffffffffffff) | ((var_c + 0xa0) < var_c));
        var_c = var_c + 0xa0;
        require(((var_c + 0x40) > 0xffffffffffffffff) | ((var_c + 0x40) < var_c));
        var_c = var_c + 0x40;
        require(!var_j);
        if (((var_c + 0x60) > 0xffffffffffffffff) | ((var_c + 0x60) < var_c)) {
            return 0;
            if (!(address((arg1 + 0x20) >> 0x80)) < 0x1a0111ea397fe69a4b1ba7b6434bacd7) {
                if (!(address((arg1 + 0x20) >> 0x80)) == 0x1a0111ea397fe69a4b1ba7b6434bacd7) {
                    var_b = var_b;
                    if (!((arg1 + 0x20) + 0x10) < var_b) {
                        var_b = var_b;
                        (bool success, bytes memory ret0) = address(0x05).cehbdjakgfi(var_r, var_s, var_t, var_u); // staticcall
                        if (ret0.length - 0x30) {
                            if (!(var_v + 0x04) < (var_v)) {
                                if (!(0x01 + (var_c.length >> 0x80)) < 0x1a0111ea397fe69a4b1ba7b6434bacd7) {
                                    if (!(0x01 + (var_c.length >> 0x80)) == 0x1a0111ea397fe69a4b1ba7b6434bacd7) {
                                        var_b = var_b;
                                        if (!(var_v + 0x04) < var_b) {
                                            var_b = var_b;
                                            if (0 == (var_b > (var_v + 0x04))) {
                                                var_b = var_b;
                                                (bool success, bytes memory ret0) = address(0x05).cehbdjakgfi(var_r, var_s, var_t, var_u); // staticcall
                                                if (ret0.length - 0x30) {
                                                    var_b = var_b;
                                                    (bool success, bytes memory ret0) = address(0x05).cehbdjakgfi(var_r, var_s, var_t, var_u); // staticcall
                                                    if (ret0.length - 0x30) {
                                                        if (!var_c.length >> 0x80) {
                                                            if (!var_c.length >> 0x80) {
                                                                if (!0x0d0088f51cbff34d258dd3db21a5d66b < (var_c.length >> 0x80)) {
                                                                    if ((0x0d0088f51cbff34d258dd3db21a5d66b < (var_c.length >> 0x80)) - (((arg1 + 0x20) >> 0xfd) == 0x01)) {
                                                                        require(((var_c + 0x60) > 0xffffffffffffffff) | ((var_c + 0x60) < var_c));
                                                                        require(!(address((arg1 + 0x20) >> 0x80)) < 0x1a0111ea397fe69a4b1ba7b6434bacd7);
                                                                        return 0;
                                                                        var_b = var_b;
                                                                        require(!((arg1 + 0x20) + 0x10) < var_b);
                                                                        return 0;
                                                                        require(ret0.length - 0x30);
                                                                        return 0;
                                                                        require(!(var_v + 0x04) < (var_v));
                                                                    }
                                                                    require(!(0x01 + (var_c.length >> 0x80)) < 0x1a0111ea397fe69a4b1ba7b6434bacd7);
                                                                }
                                                                require(!(var_v + 0x04) < var_b);
                                                            }
                                                            require(0 == (var_b > (var_v + 0x04)));
                                                        }
                                                        require(ret0.length - 0x30);
                                                    }
                                                    require(ret0.length - 0x30);
                                                }
                                                var_b = var_b;
                                                (bool success, bytes memory ret0) = address(0x05).cehbdjakgfi(var_r, var_s, var_t, var_u); // staticcall
                                                require(!var_c.length >> 0x80);
                                                var_b = var_b;
                                                (bool success, bytes memory ret0) = address(0x05).cehbdjakgfi(var_r, var_s, var_t, var_u); // staticcall
                                                require(!var_c.length >> 0x80);
                                                require(!0x0d0088f51cbff34d258dd3db21a5d66b < (var_c.length >> 0x80));
                                            }
                                            require((0x0d0088f51cbff34d258dd3db21a5d66b < (var_c.length >> 0x80)) - (bytes1((arg1 + 0x20) >> 0xfd) == 0x01));
                                        }
                                        var_b = var_b;
                                        (bool success, bytes memory ret0) = address(0x05).cehbdjakgfi(var_r, var_s, var_t, var_u); // staticcall
                                        require(0 == (var_b < (var_v)));
                                        require(!0x01);
                                    }
                                    require(!0x01);
                                }
                            }
                            require(!0x01);
                        }
                        require(ret0.length - 0x30);
                    }
                }
                require(ret0.length - 0x30);
            }
            require(ret0.length - 0x30);
            return 0;
            require(!(arg1) == 0x30);
        }
    }
    
    /// @custom:selector    0x0e5a4ff3
    /// @custom:signature   roundAt(uint256 arg0) public pure returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function roundAt(uint256 arg0) public pure returns (uint256) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20);
        require(arg0 < 0x64e62127);
        require((arg0 + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffff9b19ded9) > arg0);
        require(((arg0 + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffff9b19ded9) / 0x03) > (((arg0 + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffff9b19ded9) / 0x03) + 0x01));
        return ((arg0 + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffff9b19ded9) / 0x03) + 0x01;
        return 0;
    }
    
    /// @custom:selector    0x5cd3f3a1
    /// @custom:signature   Unresolved_5cd3f3a1(uint256 arg0, uint256 arg1) public payable returns (bool)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_5cd3f3a1(uint256 arg0, uint256 arg1) public payable returns (bool) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20);
        require(arg0 > 0xffffffffffffffff);
        require(arg0 > 0xffffffffffffffff);
        if (((var_a + 0xa0) > 0xffffffffffffffff) | ((var_a + 0xa0) < var_a)) {
            uint256 var_a = var_a + 0xa0;
            if (arg0 - 0x30) {
                if ((arg0 + 0x20) >> 0xfd) {
                    if ((arg0 + 0x20) >> 0xfd) {
                        if (!0) {
                            return abi.encodePacked(0, 0x40, var_a.length);
                            return abi.encodePacked(0, 0x40, var_a.length);
                            if (!(address((arg0 + 0x20) >> 0x80)) < 0x1a0111ea397fe69a4b1ba7b6434bacd7) {
                                if (!(address((arg0 + 0x20) >> 0x80)) == 0x1a0111ea397fe69a4b1ba7b6434bacd7) {
                                    var_b = var_b;
                                    if (!((arg0 + 0x20) + 0x10) < var_b) {
                                        var_b = var_b;
                                        (bool success, bytes memory ret0) = address(0x05).cehbdjakgfi(var_s, var_t, var_u, var_v); // staticcall
                                        if (ret0.length - 0x30) {
                                            if (!(var_w + 0x04) < (var_w)) {
                                                if (!(0x01 + (var_a.length >> 0x80)) < 0x1a0111ea397fe69a4b1ba7b6434bacd7) {
                                                    if (!(0x01 + (var_a.length >> 0x80)) == 0x1a0111ea397fe69a4b1ba7b6434bacd7) {
                                                        var_b = var_b;
                                                        if (!(var_w + 0x04) < var_b) {
                                                            var_b = var_b;
                                                            if (0 == (var_b > (var_w + 0x04))) {
                                                                var_b = var_b;
                                                                (bool success, bytes memory ret0) = address(0x05).cehbdjakgfi(var_s, var_t, var_u, var_v); // staticcall
                                                                if (ret0.length - 0x30) {
                                                                    var_b = var_b;
                                                                    (bool success, bytes memory ret0) = address(0x05).cehbdjakgfi(var_s, var_t, var_u, var_v); // staticcall
                                                                    if (ret0.length - 0x30) {
                                                                        require(((var_a + 0xa0) > 0xffffffffffffffff) | ((var_a + 0xa0) < var_a));
                                                                        require(arg0 - 0x30);
                                                                        require(bytes1((arg0 + 0x20) >> 0xfd));
                                                                        require(bytes1((arg0 + 0x20) >> 0xfd));
                                                                        require(!(address((arg0 + 0x20) >> 0x80)) < 0x1a0111ea397fe69a4b1ba7b6434bacd7);
                                                                        var_b = var_b;
                                                                        require(!((arg0 + 0x20) + 0x10) < var_b);
                                                                        return abi.encodePacked(0, 0x40, var_a.length, (var_a.length >> 0x80) << 0x80, 0xd91dd2e13ce144afd9cc34a83dac3d8907aaffffac54ffffee7fbfffffffeaab, var_b);
                                                                        return abi.encodePacked(0x01, 0x40, var_a.length, (var_a.length >> 0x80) << 0x80, 0xd91dd2e13ce144afd9cc34a83dac3d8907aaffffac54ffffee7fbfffffffeaab, var_b);
                                                                        var_b = var_b;
                                                                        require(ret0.length - 0x30);
                                                                        return abi.encodePacked(0, 0x40, var_a.length, (var_a.length >> 0x80) << 0x80, 0xd91dd2e13ce144afd9cc34a83dac3d8907aaffffac54ffffee7fbfffffffeaab, var_b);
                                                                        return abi.encodePacked(0x01, 0x40, var_a.length, (var_a.length >> 0x80) << 0x80, 0xd91dd2e13ce144afd9cc34a83dac3d8907aaffffac54ffffee7fbfffffffeaab, var_b);
                                                                        require(!(var_w + 0x04) < (var_w));
                                                                        return abi.encodePacked(0, 0x40, var_a.length, (var_a.length >> 0x80) << 0x80, 0xd91dd2e13ce144afd9cc34a83dac3d8907aaffffac54ffffee7fbfffffffeaab, var_b);
                                                                        return abi.encodePacked(0x01, 0x40, var_a.length, (var_a.length >> 0x80) << 0x80, 0xd91dd2e13ce144afd9cc34a83dac3d8907aaffffac54ffffee7fbfffffffeaab, var_b);
                                                                        require(!(0x01 + (var_a.length >> 0x80)) < 0x1a0111ea397fe69a4b1ba7b6434bacd7);
                                                                    }
                                                                    require(!(var_w + 0x04) < var_b);
                                                                }
                                                                require(0 == (var_b > (var_w + 0x04)));
                                                            }
                                                            require(ret0.length - 0x30);
                                                        }
                                                        require(ret0.length - 0x30);
                                                    }
                                                    require(!var_a.length >> 0x80);
                                                }
                                            }
                                            var_b = var_b;
                                            (bool success, bytes memory ret0) = address(0x05).cehbdjakgfi(var_s, var_t, var_u, var_v); // staticcall
                                            require(!var_a.length >> 0x80);
                                            var_b = var_b;
                                            (bool success, bytes memory ret0) = address(0x05).cehbdjakgfi(var_s, var_t, var_u, var_v); // staticcall
                                            require(!0x0d0088f51cbff34d258dd3db21a5d66b < (var_a.length >> 0x80));
                                            require((0x0d0088f51cbff34d258dd3db21a5d66b < (var_a.length >> 0x80)) - (bytes1((arg0 + 0x20) >> 0xfd) == 0x01));
                                        }
                                        require(0 == (var_b < (var_w)));
                                    }
                                    var_b = var_b;
                                    (bool success, bytes memory ret0) = address(0x05).cehbdjakgfi(var_s, var_t, var_u, var_v); // staticcall
                                    require(!0x01);
                                    require(!0x01);
                                }
                                require(!0x01);
                            }
                        }
                        require(ret0.length - 0x30);
                    }
                    require(ret0.length - 0x30);
                }
            }
            require(ret0.length - 0x30);
        }
        return abi.encodePacked(0, 0x40, var_a.length, (0x01 + (var_a.length >> 0x80)) << 0x80, 0xd91dd2e13ce144afd9cc34a83dac3d8907aaffffac54ffffee7fbfffffffeaab, 0x1a0111ea397fe69a4b1ba7b6434bacd700000000000000000000000000000000);
    }
    
    /// @custom:selector    0xd1e8507b
    /// @custom:signature   message(uint256 arg0) public payable returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function message(uint256 arg0) public payable returns (uint256) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20);
        require(((var_c + 0x40) > 0xffffffffffffffff) | ((var_c + 0x40) < var_c));
        bytes var_d = sha256();
        require(!var_g);
        return var_d;
    }
    
    /// @custom:selector    0xad712ca1
    /// @custom:signature   Unresolved_ad712ca1(uint256 arg0) public payable returns (bytes memory)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_ad712ca1(uint256 arg0) public payable returns (bytes memory) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20, CustomError_1c8f3c2c());
        require(((var_a + 0xa0) > 0xffffffffffffffff) | ((var_a + 0xa0) < var_a), CustomError_1c8f3c2c());
        uint256 var_a = var_a + 0xa0;
        require(!(arg0 > 0xffffffffffffffff), CustomError_1c8f3c2c());
        require(arg0 > 0xffffffffffffffff, CustomError_1c8f3c2c());
        return abi.encodePacked(0x20, var_a.length);
        require(((var_a + 0x40) > 0xffffffffffffffff) | ((var_a + 0x40) < var_a));
        var_a = var_a + 0x40;
        require(!var_j);
        require(((var_a + 0x60) > 0xffffffffffffffff) | ((var_a + 0x60) < var_a));
    }
}
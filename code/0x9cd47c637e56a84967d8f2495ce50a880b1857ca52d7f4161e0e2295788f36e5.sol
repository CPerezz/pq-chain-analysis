// heimdall 0.9.2 (heimdall decompile --include-sol --skip-resolving); address 0x6a704e4cf233269a77fed8fea9fa2f311a114338; runtime code read at block 26590000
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
    string public constant unresolved_06fdde03 = "zXMR";
    uint256 public constant unresolved_313ce567 = 12;
    uint256 public constant unresolved_4cf088d9 = 1059455246272172062997396792902189612709943423233;
    uint256 public constant unresolved_7b103999 = 945456999077061855227559976332609266590670728502;
    string public constant unresolved_95d89b41 = "zXMR";
    
    bytes32 store_b; // storage slot: 0x00
    
    mapping(address => uint256) public unresolved_70a08231; // storage slot: 0x01
    mapping(address => mapping(address => uint256)) storage_map_a; // storage slot: 0x02
    mapping(uint256 => mapping(uint256 => uint8)) storage_map_d; // storage slot: 0x03
    mapping(uint256 => uint8) storage_map_e; // storage slot: 0x04
    
    error CustomError_00000000();
    event Event_8c5be1e5();
    event Event_ddf252ad();
    
    /// @custom:selector    0x095ea7b3
    /// @custom:signature   Unresolved_095ea7b3(address arg0, uint256 arg1) public payable returns (bool)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_095ea7b3(address arg0, uint256 arg1) public payable returns (bool) {
        require(true);
        storage_map_a[msg.sender][arg0] = arg1;
        emit Event_8c5be1e5(msg.sender, arg0, arg1);
        return true;
    }
    
    /// @custom:selector    0x18160ddd
    /// @custom:signature   Unresolved_18160ddd() public view returns (uint256)
    function Unresolved_18160ddd() public view returns (uint256) {
        return store_b;
    }
    
    /// @custom:selector    0x23b872dd
    /// @custom:signature   Unresolved_23b872dd(address arg0) public pure
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_23b872dd(address arg0) public pure {
        require(true);
    }
    
    /// @custom:selector    0x7123ca34
    /// @custom:signature   Unresolved_7123ca34(uint256 arg0, uint256 arg1, uint256 arg2) public pure returns (bool)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    function Unresolved_7123ca34(uint256 arg0, uint256 arg1, uint256 arg2) public pure returns (bool) {
        require(arg2 <= 0xffffffffffffffff);
        require(msg.data.length > 0x04 + arg2 + 0x1f);
        if (msg.data[0x04 + arg2] <= 0xffffffffffffffff && !(var_a + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x20 + (msg.data[0x04 + arg2] << 0x05) + 0x1f) < var_a | var_a + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x20 + (msg.data[0x04 + arg2] << 0x05) + 0x1f) > 0xffffffffffffffff)) {
            uint256 var_a = var_a + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x20 + (msg.data[0x04 + arg2] << 0x05) + 0x1f);
            if (0 >= var_c) {
                return arg0 == arg1;
            }
        }
    }
    
    /// @custom:selector    0x7641e6f3
    /// @custom:signature   Unresolved_7641e6f3(uint256 arg0, uint256 arg1) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_7641e6f3(uint256 arg0, uint256 arg1) public payable {
        require(arg1 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg1] <= 0xffffffffffffffff);
        if (0x64 == 0x64 * arg0 / arg0 | !arg0 && unresolved_70a08231[msg.sender] - 0x64 * arg0 / 0x2710 <= unresolved_70a08231[msg.sender]) {
            unresolved_70a08231[msg.sender] -= 0x64 * arg0 / 0x2710;
        }
    }
    
    /// @custom:selector    0x8530b3f4
    /// @custom:signature   Unresolved_8530b3f4(uint256 arg0, uint256 arg1, address arg2, uint64 arg3) public pure returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg3 ["uint64", "bytes8", "int64"]
    function Unresolved_8530b3f4(uint256 arg0, uint256 arg1, address arg2, uint64 arg3) public pure returns (uint256) {
        require(arg0 <= 0xffffffffffffffff);
        require(msg.data.length > 0x04 + arg0 + 0x1f);
        if (msg.data[0x04 + arg0] <= 0xffffffffffffffff && !(var_a + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x20 + (msg.data[0x04 + arg0] << 0x05) + 0x1f) < var_a | var_a + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x20 + (msg.data[0x04 + arg0] << 0x05) + 0x1f) > 0xffffffffffffffff)) {
            if (0x20 + (0x04 + arg0) >= 0x20 + (0x04 + arg0 + (msg.data[0x04 + arg0] << 0x07))) {
                require(0 - var_c, CustomError_ebdaa578());
                if (var_c <= 0xffffffffffffffff) {
                    uint256 var_a = var_a + (0x20 + 0x20 * var_c);
                    uint256 var_e = msg.data[msg.data.length:msg.data.length + var_c * 0x20];
                    if (0 >= var_c) {
                        if (0x01 >= var_c) {
                            if (var_c <= 0x01) {
                                if (0 < var_c) {
                                    return var_e;
                                }
                            } else {
                                if (0x01 <= var_c + 0x01 && 0 < var_c / 0x02 && (true | !0x02 && (0 < var_c && (true | !0x02 && (0x01 <= 0x01 && 0x01 < var_c))))) {
                                    uint256 var_a = 0x60 + var_a;
                                }
                            }
                        }
                    } else {
                        if (0 < var_c) {
                            uint256 var_a = 0x80 + (0x20 + var_a);
                        }
                    }
                }
            } else {
                if (!(var_a + 0x80 > 0xffffffffffffffff | var_a + 0x80 < var_a)) {
                    require(msg.data[0x20 + (0x04 + arg0) + 0x20] == address(msg.data[0x20 + (0x04 + arg0) + 0x20]));
                    require(msg.data[0x20 + (0x04 + arg0) + 0x40] == uint64(msg.data[0x20 + (0x04 + arg0) + 0x40]));
                }
            }
        }
    }
    
    /// @custom:selector    0xa9059cbb
    /// @custom:signature   Unresolved_a9059cbb(address arg0, uint256 arg1) public payable returns (bool)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_a9059cbb(address arg0, uint256 arg1) public payable returns (bool) {
        require(true);
        if (unresolved_70a08231[msg.sender] - arg1 <= unresolved_70a08231[msg.sender]) {
            unresolved_70a08231[msg.sender] -= arg1;
            if (unresolved_70a08231[arg0] <= arg1 + unresolved_70a08231[arg0]) {
                unresolved_70a08231[arg0] += arg1;
                emit Event_ddf252ad(msg.sender, arg0, arg1);
                return true;
            }
        }
    }
    
    /// @custom:selector    0xae61e88b
    /// @custom:signature   Unresolved_ae61e88b(uint256 arg0, uint256 arg1, address arg2, uint256 arg3, uint256 arg4) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    function Unresolved_ae61e88b(uint256 arg0, uint256 arg1, address arg2, uint256 arg3, uint256 arg4) public payable {
        require(arg1 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg1] <= 0xffffffffffffffff);
        require(true);
        require(arg4 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg4] <= 0xffffffffffffffff);
        require(address(0xa59bc21366b4dd229353926f86f6a10c55212d36).code.length);
        (bool success, bytes memory ret0) = address(0xa59bc21366b4dd229353926f86f6a10c55212d36).Unresolved_07f47959(0x20); // call
        require(success);
        (bool success, bytes memory ret0) = address(0xa59bc21366b4dd229353926f86f6a10c55212d36).Unresolved_a52b4b2e(arg0); // staticcall
        require(success);
        uint256 var_d = var_d + (ret0.length + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
        require(var_d + ret0.length - var_d >= 0x20);
        require(var_g, CustomError_4cb1391b());
        if (0 >= msg.data[0x04 + arg1]) {
            if (0 >= msg.data[0x04 + arg1]) {
                require(0 - var_g, CustomError_ebdaa578());
                if (var_g <= 0xffffffffffffffff) {
                    uint256 var_d = var_d + (0x20 + 0x20 * var_g);
                    uint256 var_j = msg.data[msg.data.length:msg.data.length + var_g * 0x20];
                    if (0 >= var_g) {
                        if (0x01 >= var_g) {
                            if (var_g <= 0x01) {
                                if (0 < var_g) {
                                    uint256 var_d = 0xa0 + var_d;
                                    if (!var_g && !var_g) {
                                        require(var_g, CustomError_5cd5d233());
                                        uint256 var_d = 0x20 + (0x20 + var_d);
                                        uint256 var_d = 0x54 + (0x20 + var_d);
                                    }
                                }
                            } else {
                                if (0x01 <= var_g + 0x01 && 0 < var_g / 0x02 && (true | !0x02 && (0 < var_g && (true | !0x02 && (0x01 <= 0x01 && 0x01 < var_g))))) {
                                    uint256 var_d = 0x60 + var_d;
                                }
                            }
                        }
                    } else {
                        if (0 < var_g) {
                            uint256 var_d = 0x80 + (0x20 + var_d);
                        }
                    }
                }
            } else {
                require(0x04 + arg1 + 0x20 + (msg.data.length - (0x04 + arg1 + 0x20)) - (0x04 + arg1 + 0x20) >= 0x80);
                require(0x04 + arg1 + 0x20 + (msg.data.length - (0x04 + arg1 + 0x20)) - (0x04 + arg1 + 0x20) >= 0x80);
                if (!(var_d + 0x80 > 0xffffffffffffffff | var_d + 0x80 < var_d)) {
                    require(msg.data[0x04 + arg1 + 0x20 + 0x20] == address(msg.data[0x04 + arg1 + 0x20 + 0x20]));
                    require(msg.data[0x04 + arg1 + 0x20 + 0x40] == uint64(msg.data[0x04 + arg1 + 0x20 + 0x40]));
                }
            }
        } else {
            if (0 < msg.data[0x04 + arg1]) {
                require(0x40 + (0x04 + arg1 + 0x20) + 0x20 - (0x40 + (0x04 + arg1 + 0x20)) >= 0x20);
                require(msg.data[0x40 + (0x04 + arg1 + 0x20)] == uint64(msg.data[0x40 + (0x04 + arg1 + 0x20)]));
            }
        }
    }
    
    /// @custom:selector    0xb1719615
    /// @custom:signature   Unresolved_b1719615(uint256 arg0, uint256 arg1) public view returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_b1719615(uint256 arg0, uint256 arg1) public view returns (uint256) {
        if (!(var_a + 0x40 > 0xffffffffffffffff | var_a + 0x40 < var_a)) {
            uint256 var_a = var_a + 0x40;
            uint256 var_a = 0xa0 + var_a;
            return keccak256(memory[0x20 + var_a:0x20 + var_a + var_g]);
        }
    }
    
    /// @custom:selector    0xca53cd04
    /// @custom:signature   Unresolved_ca53cd04(uint256 arg0, uint256 arg1, uint256 arg2, address arg3, uint64 arg4, uint256 arg5) public view
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg4 ["uint64", "bytes8", "int64"]
    /// @param              arg6 ["uint256", "bytes32", "int256"]
    function Unresolved_ca53cd04(uint256 arg0, uint256 arg1, uint256 arg2, address arg3, uint64 arg4, uint256 arg5) public view {
        require(msg.data.length - 0x04 + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc0 >= 0x80);
        require(arg6 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg6] <= 0xffffffffffffffff);
        require(storage_map_d[arg0][arg1].field_0, CustomError_ea8e4eb5());
        require(0x44 + (msg.data.length - 0x44) - 0x44 >= 0x80);
        require(0x44 + (msg.data.length - 0x44) - 0x44 >= 0x80);
        if (!(var_c + 0x80 > 0xffffffffffffffff | var_c + 0x80 < var_c)) {
            require(true);
            require(true);
        }
    }
    
    /// @custom:selector    0xd41b125e
    /// @custom:signature   Unresolved_d41b125e(uint256 arg0) public view returns (bool)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_d41b125e(uint256 arg0) public view returns (bool) {
        return storage_map_e[arg0].field_0;
    }
    
    /// @custom:selector    0xdd62ed3e
    /// @custom:signature   Unresolved_dd62ed3e(address arg0) public pure
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_dd62ed3e(address arg0) public pure {
        require(true);
    }
    
    /// @custom:selector    0xe327bd05
    /// @custom:signature   Unresolved_e327bd05(uint256 arg0, uint256 arg1) public view returns (bool)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_e327bd05(uint256 arg0, uint256 arg1) public view returns (bool) {
        return storage_map_d[arg0][arg1].field_0;
    }
    
    /// @custom:selector    0xea4ca784
    /// @custom:signature   Unresolved_ea4ca784(uint256 arg0, address arg1, uint64 arg2) public pure
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg2 ["uint64", "bytes8", "int64"]
    function Unresolved_ea4ca784(uint256 arg0, address arg1, uint64 arg2) public pure {
        if (!(var_a + 0x80 > 0xffffffffffffffff | var_a + 0x80 < var_a)) {
            require(true);
            require(true);
        }
    }
    
    /// @custom:selector    0xf8e72b25
    /// @custom:signature   Unresolved_f8e72b25(uint256 arg0, uint256 arg1, address arg2, uint256 arg3) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    function Unresolved_f8e72b25(uint256 arg0, uint256 arg1, address arg2, uint256 arg3) public payable {
        require(arg1 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg1] <= 0xffffffffffffffff);
        require(true);
        (bool success, bytes memory ret0) = address(0xa59bc21366b4dd229353926f86f6a10c55212d36).Unresolved_a52b4b2e(arg0); // staticcall
        require(success);
        uint256 var_c = var_c + (ret0.length + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
        require(var_c + ret0.length - var_c >= 0x20);
        require(var_d, CustomError_4cb1391b());
        uint256 var_c = 0x40 + var_c;
        require(msg.data[0x04 + arg1] <= 0x07ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff);
        uint256 var_c = (msg.data[0x04 + arg1] << 0x05) + (0x20 + var_c);
        uint256 var_c = 0xa0 + var_c;
        if (!var_d && !var_d) {
            require(var_d, CustomError_5cd5d233());
            uint256 var_c = 0x20 + (0x20 + var_c);
            uint256 var_c = 0x54 + (0x20 + var_c);
            if (0xfffffffffffffffffffffffffffffffebaaedce6af48a03bbfd25e8cd0364141 - arg3 * var_d % 0xfffffffffffffffffffffffffffffffebaaedce6af48a03bbfd25e8cd0364141 <= 0xfffffffffffffffffffffffffffffffebaaedce6af48a03bbfd25e8cd0364141 && 0xfffffffffffffffffffffffffffffffebaaedce6af48a03bbfd25e8cd0364141 - keccak256(memory[0x20 + var_c:0x20 + var_c + var_d]) % 0xfffffffffffffffffffffffffffffffebaaedce6af48a03bbfd25e8cd0364141 * var_d % 0xfffffffffffffffffffffffffffffffebaaedce6af48a03bbfd25e8cd0364141 <= 0xfffffffffffffffffffffffffffffffebaaedce6af48a03bbfd25e8cd0364141) {
                uint256 var_c = var_c + 0x20;
                require(!memory[0x20], CustomError_5cd5d233());
            }
        }
    }
}
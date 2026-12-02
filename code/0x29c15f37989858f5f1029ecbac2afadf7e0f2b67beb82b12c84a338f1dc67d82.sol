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
    uint256 public constant unresolved_ea53b193 = 10800;
    
    bytes32[] store_d; // storage slot: 0x00
    uint256 tstore_a; // storage slot: unknown
    
    mapping(address => bytes32) storage_map_a; // storage slot: (keccak256(memory[var_c + 0x20:var_c + 0x20 + var_f]) & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00) + 0x01
    mapping(address => bytes32) storage_map_b; // storage slot: 0x01 + (keccak256(memory[var_c + 0x20:var_c + 0x20 + var_f]) & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00)
    mapping(bytes32 => uint8) storage_map_e; // storage slot: keccak256(memory[var_c + 0x20:var_c + 0x20 + var_d]) & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00
    mapping(uint256 => uint64) storage_map_c; // storage slot: 0x01 + (keccak256(memory[var_a + 0x20:var_a + 0x20 + var_p]) & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00)
    
    error CustomError_00000000();
    event Event_fe4d7303();
    event SessionKeyRevoked(address);
    
    /// @custom:selector    0x7a364461
    /// @custom:signature   getSessionKey(address arg0) public view returns (bool)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function getSessionKey(address arg0) public view returns (bool) {
        require(true);
        if (0x872ae38c7b5162f9770ea994f44512fefe2ba73866d1b05addd61d2a6465db0b <= 0x872ae38c7b5162f9770ea994f44512fefe2ba73866d1b05addd61d2a6465db0c) {
            uint256 var_c = 0x20 + (0x20 + var_c);
            return abi.encodePacked(storage_map_a[arg0].field_0.field_0, uint8(storage_map_a[arg0] / 0x010000000000000000));
        }
    }
    
    /// @custom:selector    0x6b4ec35d
    /// @custom:signature   isValidSessionKey(address arg0) public view returns (bool)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function isValidSessionKey(address arg0) public view returns (bool) {
        require(true);
        if (0x872ae38c7b5162f9770ea994f44512fefe2ba73866d1b05addd61d2a6465db0b <= 0x872ae38c7b5162f9770ea994f44512fefe2ba73866d1b05addd61d2a6465db0c) {
            uint256 var_c = 0x20 + (0x20 + var_c);
            if (!uint8(storage_map_b[arg0] / 0x010000000000000000)) {
                return uint8(storage_map_b[arg0] / 0x010000000000000000);
            } else {
                return storage_map_b[arg0].field_0 >= block.timestamp;
            }
        }
    }
    
    /// @custom:selector    0x84f4fc6a
    /// @custom:signature   revokeSessionKey(address arg0) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function revokeSessionKey(address arg0) public {
        require(true);
        require(address(this) == msg.sender, CustomError_f70d4a54());
        if (0x872ae38c7b5162f9770ea994f44512fefe2ba73866d1b05addd61d2a6465db0b <= 0x872ae38c7b5162f9770ea994f44512fefe2ba73866d1b05addd61d2a6465db0c) {
            uint256 var_c = 0x20 + (0x20 + var_c);
            require(uint8(storage_map_a[arg0] / 0x010000000000000000), CustomError_bfcdd682());
            storage_map_a[arg0] = 0xffffffffffffffffffffffffffffffffffffffffffffff00ffffffffffffffff & storage_map_a[arg0];
            emit SessionKeyRevoked(arg0);
        }
    }
    
    /// @custom:selector    0x1626ba7e
    /// @custom:signature   Unresolved_1626ba7e(uint256 arg0, uint256 arg1) public returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_1626ba7e(uint256 arg0, uint256 arg1) public returns (uint256) {
        require(arg1 <= 0xffffffffffffffff);
        require(msg.data.length > 0x04 + arg1 + 0x1f);
        if (msg.data[0x04 + arg1] <= 0xffffffffffffffff && !(var_a + (0x3f + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & msg.data[0x04 + arg1] + 0x1f) & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < var_a | var_a + (0x3f + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & msg.data[0x04 + arg1] + 0x1f) & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) > 0xffffffffffffffff)) {
            require(msg.data.length >= 0x20 + (msg.data[0x04 + arg1] + (0x04 + arg1)));
            uint256 var_c = msg.data[0x04 + arg1 + 0x20:0x04 + arg1 + 0x20 + msg.data[0x04 + arg1]];
            if (var_e <= 0x7fffffffffffffffffffffffffffffff5d576e7357a4501ddfe92f46681b20a0) {
                uint256 var_a = var_a + 0x20;
                require(memory[0x20]);
            } else {
                if (0x03 <= 0x03) {
                    if (0x03 <= 0x03) {
                        if (0x03 <= 0x03) {
                            require(0x03 > 0x03, CustomError_d78bce0c());
                            revert CustomError_fce698f7();
                        }
                        revert CustomError_f645eedf();
                    }
                    if (address(this) == 0) {
                        if (address(this) != 0) {
                            return 0xffffffff00000000000000000000000000000000000000000000000000000000;
                        } else {
                            return 0x1626ba7e00000000000000000000000000000000000000000000000000000000;
                        }
                    } else {
                        if (0x872ae38c7b5162f9770ea994f44512fefe2ba73866d1b05addd61d2a6465db0b <= 0x872ae38c7b5162f9770ea994f44512fefe2ba73866d1b05addd61d2a6465db0c) {
                            uint256 var_a = 0x20 + (0x20 + var_a);
                            if (storage_map_c[0].field_0 < block.timestamp) {
                                return 0xffffffff00000000000000000000000000000000000000000000000000000000;
                            } else {
                                return 0x1626ba7e00000000000000000000000000000000000000000000000000000000;
                            }
                        }
                    }
                }
            }
        }
    }
    
    /// @custom:selector    0x84b0196e
    /// @custom:signature   Unresolved_84b0196e() public view returns (uint256)
    function Unresolved_84b0196e() public view returns (uint256) {
        if ((store_d & 0x01) - (store_d >> 0x01 < 0x20) && (store_d & 0x01) - (store_d >> 0x01 < 0x20)) {
            require(0x01 <= 0x1f, CustomError_b3512b0c());
            uint256 var_a = var_a + 0x20;
            return abi.encodePacked(0x0f00000000000000000000000000000000000000000000000000000000000000, 0xe0, var_a + 0xe0 + (var_k + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) + 0x20 - var_a, block.chainid, address(this), 0, var_a + 0xe0 + (var_k + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) + 0x20 + (var_k + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) + 0x20 - var_a, var_k, var_k, var_k);
        }
    }
    
    /// @custom:selector    0xbc77c005
    /// @custom:signature   Unresolved_bc77c005(address arg0, uint64 arg1) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint64", "bytes8", "int64"]
    function Unresolved_bc77c005(address arg0, uint64 arg1) public {
        require(true);
        require(true);
        require(address(this) == msg.sender, CustomError_f70d4a54());
        require(arg0, CustomError_404f7a60());
        require(arg1 > block.timestamp, CustomError_76d52c7d());
        if (0x872ae38c7b5162f9770ea994f44512fefe2ba73866d1b05addd61d2a6465db0b <= 0x872ae38c7b5162f9770ea994f44512fefe2ba73866d1b05addd61d2a6465db0c) {
            uint256 var_c = 0x20 + (0x20 + var_c);
            require(!uint8(storage_map_a[arg0] / 0x010000000000000000), CustomError_7d22864f());
            uint256 var_c = 0x40 + var_c;
            storage_map_a[arg0] = uint64(var_f) | storage_map_a[arg0] & 0xffffffffffffffffffffffffffffffffffffffffffffff000000000000000000 | 0x010000000000000000 * var_i;
            emit Event_fe4d7303(arg0, arg1);
        }
    }
    
    /// @custom:selector    0xe69d41c0
    /// @custom:signature   Unresolved_e69d41c0(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3) public view
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    function Unresolved_e69d41c0(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3) public view {
        require(arg0 <= 0xffffffffffffffff);
        require(arg1 <= 0xffffffffffffffff);
        require(msg.data.length > 0x04 + arg1 + 0x1f);
        require(msg.data[0x04 + arg1] <= 0xffffffffffffffff);
        if (0xbd068eff6b2e90d23fb08fc2995052e4a8252079c300d8f5584669599482166e <= 0xbd068eff6b2e90d23fb08fc2995052e4a8252079c300d8f5584669599482166f) {
            uint256 var_c = 0x20 + (0x20 + var_c);
            require(!tstore_a, CustomError_fffba573());
            if (0xbd068eff6b2e90d23fb08fc2995052e4a8252079c300d8f5584669599482166e <= 0xbd068eff6b2e90d23fb08fc2995052e4a8252079c300d8f5584669599482166f) {
                uint256 var_c = 0x20 + (0x20 + var_c);
                tstore_a = 0x01;
                if (0x872ae38c7b5162f9770ea994f44512fefe2ba73866d1b05addd61d2a6465db0b <= 0x872ae38c7b5162f9770ea994f44512fefe2ba73866d1b05addd61d2a6465db0c) {
                    uint256 var_c = 0x20 + (0x20 + var_c);
                    require(!storage_map_e[msg.data[0x20 + (0x04 + arg0)]].field_0, CustomError_3c451ae1());
                    require(msg.data[0x40 + (0x04 + arg0)] >= block.timestamp, CustomError_1caf388e());
                    require(msg.data[0x04 + arg0 + 0x60] < msg.data.length - (0x04 + arg0) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe1);
                    require(msg.data[0x04 + arg0 + msg.data[0x04 + arg0 + 0x60]] <= 0xffffffffffffffff);
                    require(0x20 + (0x04 + arg0 + msg.data[0x04 + arg0 + 0x60]) <= msg.data.length - (msg.data[0x04 + arg0 + msg.data[0x04 + arg0 + 0x60]] << 0x05));
                    if (msg.data[0x04 + arg0 + msg.data[0x04 + arg0 + 0x60]] <= 0xffffffffffffffff) {
                        uint256 var_c = var_c + (0x20 + 0x20 * msg.data[0x04 + arg0 + msg.data[0x04 + arg0 + 0x60]]);
                        require(msg.data[0x04 + arg0 + 0x60] < msg.data.length - (0x04 + arg0) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe1);
                        require(msg.data[0x04 + arg0 + msg.data[0x04 + arg0 + 0x60]] <= 0xffffffffffffffff);
                        require(0x20 + (0x04 + arg0 + msg.data[0x04 + arg0 + 0x60]) <= msg.data.length - (msg.data[0x04 + arg0 + msg.data[0x04 + arg0 + 0x60]] << 0x05));
                        require(msg.data[0x04 + arg0 + 0x60] < msg.data.length - (0x04 + arg0) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe1);
                        require(msg.data[0x04 + arg0 + msg.data[0x04 + arg0 + 0x60]] <= 0xffffffffffffffff);
                        require(0x20 + (0x04 + arg0 + msg.data[0x04 + arg0 + 0x60]) <= msg.data.length - (msg.data[0x04 + arg0 + msg.data[0x04 + arg0 + 0x60]] << 0x05));
                        if (0 < msg.data[0x04 + arg0 + msg.data[0x04 + arg0 + 0x60]]) {
                            require(msg.data[0x20 + (0x04 + arg0 + msg.data[0x04 + arg0 + 0x60])] < msg.data.length - (0x20 + (0x04 + arg0 + msg.data[0x04 + arg0 + 0x60])) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffa1);
                            require(msg.data[0x20 + (0x04 + arg0 + msg.data[0x04 + arg0 + 0x60])] + (0x20 + (0x04 + arg0 + msg.data[0x04 + arg0 + 0x60])) + 0x20 - (msg.data[0x20 + (0x04 + arg0 + msg.data[0x04 + arg0 + 0x60])] + (0x20 + (0x04 + arg0 + msg.data[0x04 + arg0 + 0x60]))) >= 0x20);
                            require(msg.data[msg.data[0x20 + (0x04 + arg0 + msg.data[0x04 + arg0 + 0x60])] + (0x20 + (0x04 + arg0 + msg.data[0x04 + arg0 + 0x60]))] == address(msg.data[msg.data[0x20 + (0x04 + arg0 + msg.data[0x04 + arg0 + 0x60])] + (0x20 + (0x04 + arg0 + msg.data[0x04 + arg0 + 0x60]))]));
                            require(msg.data[0x04 + arg0 + 0x60] < msg.data.length - (0x04 + arg0) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe1);
                            require(msg.data[0x04 + arg0 + msg.data[0x04 + arg0 + 0x60]] <= 0xffffffffffffffff);
                            require(0x20 + (0x04 + arg0 + msg.data[0x04 + arg0 + 0x60]) <= msg.data.length - (msg.data[0x04 + arg0 + msg.data[0x04 + arg0 + 0x60]] << 0x05));
                            if (0 < msg.data[0x04 + arg0 + msg.data[0x04 + arg0 + 0x60]]) {
                                require(msg.data[0x20 + (0x04 + arg0 + msg.data[0x04 + arg0 + 0x60])] < msg.data.length - (0x20 + (0x04 + arg0 + msg.data[0x04 + arg0 + 0x60])) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffa1);
                                require(msg.data[0x04 + arg0 + 0x60] < msg.data.length - (0x04 + arg0) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe1);
                                require(msg.data[0x04 + arg0 + msg.data[0x04 + arg0 + 0x60]] <= 0xffffffffffffffff);
                                require(0x20 + (0x04 + arg0 + msg.data[0x04 + arg0 + 0x60]) <= msg.data.length - (msg.data[0x04 + arg0 + msg.data[0x04 + arg0 + 0x60]] << 0x05));
                                if (0 < msg.data[0x04 + arg0 + msg.data[0x04 + arg0 + 0x60]]) {
                                    require(msg.data[0x20 + (0x04 + arg0 + msg.data[0x04 + arg0 + 0x60])] < msg.data.length - (0x20 + (0x04 + arg0 + msg.data[0x04 + arg0 + 0x60])) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffa1);
                                    require(msg.data[msg.data[0x20 + (0x04 + arg0 + msg.data[0x04 + arg0 + 0x60])] + (0x20 + (0x04 + arg0 + msg.data[0x04 + arg0 + 0x60])) + 0x40] < msg.data.length - (msg.data[0x20 + (0x04 + arg0 + msg.data[0x04 + arg0 + 0x60])] + (0x20 + (0x04 + arg0 + msg.data[0x04 + arg0 + 0x60]))) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe1);
                                    require(msg.data[msg.data[0x20 + (0x04 + arg0 + msg.data[0x04 + arg0 + 0x60])] + (0x20 + (0x04 + arg0 + msg.data[0x04 + arg0 + 0x60])) + msg.data[msg.data[0x20 + (0x04 + arg0 + msg.data[0x04 + arg0 + 0x60])] + (0x20 + (0x04 + arg0 + msg.data[0x04 + arg0 + 0x60])) + 0x40]] <= 0xffffffffffffffff);
                                    require(0x20 + (msg.data[0x20 + (0x04 + arg0 + msg.data[0x04 + arg0 + 0x60])] + (0x20 + (0x04 + arg0 + msg.data[0x04 + arg0 + 0x60])) + msg.data[msg.data[0x20 + (0x04 + arg0 + msg.data[0x04 + arg0 + 0x60])] + (0x20 + (0x04 + arg0 + msg.data[0x04 + arg0 + 0x60])) + 0x40]) <= msg.data.length - msg.data[msg.data[0x20 + (0x04 + arg0 + msg.data[0x04 + arg0 + 0x60])] + (0x20 + (0x04 + arg0 + msg.data[0x04 + arg0 + 0x60])) + msg.data[msg.data[0x20 + (0x04 + arg0 + msg.data[0x04 + arg0 + 0x60])] + (0x20 + (0x04 + arg0 + msg.data[0x04 + arg0 + 0x60])) + 0x40]]);
                                }
                            }
                        }
                    }
                }
            }
        }
    }
}
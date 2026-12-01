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
    address public getImplementation; // storage slot: 0x01
    bytes32 store_j; // storage slot: 0x01
    address public getWrappedNative; // storage slot: 0x02
    bytes32 store_g; // storage slot: 0x02
    address store_b; // storage slot: 0x03
    bytes32 store_h; // storage slot: 0xc2575a0e9e593c00f959f8c92f12db2869c3395a3b0502d05e2516446f71f85b + store_b
    
    mapping(bytes32 => mapping(address => bytes32)) storage_map_f; // storage slot: 0x05
    mapping(address => bytes32) storage_map_e; // storage slot: 0x06
    mapping(address => bytes32) storage_map_i; // storage slot: 0x07
    mapping(address => bytes32) storage_map_c; // storage slot: 0x0a
    
    error CustomError_00000000();
    
    /// @custom:selector    0x93dfd045
    /// @custom:signature   getProposalStatus(bytes32 arg0) public view returns (bytes memory)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function getProposalStatus(bytes32 arg0) public view returns (bytes memory) {
        if (store_b <= 0xffffffffffffffff && (0 >= store_b && (0 <= 0xffffffffffffffff && 0 >= 0))) {
            uint256 var_a = 0x60 + var_a;
            if (store_b <= store_b && (store_b == store_b * 0x02 / 0x02 | !0x02 && 0x02 <= store_b * 0x02 + 0x02)) {
                return abi.encodePacked(0x20, var_m, var_o, 0x60, var_s);
            }
        }
    }
    
    /// @custom:selector    0x96726af6
    /// @custom:signature   getWithdrawalNonce(address arg0) public view returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function getWithdrawalNonce(address arg0) public view returns (uint256) {
        require(true);
        return storage_map_c[arg0];
    }
    
    /// @custom:selector    0x52cb60ca
    /// @custom:signature   setWrappedNative(address arg0) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function setWrappedNative(address arg0) public {
        require(true);
        require(storage_map_e[msg.sender].field_0, "NOT_ADMIN");
        require(arg0, "ZERO_ADDR");
        require(arg0.code.length, "NOT_CONTRACT");
        uint256 var_f = (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & msg.data.length + 0x1f) + (0x20 + var_f) + 0x60;
        require(!storage_map_f[keccak256(memory[0x20 + var_f:0x20 + var_f + var_j])][msg.sender].field_0, "ALREADY_APPROVED");
        storage_map_f[keccak256(memory[0x20 + var_f:0x20 + var_f + var_j])][msg.sender] = 0x01 | 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00 & storage_map_f[keccak256(memory[0x20 + var_f:0x20 + var_f + var_j])][msg.sender];
        if (store_b == store_b * 0x02 / 0x02 | !0x02 && (0x02 <= store_b * 0x02 + 0x02 && (0 >= store_b && (0 >= (store_b * 0x02 + 0x02) / 0x03 && 0 >= store_b)))) {
            store_g = store_g & 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 | arg0;
        }
    }
    
    /// @custom:selector    0x07641934
    /// @custom:signature   Unresolved_07641934(uint256 arg0, address arg1, uint256 arg2, uint256 arg3, uint256 arg4, uint256 arg5, uint256 arg6) public view returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    /// @param              arg5 ["uint256", "bytes32", "int256"]
    /// @param              arg6 ["uint256", "bytes32", "int256"]
    function Unresolved_07641934(uint256 arg0, address arg1, uint256 arg2, uint256 arg3, uint256 arg4, uint256 arg5, uint256 arg6) public view returns (uint256) {
        require(arg0 <= 0xffffffffffffffff);
        require(0x04 + arg0 + 0x20 - (0x04 + arg0) >= 0x20);
        require(msg.data[0x04 + arg0] == uint8(msg.data[0x04 + arg0]));
        require(0x04 + arg0 + 0x40 - (0x04 + arg0 + 0x20) >= 0x20);
        require(msg.data[0x04 + arg0 + 0x20] == address(msg.data[0x04 + arg0 + 0x20]));
        require(msg.data[0x04 + arg0 + 0x40] < msg.data.length - (0x04 + arg0) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe1);
        require(msg.data[0x04 + arg0 + msg.data[0x04 + arg0 + 0x40]] <= 0xffffffffffffffff);
        require(0x20 + (0x04 + arg0 + msg.data[0x04 + arg0 + 0x40]) <= msg.data.length - (msg.data[0x04 + arg0 + msg.data[0x04 + arg0 + 0x40]] << 0x05));
        if (0 >= msg.data[0x04 + arg0 + msg.data[0x04 + arg0 + 0x40]]) {
            uint256 var_b = 0x20 + var_b;
            require(msg.data[0x04 + arg0 + 0x60] < msg.data.length - (0x04 + arg0) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe1);
            require(msg.data[0x04 + arg0 + msg.data[0x04 + arg0 + 0x60]] <= 0xffffffffffffffff);
            require(0x20 + (0x04 + arg0 + msg.data[0x04 + arg0 + 0x60]) <= msg.data.length - (msg.data[0x04 + arg0 + msg.data[0x04 + arg0 + 0x60]] << 0x05));
            if (0 >= msg.data[0x04 + arg0 + msg.data[0x04 + arg0 + 0x60]]) {
                uint256 var_b = 0x20 + var_b;
                uint256 var_b = 0x0100 + (0x20 + var_b);
                uint256 var_b = 0xc0 + var_b;
                uint256 var_b = 0x62 + var_b;
                return keccak256(memory[0x20 + var_b:0x20 + var_b + var_h]);
            } else {
                require(msg.data[0x20 + (0x04 + arg0 + msg.data[0x04 + arg0 + 0x60])] == address(msg.data[0x20 + (0x04 + arg0 + msg.data[0x04 + arg0 + 0x60])]));
            }
        } else {
            require(msg.data[0x20 + (0x04 + arg0 + msg.data[0x04 + arg0 + 0x40])] == address(msg.data[0x20 + (0x04 + arg0 + msg.data[0x04 + arg0 + 0x40])]));
        }
    }
    
    /// @custom:selector    0x31ae450b
    /// @custom:signature   Unresolved_31ae450b() public view returns (bytes memory)
    function Unresolved_31ae450b() public view returns (bytes memory) {
        return abi.encodePacked(0x20, var_f);
    }
    
    /// @custom:selector    0x4a5cf00d
    /// @custom:signature   Unresolved_4a5cf00d() public view returns (uint256)
    function Unresolved_4a5cf00d() public view returns (uint256) {
        uint256 var_g = 0xc0 + var_g;
        return keccak256(memory[0x20 + var_g:0x20 + var_g + var_i]);
    }
    
    /// @custom:selector    0x4b0bddd2
    /// @custom:signature   Unresolved_4b0bddd2(address arg0, uint256 arg1) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_4b0bddd2(address arg0, uint256 arg1) public {
        if (!msg.value) {
            require(arg0, "NO_ADMIN");
            if (0 - store_b) {
                require(storage_map_e[msg.sender].field_0, "NOT_ADMIN");
                if (arg1) {
                    require(arg1, "MIN_ADMINS");
                    uint256 var_f = (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & msg.data.length + 0x1f) + (0x20 + var_f) + 0x60;
                    require(!storage_map_f[keccak256(memory[0x20 + var_f:0x20 + var_f + var_j])][msg.sender].field_0, "ALREADY_APPROVED");
                    storage_map_f[keccak256(memory[0x20 + var_f:0x20 + var_f + var_j])][msg.sender] = 0x01 | 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00 & storage_map_f[keccak256(memory[0x20 + var_f:0x20 + var_f + var_j])][msg.sender];
                }
            } else {
                require(arg1, "INVALID_INITIAL_ADMIN");
                storage_map_e[arg0] = 0x01 | 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00 & storage_map_e[arg0];
                store_b += 0x01;
                store_h = arg0 | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_h;
            }
        }
        revert();
    }
    
    /// @custom:selector    0x5e549ca1
    /// @custom:signature   Unresolved_5e549ca1() public view returns (uint256)
    function Unresolved_5e549ca1() public view returns (uint256) {
        uint256 var_g = 0xc0 + var_g;
        return keccak256(memory[0x20 + var_g:0x20 + var_g + var_i]);
    }
    
    /// @custom:selector    0x6c854ed7
    /// @custom:signature   Unresolved_6c854ed7(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3, uint256 arg4, uint256 arg5, uint256 arg6) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    /// @param              arg5 ["uint256", "bytes32", "int256"]
    /// @param              arg6 ["uint256", "bytes32", "int256"]
    function Unresolved_6c854ed7(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3, uint256 arg4, uint256 arg5, uint256 arg6) public {
        require(arg0 <= 0xffffffffffffffff);
        require(arg1 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg1] <= 0xffffffffffffffff);
        require(storage_map_i[msg.sender].field_0, "NOT_WITHDRAWER");
        require(0x01 == uint24(store_g / 0x01000000000000000000000000000000000000000000), "REENTRANCY");
        store_g = 0x02000000000000000000000000000000000000000000 | 0xffffffffffffffff000000ffffffffffffffffffffffffffffffffffffffffff & store_g;
        require(0x04 + arg0 + 0x40 - (0x04 + arg0 + 0x20) >= 0x20);
        require(msg.data[0x04 + arg0 + 0x20] == address(msg.data[0x04 + arg0 + 0x20]));
        require(address(msg.data[0x04 + arg0 + 0x20]) != msg.sender, "WRONG_EXECUTOR");
        require(address(msg.data[0x04 + arg0 + 0x20]) == msg.sender, "WRONG_EXECUTOR");
        require(block.timestamp <= msg.data[0xc0 + (0x04 + arg0)], "WITHDRAWAL_EXPIRED");
        require(0x04 + arg0 + 0x40 - (0x04 + arg0 + 0x20) >= 0x20);
        require(msg.data[0x04 + arg0 + 0x20] == address(msg.data[0x04 + arg0 + 0x20]));
        require(msg.data[0xa0 + (0x04 + arg0)] == storage_map_c[address(msg.data[0x04 + arg0 + 0x20])], "INVALID_WITHDRAWAL_NONCE");
        require(0x04 + arg0 + 0x20 - (0x04 + arg0) >= 0x20);
        require(msg.data[0x04 + arg0] == uint8(msg.data[0x04 + arg0]));
        require(0x04 + arg0 + 0x40 - (0x04 + arg0 + 0x20) >= 0x20);
        require(msg.data[0x04 + arg0 + 0x20] == address(msg.data[0x04 + arg0 + 0x20]));
        require(msg.data[0x04 + arg0 + 0x40] < msg.data.length - (0x04 + arg0) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe1);
        require(msg.data[0x04 + arg0 + msg.data[0x04 + arg0 + 0x40]] <= 0xffffffffffffffff);
        require(0x20 + (0x04 + arg0 + msg.data[0x04 + arg0 + 0x40]) <= msg.data.length - (msg.data[0x04 + arg0 + msg.data[0x04 + arg0 + 0x40]] << 0x05));
        if (0 >= msg.data[0x04 + arg0 + msg.data[0x04 + arg0 + 0x40]]) {
            uint256 var_d = 0x20 + var_d;
            require(msg.data[0x04 + arg0 + 0x60] < msg.data.length - (0x04 + arg0) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe1);
            require(msg.data[0x04 + arg0 + msg.data[0x04 + arg0 + 0x60]] <= 0xffffffffffffffff);
            require(0x20 + (0x04 + arg0 + msg.data[0x04 + arg0 + 0x60]) <= msg.data.length - (msg.data[0x04 + arg0 + msg.data[0x04 + arg0 + 0x60]] << 0x05));
            if (0 >= msg.data[0x04 + arg0 + msg.data[0x04 + arg0 + 0x60]]) {
                uint256 var_d = 0x20 + var_d;
                uint256 var_d = 0x0100 + (0x20 + var_d);
                uint256 var_d = 0xc0 + var_d;
                if (var_ac <= 0x7fffffffffffffffffffffffffffffff5d576e7357a4501ddfe92f46681b20a0) {
                    uint256 var_d = var_d + 0x20;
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
                        if (0 - msg.sender) {
                            revert("INVALID_COSIGNER");
                        } else {
                            revert("SAME_SIGNER");
                        }
                    }
                }
            } else {
                require(msg.data[0x20 + (0x04 + arg0 + msg.data[0x04 + arg0 + 0x60])] == address(msg.data[0x20 + (0x04 + arg0 + msg.data[0x04 + arg0 + 0x60])]));
            }
        } else {
            require(msg.data[0x20 + (0x04 + arg0 + msg.data[0x04 + arg0 + 0x40])] == address(msg.data[0x20 + (0x04 + arg0 + msg.data[0x04 + arg0 + 0x40])]));
        }
    }
    
    /// @custom:selector    0x82c3b965
    /// @custom:signature   Unresolved_82c3b965(address arg0, uint256 arg1) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_82c3b965(address arg0, uint256 arg1) public {
        if (!msg.value) {
            require(storage_map_e[msg.sender].field_0, "NOT_ADMIN");
            require(arg0, "ZERO_ADDR");
            require(store_b >= 0x03, "MIN_ADMINS");
            uint256 var_f = (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & msg.data.length + 0x1f) + (0x20 + var_f) + 0x60;
            require(!storage_map_f[keccak256(memory[0x20 + var_f:0x20 + var_f + var_j])][msg.sender].field_0, "ALREADY_APPROVED");
            storage_map_f[keccak256(memory[0x20 + var_f:0x20 + var_f + var_j])][msg.sender] = 0x01 | 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00 & storage_map_f[keccak256(memory[0x20 + var_f:0x20 + var_f + var_j])][msg.sender];
            if (store_b == store_b * 0x02 / 0x02 | !0x02 && (0x02 <= store_b * 0x02 + 0x02 && 0 >= store_b)) {
                if (0 >= (store_b * 0x02 + 0x02) / 0x03) {
                    if (0 >= store_b && 0x01) {
                        storage_map_i[arg0] = arg1 | 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00 & storage_map_i[arg0];
                    }
                } else {
                    if (0) {
                        storage_map_i[arg0] = arg1 | 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00 & storage_map_i[arg0];
                    }
                }
            }
        }
        revert();
    }
    
    /// @custom:selector    0x8478c0c3
    /// @custom:signature   Unresolved_8478c0c3(uint256 arg0, address arg1) public view returns (bytes memory)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_8478c0c3(uint256 arg0, address arg1) public view returns (bytes memory) {
        require(arg0 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg0] <= 0xffffffffffffffff);
        if (msg.data[0x04 + arg0] <= 0xffffffffffffffff) {
            if (0 >= msg.data[0x04 + arg0]) {
                return abi.encodePacked(0x20, var_f);
            } else {
                if (0 < msg.data[0x04 + arg0]) {
                    require(0x04 + arg0 + 0x20 + 0x20 - (0x04 + arg0 + 0x20) >= 0x20);
                    require(msg.data[0x04 + arg0 + 0x20] == address(msg.data[0x04 + arg0 + 0x20]));
                }
            }
        }
    }
    
    /// @custom:selector    0xa99ce48a
    /// @custom:signature   Unresolved_a99ce48a(uint256 arg0, address arg1) public view returns (bytes memory)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_a99ce48a(uint256 arg0, address arg1) public view returns (bytes memory) {
        require(arg0 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg0] <= 0xffffffffffffffff);
        if (msg.data[0x04 + arg0] <= 0xffffffffffffffff) {
            if (0 >= msg.data[0x04 + arg0]) {
                return abi.encodePacked(0x20, var_f);
            } else {
                if (0 < msg.data[0x04 + arg0]) {
                    require(0x04 + arg0 + 0x20 + 0x20 - (0x04 + arg0 + 0x20) >= 0x20);
                    require(msg.data[0x04 + arg0 + 0x20] == address(msg.data[0x04 + arg0 + 0x20]));
                }
            }
        }
    }
    
    /// @custom:selector    0xad31fe80
    /// @custom:signature   Unresolved_ad31fe80(uint256 arg0, uint256 arg1) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_ad31fe80(uint256 arg0, uint256 arg1) public {
        if (!msg.value && (arg0 <= 0xffffffffffffffff && msg.data[0x04 + arg0] <= 0xffffffffffffffff)) {
            require(storage_map_e[msg.sender].field_0, "NOT_ADMIN");
            require(msg.data[0x04 + arg0], "EMPTY_ARRAY");
            if (0 >= msg.data[0x04 + arg0]) {
                uint256 var_f = (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & msg.data.length + 0x1f) + (0x20 + var_f) + 0x60;
                require(!storage_map_f[keccak256(memory[0x20 + var_f:0x20 + var_f + var_j])][msg.sender].field_0, "ALREADY_APPROVED");
                storage_map_f[keccak256(memory[0x20 + var_f:0x20 + var_f + var_j])][msg.sender] = 0x01 | 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00 & storage_map_f[keccak256(memory[0x20 + var_f:0x20 + var_f + var_j])][msg.sender];
                if (store_b == store_b * 0x02 / 0x02 | !0x02 && (0x02 <= store_b * 0x02 + 0x02 && (0 >= store_b && 0 < (store_b * 0x02 + 0x02) / 0x03)) && (0 && (0 < msg.data[0x04 + arg0] && 0 < msg.data[0x04 + arg0]))) {
                    require(0x04 + arg0 + 0x20 + 0x20 - (0x04 + arg0 + 0x20) >= 0x20);
                    require(msg.data[0x04 + arg0 + 0x20] == address(msg.data[0x04 + arg0 + 0x20]));
                }
            } else {
                if (0 < msg.data[0x04 + arg0]) {
                    require(0x04 + arg0 + 0x20 + 0x20 - (0x04 + arg0 + 0x20) >= 0x20);
                    require(msg.data[0x04 + arg0 + 0x20] != address(msg.data[0x04 + arg0 + 0x20]), "ZERO_ADDR");
                }
            }
        }
        revert();
    }
    
    /// @custom:selector    0xae33c5f3
    /// @custom:signature   Unresolved_ae33c5f3(uint256 arg0) public pure returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_ae33c5f3(uint256 arg0) public pure returns (uint256) {
        require(arg0 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg0] <= 0xffffffffffffffff);
        uint256 var_d = (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & msg.data[0x04 + arg0] + 0x1f) + (0x20 + var_d) + 0x60;
        return keccak256(memory[0x20 + var_d:0x20 + var_d + var_h]);
    }
    
    /// @custom:selector    0xb63274f3
    /// @custom:signature   Unresolved_b63274f3(uint256 arg0, address arg1) public view returns (bytes memory)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_b63274f3(uint256 arg0, address arg1) public view returns (bytes memory) {
        require(arg0 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg0] <= 0xffffffffffffffff);
        if (msg.data[0x04 + arg0] <= 0xffffffffffffffff) {
            if (0 >= msg.data[0x04 + arg0]) {
                return abi.encodePacked(0x20, var_f);
            } else {
                if (0 < msg.data[0x04 + arg0]) {
                    require(0x04 + arg0 + 0x20 + 0x20 - (0x04 + arg0 + 0x20) >= 0x20);
                    require(msg.data[0x04 + arg0 + 0x20] == address(msg.data[0x04 + arg0 + 0x20]));
                }
            }
        }
    }
    
    /// @custom:selector    0xf6c1d7dc
    /// @custom:signature   Unresolved_f6c1d7dc(uint256 arg0, address arg1) public view returns (bytes memory)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_f6c1d7dc(uint256 arg0, address arg1) public view returns (bytes memory) {
        require(arg0 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg0] <= 0xffffffffffffffff);
        if (msg.data[0x04 + arg0] <= 0xffffffffffffffff) {
            if (0 >= msg.data[0x04 + arg0]) {
                return abi.encodePacked(0x20, var_f);
            } else {
                if (0 < msg.data[0x04 + arg0]) {
                    require(0x04 + arg0 + 0x20 + 0x20 - (0x04 + arg0 + 0x20) >= 0x20);
                    require(msg.data[0x04 + arg0 + 0x20] == address(msg.data[0x04 + arg0 + 0x20]));
                }
            }
        }
    }
    
    /// @custom:selector    0xfc65b380
    /// @custom:signature   Unresolved_fc65b380(address arg0, uint256 arg1, uint256 arg2) public view returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    function Unresolved_fc65b380(address arg0, uint256 arg1, uint256 arg2) public view returns (uint256) {
        require(true);
        uint256 var_f = 0xa0 + var_f;
        uint256 var_f = 0xc0 + var_f;
        uint256 var_f = 0x62 + var_f;
        return keccak256(memory[0x20 + var_f:0x20 + var_f + var_o]);
    }
    
    /// @custom:selector    0xfed03289
    /// @custom:signature   Unresolved_fed03289(uint256 arg0, uint256 arg1) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_fed03289(uint256 arg0, uint256 arg1) public {
        if (!msg.value && (arg0 <= 0xffffffffffffffff && msg.data[0x04 + arg0] <= 0xffffffffffffffff)) {
            require(storage_map_e[msg.sender].field_0, "NOT_ADMIN");
            require(msg.data[0x04 + arg0], "EMPTY_ARRAY");
            if (0 >= msg.data[0x04 + arg0]) {
                uint256 var_f = (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & msg.data.length + 0x1f) + (0x20 + var_f) + 0x60;
                require(!storage_map_f[keccak256(memory[0x20 + var_f:0x20 + var_f + var_j])][msg.sender].field_0, "ALREADY_APPROVED");
                storage_map_f[keccak256(memory[0x20 + var_f:0x20 + var_f + var_j])][msg.sender] = 0x01 | 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00 & storage_map_f[keccak256(memory[0x20 + var_f:0x20 + var_f + var_j])][msg.sender];
                if (store_b == store_b * 0x02 / 0x02 | !0x02 && (0x02 <= store_b * 0x02 + 0x02 && (0 >= store_b && 0 < (store_b * 0x02 + 0x02) / 0x03)) && (0 && (0 < msg.data[0x04 + arg0] && 0 < msg.data[0x04 + arg0]))) {
                    require(0x04 + arg0 + 0x20 + 0x20 - (0x04 + arg0 + 0x20) >= 0x20);
                    require(msg.data[0x04 + arg0 + 0x20] == address(msg.data[0x04 + arg0 + 0x20]));
                }
            } else {
                if (0 < msg.data[0x04 + arg0]) {
                    require(0x04 + arg0 + 0x20 + 0x20 - (0x04 + arg0 + 0x20) >= 0x20);
                    require(msg.data[0x04 + arg0 + 0x20] == address(msg.data[0x04 + arg0 + 0x20]));
                    if (address(msg.data[0x04 + arg0 + 0x20])) {
                        revert("NOT_CONTRACT");
                    } else {
                        revert("ZERO_ADDR");
                    }
                }
            }
        }
        revert();
    }
    
    /// @custom:selector    0x025b22bc
    /// @custom:signature   updateImplementation(address arg0) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function updateImplementation(address arg0) public {
        require(true);
        require(storage_map_e[msg.sender].field_0, "NOT_ADMIN");
        require(arg0, "IMPL_ZERO");
        require(arg0.code.length, "IMPL_NOT_CONTRACT");
        uint256 var_f = (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & msg.data.length + 0x1f) + (0x20 + var_f) + 0x60;
        require(!storage_map_f[keccak256(memory[0x20 + var_f:0x20 + var_f + var_j])][msg.sender].field_0, "ALREADY_APPROVED");
        storage_map_f[keccak256(memory[0x20 + var_f:0x20 + var_f + var_j])][msg.sender] = 0x01 | 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00 & storage_map_f[keccak256(memory[0x20 + var_f:0x20 + var_f + var_j])][msg.sender];
        if (store_b == store_b * 0x02 / 0x02 | !0x02 && (0x02 <= store_b * 0x02 + 0x02 && (0 >= store_b && (0 >= (store_b * 0x02 + 0x02) / 0x03 && 0 >= store_b)))) {
            store_j = arg0 | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_j;
        }
    }
}
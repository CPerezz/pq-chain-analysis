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
    address store_b; // storage slot: 0x00
    bytes32 store_a; // storage slot: 0x03
    bytes32 store_d; // storage slot: 0x04
    uint256 public unresolved_affed0e0; // storage slot: 0x05
    
    mapping(address => bytes32) storage_map_f; // storage slot: 0x01
    mapping(address => uint8) storage_map_c; // storage slot: 0x02
    
    error CustomError_00000000();
    
    /// @custom:selector    0x3aecd0e3
    /// @custom:signature   getTokenBalance(address arg0) public returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function getTokenBalance(address arg0) public returns (uint256) {
        require(0x04 + (msg.data.length - 0x04) - 0x04 >= 0x20);
        require(true);
        if (arg0) {
            (bool success, bytes memory ret0) = address(arg0).Unresolved_70a08231(address(this)); // staticcall
            require(success);
            uint256 var_c = var_c + (ret0.length + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
            require(var_c + ret0.length - var_c >= 0x20);
            return var_e;
        } else {
            return address(this).balance;
        }
    }
    
    /// @custom:selector    0x96c82e57
    /// @custom:signature   totalWeight() public view returns (uint256)
    function totalWeight() public view returns (uint256) {
        return store_a;
    }
    
    /// @custom:selector    0x025e7c27
    /// @custom:signature   Unresolved_025e7c27(uint256 arg0) public view returns (address)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_025e7c27(uint256 arg0) public view returns (address) {
        require(0x04 + (msg.data.length - 0x04) - 0x04 >= 0x20);
        require(arg0 < store_b);
        return store_b[arg0].field_0.field_0;
    }
    
    /// @custom:selector    0x2f54bf6e
    /// @custom:signature   Unresolved_2f54bf6e(address arg0) public view returns (bool)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_2f54bf6e(address arg0) public view returns (bool) {
        require(0x04 + (msg.data.length - 0x04) - 0x04 >= 0x20);
        require(true);
        return storage_map_c[arg0].field_0;
    }
    
    /// @custom:selector    0x42cde4e8
    /// @custom:signature   Unresolved_42cde4e8() public view returns (uint256)
    function Unresolved_42cde4e8() public view returns (uint256) {
        return store_d;
    }
    
    /// @custom:selector    0x84d2176c
    /// @custom:signature   Unresolved_84d2176c(address arg0, uint256 arg1, uint256 arg2, uint256 arg3, uint256 arg4) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    function Unresolved_84d2176c(address arg0, uint256 arg1, uint256 arg2, uint256 arg3, uint256 arg4) public {
        require(0x04 + (msg.data.length - 0x04) - 0x04 >= 0xa0);
        require(true);
        require(arg1 <= 0xffffffffffffffff);
        require(0x04 + arg1 + 0x1f < 0x04 + (msg.data.length - 0x04));
        require(msg.data[0x04 + arg1] <= 0xffffffffffffffff);
        require(0x04 + arg1 + 0x20 + msg.data[0x04 + arg1] * 0x20 <= 0x04 + (msg.data.length - 0x04));
        require(arg2 <= 0xffffffffffffffff);
        require(0x04 + arg2 + 0x1f < 0x04 + (msg.data.length - 0x04));
        require(msg.data[0x04 + arg2] <= 0xffffffffffffffff);
        require(0x04 + arg2 + 0x20 + msg.data[0x04 + arg2] * 0x20 <= 0x04 + (msg.data.length - 0x04));
        require(arg3 <= 0xffffffffffffffff);
        require(0x04 + arg3 + 0x1f < 0x04 + (msg.data.length - 0x04));
        if (msg.data[0x04 + arg3] <= 0xffffffffffffffff && !(var_a + ((msg.data[0x04 + arg3] + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) + 0x20 + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) > 0xffffffffffffffff | var_a + ((msg.data[0x04 + arg3] + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) + 0x20 + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < var_a)) {
            uint256 var_a = var_a + ((msg.data[0x04 + arg3] + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) + 0x20 + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
            require(0x04 + arg3 + 0x20 + msg.data[0x04 + arg3] <= 0x04 + (msg.data.length - 0x04));
            uint256 var_c = msg.data[0x04 + arg3 + 0x20:0x04 + arg3 + 0x20 + msg.data[0x04 + arg3]];
            require(arg4 <= 0xffffffffffffffff);
            require(0x04 + arg4 + 0x1f < 0x04 + (msg.data.length - 0x04));
            require(msg.data[0x04 + arg4] <= 0xffffffffffffffff);
            require(0x04 + arg4 + 0x20 + msg.data[0x04 + arg4] * 0x20 <= 0x04 + (msg.data.length - 0x04));
            require(storage_map_c[msg.sender].field_0, "not owner");
            require(msg.data[0x04 + arg4] > 0, "Not enough signatures");
            require(msg.data[0x04 + arg1] == msg.data[0x04 + arg2], "tos and amounts length mismatch");
            require(msg.data[0x04 + arg1] <= 0x64, "Too many destinations to avoid Out of Gas");
            if (0 >= msg.data[0x04 + arg1]) {
                uint256 var_a = 0x20 + var_a + 0x20 + 0x20;
                require(msg.data[0x04 + arg2] <= 0x07ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff);
                uint256 var_a = 0x20 + var_a + 0x20 + 0x20 + msg.data[0x04 + arg2] * 0x20;
                uint256 var_a = 0x20 + var_a + 0xc0;
                if (unresolved_affed0e0 - type(uint256).max) {
                    unresolved_affed0e0 += 0x01;
                    if (msg.data[0x04 + arg4] <= 0xffffffffffffffff) {
                        if (0 >= msg.data[0x04 + arg4]) {
                            require(0 >= store_d, "cannot execute tx: weight not enough");
                            if (0 < msg.data[0x04 + arg1] && 0 < msg.data[0x04 + arg1]) {
                                require(0x04 + arg1 + 0x20 + 0x20 - (0x04 + arg1 + 0x20) >= 0x20);
                            }
                        } else {
                            if (0 < msg.data[0x04 + arg4]) {
                                require(msg.data[0x04 + arg4 + 0x20] < msg.data.length - (0x04 + arg4 + 0x20) - 0x1f);
                                require(msg.data[0x04 + arg4 + 0x20 + msg.data[0x04 + arg4 + 0x20]] <= 0xffffffffffffffff);
                                require(0x04 + arg4 + 0x20 + msg.data[0x04 + arg4 + 0x20] + 0x20 <= msg.data.length - msg.data[0x04 + arg4 + 0x20 + msg.data[0x04 + arg4 + 0x20]]);
                                uint256 var_z = msg.data[0x04 + arg4 + 0x20 + msg.data[0x04 + arg4 + 0x20] + 0x20:0x04 + arg4 + 0x20 + msg.data[0x04 + arg4 + 0x20] + 0x20 + msg.data[0x04 + arg4 + 0x20 + msg.data[0x04 + arg4 + 0x20]]];
                                if (var_ah <= 0x7fffffffffffffffffffffffffffffff5d576e7357a4501ddfe92f46681b20a0) {
                                    uint256 var_a = 0x20 + var_a;
                                    require(memory[0x20]);
                                } else {
                                    if (0 <= 0x03 && 0x03 <= 0x03) {
                                        if (!0x03) {
                                            require(storage_map_c[0].field_0, "Invalid signer");
                                            if (0 < 0 && 0 < var_p) {
                                                require(address(var_z), "Duplicate signature");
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
                            }
                        }
                    }
                }
            } else {
                require(msg.data[0x04 + arg1 + 0x20] == address(msg.data[0x04 + arg1 + 0x20]));
            }
        }
    }
    
    /// @custom:selector    0xa0e67e2b
    /// @custom:signature   Unresolved_a0e67e2b() public view returns (bytes memory)
    function Unresolved_a0e67e2b() public view returns (bytes memory) {
        uint256 var_a = var_a + (0x20 + 0x20 * store_b);
        return abi.encodePacked(var_a + 0x20 - var_a, var_f);
    }
    
    /// @custom:selector    0xabde249a
    /// @custom:signature   Unresolved_abde249a(address arg0, uint256 arg1, uint256 arg2, uint256 arg3) public view returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    function Unresolved_abde249a(address arg0, uint256 arg1, uint256 arg2, uint256 arg3) public view returns (uint256) {
        require(0x04 + (msg.data.length - 0x04) - 0x04 >= 0x80);
        require(true);
        require(arg1 <= 0xffffffffffffffff);
        require(0x04 + arg1 + 0x1f < 0x04 + (msg.data.length - 0x04));
        require(msg.data[0x04 + arg1] <= 0xffffffffffffffff);
        require(0x04 + arg1 + 0x20 + msg.data[0x04 + arg1] * 0x20 <= 0x04 + (msg.data.length - 0x04));
        require(arg2 <= 0xffffffffffffffff);
        require(0x04 + arg2 + 0x1f < 0x04 + (msg.data.length - 0x04));
        require(msg.data[0x04 + arg2] <= 0xffffffffffffffff);
        require(0x04 + arg2 + 0x20 + msg.data[0x04 + arg2] * 0x20 <= 0x04 + (msg.data.length - 0x04));
        require(arg3 <= 0xffffffffffffffff);
        require(0x04 + arg3 + 0x1f < 0x04 + (msg.data.length - 0x04));
        if (msg.data[0x04 + arg3] <= 0xffffffffffffffff && !(var_a + ((msg.data[0x04 + arg3] + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) + 0x20 + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) > 0xffffffffffffffff | var_a + ((msg.data[0x04 + arg3] + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) + 0x20 + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < var_a)) {
            uint256 var_a = var_a + ((msg.data[0x04 + arg3] + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) + 0x20 + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
            require(0x04 + arg3 + 0x20 + msg.data[0x04 + arg3] <= 0x04 + (msg.data.length - 0x04));
            if (0 >= msg.data[0x04 + arg1]) {
                uint256 var_a = 0x20 + var_a + 0x20 + 0x20;
                require(msg.data[0x04 + arg2] <= 0x07ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff);
                uint256 var_a = 0x20 + var_a + 0x20 + 0x20 + msg.data[0x04 + arg2] * 0x20;
                uint256 var_a = 0x20 + var_a + 0xc0;
                uint256 var_a = 0x20 + var_a + 0x02 + 0x20 + 0x20;
                return keccak256(memory[0x20 + var_a:0x20 + var_a + var_n]);
            } else {
                require(msg.data[0x04 + arg1 + 0x20] == address(msg.data[0x04 + arg1 + 0x20]));
            }
        }
    }
    
    /// @custom:selector    0xe75235b8
    /// @custom:signature   Unresolved_e75235b8() public view returns (uint256)
    function Unresolved_e75235b8() public view returns (uint256) {
        return store_d;
    }
    
    /// @custom:selector    0xa7cac846
    /// @custom:signature   weights(address arg0) public view returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function weights(address arg0) public view returns (uint256) {
        require(0x04 + (msg.data.length - 0x04) - 0x04 >= 0x20);
        require(true);
        return storage_map_f[arg0];
    }
}
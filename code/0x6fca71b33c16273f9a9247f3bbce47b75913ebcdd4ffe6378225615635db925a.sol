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
    uint256 public constant gateway = 478568395281516079155307881018655283916722963820;
    uint256 public constant unresolved_3644e515 = 97920490459989735978251215405393054528363175005644826501770211634142021869793;
    
    uint256 tstore_a; // storage slot: unknown
    
    error InstructionAlreadyDeactivated();
    event InstructionDeactivated(bytes32);
    
    /// @custom:selector    0x01ffc9a7
    /// @custom:signature   Unresolved_01ffc9a7(uint32 arg0) public pure returns (bool)
    /// @param              arg0 ["uint32", "bytes4", "int32"]
    function Unresolved_01ffc9a7(uint32 arg0) public pure returns (bool) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x20);
        require(!(arg0 - (arg0 & 0xffffffff00000000000000000000000000000000000000000000000000000000)));
        if ((arg0 & 0xffffffff00000000000000000000000000000000000000000000000000000000) != 0x01ffc9a700000000000000000000000000000000000000000000000000000000) {
            return 0x8734446d00000000000000000000000000000000000000000000000000000000 == (arg0 & 0xffffffff00000000000000000000000000000000000000000000000000000000);
        } else {
            return (arg0 & 0xffffffff00000000000000000000000000000000000000000000000000000000) == 0x01ffc9a700000000000000000000000000000000000000000000000000000000;
        }
    }
    
    /// @custom:selector    0x1626ba7e
    /// @custom:signature   Unresolved_1626ba7e(uint256 arg0, uint256 arg1, uint248 arg2) public payable returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint248", "bytes31", "int248"]
    function Unresolved_1626ba7e(uint256 arg0, uint256 arg1, uint248 arg2) public payable returns (uint256) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x40);
        require(arg1 <= 0xffffffffffffffff);
        require(arg1 + 0x23 < msg.data.length);
        require(msg.data[0x04 + arg1] <= 0xffffffffffffffff);
        require(arg1 + msg.data[0x04 + arg1] + 0x24 <= msg.data.length);
        if (0x40 == msg.data[0x04 + arg1]) {
            if (address(this) - address(var_e)) {
                return 0;
            } else {
                return 0x1626ba7e00000000000000000000000000000000000000000000000000000000;
            }
        }
    }
    
    /// @custom:selector    0x33736e60
    /// @custom:signature   Unresolved_33736e60(uint256 arg0, uint256 arg1, address arg2, address arg3, uint256 arg4, uint256 arg5) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg3 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    /// @param              arg5 ["uint256", "bytes32", "int256"]
    function Unresolved_33736e60(uint256 arg0, uint256 arg1, address arg2, address arg3, uint256 arg4, uint256 arg5) public payable {
        require(msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc >= 0x60);
        require(arg0 <= 0xffffffffffffffff);
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + (msg.data.length - arg0) >= 0xe0);
        require(0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffdc + msg.data.length >= 0x40);
        require(!tstore_a, CustomError_3ee5aeb5());
        tstore_a = 0x01;
        require(!(msg.sender - 0x53d3bfc0d6b9e590756e1681b378e92f4ff4856c), CustomError_67db449e());
        require(!(msg.data[0x04 + arg0 + 0x40] - address(msg.data[0x04 + arg0 + 0x40])));
        require(!(msg.data[0x04 + arg0 + 0x60] - address(msg.data[0x04 + arg0 + 0x60])));
        require(msg.data[0x04 + arg0 + 0xa0] < msg.data.length - (0x04 + arg0) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe1);
        require(msg.data[0x04 + arg0 + msg.data[0x04 + arg0 + 0xa0]] <= 0xffffffffffffffff);
        require(0x20 + (0x04 + arg0 + msg.data[0x04 + arg0 + 0xa0]) <= msg.data.length - msg.data[0x04 + arg0 + msg.data[0x04 + arg0 + 0xa0]]);
        uint256 var_c = msg.data[0x20 + (0x04 + arg0 + msg.data[0x04 + arg0 + 0xa0]):0x20 + (0x04 + arg0 + msg.data[0x04 + arg0 + 0xa0]) + msg.data[0x04 + arg0 + msg.data[0x04 + arg0 + 0xa0]]];
        uint256 var_i = msg.data[0x04 + arg0 + 0x80];
        require(msg.data[0x04 + arg0 + 0x20], CustomError_10dfc033());
        require(msg.data[0x04 + arg0 + 0x20] == block.chainid, CustomError_10dfc033());
        var_k = keccak256(memory[var_b:var_b + 0xe0]);
        (bool success, bytes memory ret0) = address(0x818b6a98f38e5fc2bab53174ab4d828bb9cde214).getExecutionState(var_k); // staticcall
        require(success);
        if (success) {
            if (!(var_b + 0x60 > 0xffffffffffffffff | var_b + 0x60 < var_b)) {
                uint256 var_b = var_b + 0x60;
                require(var_b + 0x60 - var_b >= 0x60);
                if (!(var_b + 0x60 > 0xffffffffffffffff | var_b + 0x60 < var_b)) {
                    uint256 var_b = var_b + 0x60;
                    require(var_c < 0x03);
                    require(var_m - uint120(var_m));
                }
            }
        } else {
            if (0x4e487b7100000000000000000000000000000000000000000000000000000000 < 0x03) {
                require(!0x4e487b7100000000000000000000000000000000000000000000000000000000, CustomError_a8dea503());
                if (!uint120(var_n)) {
                    require(!(address(var_r) - address(this)), CustomError_8baa579f());
                    require(address(0x818b6a98f38e5fc2bab53174ab4d828bb9cde214).code.length);
                    (bool success, bytes memory ret0) = address(0x818b6a98f38e5fc2bab53174ab4d828bb9cde214).deactivateStorage(var_i); // call
                    require(success);
                } else {
                    require(!(msg.data[0x04 + arg0 + 0x40] - address(msg.data[0x04 + arg0 + 0x40])));
                    require(msg.data[0x04 + arg0 + 0x40] - address(msg.data[0x04 + arg0 + 0x40]));
                }
            }
        }
    }
    
    /// @custom:selector    0x5d6ff100
    /// @custom:signature   Unresolved_5d6ff100(uint256 arg0, uint256 arg1, address arg2, address arg3, uint256 arg4, uint256 arg5) public payable returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg3 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    /// @param              arg5 ["uint256", "bytes32", "int256"]
    function Unresolved_5d6ff100(uint256 arg0, uint256 arg1, address arg2, address arg3, uint256 arg4, uint256 arg5) public payable returns (uint256) {
        require(msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc >= 0x60);
        require(arg0 <= 0xffffffffffffffff);
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + (msg.data.length - arg0) >= 0xe0);
        require(0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffdc + msg.data.length >= 0x40);
        require(!tstore_a, CustomError_3ee5aeb5());
        tstore_a = 0x01;
        require(!(msg.sender - 0x53d3bfc0d6b9e590756e1681b378e92f4ff4856c), CustomError_67db449e());
        require(!(msg.data[0x04 + arg0 + 0x40] - address(msg.data[0x04 + arg0 + 0x40])));
        require(!(msg.data[0x04 + arg0 + 0x60] - address(msg.data[0x04 + arg0 + 0x60])));
        require(msg.data[0x04 + arg0 + 0xa0] < msg.data.length - (0x04 + arg0) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe1);
        require(msg.data[0x04 + arg0 + msg.data[0x04 + arg0 + 0xa0]] <= 0xffffffffffffffff);
        require(0x20 + (0x04 + arg0 + msg.data[0x04 + arg0 + 0xa0]) <= msg.data.length - msg.data[0x04 + arg0 + msg.data[0x04 + arg0 + 0xa0]]);
        uint256 var_c = msg.data[0x20 + (0x04 + arg0 + msg.data[0x04 + arg0 + 0xa0]):0x20 + (0x04 + arg0 + msg.data[0x04 + arg0 + 0xa0]) + msg.data[0x04 + arg0 + msg.data[0x04 + arg0 + 0xa0]]];
        require(msg.data[0x04 + arg0 + 0x20], CustomError_10dfc033());
        require(block.chainid == msg.data[0x04 + arg0 + 0x20], CustomError_10dfc033());
        var_k = keccak256(memory[var_b:var_b + 0xe0]);
        (bool success, bytes memory ret0) = address(0x818b6a98f38e5fc2bab53174ab4d828bb9cde214).isDeactivated(var_k); // staticcall
        require(success);
        if (success) {
            if (!(var_b + 0x20 > 0xffffffffffffffff | var_b + 0x20 < var_b)) {
                uint256 var_b = var_b + 0x20;
                require(var_b + 0x20 - var_b >= 0x20);
                require(var_c - var_c, CustomError_a8dea503());
            }
        } else {
            var_a = keccak256(memory[var_b:var_b + 0x42]);
            uint256 var_b = var_b;
            require(!(address(var_q) - address(this)), CustomError_8baa579f());
            require(address(0x818b6a98f38e5fc2bab53174ab4d828bb9cde214).code.length);
            var_k = keccak256(memory[var_b:var_b + 0xe0]);
            (bool success, bytes memory ret0) = address(0x818b6a98f38e5fc2bab53174ab4d828bb9cde214).deactivateStorage(var_k); // call
            require(success);
            if (success) {
                if (!(var_b > 0xffffffffffffffff | var_b < var_b)) {
                    emit InstructionDeactivated(var_k);
                    tstore_a = 0;
                    return ;
                }
            } else {
                emit InstructionDeactivated(var_k);
                tstore_a = 0;
                return ;
            }
        }
    }
}
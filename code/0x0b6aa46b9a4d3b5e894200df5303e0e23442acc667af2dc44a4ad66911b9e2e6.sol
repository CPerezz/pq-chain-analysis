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
    uint256 public constant delegationManager = 1253728258288099828743840401154950888485885869491;
    uint256 public constant unresolved_32c3617e = 1389470932663520534368314725810299040573841709281;
    uint256 public constant unresolved_b0d691fe = 383729645941358223586800115189053225969362399496;
    uint256 public constant unresolved_bbaf94f3 = 1;
    bytes public constant unresolved_ffa1ad74 = 0xBytes([49, 46, 50, 46, 48]);
    
    error CustomError_00000000();
    
    /// @custom:selector    0x01ffc9a7
    /// @custom:signature   Unresolved_01ffc9a7(uint32 arg0) public pure returns (bool)
    /// @param              arg0 ["uint32", "bytes4", "int32"]
    function Unresolved_01ffc9a7(uint32 arg0) public pure returns (bool) {
        require(msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc >= 0x20);
        require(!(arg0 - (arg0 & 0xffffffff00000000000000000000000000000000000000000000000000000000)));
        if ((arg0 & 0xffffffff00000000000000000000000000000000000000000000000000000000) != 0x01ffc9a700000000000000000000000000000000000000000000000000000000) {
            return (arg0 & 0xffffffff00000000000000000000000000000000000000000000000000000000) == 0x150b7a0200000000000000000000000000000000000000000000000000000000;
        } else {
            return (arg0 & 0xffffffff00000000000000000000000000000000000000000000000000000000) == 0x01ffc9a700000000000000000000000000000000000000000000000000000000;
        }
    }
    
    /// @custom:selector    0x150b7a02
    /// @custom:signature   Unresolved_150b7a02(address arg0, address arg1, uint256 arg2) public pure returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    function Unresolved_150b7a02(address arg0, address arg1, uint256 arg2) public pure returns (uint256) {
        require(msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc >= 0x80);
        require(!(arg0 - arg0));
        require(!(arg1 - arg1));
        require(arg3 <= 0xffffffffffffffff);
        if (msg.data[0x04 + arg3] <= 0xffffffffffffffff && !(var_c + (0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + msg.data[0x04 + arg3]) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) > 0xffffffffffffffff | var_c + (0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + msg.data[0x04 + arg3]) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < var_c)) {
            uint256 var_d = msg.data[0x04 + arg3];
            return 0x150b7a0200000000000000000000000000000000000000000000000000000000;
        }
    }
    
    /// @custom:selector    0x1626ba7e
    /// @custom:signature   Unresolved_1626ba7e(uint256 arg0, uint256 arg1) public payable returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_1626ba7e(uint256 arg0, uint256 arg1) public payable returns (uint256) {
        require(msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc >= 0x40);
        require(arg1 <= 0xffffffffffffffff);
        if (msg.data[0x04 + arg1] <= 0xffffffffffffffff && !(var_c + (0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + msg.data[0x04 + arg1]) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) > 0xffffffffffffffff | var_c + (0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + msg.data[0x04 + arg1]) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < var_c)) {
            uint256 var_d = msg.data[0x04 + arg1];
            uint256 var_e = msg.data[0x04 + arg1 + 0x20:0x04 + arg1 + 0x20 + var_d];
            if (var_g > 0x7fffffffffffffffffffffffffffffff5d576e7357a4501ddfe92f46681b20a0) {
                require(0x03 >= 0x04, CustomError_d78bce0c());
            } else {
                require(memory[0x20]);
            }
        }
    }
    
    /// @custom:selector    0x19822f7c
    /// @custom:signature   Unresolved_19822f7c(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3) public payable returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg8 ["uint256", "bytes32", "int256"]
    function Unresolved_19822f7c(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3) public payable returns (uint256) {
        require(msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc >= 0x60);
        require(arg0 <= 0xffffffffffffffff);
        require(msg.data.length - arg0 + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc >= 0x0120);
        require(!(msg.sender - 0x4337084d9e255ff0702461cf8895ce9e3b5ff108), "account: not from EntryPoint");
        require(msg.data[arg0 + 0x0104] < msg.data.length - (0x04 + arg0) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe1);
        require(msg.data[0x04 + arg0 + msg.data[arg0 + 0x0104]] <= 0xffffffffffffffff);
        require(0x20 + (0x04 + arg0 + msg.data[arg0 + 0x0104]) <= msg.data.length - msg.data[0x04 + arg0 + msg.data[arg0 + 0x0104]]);
        if (msg.data[0x04 + arg0 + msg.data[arg0 + 0x0104]] <= 0xffffffffffffffff && !(var_g + (0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + msg.data[0x04 + arg0 + msg.data[arg0 + 0x0104]]) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) > 0xffffffffffffffff | var_g + (0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + msg.data[0x04 + arg0 + msg.data[arg0 + 0x0104]]) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < var_g)) {
            uint256 var_a = msg.data[0x04 + arg0 + msg.data[arg0 + 0x0104]];
            uint256 var_h = msg.data[0x20 + (0x04 + arg0 + msg.data[arg0 + 0x0104]):0x20 + (0x04 + arg0 + msg.data[arg0 + 0x0104]) + var_a];
            if (var_j > 0x7fffffffffffffffffffffffffffffff5d576e7357a4501ddfe92f46681b20a0) {
                require(0x03 >= 0x04, CustomError_d78bce0c());
            } else {
                require(memory[0x20]);
            }
        }
    }
    
    /// @custom:selector    0x27bea2c6
    /// @custom:signature   Unresolved_27bea2c6(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    function Unresolved_27bea2c6(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3) public payable {
        require(msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc >= 0x20);
        require(arg0 <= 0xffffffffffffffff);
        require(arg0 + 0x23 < msg.data.length);
        require(msg.data[0x04 + arg0] <= 0xffffffffffffffff);
        require(arg0 + (msg.data[0x04 + arg0] << 0x05) + 0x24 <= msg.data.length);
        require(msg.sender != address(this), "not from self or EntryPoint");
        require(msg.sender == 0x4337084d9e255ff0702461cf8895ce9e3b5ff108, "not from self or EntryPoint");
        if (0 < msg.data[0x04 + arg0]) {
            if (0 < msg.data[0x04 + arg0]) {
                require(msg.data[0x24 + arg0] < msg.data.length - (0x24 + arg0) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffa1);
                require(!(msg.data[0x24 + arg0 + msg.data[0x24 + arg0]] - address(msg.data[0x24 + arg0 + msg.data[0x24 + arg0]])));
                require(msg.data[0x24 + arg0 + msg.data[0x24 + arg0] + 0x40] < msg.data.length - (0x24 + arg0 + msg.data[0x24 + arg0]) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe1);
                require(msg.data[0x24 + arg0 + msg.data[0x24 + arg0] + msg.data[0x24 + arg0 + msg.data[0x24 + arg0] + 0x40]] <= 0xffffffffffffffff);
                require(0x20 + (0x24 + arg0 + msg.data[0x24 + arg0] + msg.data[0x24 + arg0 + msg.data[0x24 + arg0] + 0x40]) <= msg.data.length - msg.data[0x24 + arg0 + msg.data[0x24 + arg0] + msg.data[0x24 + arg0 + msg.data[0x24 + arg0] + 0x40]]);
                if (msg.data[0x24 + arg0 + msg.data[0x24 + arg0] + msg.data[0x24 + arg0 + msg.data[0x24 + arg0] + 0x40]] <= 0xffffffffffffffff && !(var_g + (0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + msg.data[0x24 + arg0 + msg.data[0x24 + arg0] + msg.data[0x24 + arg0 + msg.data[0x24 + arg0] + 0x40]]) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) > 0xffffffffffffffff | var_g + (0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + msg.data[0x24 + arg0 + msg.data[0x24 + arg0] + msg.data[0x24 + arg0 + msg.data[0x24 + arg0] + 0x40]]) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < var_g)) {
                    require(0x20 + (0x24 + arg0 + msg.data[0x24 + arg0] + msg.data[0x24 + arg0 + msg.data[0x24 + arg0] + 0x40]) + msg.data[0x24 + arg0 + msg.data[0x24 + arg0] + msg.data[0x24 + arg0 + msg.data[0x24 + arg0] + 0x40]] <= msg.data.length);
                    payable(address(msg.data[0x24 + arg0 + msg.data[0x24 + arg0]])).transfer(msg.data[0x24 + arg0 + msg.data[0x24 + arg0] + 0x20]);
                }
            }
        } else {
            require(address(0xf362080ff1c17bc9f7a00acc3c091806e0cb98e1).code.length);
            (bool success, bytes memory ret0) = address(0xf362080ff1c17bc9f7a00acc3c091806e0cb98e1).touch(); // call
            require(success);
        }
    }
    
    /// @custom:selector    0x34fcd5be
    /// @custom:signature   Unresolved_34fcd5be(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    function Unresolved_34fcd5be(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3) public payable {
        require(msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc >= 0x20);
        require(arg0 <= 0xffffffffffffffff);
        require(arg0 + 0x23 < msg.data.length);
        require(msg.data[0x04 + arg0] <= 0xffffffffffffffff);
        require(arg0 + (msg.data[0x04 + arg0] << 0x05) + 0x24 <= msg.data.length);
        require(msg.sender != address(this), "not from self or EntryPoint");
        require(msg.sender == 0x4337084d9e255ff0702461cf8895ce9e3b5ff108, "not from self or EntryPoint");
        if (0 < msg.data[0x04 + arg0]) {
            if (0 < msg.data[0x04 + arg0]) {
                require(msg.data[0x24 + arg0] < msg.data.length - (0x24 + arg0) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffa1);
                require(!(msg.data[0x24 + arg0 + msg.data[0x24 + arg0]] - address(msg.data[0x24 + arg0 + msg.data[0x24 + arg0]])));
                require(msg.data[0x24 + arg0 + msg.data[0x24 + arg0] + 0x40] < msg.data.length - (0x24 + arg0 + msg.data[0x24 + arg0]) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe1);
                require(msg.data[0x24 + arg0 + msg.data[0x24 + arg0] + msg.data[0x24 + arg0 + msg.data[0x24 + arg0] + 0x40]] <= 0xffffffffffffffff);
                require(0x20 + (0x24 + arg0 + msg.data[0x24 + arg0] + msg.data[0x24 + arg0 + msg.data[0x24 + arg0] + 0x40]) <= msg.data.length - msg.data[0x24 + arg0 + msg.data[0x24 + arg0] + msg.data[0x24 + arg0 + msg.data[0x24 + arg0] + 0x40]]);
                if (msg.data[0x24 + arg0 + msg.data[0x24 + arg0] + msg.data[0x24 + arg0 + msg.data[0x24 + arg0] + 0x40]] <= 0xffffffffffffffff && !(var_g + (0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + msg.data[0x24 + arg0 + msg.data[0x24 + arg0] + msg.data[0x24 + arg0 + msg.data[0x24 + arg0] + 0x40]]) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) > 0xffffffffffffffff | var_g + (0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + msg.data[0x24 + arg0 + msg.data[0x24 + arg0] + msg.data[0x24 + arg0 + msg.data[0x24 + arg0] + 0x40]]) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < var_g)) {
                    require(0x20 + (0x24 + arg0 + msg.data[0x24 + arg0] + msg.data[0x24 + arg0 + msg.data[0x24 + arg0] + 0x40]) + msg.data[0x24 + arg0 + msg.data[0x24 + arg0] + msg.data[0x24 + arg0 + msg.data[0x24 + arg0] + 0x40]] <= msg.data.length);
                    payable(address(msg.data[0x24 + arg0 + msg.data[0x24 + arg0]])).transfer(msg.data[0x24 + arg0 + msg.data[0x24 + arg0] + 0x20]);
                    require(!(msg.data[0x04 + arg0] - 0x01), CustomError_5a154675());
                }
            }
        } else {
            require(address(0xf362080ff1c17bc9f7a00acc3c091806e0cb98e1).code.length);
            (bool success, bytes memory ret0) = address(0xf362080ff1c17bc9f7a00acc3c091806e0cb98e1).touch(); // call
            require(success);
        }
    }
    
    /// @custom:selector    0x6296a5dc
    /// @custom:signature   Unresolved_6296a5dc(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    function Unresolved_6296a5dc(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3) public payable {
        require(msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc >= 0x20);
        require(arg0 <= 0xffffffffffffffff);
        require(arg0 + 0x23 < msg.data.length);
        require(msg.data[0x04 + arg0] <= 0xffffffffffffffff);
        require(arg0 + (msg.data[0x04 + arg0] << 0x05) + 0x24 <= msg.data.length);
        require(!(msg.sender - 0xf362080ff1c17bc9f7a00acc3c091806e0cb98e1), CustomError_e2502ab1());
        if (0 < msg.data[0x04 + arg0] && 0 < msg.data[0x04 + arg0]) {
            require(msg.data[0x24 + arg0] < msg.data.length - (0x24 + arg0) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffa1);
            require(!(msg.data[0x24 + arg0 + msg.data[0x24 + arg0]] - address(msg.data[0x24 + arg0 + msg.data[0x24 + arg0]])));
            require(msg.data[0x24 + arg0 + msg.data[0x24 + arg0] + 0x40] < msg.data.length - (0x24 + arg0 + msg.data[0x24 + arg0]) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe1);
            require(msg.data[0x24 + arg0 + msg.data[0x24 + arg0] + msg.data[0x24 + arg0 + msg.data[0x24 + arg0] + 0x40]] <= 0xffffffffffffffff);
            require(0x20 + (0x24 + arg0 + msg.data[0x24 + arg0] + msg.data[0x24 + arg0 + msg.data[0x24 + arg0] + 0x40]) <= msg.data.length - msg.data[0x24 + arg0 + msg.data[0x24 + arg0] + msg.data[0x24 + arg0 + msg.data[0x24 + arg0] + 0x40]]);
            if (msg.data[0x24 + arg0 + msg.data[0x24 + arg0] + msg.data[0x24 + arg0 + msg.data[0x24 + arg0] + 0x40]] <= 0xffffffffffffffff && !(var_c + (0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + msg.data[0x24 + arg0 + msg.data[0x24 + arg0] + msg.data[0x24 + arg0 + msg.data[0x24 + arg0] + 0x40]]) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) > 0xffffffffffffffff | var_c + (0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + msg.data[0x24 + arg0 + msg.data[0x24 + arg0] + msg.data[0x24 + arg0 + msg.data[0x24 + arg0] + 0x40]]) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < var_c)) {
                require(0x20 + (0x24 + arg0 + msg.data[0x24 + arg0] + msg.data[0x24 + arg0 + msg.data[0x24 + arg0] + 0x40]) + msg.data[0x24 + arg0 + msg.data[0x24 + arg0] + msg.data[0x24 + arg0 + msg.data[0x24 + arg0] + 0x40]] <= msg.data.length);
                payable(address(msg.data[0x24 + arg0 + msg.data[0x24 + arg0]])).transfer(msg.data[0x24 + arg0 + msg.data[0x24 + arg0] + 0x20]);
                require(!(msg.data[0x04 + arg0] - 0x01), CustomError_5a154675());
            }
        }
    }
    
    /// @custom:selector    0xb61d27f6
    /// @custom:signature   Unresolved_b61d27f6(address arg0, uint256 arg1, uint256 arg2) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    function Unresolved_b61d27f6(address arg0, uint256 arg1, uint256 arg2) public payable {
        require(msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc >= 0x60);
        require(!(arg0 - arg0));
        require(arg2 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg2] <= 0xffffffffffffffff);
        if (msg.sender != address(this)) {
            require(msg.sender == 0x4337084d9e255ff0702461cf8895ce9e3b5ff108, "not from self or EntryPoint");
            if (msg.data[0x04 + arg2] <= 0xffffffffffffffff && !(var_g + (0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + msg.data[0x04 + arg2]) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) > 0xffffffffffffffff | var_g + (0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + msg.data[0x04 + arg2]) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < var_g)) {
                uint256 var_a = msg.data[0x04 + arg2];
                payable(address(arg0)).transfer(arg1);
                if (!success) {
                    uint256 var_g = var_g + ret0.length + 0x20;
                    revert();
                } else {
                    require(address(0xf362080ff1c17bc9f7a00acc3c091806e0cb98e1).code.length);
                    (bool success, bytes memory ret0) = address(0xf362080ff1c17bc9f7a00acc3c091806e0cb98e1).touch(); // call
                    require(success);
                }
            }
        } else {
            require(msg.sender == address(this), "not from self or EntryPoint");
            if (msg.data[0x04 + arg2] <= 0xffffffffffffffff && !(var_g + (0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + msg.data[0x04 + arg2]) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) > 0xffffffffffffffff | var_g + (0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + msg.data[0x04 + arg2]) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < var_g)) {
                require(0x04 + arg2 + 0x20 + msg.data[0x04 + arg2] > msg.data.length);
            }
        }
    }
    
    /// @custom:selector    0xbc197c81
    /// @custom:signature   Unresolved_bc197c81(address arg0, address arg1, uint256 arg2, uint256 arg3) public pure
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    function Unresolved_bc197c81(address arg0, address arg1, uint256 arg2, uint256 arg3) public pure {
        require(msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc >= 0xa0);
        require(!(arg0 - arg0));
        require(!(arg1 - arg1));
        require(arg2 <= 0xffffffffffffffff);
        if (msg.data[0x04 + arg2] <= 0xffffffffffffffff && (!(var_c + (0x20 + (msg.data[0x04 + arg2] << 0x05) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) > 0xffffffffffffffff | var_c + (0x20 + (msg.data[0x04 + arg2] << 0x05) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < var_c) && 0x20 + (0x04 + arg2) >= 0x04 + arg2 + (msg.data[0x04 + arg2] << 0x05) + 0x20)) {
            require(arg3 > 0xffffffffffffffff);
        }
    }
    
    /// @custom:selector    0xd03c7914
    /// @custom:signature   Unresolved_d03c7914(bool arg0) public pure returns (bool)
    /// @param              arg0 ["bool", "uint8", "bytes1", "int8"]
    function Unresolved_d03c7914(bool arg0) public pure returns (bool) {
        require(msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc >= 0x20);
        if (arg0 & 0xff00000000000000000000000000000000000000000000000000000000000000 && arg0 << 0x08 & 0xff00000000000000000000000000000000000000000000000000000000000000) {
            if ((arg0 << 0x08 & 0xff00000000000000000000000000000000000000000000000000000000000000) == 0x0100000000000000000000000000000000000000000000000000000000000000) {
                if (!(arg0 << 0x30 & 0xffffffff00000000000000000000000000000000000000000000000000000000)) {
                    return !(arg0 << 0x50 & 0xffffffffffffffffffffffffffffffffffffffffffff00000000000000000000);
                } else {
                    return !(arg0 << 0x30 & 0xffffffff00000000000000000000000000000000000000000000000000000000);
                }
            } else {
                if ((arg0 << 0x08 & 0xff00000000000000000000000000000000000000000000000000000000000000) == 0x0100000000000000000000000000000000000000000000000000000000000000) {
                    return !(arg0 << 0x50 & 0xffffffffffffffffffffffffffffffffffffffffffff00000000000000000000);
                } else {
                    return (arg0 << 0x08 & 0xff00000000000000000000000000000000000000000000000000000000000000) == 0x0100000000000000000000000000000000000000000000000000000000000000;
                }
            }
        }
    }
    
    /// @custom:selector    0xd087d288
    /// @custom:signature   Unresolved_d087d288() public payable returns (uint256)
    function Unresolved_d087d288() public payable returns (uint256) {
        require(msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc >= 0);
        (bool success, bytes memory ret0) = address(0x4337084d9e255ff0702461cf8895ce9e3b5ff108).Unresolved_35567e1a(address(this)); // staticcall
        require(success);
        if (success) {
            if (!(var_d + 0x20 > 0xffffffffffffffff | var_d + 0x20 < var_d)) {
                uint256 var_d = var_d + 0x20;
                require(var_d + 0x20 - var_d >= 0x20);
                return var_h;
            }
        } else {
            return 0;
        }
    }
    
    /// @custom:selector    0xd691c964
    /// @custom:signature   Unresolved_d691c964(bool arg0, uint256 arg1, uint256 arg2, uint256 arg3, uint256 arg4) public payable returns (bytes memory)
    /// @param              arg0 ["bool", "uint8", "bytes1", "int8"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    function Unresolved_d691c964(bool arg0, uint256 arg1, uint256 arg2, uint256 arg3, uint256 arg4) public payable returns (bytes memory) {
        require(msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc >= 0x40);
        require(arg1 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg1] <= 0xffffffffffffffff);
        require(!(msg.sender - 0xdb9b1e94b5b69df7e401ddbede43491141047db3), CustomError_1a4b3a04());
        if (0 == ((arg0 & 0xff00000000000000000000000000000000000000000000000000000000000000) == 0x0100000000000000000000000000000000000000000000000000000000000000)) {
            require(!(arg0 & 0xff00000000000000000000000000000000000000000000000000000000000000), CustomError_b96fcfe4());
            require(0x14 <= msg.data[0x04 + arg1]);
            require(0x34 <= msg.data[0x04 + arg1]);
            if (!(var_c + 0x40 > 0xffffffffffffffff | var_c + 0x40 < var_c) && 0 >= 0x20) {
                if (0 == !(arg0 << 0x08 & 0xff00000000000000000000000000000000000000000000000000000000000000)) {
                    require(!((arg0 << 0x08 & 0xff00000000000000000000000000000000000000000000000000000000000000) - 0x0100000000000000000000000000000000000000000000000000000000000000), CustomError_1187dc06());
                    uint256 var_f = msg.data[0x34 + (0x04 + arg1 + 0x20):0x34 + (0x04 + arg1 + 0x20) + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffcc + msg.data[0x04 + arg1])];
                    payable(address(msg.data[0x04 + arg1 + 0x20] >> 0x60)).transfer(msg.data[0x04 + arg1 + 0x20 + 0x14]);
                    uint256 var_c = var_c + ret0.length + 0x20;
                    if (var_f) {
                        return abi.encodePacked(0x20, var_f);
                    }
                } else {
                    payable(address(msg.data[0x04 + arg1 + 0x20] >> 0x60)).transfer(msg.data[0x04 + arg1 + 0x20 + 0x14]);
                    revert();
                }
            }
        } else {
            require(!(msg.data[0x04 + arg1 + 0x20] >> 0x40 | 0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20] + (msg.data[0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20]] << 0x05) > 0x04 + arg1 + 0x20 + msg.data[0x04 + arg1] + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0), CustomError_ba597e7e());
            require(!((msg.data[0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20] + (msg.data[0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20]] + type(uint256).max << 0x05) + 0x20] | msg.data[0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20] + msg.data[0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20] + (msg.data[0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20]] + type(uint256).max << 0x05) + 0x20] + 0x60] | msg.data[0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20] + msg.data[0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20] + (msg.data[0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20]] + type(uint256).max << 0x05) + 0x20] + msg.data[0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20] + msg.data[0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20] + (msg.data[0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20]] + type(uint256).max << 0x05) + 0x20] + 0x60] + 0x20]) >> 0x40 | (0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20] + msg.data[0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20] + (msg.data[0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20]] + type(uint256).max << 0x05) + 0x20] + 0x60 > 0x04 + arg1 + 0x20 + msg.data[0x04 + arg1] + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 | 0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20] + msg.data[0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20] + (msg.data[0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20]] + type(uint256).max << 0x05) + 0x20] + msg.data[0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20] + msg.data[0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20] + (msg.data[0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20]] + type(uint256).max << 0x05) + 0x20] + 0x60] + msg.data[0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20] + msg.data[0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20] + (msg.data[0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20]] + type(uint256).max << 0x05) + 0x20] + msg.data[0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20] + msg.data[0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20] + (msg.data[0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20]] + type(uint256).max << 0x05) + 0x20] + 0x60] + 0x20] + 0x20 > 0x04 + arg1 + 0x20 + msg.data[0x04 + arg1] + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0)), CustomError_ba597e7e());
            require(!((0xff00000000000000000000000000000000000000000000000000000000000000 & arg0 << 0x08) - 0x0100000000000000000000000000000000000000000000000000000000000000), CustomError_1187dc06());
            if (msg.data[0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20]] <= 0xffffffffffffffff && (!(var_c + (0x20 + (msg.data[0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20]] << 0x05) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) > 0xffffffffffffffff | var_c + (0x20 + (msg.data[0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20]] << 0x05) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < var_c) && msg.data[0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20]] <= 0xffffffffffffffff)) {
                if (0 < msg.data[0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20]]) {
                    if (0 < msg.data[0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20]]) {
                        require(msg.data[0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20] + 0x20] < msg.data.length - (0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20] + 0x20) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffa1);
                        require(!(msg.data[0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20] + 0x20 + msg.data[0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20] + 0x20]] - address(msg.data[0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20] + 0x20 + msg.data[0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20] + 0x20]])));
                        require(msg.data[0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20] + 0x20 + msg.data[0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20] + 0x20] + 0x40] < msg.data.length - (0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20] + 0x20 + msg.data[0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20] + 0x20]) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe1);
                        require(msg.data[0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20] + 0x20 + msg.data[0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20] + 0x20] + msg.data[0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20] + 0x20 + msg.data[0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20] + 0x20] + 0x40]] <= 0xffffffffffffffff);
                        require(0x20 + (0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20] + 0x20 + msg.data[0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20] + 0x20] + msg.data[0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20] + 0x20 + msg.data[0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20] + 0x20] + 0x40]) <= msg.data.length - msg.data[0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20] + 0x20 + msg.data[0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20] + 0x20] + msg.data[0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20] + 0x20 + msg.data[0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20] + 0x20] + 0x40]]);
                        uint256 var_f = msg.data[0x20 + (0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20] + 0x20 + msg.data[0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20] + 0x20] + msg.data[0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20] + 0x20 + msg.data[0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20] + 0x20] + 0x40]):0x20 + (0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20] + 0x20 + msg.data[0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20] + 0x20] + msg.data[0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20] + 0x20 + msg.data[0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20] + 0x20] + 0x40]) + msg.data[0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20] + 0x20 + msg.data[0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20] + 0x20] + msg.data[0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20] + 0x20 + msg.data[0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20] + 0x20] + 0x40]]];
                        payable(address(msg.data[0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20] + 0x20 + msg.data[0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20] + 0x20]])).transfer(msg.data[0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20] + 0x20 + msg.data[0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20] + 0x20] + 0x20]);
                        uint256 var_c = var_c + ret0.length + 0x20;
                    }
                } else {
                    return abi.encodePacked(0x20, var_f);
                }
            }
        }
    }
    
    /// @custom:selector    0xdbe8fa83
    /// @custom:signature   Unresolved_dbe8fa83(address arg0, uint256 arg1, uint256 arg2) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    function Unresolved_dbe8fa83(address arg0, uint256 arg1, uint256 arg2) public payable {
        require(msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc >= 0x60);
        require(!(arg0 - arg0));
        require(arg2 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg2] <= 0xffffffffffffffff);
        require(!(msg.sender - 0xf362080ff1c17bc9f7a00acc3c091806e0cb98e1), CustomError_e2502ab1());
        if (msg.data[0x04 + arg2] <= 0xffffffffffffffff && !(var_c + (0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + msg.data[0x04 + arg2]) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) > 0xffffffffffffffff | var_c + (0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + msg.data[0x04 + arg2]) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < var_c)) {
            uint256 var_d = msg.data[0x04 + arg2];
            payable(address(arg0)).transfer(arg1);
            require(success);
        }
    }
    
    /// @custom:selector    0xf23a6e61
    /// @custom:signature   Unresolved_f23a6e61(address arg0, address arg1, uint256 arg2) public pure returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    function Unresolved_f23a6e61(address arg0, address arg1, uint256 arg2) public pure returns (uint256) {
        require(msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc >= 0xa0);
        require(!(arg0 - arg0));
        require(!(arg1 - arg1));
        require(arg4 <= 0xffffffffffffffff);
        if (msg.data[0x04 + arg4] <= 0xffffffffffffffff && !(var_c + (0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + msg.data[0x04 + arg4]) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) > 0xffffffffffffffff | var_c + (0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + msg.data[0x04 + arg4]) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < var_c)) {
            uint256 var_d = msg.data[0x04 + arg4];
            return 0xf23a6e6100000000000000000000000000000000000000000000000000000000;
        }
    }
}
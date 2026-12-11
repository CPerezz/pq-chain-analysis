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
    uint256 public constant unresolved_66b38de7 = 727428490384508486446629285792612755257834029785;
    uint256 public constant unresolved_b0d691fe = 383729706848401342124629491441490834404733931529;
    
    error CustomError_00000000();
    
    /// @custom:selector    0x3e1b0812
    /// @custom:signature   getNonce(uint192 arg0) public returns (uint256)
    /// @param              arg0 ["uint192", "bytes24", "int192"]
    function getNonce(uint192 arg0) public returns (uint256) {
        require(true);
        (bool success, bytes memory ret0) = address(0x433709009b8330fda32311df1c2afa402ed8d009).Unresolved_35567e1a(address(this)); // staticcall
        require(success);
        uint256 var_d = var_d + (ret0.length + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
        require(var_d + ret0.length - var_d >= 0x20);
        return var_f;
    }
    
    /// @custom:selector    0x01ffc9a7
    /// @custom:signature   Unresolved_01ffc9a7(uint32 arg0) public pure returns (bool)
    /// @param              arg0 ["uint32", "bytes4", "int32"]
    function Unresolved_01ffc9a7(uint32 arg0) public pure returns (bool) {
        require(arg0 == (arg0 & 0xffffffff00000000000000000000000000000000000000000000000000000000));
        if (0x4e2312e000000000000000000000000000000000000000000000000000000000 == (arg0 & 0xffffffff00000000000000000000000000000000000000000000000000000000)) {
            return 0x4e2312e000000000000000000000000000000000000000000000000000000000 == (arg0 & 0xffffffff00000000000000000000000000000000000000000000000000000000);
        } else {
            return (arg0 & 0xffffffff00000000000000000000000000000000000000000000000000000000) == 0x01ffc9a700000000000000000000000000000000000000000000000000000000;
        }
    }
    
    /// @custom:selector    0x150b7a02
    /// @custom:signature   Unresolved_150b7a02(address arg0) public pure
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_150b7a02(address arg0) public pure {
        require(true);
    }
    
    /// @custom:selector    0x1626ba7e
    /// @custom:signature   Unresolved_1626ba7e(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3) public returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    function Unresolved_1626ba7e(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3) public returns (uint256) {
        require(arg1 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg1] <= 0xffffffffffffffff);
        if (msg.data[0x04 + arg1 + 0x20 + 0x20] <= 0x7fffffffffffffffffffffffffffffff5d576e7357a4501ddfe92f46681b20a0) {
            require(memory[0x20]);
        } else {
            if (0 != address(this)) {
                if (0 == address(this)) {
                    return 0x1626ba7e00000000000000000000000000000000000000000000000000000000;
                } else {
                    return 0xffffffff00000000000000000000000000000000000000000000000000000000;
                }
            } else {
                if (0x03 <= 0x03) {
                    if (0x03 == 0) {
                        return 0x1626ba7e00000000000000000000000000000000000000000000000000000000;
                    } else {
                        return 0xffffffff00000000000000000000000000000000000000000000000000000000;
                    }
                }
            }
        }
    }
    
    /// @custom:selector    0x19822f7c
    /// @custom:signature   Unresolved_19822f7c(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3, uint256 arg4) public returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg8 ["uint256", "bytes32", "int256"]
    function Unresolved_19822f7c(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3, uint256 arg4) public returns (uint256) {
        require(arg0 <= 0xffffffffffffffff);
        require(msg.sender == 0x433709009b8330fda32311df1c2afa402ed8d009, CustomError_7cf8632b());
        require(msg.data[0x04 + arg0 + 0x0100] < msg.data.length - (0x04 + arg0) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe1);
        require(msg.data[0x04 + arg0 + msg.data[0x04 + arg0 + 0x0100]] <= 0xffffffffffffffff);
        require(0x20 + (0x04 + arg0 + msg.data[0x04 + arg0 + 0x0100]) <= msg.data.length - msg.data[0x04 + arg0 + msg.data[0x04 + arg0 + 0x0100]]);
        if (msg.data[0x20 + (0x04 + arg0 + msg.data[0x04 + arg0 + 0x0100]) + 0x20] <= 0x7fffffffffffffffffffffffffffffff5d576e7357a4501ddfe92f46681b20a0) {
            require(memory[0x20]);
        } else {
            if (0 != address(this)) {
                if (0 == address(this)) {
                    if (arg2) {
                        payable(address(msg.sender)).transfer(arg2);
                    }
                    return 0;
                } else {
                    if (arg2) {
                        payable(address(msg.sender)).transfer(arg2);
                    }
                    return 0x01;
                }
            }
        }
    }
    
    /// @custom:selector    0x79bb0b6f
    /// @custom:signature   Unresolved_79bb0b6f(uint256 arg0) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_79bb0b6f(uint256 arg0) public payable {
        require(arg0 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg0] <= 0xffffffffffffffff);
        require(msg.sender != address(this), CustomError_7cf8632b());
        require(0x433709009b8330fda32311df1c2afa402ed8d009 == msg.sender, CustomError_7cf8632b());
        uint256 var_c = var_c + (0x20 + (0x1f + msg.data[0x04 + arg0]) / 0x20 * 0x20);
        (bool success, bytes memory ret0) = address(0x7f6b058aaf78bc690f781f0914499c460ff342d9).Unresolved_(memory[var_c + 0x20:var_c + 0x20 + var_f]); // delegatecall
        if (!success && !success) {
            require(!success, CustomError_9996b315());
            require(ret0.length, CustomError_d6bda275());
        }
    }
    
    /// @custom:selector    0xbc197c81
    /// @custom:signature   Unresolved_bc197c81(address arg0) public pure
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_bc197c81(address arg0) public pure {
        require(true);
    }
    
    /// @custom:selector    0xd03c7914
    /// @custom:signature   Unresolved_d03c7914(uint256 arg0) public pure returns (bool)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_d03c7914(uint256 arg0) public pure returns (bool) {
        require(0 <= 0x1f, CustomError_3ba97636());
        require(0x01 <= 0x1f, CustomError_3ba97636());
        require(0x06 <= 0x1c, CustomError_3ba97636());
        require(0x0a <= 0x0a, CustomError_3ba97636());
        if (0x0100000000000000000000000000000000000000000000000000000000000000 != (0xff00000000000000000000000000000000000000000000000000000000000000 & arg0 & 0xff00000000000000000000000000000000000000000000000000000000000000)) {
            if (0x0100000000000000000000000000000000000000000000000000000000000000 != (0xff00000000000000000000000000000000000000000000000000000000000000 & arg0 & 0xff00000000000000000000000000000000000000000000000000000000000000)) {
                return 0x0100000000000000000000000000000000000000000000000000000000000000 == (0xff00000000000000000000000000000000000000000000000000000000000000 & arg0 & 0xff00000000000000000000000000000000000000000000000000000000000000);
            } else {
                return !(0xffffffff00000000000000000000000000000000000000000000000000000000 & arg0 << 0x30 & 0xffffffff00000000000000000000000000000000000000000000000000000000);
            }
        } else {
            if (0xff00000000000000000000000000000000000000000000000000000000000000 & arg0 << 0x08 & 0xff00000000000000000000000000000000000000000000000000000000000000) {
                return !(0xff00000000000000000000000000000000000000000000000000000000000000 & arg0 << 0x08 & 0xff00000000000000000000000000000000000000000000000000000000000000);
            } else {
                return !(0xffffffff00000000000000000000000000000000000000000000000000000000 & arg0 << 0x30 & 0xffffffff00000000000000000000000000000000000000000000000000000000);
            }
        }
    }
    
    /// @custom:selector    0xd087d288
    /// @custom:signature   Unresolved_d087d288() public returns (uint256)
    function Unresolved_d087d288() public returns (uint256) {
        (bool success, bytes memory ret0) = address(0x433709009b8330fda32311df1c2afa402ed8d009).Unresolved_35567e1a(address(this)); // staticcall
        require(success);
        uint256 var_d = var_d + (ret0.length + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
        require(var_d + ret0.length - var_d >= 0x20);
        return var_f;
    }
    
    /// @custom:selector    0xe9ae5c53
    /// @custom:signature   Unresolved_e9ae5c53(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3, uint256 arg4) public view
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    function Unresolved_e9ae5c53(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3, uint256 arg4) public view {
        require(arg1 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg1] <= 0xffffffffffffffff);
        require(0x433709009b8330fda32311df1c2afa402ed8d009 == msg.sender, CustomError_7cf8632b());
        require(0x433709009b8330fda32311df1c2afa402ed8d009 == msg.sender, CustomError_7cf8632b());
        require(0 <= 0x1f, CustomError_3ba97636());
        require(0x01 <= 0x1f, CustomError_3ba97636());
        require(0x06 <= 0x1c, CustomError_3ba97636());
        require(0x0a <= 0x0a, CustomError_3ba97636());
        require(0x0100000000000000000000000000000000000000000000000000000000000000 == (0xff00000000000000000000000000000000000000000000000000000000000000 & arg0 & 0xff00000000000000000000000000000000000000000000000000000000000000), CustomError_7f181275());
        require(!(0xff00000000000000000000000000000000000000000000000000000000000000 & arg0 << 0x08 & 0xff00000000000000000000000000000000000000000000000000000000000000), CustomError_7f181275());
        require(msg.data[0x04 + arg1] >= 0x20, CustomError_eb0bcc5d());
        require(0 <= 0x20);
        require(0x20 <= msg.data[0x04 + arg1]);
        require(msg.data[0x04 + arg1 + 0x20] <= msg.data[0x04 + arg1] + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0, CustomError_eb0bcc5d());
        require(msg.data[0x04 + arg1 + 0x20] <= msg.data[0x04 + arg1 + 0x20] + 0x20);
        require(msg.data[0x04 + arg1 + 0x20] + 0x20 <= msg.data[0x04 + arg1]);
        require((type(uint256).max << (0x20 - (msg.data[0x04 + arg1 + 0x20] + 0x20 - msg.data[0x04 + arg1 + 0x20]) << 0x03) & msg.data[msg.data[0x04 + arg1 + 0x20] + (0x04 + arg1 + 0x20)]) <= 0xffffffffffffffff, CustomError_eb0bcc5d());
        if ((type(uint256).max << (0x20 - (msg.data[0x04 + arg1 + 0x20] + 0x20 - msg.data[0x04 + arg1 + 0x20]) << 0x03) & msg.data[msg.data[0x04 + arg1 + 0x20] + (0x04 + arg1 + 0x20)]) <= 0xffffffffffffffff && 0 < (type(uint256).max << (0x20 - (msg.data[0x04 + arg1 + 0x20] + 0x20 - msg.data[0x04 + arg1 + 0x20]) << 0x03) & msg.data[msg.data[0x04 + arg1 + 0x20] + (0x04 + arg1 + 0x20)]) && 0 < (type(uint256).max << (0x20 - (msg.data[0x04 + arg1 + 0x20] + 0x20 - msg.data[0x04 + arg1 + 0x20]) << 0x03) & msg.data[msg.data[0x04 + arg1 + 0x20] + (0x04 + arg1 + 0x20)])) {
            require(msg.data[0x20 + (0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20])] < msg.data.length - (0x20 + (0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20])) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffa1);
            require(msg.data[0x20 + (0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20])] + (0x20 + (0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20])) + 0x20 - (msg.data[0x20 + (0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20])] + (0x20 + (0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20]))) >= 0x20);
            require(msg.data[msg.data[0x20 + (0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20])] + (0x20 + (0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20]))] == address(msg.data[msg.data[0x20 + (0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20])] + (0x20 + (0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20]))]));
            if (0 < (type(uint256).max << (0x20 - (msg.data[0x04 + arg1 + 0x20] + 0x20 - msg.data[0x04 + arg1 + 0x20]) << 0x03) & msg.data[msg.data[0x04 + arg1 + 0x20] + (0x04 + arg1 + 0x20)])) {
                require(msg.data[0x20 + (0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20])] < msg.data.length - (0x20 + (0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20])) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffa1);
                if (0 < (type(uint256).max << (0x20 - (msg.data[0x04 + arg1 + 0x20] + 0x20 - msg.data[0x04 + arg1 + 0x20]) << 0x03) & msg.data[msg.data[0x04 + arg1 + 0x20] + (0x04 + arg1 + 0x20)])) {
                    require(msg.data[0x20 + (0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20])] < msg.data.length - (0x20 + (0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20])) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffa1);
                    require(msg.data[msg.data[0x20 + (0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20])] + (0x20 + (0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20])) + 0x40] < msg.data.length - (msg.data[0x20 + (0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20])] + (0x20 + (0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20]))) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe1);
                    require(msg.data[msg.data[0x20 + (0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20])] + (0x20 + (0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20])) + msg.data[msg.data[0x20 + (0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20])] + (0x20 + (0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20])) + 0x40]] <= 0xffffffffffffffff);
                    require(0x20 + (msg.data[0x20 + (0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20])] + (0x20 + (0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20])) + msg.data[msg.data[0x20 + (0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20])] + (0x20 + (0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20])) + 0x40]) <= msg.data.length - msg.data[msg.data[0x20 + (0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20])] + (0x20 + (0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20])) + msg.data[msg.data[0x20 + (0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20])] + (0x20 + (0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20])) + 0x40]]);
                }
            }
        }
    }
    
    /// @custom:selector    0xf23a6e61
    /// @custom:signature   Unresolved_f23a6e61(address arg0) public pure
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_f23a6e61(address arg0) public pure {
        require(true);
    }
}
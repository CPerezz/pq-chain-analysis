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
    uint256 public constant AMOUNT_SENTINEL = 16987289051847641921122662486919657675763282470506577308969176456717970055237;
    uint256 public constant MAX_FEE_BPS = 1000;
    uint256 public constant NO_PATCH = 115792089237316195423570985008687907853269984665640564039457584007913129639935;
    uint256 public constant RELAY_TYPEHASH = 29118100443443429960297269988095576213117341557529910785717667024045793943756;
    uint256 public constant unresolved_4dd26ac8 = 0;
    uint256 public constant unresolved_789f5a46 = 1;
    
    bytes32 store_a; // storage slot: keccak256(memory[0x20 + var_d:0x20 + var_d + var_f])
    
    error NotAToken(address);
    
    /// @custom:selector    0x01ffc9a7
    /// @custom:signature   Unresolved_01ffc9a7(uint32 arg0) public pure returns (bool)
    /// @param              arg0 ["uint32", "bytes4", "int32"]
    function Unresolved_01ffc9a7(uint32 arg0) public pure returns (bool) {
        require(arg0 == (arg0 & 0xffffffff00000000000000000000000000000000000000000000000000000000));
        if ((arg0 & 0xffffffff00000000000000000000000000000000000000000000000000000000) == 0x01ffc9a700000000000000000000000000000000000000000000000000000000) {
            return (arg0 & 0xffffffff00000000000000000000000000000000000000000000000000000000) == 0x01ffc9a700000000000000000000000000000000000000000000000000000000;
        } else {
            return (arg0 & 0xffffffff00000000000000000000000000000000000000000000000000000000) == 0x1626ba7e00000000000000000000000000000000000000000000000000000000;
        }
    }
    
    /// @custom:selector    0x150b7a02
    /// @custom:signature   Unresolved_150b7a02(address arg0) public pure
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_150b7a02(address arg0) public pure {
        require(true);
    }
    
    /// @custom:selector    0x1626ba7e
    /// @custom:signature   Unresolved_1626ba7e(uint256 arg0, uint256 arg1) public pure returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_1626ba7e(uint256 arg0, uint256 arg1) public pure returns (uint256) {
        require(arg1 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg1] <= 0xffffffffffffffff);
        if (0x41 - msg.data[0x04 + arg1]) {
            return 0xffffffff00000000000000000000000000000000000000000000000000000000;
        } else {
            require(0 <= 0x20);
            require(0x20 <= msg.data[0x04 + arg1]);
        }
    }
    
    /// @custom:selector    0x32b334ce
    /// @custom:signature   Unresolved_32b334ce(address arg0) public pure
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_32b334ce(address arg0) public pure {
        require(true);
    }
    
    /// @custom:selector    0x46f78df8
    /// @custom:signature   Unresolved_46f78df8(uint256 arg0, uint256 arg1, uint256 arg2, address arg3) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg8 ["uint256", "bytes32", "int256"]
    /// @param              arg10 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_46f78df8(uint256 arg0, uint256 arg1, uint256 arg2, address arg3) public {
        require(arg0 <= 0xffffffffffffffff);
        require(address(this) == msg.sender, CustomError_29c3b7ee());
        if (0x03e8 == 0x03e8 * msg.data[0x04 + arg0 + 0x20] / msg.data[0x04 + arg0 + 0x20] | !msg.data[0x04 + arg0 + 0x20]) {
            require(msg.data[0x0100 + (0x04 + arg0)] <= 0x03e8 * msg.data[0x04 + arg0 + 0x20] / 0x2710, CustomError_ca4c6b40());
            require(0x04 + arg0 + 0x20 - (0x04 + arg0) >= 0x20);
            require(msg.data[0x04 + arg0] == address(msg.data[0x04 + arg0]));
            require(0x04 + arg0 + 0x0160 - (0x04 + arg0 + 0x0140) >= 0x20);
            require(msg.data[0x04 + arg0 + 0x0140] == address(msg.data[0x04 + arg0 + 0x0140]));
            payable(address(address(msg.data[0x04 + arg0]))).transfer(0);
            if (ret0.length == 0) {
                require(!success, CustomError_39f1c8d9());
            }
            require(success, CustomError_39f1c8d9());
        }
    }
    
    /// @custom:selector    0x844ef3c4
    /// @custom:signature   Unresolved_844ef3c4(uint256 arg0, address arg1, address arg2, uint256 arg3, uint256 arg4, address arg5, address arg6, uint256 arg7) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg2 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    /// @param              arg5 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg6 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg10 ["uint256", "bytes32", "int256"]
    function Unresolved_844ef3c4(uint256 arg0, address arg1, address arg2, uint256 arg3, uint256 arg4, address arg5, address arg6, uint256 arg7) public {
        require(arg0 <= 0xffffffffffffffff);
        require(address(this) == msg.sender, CustomError_29c3b7ee());
        require(msg.data[0x0140 + (0x04 + arg0)] <= 0x03e8, CustomError_cd4e6167());
        require(0x04 + arg0 + 0xe0 - (0x04 + arg0 + 0xc0) >= 0x20);
        require(msg.data[0x04 + arg0 + 0xc0] == address(msg.data[0x04 + arg0 + 0xc0]));
        require(address(msg.data[0x04 + arg0 + 0xc0]) - address(this), CustomError_b0fcc505());
        require(0x04 + arg0 + 0x20 - (0x04 + arg0) >= 0x20);
        require(msg.data[0x04 + arg0] == address(msg.data[0x04 + arg0]));
        require(0x04 + arg0 + 0x40 - (0x04 + arg0 + 0x20) >= 0x20);
        require(msg.data[0x04 + arg0 + 0x20] == address(msg.data[0x04 + arg0 + 0x20]));
        require(0x04 + arg0 + 0x60 - (0x04 + arg0 + 0x40) >= 0x20);
        require(msg.data[0x04 + arg0 + 0x40] == address(msg.data[0x04 + arg0 + 0x40]));
        require(msg.data[0x04 + arg0 + 0x60] < msg.data.length - (0x04 + arg0) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe1);
        require(msg.data[0x04 + arg0 + msg.data[0x04 + arg0 + 0x60]] <= 0xffffffffffffffff);
        require(0x20 + (0x04 + arg0 + msg.data[0x04 + arg0 + 0x60]) <= msg.data.length - msg.data[0x04 + arg0 + msg.data[0x04 + arg0 + 0x60]]);
        require(0x04 + arg0 + 0xc0 - (0x04 + arg0 + 0xa0) >= 0x20);
        require(msg.data[0x04 + arg0 + 0xa0] == address(msg.data[0x04 + arg0 + 0xa0]));
        require(address(this) != address(msg.data[0x04 + arg0 + 0x20]), CustomError_b0fcc505());
        require(0 - address(msg.data[0x04 + arg0]).code.length, CustomError_f0ae59ab());
        (bool success, bytes memory ret0) = address(address(msg.data[0x04 + arg0 + 0xa0])).Unresolved_70a08231(address(this)); // staticcall
        require(success);
        uint256 var_c = var_c + (ret0.length + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
        require(var_c + ret0.length - var_c >= 0x20);
        payable(address(address(msg.data[0x04 + arg0]))).transfer(0);
        if (ret0.length == 0 && !success) {
            payable(address(address(msg.data[0x04 + arg0 + 0x40]))).transfer(0);
        }
    }
    
    /// @custom:selector    0x94d0d3a6
    /// @custom:signature   Unresolved_94d0d3a6(bool arg0) public view returns (bool)
    /// @param              arg0 ["bool", "uint8", "bytes1", "int8"]
    function Unresolved_94d0d3a6(bool arg0) public view returns (bool) {
        return store_a & 0x01 << uint8(arg0);
    }
    
    /// @custom:selector    0xaede9f7a
    /// @custom:signature   Unresolved_aede9f7a(uint256 arg0, address arg1, address arg2, uint256 arg3) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg6 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg9 ["uint256", "bytes32", "int256"]
    function Unresolved_aede9f7a(uint256 arg0, address arg1, address arg2, uint256 arg3) public {
        require(arg0 <= 0xffffffffffffffff);
        require(address(this) == msg.sender, CustomError_29c3b7ee());
        require(msg.data[0x0120 + (0x04 + arg0)] <= 0x03e8, CustomError_cd4e6167());
        require(0x04 + arg0 + 0xe0 - (0x04 + arg0 + 0xc0) >= 0x20);
        require(msg.data[0x04 + arg0 + 0xc0] == address(msg.data[0x04 + arg0 + 0xc0]));
        (bool success, bytes memory ret0) = address(address(msg.data[0x04 + arg0 + 0xc0])).Unresolved_70a08231(address(this)); // staticcall
        require(success);
        uint256 var_c = var_c + (ret0.length + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
        require(var_c + ret0.length - var_c >= 0x20);
        require(0x04 + arg0 + 0x20 - (0x04 + arg0) >= 0x20);
        require(msg.data[0x04 + arg0] == address(msg.data[0x04 + arg0]));
        (bool success, bytes memory ret0) = address(address(msg.data[0x04 + arg0])).Unresolved_70a08231(address(this)); // staticcall
        require(success);
        uint256 var_c = var_c + (ret0.length + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
        require(var_c + ret0.length - var_c >= 0x20);
        require(0x04 + arg0 + 0xa0 - (0x04 + arg0 + 0x80) >= 0x20);
        require(msg.data[0x04 + arg0 + 0x80] != address(msg.data[0x04 + arg0 + 0x80]), CustomError_b0fcc505());
    }
    
    /// @custom:selector    0xaf388cdf
    /// @custom:signature   Unresolved_af388cdf(address arg0, uint256 arg1) public pure
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_af388cdf(address arg0, uint256 arg1) public pure {
        require(true);
        require(arg1 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg1] <= 0xffffffffffffffff);
    }
    
    /// @custom:selector    0xbc197c81
    /// @custom:signature   Unresolved_bc197c81(address arg0) public pure
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_bc197c81(address arg0) public pure {
        require(true);
    }
    
    /// @custom:selector    0xc526dd43
    /// @custom:signature   Unresolved_c526dd43(uint256 arg0, address arg1, address arg2, uint256 arg3, uint256 arg4, address arg5, uint256 arg6) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg2 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    /// @param              arg5 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg6 ["uint256", "bytes32", "int256"]
    function Unresolved_c526dd43(uint256 arg0, address arg1, address arg2, uint256 arg3, uint256 arg4, address arg5, uint256 arg6) public {
        require(arg0 <= 0xffffffffffffffff);
        require(address(this) == msg.sender, CustomError_29c3b7ee());
        require(msg.data[0xc0 + (0x04 + arg0)] <= 0x03e8, CustomError_cd4e6167());
        require(0x04 + arg0 + 0x20 - (0x04 + arg0) >= 0x20);
        require(msg.data[0x04 + arg0] == address(msg.data[0x04 + arg0]));
        require(0x04 + arg0 + 0x40 - (0x04 + arg0 + 0x20) >= 0x20);
        require(msg.data[0x04 + arg0 + 0x20] == address(msg.data[0x04 + arg0 + 0x20]));
        require(0x04 + arg0 + 0x60 - (0x04 + arg0 + 0x40) >= 0x20);
        require(msg.data[0x04 + arg0 + 0x40] == address(msg.data[0x04 + arg0 + 0x40]));
        require(msg.data[0x04 + arg0 + 0x60] < msg.data.length - (0x04 + arg0) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe1);
        require(msg.data[0x04 + arg0 + msg.data[0x04 + arg0 + 0x60]] <= 0xffffffffffffffff);
        require(0x20 + (0x04 + arg0 + msg.data[0x04 + arg0 + 0x60]) <= msg.data.length - msg.data[0x04 + arg0 + msg.data[0x04 + arg0 + 0x60]]);
        require(0x04 + arg0 + 0xc0 - (0x04 + arg0 + 0xa0) >= 0x20);
        require(msg.data[0x04 + arg0 + 0xa0] == address(msg.data[0x04 + arg0 + 0xa0]));
        require(address(this) != address(msg.data[0x04 + arg0 + 0x20]), CustomError_b0fcc505());
        require(0 - address(msg.data[0x04 + arg0]).code.length, CustomError_f0ae59ab());
        (bool success, bytes memory ret0) = address(address(msg.data[0x04 + arg0 + 0xa0])).Unresolved_70a08231(address(this)); // staticcall
        require(success);
        uint256 var_c = var_c + (ret0.length + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
        require(var_c + ret0.length - var_c >= 0x20);
        payable(address(address(msg.data[0x04 + arg0]))).transfer(0);
        if (ret0.length == 0 && !success) {
            payable(address(address(msg.data[0x04 + arg0 + 0x40]))).transfer(0);
        }
    }
    
    /// @custom:selector    0xdbf1bd3d
    /// @custom:signature   Unresolved_dbf1bd3d(uint256 arg0, uint256 arg1, uint256 arg2, address arg3) public view returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_dbf1bd3d(uint256 arg0, uint256 arg1, uint256 arg2, address arg3) public view returns (uint256) {
        require(true);
        uint256 var_g = var_g + 0xc0;
        uint256 var_g = var_g + 0x0180;
        uint256 var_g = var_g + 0x01e2;
        return keccak256(memory[0x20 + var_g:0x20 + var_g + var_p]);
    }
    
    /// @custom:selector    0xf23a6e61
    /// @custom:signature   Unresolved_f23a6e61(address arg0) public pure
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_f23a6e61(address arg0) public pure {
        require(true);
    }
    
    /// @custom:selector    0xf8f882c9
    /// @custom:signature   Unresolved_f8f882c9(address arg0) public pure
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_f8f882c9(address arg0) public pure {
        require(true);
    }
    
    /// @custom:selector    0xfc0eba29
    /// @custom:signature   Unresolved_fc0eba29(uint256 arg0, uint256 arg1, uint256 arg2, address arg3, uint256 arg4) public pure
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    function Unresolved_fc0eba29(uint256 arg0, uint256 arg1, uint256 arg2, address arg3, uint256 arg4) public pure {
        require(arg0 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg0] <= 0xffffffffffffffff);
        require(true);
        require(arg4 <= 0xffffffffffffffff);
    }
}
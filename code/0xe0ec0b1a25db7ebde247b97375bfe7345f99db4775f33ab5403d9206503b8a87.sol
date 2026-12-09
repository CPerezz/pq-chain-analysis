// heimdall 0.9.2 decompile of 0xe60d15911ede7a86a44d333af66c2781e4848f0f, runtime code at block 26,590,000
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
    error E(string);
    event Event_2c191c5c();
    
    /// @custom:selector    0x071aefe1
    /// @custom:signature   Unresolved_071aefe1(address arg0, uint256 arg1, address arg2, address arg3, uint256 arg4, uint256 arg5, uint248 arg6) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg3 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    /// @param              arg5 ["uint256", "bytes32", "int256"]
    /// @param              arg6 ["uint248", "bytes31", "int248"]
    function Unresolved_071aefe1(address arg0, uint256 arg1, address arg2, address arg3, uint256 arg4, uint256 arg5, uint248 arg6) public payable {
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0xe0);
        require(arg0 - (address(arg0)));
        require(arg2 - (address(arg2)));
        require(arg3 - (address(arg3)));
        require(block.timestamp > arg4, CustomError_3e9992c9());
        require(address(arg2) == (address(arg3)), CustomError_3e9992c9());
        require(!(address(arg0)), CustomError_3e9992c9());
        require(((var_f + 0xa0) > 0xffffffffffffffff) | ((var_f + 0xa0) < var_f), CustomError_3e9992c9());
        require(uint256(arg6) > 0x7fffffffffffffffffffffffffffffff5d576e7357a4501ddfe92f46681b20a0, CustomError_3e9992c9());
        require(!(0x03 < 0x04), CustomError_3e9992c9());
        require(!0x03, CustomError_3e9992c9());
        require(!(0 == (address(arg0))), CustomError_3e9992c9());
        require(0x03, CustomError_3e9992c9());
        address var_g = ecrecover(keccak256(var_p), bytes1((arg6 >> 0xff) + 0x1b), arg5, uint256(arg6));
        require(!var_t);
        if (!address(var_g)) {
        }
    }
    
    /// @custom:selector    0x895d9d5f
    /// @custom:signature   Unresolved_895d9d5f(address arg0, address arg1, address arg2, uint256 arg3, uint256 arg4, uint256 arg5) public payable returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg2 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    /// @param              arg5 ["uint256", "bytes32", "int256"]
    function Unresolved_895d9d5f(address arg0, address arg1, address arg2, uint256 arg3, uint256 arg4, uint256 arg5) public payable returns (uint256) {
        require(0xe60d15911ede7a86a44d333af66c2781e4848f0f == address(this));
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0xc0);
        require(arg0 - (address(arg0)));
        require(arg1 - (address(arg1)));
        require(arg2 - (address(arg2)));
        require(!arg4);
        require(address(arg2));
        require(((arg4 * arg3) % 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff) - (arg4 * arg3) == (((arg4 * arg3) % 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff) < (arg4 * arg3)));
        require(!0x2710 > (((arg4 * arg3) % 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff) - (arg4 * arg3) - (((arg4 * arg3) % 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff) < (arg4 * arg3))));
        require(!(((arg4 * arg3) - ((arg4 * arg3) % 0x2710) >> 0x04) | (((arg4 * arg3) % 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff) - (arg4 * arg3) - (((arg4 * arg3) % 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff) < (arg4 * arg3)) - (((arg4 * arg3) % 0x2710) > (arg4 * arg3)) << 0xfc) * 0xbc01a36e2eb1c432ca57a786c226809d495182a9930be0ded288ce703afb7e91), CustomError_5274afe7());
        var_a = 0xa9059cbb00000000000000000000000000000000000000000000000000000000;
        address var_b = address(arg2);
        (bool success, bytes memory ret0) = address(arg0).Unresolved_a9059cbb(var_b); // call
        require(!(success & (var_a == 0x01)), CustomError_5274afe7());
        emit Event_2c191c5c(arg5, address(arg2), (((arg4 * arg3) - ((arg4 * arg3) % 0x2710) >> 0x04) | (((arg4 * arg3) % 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff) - (arg4 * arg3) - (((arg4 * arg3) % 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff) < (arg4 * arg3)) - (((arg4 * arg3) % 0x2710) > (arg4 * arg3)) << 0xfc)) * 0xbc01a36e2eb1c432ca57a786c226809d495182a9930be0ded288ce703afb7e91);
        require(arg4 > 0, CustomError_5274afe7());
        require((arg4 - 0) > arg4, CustomError_5274afe7());
        var_a = 0xa9059cbb00000000000000000000000000000000000000000000000000000000;
        var_b = address(arg1);
        (bool success, bytes memory ret0) = address(arg0).many_msg_babbage(var_b); // call
        require(!(success & (var_a == 0x01)), CustomError_5274afe7());
        return 0;
        require(bytes1(!success));
        require(!((!ret0.length) & (address(arg0).code.length) & (success)), CustomError_5274afe7());
        return 0;
        return 0;
        if (!((!ret0.length) & (address(arg0).code.length)) & (success)) {
        }
        return 0;
    }
}
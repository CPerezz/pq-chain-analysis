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
    uint256 public constant owner1 = 490185499367442288913258075245129185604287254160;
    uint256 public constant owner2 = 281776157982995841193942883829722023750796471840;
    
    error CustomError_00000000();
    
    /// @custom:selector    0x1626ba7e
    /// @custom:signature   Unresolved_1626ba7e(uint256 arg0, uint256 arg1, uint256 arg2) public pure returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    function Unresolved_1626ba7e(uint256 arg0, uint256 arg1, uint256 arg2) public pure returns (uint256) {
        require(arg1 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg1] <= 0xffffffffffffffff);
        if (msg.data[0x04 + arg1] == 0x41 && !var_b) {
            if (0 == 0x55dcad916750c19c4ec69d65ff0317767b36ce90) {
                return 0x1626ba7e00000000000000000000000000000000000000000000000000000000;
            } else {
                return 0xffffffff00000000000000000000000000000000000000000000000000000000;
            }
        }
    }
    
    /// @custom:selector    0x1944799f
    /// @custom:signature   Unresolved_1944799f(address arg0, uint256 arg1, uint256 arg2) public pure
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    function Unresolved_1944799f(address arg0, uint256 arg1, uint256 arg2) public pure {
        require(true);
        require(arg1 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg1] <= 0xffffffffffffffff);
        require(arg2 <= 0xffffffffffffffff);
    }
    
    /// @custom:selector    0x2f54bf6e
    /// @custom:signature   Unresolved_2f54bf6e(address arg0) public pure returns (bool)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_2f54bf6e(address arg0) public pure returns (bool) {
        require(true);
        if (arg0 == 0x55dcad916750c19c4ec69d65ff0317767b36ce90) {
            return arg0 == 0x55dcad916750c19c4ec69d65ff0317767b36ce90;
        } else {
            return arg0 == 0x315b47a8c3780434b153667588db4ca628526e20;
        }
    }
    
    /// @custom:selector    0x7e5465ba
    /// @custom:signature   Unresolved_7e5465ba(address arg0) public pure
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_7e5465ba(address arg0) public pure {
        require(true);
    }
    
    /// @custom:selector    0xd824d791
    /// @custom:signature   Unresolved_d824d791(uint256 arg0, address arg1) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_d824d791(uint256 arg0, address arg1) public payable {
        require(arg0 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg0] <= 0xffffffffffffffff);
        require(msg.sender == 0x55dcad916750c19c4ec69d65ff0317767b36ce90, CustomError_5fc483c5());
        if (0 < msg.data[0x04 + arg0] && 0 < msg.data[0x04 + arg0]) {
            require(0x20 + (0x04 + arg0) + 0x20 - (0x20 + (0x04 + arg0)) >= 0x20);
            require(msg.data[0x20 + (0x04 + arg0)] == address(msg.data[0x20 + (0x04 + arg0)]));
            (bool success, bytes memory ret0) = address(address(msg.data[0x20 + (0x04 + arg0)])).Unresolved_70a08231(address(this)); // staticcall
            require(success);
            uint256 var_c = var_c + (ret0.length + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
            require(var_c + ret0.length - var_c >= 0x20);
            if (0 < msg.data[0x04 + arg0]) {
                require(0x20 + (0x04 + arg0) + 0x20 - (0x20 + (0x04 + arg0)) >= 0x20);
                require(msg.data[0x20 + (0x04 + arg0)] == address(msg.data[0x20 + (0x04 + arg0)]));
                (bool success, bytes memory ret0) = address(address(msg.data[0x20 + (0x04 + arg0)])).Unresolved_a9059cbb{ value: 0 }(msg.sender); // call
                revert CustomError_fb7f5079();
            }
        }
    }
    
    /// @custom:selector    0xe53b2017
    /// @custom:signature   Unresolved_e53b2017(address arg0) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_e53b2017(address arg0) public payable {
        require(true);
        require(msg.sender == 0x55dcad916750c19c4ec69d65ff0317767b36ce90, CustomError_5fc483c5());
        (bool success, bytes memory ret0) = address(arg0).Unresolved_70a08231(address(this)); // staticcall
        require(success);
        uint256 var_c = var_c + (ret0.length + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
        require(var_c + ret0.length - var_c >= 0x20);
        (bool success, bytes memory ret0) = address(arg0).Unresolved_a9059cbb{ value: 0 }(msg.sender); // call
        if (!success) {
            require(success, CustomError_fb7f5079());
        } else {
            require(ret0.length > 0x1f & var_h == 0x01, CustomError_fb7f5079());
        }
    }
}
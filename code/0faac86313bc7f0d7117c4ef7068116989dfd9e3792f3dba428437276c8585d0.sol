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
/// @custom:address   0x8eb2564a1df0e6ed026e62333ce078d90aa4a165
/// @custom:block     26590000
/// @custom:github    You can find the open-source decompiler here:
///                       https://heimdall.rs

contract DecompiledContract {
    uint256 public constant operator = 922355399190717713510527910395473311469605021610;
    uint256 public constant unresolved_8fdae009 = 1146295926093809078460421976382028040140247852944;
    
    address public orderSigner;
    address public owner;
    
    event OwnerChanged(address);
    error NotOwner();
    event OrderSignerChanged(address);
    
    /// @custom:selector    0x1f6a1eb9
    /// @custom:signature   Unresolved_1f6a1eb9(uint256 arg0, uint256 arg1) public view
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_1f6a1eb9(uint256 arg0, uint256 arg1) public view {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x40);
        require(arg0 > 0xffffffffffffffff);
        require(arg0 > 0xffffffffffffffff);
        require(arg1 > 0xffffffffffffffff);
        require(arg1 > 0xffffffffffffffff);
        require(msg.sender - 0xa18fd8b6ff7091b15f9bc1c3876e6529a0f8e7aa);
        require(arg0 > 0xffffffffffffffff);
        require(((0x80 + (uint248((0x20 + (arg0 + 0x1f)) + 0x1f))) > 0xffffffffffffffff) | ((0x80 + (uint248((0x20 + (arg0 + 0x1f)) + 0x1f))) < 0x80));
        uint256 var_c = 0x80 + (uint248((0x20 + (arg0 + 0x1f)) + 0x1f));
        uint256 var_e = 0;
        require(((var_c + 0xa0) > 0xffffffffffffffff) | ((var_c + 0xa0) < var_c));
    }
    
    /// @custom:selector    0x5e00792d
    /// @custom:signature   Unresolved_5e00792d(uint64 arg0) public view returns (uint256)
    /// @param              arg0 ["uint64", "bytes8", "int64"]
    function Unresolved_5e00792d(uint64 arg0) public view returns (uint256) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20);
        require(arg0 - (uint64(arg0)));
        require(block.number - (uint64(arg0)), CustomError_8458fe6b());
        return 0x01;
    }
    
    /// @custom:selector    0xb165eff0
    /// @custom:signature   Unresolved_b165eff0(uint256 arg0) public view
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_b165eff0(uint256 arg0) public view {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20);
        require(((var_f + 0xa0) > 0xffffffffffffffff) | ((var_f + 0xa0) < var_f));
    }
    
    /// @custom:selector    0x937832f9
    /// @custom:signature   setOrderSigner(address arg0) public payable returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function setOrderSigner(address arg0) public payable returns (uint256) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20);
        require(arg0 - (address(arg0)));
        require(msg.sender - (address(owner)), CustomError_30cd7471());
        require(!(address(arg0)), "zero address");
        orderSigner = (address(arg0)) | (uint96(orderSigner));
        emit OrderSignerChanged(address(arg0));
        return ;
    }
    
    /// @custom:selector    0xf2fde38b
    /// @custom:signature   transferOwnership(address arg0) public payable returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function transferOwnership(address arg0) public payable returns (uint256) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20);
        require(arg0 - (address(arg0)));
        require(msg.sender - (address(owner)), CustomError_30cd7471());
        require(!(address(arg0)), "zero address");
        owner = (uint96(owner)) | (address(arg0));
        emit OwnerChanged(address(arg0));
        return ;
    }
}
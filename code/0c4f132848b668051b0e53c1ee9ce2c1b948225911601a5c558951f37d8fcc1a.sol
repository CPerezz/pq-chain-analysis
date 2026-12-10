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
/// @custom:address   0x0dcd7dfb98e39d335010243b68f5b0db868a3798
/// @custom:block     26590000
/// @custom:github    You can find the open-source decompiler here:
///                       https://heimdall.rs

contract DecompiledContract {
    mapping(bytes32 => bytes32) storage_map_c;
    mapping(bytes32 => bytes32) storage_map_e;
    address public admin;
    address public hub;
    uint256 public nonce;
    
    event HubSet(address);
    event FeesReceived(address, uint256);
    event AdminSet(address);
    error ZeroAddress();
    
    /// @custom:selector    0x31962cdc
    /// @custom:signature   setHub(address arg0) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function setHub(address arg0) public {
        require(arg0 == (address(arg0)));
        require(msg.sender == (address(admin)), CustomError_5c427cd9());
        require(address(arg0), CustomError_d92e233d());
        hub = (address(arg0)) | (uint96(hub));
        emit HubSet(address(arg0));
    }
    
    /// @custom:selector    0x58b1a261
    /// @custom:signature   Unresolved_58b1a261(address arg0, uint256 arg1, uint256 arg2) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    function Unresolved_58b1a261(address arg0, uint256 arg1, uint256 arg2) public payable {
        require(arg0 == (address(arg0)));
        require(!arg1 > 0xffffffffffffffff);
        require(!(arg1) > 0xffffffffffffffff);
        require(msg.sender == (address(hub)), CustomError_5c427cd9());
        require(0 - arg2, CustomError_2c5211c6());
        require(address(arg0), CustomError_2c5211c6());
        var_b = msg.data[36:36];
        address var_c = address(arg0);
        require(!(storage_map_c[var_c] > (arg2 + storage_map_c[var_c])), CustomError_2c5211c6());
        var_c = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        storage_map_c[var_c] = arg2 + storage_map_c[var_c];
        var_c = keccak256(var_b);
        storage_map_c[var_c] = arg2;
        var_c = keccak256(var_b);
        storage_map_c[var_c] = storage_map_c[var_c];
        emit FeesReceived(address(arg0), arg2);
        require(msg.value == arg2, CustomError_2c5211c6());
    }
    
    /// @custom:selector    0x7e96d31d
    /// @custom:signature   Unresolved_7e96d31d(uint256 arg0, address arg1, uint256 arg2, uint256 arg3, uint256 arg4, uint256 arg5) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    /// @param              arg5 ["uint256", "bytes32", "int256"]
    function Unresolved_7e96d31d(uint256 arg0, address arg1, uint256 arg2, uint256 arg3, uint256 arg4, uint256 arg5) public {
        require(!arg0 > 0xffffffffffffffff);
        require(!((0x80 + (arg0)) < block.timestamp), CustomError_756688fe());
        require((0x60 + (arg0)) == nonce, CustomError_756688fe());
        require(!(((0x04 + arg0) + 0x20) - (0x04 + arg0)) < 0x20);
        require(arg0 == (address(arg0)));
        require(!(((0x04 + arg0) + 0x40) - ((0x04 + arg0) + 0x20)) < 0x20);
        require((arg0 + 0x20) == (address(arg0 + 0x20)));
        uint256 var_h = 0xe0 + var_h;
        var_h = var_h + 0xc0;
        require(!(arg0 + (arg0 + 0xa0)) > 0xffffffffffffffff);
        require(arg0 + (arg0 + 0xa0) == 0x41);
        require(!((0x20 + (arg0 + (arg0 + 0xa0))) + 0x40) < 0x1b);
        require(0x1b == (bytes1((0x20 + (arg0 + (arg0 + 0xa0))) + 0x40)));
        require(0x1b == (bytes1((0x20 + (arg0 + (arg0 + 0xa0))) + 0x40)));
        require(var_aa);
        require(address(var_ab), CustomError_5c427cd9());
        require(address(admin) == (address(var_ab)), CustomError_5c427cd9());
        require(!((0x1b + (bytes1((0x20 + (arg0 + (arg0 + 0xa0))) + 0x40))) > 0xff), CustomError_8baa579f());
        require(!(!0x1b == (bytes1(0x1b + ((0x20 + (arg0 + (arg0 + 0xa0))) + 0x40)))), CustomError_8baa579f());
        require(!(!0x1b == (bytes1(0x1b + ((0x20 + (arg0 + (arg0 + 0xa0))) + 0x40)))), CustomError_8baa579f());
        require(var_aa);
        require(address(var_ab), CustomError_8baa579f());
    }
    
    /// @custom:selector    0x704b6c02
    /// @custom:signature   setAdmin(address arg0) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function setAdmin(address arg0) public {
        require(arg0 == (address(arg0)));
        require(msg.sender == (address(admin)), CustomError_5c427cd9());
        require(address(arg0), CustomError_d92e233d());
        admin = (address(arg0)) | (uint96(admin));
        emit AdminSet(address(arg0));
    }
    
    /// @custom:selector    0xe9a8dd20
    /// @custom:signature   Unresolved_e9a8dd20(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3) public view
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    function Unresolved_e9a8dd20(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3) public view {
        require(!arg0 > 0xffffffffffffffff);
        require(!((0x60 + (arg0)) < block.timestamp), CustomError_756688fe());
        require((0x40 + (arg0)) == nonce, CustomError_756688fe());
        require(!(arg0 + (arg0 + 0x20)) > 0xffffffffffffffff);
        require(!(arg0 + (arg0 + 0x20)) > 0xffffffffffffffff);
        uint256 var_d = var_d + (0x20 + (0x20 * (arg0 + (arg0 + 0x20))));
        require(!(arg0) + (arg0 + 0x20));
        require(!(arg0 + (arg0 + 0x20)) > 0xffffffffffffffff);
        require(!0 < (arg0 + (arg0 + 0x20)));
        require(!(arg0 + (arg0 + 0x20)) > 0xffffffffffffffff);
        require(0 < (arg0 + (arg0 + 0x20)));
        require(!(((0 + (0x20 + ((0x04 + arg0) + (arg0 + 0x20)))) + 0x20) - (0 + (0x20 + ((0x04 + arg0) + (arg0 + 0x20))))) < 0x20);
        require((0 + (0x20 + (arg0 + (arg0 + 0x20)))) == (address(0 + (0x20 + (arg0 + (arg0 + 0x20))))));
        require(!(arg0 + (arg0 + 0x20)) > 0xffffffffffffffff);
        require(0 < (arg0 + (arg0 + 0x20)));
    }
    
    /// @custom:selector    0xaecb8086
    /// @custom:signature   Unresolved_aecb8086(address arg0, uint256 arg1) public pure
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_aecb8086(address arg0, uint256 arg1) public pure {
        require(arg0 == (address(arg0)));
        require(!arg1 > 0xffffffffffffffff);
        require(!(arg1) > 0xffffffffffffffff);
    }
    
    /// @custom:selector    0x1b3afa48
    /// @custom:signature   Unresolved_1b3afa48(uint256 arg0) public view returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_1b3afa48(uint256 arg0) public view returns (uint256) {
        require(!arg0 > 0xffffffffffffffff);
        require(!(arg0) > 0xffffffffffffffff);
        var_a = msg.data[36:36];
        var_c = keccak256(var_a);
        return storage_map_c[var_c];
    }
    
    /// @custom:selector    0xc1b64f74
    /// @custom:signature   totalPending(address arg0) public view returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function totalPending(address arg0) public view returns (uint256) {
        require(arg0 == (address(arg0)));
        address var_a = address(arg0);
        return storage_map_e[var_a];
    }
}
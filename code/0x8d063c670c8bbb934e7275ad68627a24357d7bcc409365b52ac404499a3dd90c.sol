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
    uint256 public requestCount; // storage slot: 0x00
    bytes32 store_e; // storage slot: 0x04
    bytes32 store_d; // storage slot: 0x05
    address public primary; // storage slot: 0x06
    
    mapping(address => uint8) storage_map_c; // storage slot: 0x01
    mapping(bytes32 => bytes32) storage_map_a; // storage slot: 0x02
    mapping(address => mapping(bytes32 => bytes32)) storage_map_b; // storage slot: 0x03
    
    event Completed(bytes32, bytes32, address, address);
    event Failed(bytes32, bytes32, address, address);
    event Requested(bytes32, address, bytes4, uint256, address, bytes32, uint256);
    event TimeLockExtended(uint256, bytes32);
    event TimeLocked(uint256, bytes32);
    
    /// @custom:selector    0x3b3d5b88
    /// @custom:signature   completeUnlock(bytes32 arg0, uint8 arg1, bytes32 arg2, bytes32 arg3, uint8 arg4, bytes32 arg5, bytes32 arg6) public returns (bool)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["bool", "uint8", "bytes1", "int8"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["bool", "uint8", "bytes1", "int8"]
    /// @param              arg5 ["uint256", "bytes32", "int256"]
    /// @param              arg6 ["uint256", "bytes32", "int256"]
    function completeUnlock(bytes32 arg0, uint8 arg1, bytes32 arg2, bytes32 arg3, uint8 arg4, bytes32 arg5, bytes32 arg6) public returns (bool) {
        revert();
    }
    
    /// @custom:selector    0x9c36e141
    /// @custom:signature   defaultTimeLock() public view returns (uint256)
    function defaultTimeLock() public view returns (uint256) {
        return store_e;
    }
    
    /// @custom:selector    0xea21d12d
    /// @custom:signature   deleteUncompletableRequest(bytes32 arg0) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function deleteUncompletableRequest(bytes32 arg0) public {
        require(storage_map_b[address(storage_map_a[arg0].field_1 / 0x0100000000)][0xffffffff00000000000000000000000000000000000000000000000000000000 & storage_map_b[address(storage_map_a[arg0].field_1 / 0x0100000000)].field_1 * 0x0100000000000000000000000000000000000000000000000000000000].field_2 < storage_map_b[address(storage_map_a[arg0].field_1 / 0x0100000000)][0xffffffff00000000000000000000000000000000000000000000000000000000 & storage_map_b[address(storage_map_a[arg0].field_1 / 0x0100000000)].field_1 * 0x0100000000000000000000000000000000000000000000000000000000]);
        storage_map_a[arg0] = 0;
        storage_map_a[arg0].field_1 = 0xffffffffffffffff000000000000000000000000000000000000000000000000 & storage_map_a[arg0].field_1;
        storage_map_a[arg0].field_2 = 0;
        storage_map_a[arg0].field_3 = 0;
        storage_map_a[arg0].field_4 = 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00 & storage_map_a[arg0].field_4;
    }
    
    /// @custom:selector    0xc8ccaebc
    /// @custom:signature   extendedTimeLock() public view returns (uint256)
    function extendedTimeLock() public view returns (uint256) {
        return store_d;
    }
    
    /// @custom:selector    0xa5ee79d3
    /// @custom:signature   extendRequestTimeLock(bytes32 arg0) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function extendRequestTimeLock(bytes32 arg0) public {
        require(msg.sender == primary);
        require(address(storage_map_a[arg0].field_1 / 0x0100000000));
        require(0x01 != storage_map_a[arg0].field_4.field_0);
        storage_map_a[arg0].field_4 = 0x01 | 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00 & storage_map_a[arg0].field_4;
        emit TimeLockExtended(store_d + storage_map_a[arg0].field_3, arg0);
    }
    
    /// @custom:selector    0xda4b6672
    /// @custom:signature   lastCompletedIdxs(address arg0, bytes4 arg1) public view returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint32", "bytes4", "int32"]
    function lastCompletedIdxs(address arg0, bytes4 arg1) public view returns (uint256) {
        return storage_map_b[arg0][arg1 & 0xffffffff00000000000000000000000000000000000000000000000000000000];
    }
    
    /// @custom:selector    0xd4ecba4f
    /// @custom:signature   requestMap(bytes32 arg0) public view returns (bool)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function requestMap(bytes32 arg0) public view returns (bool) {
        return abi.encodePacked(storage_map_a[arg0], storage_map_a[arg0].field_1 * 0x0100000000000000000000000000000000000000000000000000000000 & 0xffffffff00000000000000000000000000000000000000000000000000000000, address(storage_map_a[arg0].field_1 / 0x0100000000), storage_map_a[arg0].field_2, storage_map_a[arg0].field_3, storage_map_a[arg0].field_4.field_0);
    }
    
    /// @custom:selector    0xa706a2e2
    /// @custom:signature   requestUnlock(bytes32 arg0, address arg1, bytes4 arg2, address arg3) public payable returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg2 ["uint32", "bytes4", "int32"]
    /// @param              arg3 ["address", "uint160", "bytes20", "int160"]
    function requestUnlock(bytes32 arg0, address arg1, bytes4 arg2, address arg3) public payable returns (uint256) {
        if (msg.sender == primary) {
            require(msg.sender == primary);
        } else {
            require(msg.value >= 0x0de0b6b3a7640000);
            require(arg1);
            requestCount += 0x01;
            uint256 var_e = var_e + 0x74;
            uint256 var_e = var_e + 0xc0;
            storage_map_a[keccak256(memory[var_e:var_e + (var_h + var_e - var_e)])] = var_h;
            storage_map_a[keccak256(memory[var_e:var_e + (var_h + var_e - var_e)])].field_1 = var_g / 0x0100000000000000000000000000000000000000000000000000000000 | 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffff00000000 & storage_map_a[keccak256(memory[var_e:var_e + (var_h + var_e - var_e)])].field_1;
            storage_map_a[keccak256(memory[var_e:var_e + (var_h + var_e - var_e)])].field_1 = address(var_v) * 0x0100000000 | 0xffffffffffffffff0000000000000000000000000000000000000000ffffffff & storage_map_a[keccak256(memory[var_e:var_e + (var_h + var_e - var_e)])].field_1;
            storage_map_a[keccak256(memory[var_e:var_e + (var_h + var_e - var_e)])].field_2 = var_w;
            storage_map_a[keccak256(memory[var_e:var_e + (var_h + var_e - var_e)])].field_3 = var_x;
            storage_map_a[keccak256(memory[var_e:var_e + (var_h + var_e - var_e)])].field_4 = var_y | 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00 & storage_map_a[keccak256(memory[var_e:var_e + (var_h + var_e - var_e)])].field_4;
            if (msg.sender != primary) {
                storage_map_a[keccak256(memory[var_e:var_e + (var_h + var_e - var_e)])].field_4 = 0x01 | 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00 & storage_map_a[keccak256(memory[var_e:var_e + (var_h + var_e - var_e)])].field_4;
                emit Requested(arg0, arg1, arg2 & 0xffffffff00000000000000000000000000000000000000000000000000000000 & 0xffffffff00000000000000000000000000000000000000000000000000000000, keccak256(memory[var_e:var_e + (var_h + (var_e + 0x74) - var_e)]), arg3, keccak256(memory[var_e:var_e + (var_h + var_e - var_e)]), store_d + block.timestamp);
            } else {
                emit Requested(arg0, arg1, arg2 & 0xffffffff00000000000000000000000000000000000000000000000000000000 & 0xffffffff00000000000000000000000000000000000000000000000000000000, keccak256(memory[var_e:var_e + (var_h + (var_e + 0x74) - var_e)]), arg3, keccak256(memory[var_e:var_e + (var_h + var_e - var_e)]), store_e + block.timestamp);
            }
            return keccak256(memory[var_e:var_e + (var_h + var_e - var_e)]);
        }
    }
    
    /// @custom:selector    0x1d972d41
    /// @custom:signature   signerSet(address arg0) public view returns (bool)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function signerSet(address arg0) public view returns (bool) {
        return storage_map_c[arg0].field_0;
    }
}
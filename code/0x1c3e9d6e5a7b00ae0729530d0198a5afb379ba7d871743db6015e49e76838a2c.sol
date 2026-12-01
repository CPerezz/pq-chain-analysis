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
    uint256 public constant defaultTimeLock = 1800;
    uint256 public constant extendedTimeLock = 259200;
    uint256 public constant primary = 434933268336440337318656820600308637930471969606;
    
    uint256 public requestCount; // storage slot: 0x00
    
    mapping(address => uint8) storage_map_c; // storage slot: 0x01
    mapping(uint256 => bytes32) storage_map_a; // storage slot: 0x02
    mapping(bytes32 => bytes32) storage_map_d; // storage slot: 0x03
    
    event Event_80bdf207();
    event TimeLockExtended(uint256, bytes32);
    
    /// @custom:selector    0xa5ee79d3
    /// @custom:signature   extendRequestTimeLock(bytes32 arg0) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function extendRequestTimeLock(bytes32 arg0) public {
        require(0x4c2f150fc90fed3d8281114c2349f1906cde5346 == msg.sender, "unauthorized");
        require(address(storage_map_a[arg0].field_1 / 0x0100000000), "no such request");
        require(!storage_map_a[arg0].field_4.field_0, "already extended");
        storage_map_a[arg0].field_4 = 0x01 | 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00 & storage_map_a[arg0].field_4;
        if (storage_map_a[arg0].field_3 <= 0x03f480 + storage_map_a[arg0].field_3) {
            emit TimeLockExtended(0x03f480 + storage_map_a[arg0].field_3, arg0);
        }
    }
    
    /// @custom:selector    0xd4ecba4f
    /// @custom:signature   requestMap(bytes32 arg0) public view returns (bool)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function requestMap(bytes32 arg0) public view returns (bool) {
        return abi.encodePacked(storage_map_a[arg0], storage_map_a[arg0].field_1 << 0xe0 & 0xffffffff00000000000000000000000000000000000000000000000000000000, address(storage_map_a[arg0].field_1 / 0x0100000000), storage_map_a[arg0].field_2, storage_map_a[arg0].field_3, storage_map_a[arg0].field_4.field_0);
    }
    
    /// @custom:selector    0x1d972d41
    /// @custom:signature   signerSet(address arg0) public view returns (bool)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function signerSet(address arg0) public view returns (bool) {
        require(true);
        return storage_map_c[arg0].field_0;
    }
    
    /// @custom:selector    0x1a9df46b
    /// @custom:signature   Unresolved_1a9df46b() public
    function Unresolved_1a9df46b() public {
        require(0x4c2f150fc90fed3d8281114c2349f1906cde5346 == msg.sender, "unauthorized");
        if (address(this).balance) {
            payable(address(msg.sender)).transfer(address(this).balance);
            require(success, "Failed to send Ether");
        }
    }
    
    /// @custom:selector    0x211e44d9
    /// @custom:signature   Unresolved_211e44d9(uint256 arg0, bool arg1) public pure
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["bool", "uint8", "bytes1", "int8"]
    function Unresolved_211e44d9(uint256 arg0, bool arg1) public pure {
        require(arg1 == uint8(arg1));
    }
    
    /// @custom:selector    0x3b3d5b88
    /// @custom:signature   Unresolved_3b3d5b88(uint256 arg0, bool arg1) public pure
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["bool", "uint8", "bytes1", "int8"]
    function Unresolved_3b3d5b88(uint256 arg0, bool arg1) public pure {
        require(arg1 == uint8(arg1));
    }
    
    /// @custom:selector    0x8a269923
    /// @custom:signature   Unresolved_8a269923(uint256 arg0) public view returns (bytes memory)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_8a269923(uint256 arg0) public view returns (bytes memory) {
        return abi.encodePacked(storage_map_d[arg0], storage_map_d[arg0].field_1);
    }
    
    /// @custom:selector    0xa706a2e2
    /// @custom:signature   Unresolved_a706a2e2(uint256 arg0, address arg1, uint32 arg2) public pure
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg2 ["uint32", "bytes4", "int32"]
    function Unresolved_a706a2e2(uint256 arg0, address arg1, uint32 arg2) public pure {
        require(true);
        require(arg2 == (arg2 & 0xffffffff00000000000000000000000000000000000000000000000000000000));
    }
    
    /// @custom:selector    0xaa19ab62
    /// @custom:signature   Unresolved_aa19ab62(uint256 arg0, address arg1) public payable returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_aa19ab62(uint256 arg0, address arg1) public payable returns (uint256) {
        require(true);
        if (0x4c2f150fc90fed3d8281114c2349f1906cde5346 != msg.sender) {
            require(msg.value >= 0x0de0b6b3a7640000, "stake required");
        }
        require(0 - arg0, "zero bytes");
        require(address(storage_map_a[arg0].field_1 / 0x0100000000), "no such request");
        if (requestCount + 0x01) {
            requestCount += 0x01;
            if (block.number - 0x01 <= block.number) {
                uint256 var_g = 0x74 + var_g;
                uint256 var_g = 0x40 + (0x74 + var_g);
                storage_map_d[keccak256(memory[0x20 + var_g:0x20 + var_g + var_i])] = var_o;
                storage_map_d[keccak256(memory[0x20 + var_g:0x20 + var_g + var_i])].field_1 = var_p;
                emit Event_80bdf207(arg0, 0x01 + requestCount, keccak256(memory[0x20 + var_g:0x20 + var_g + var_i]), arg1, keccak256(memory[0x20 + var_g:0x20 + var_g + var_i]));
                return keccak256(memory[0x20 + var_g:0x20 + var_g + var_i]);
            }
        }
    }
}
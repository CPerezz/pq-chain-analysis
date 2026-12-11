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
    uint256 public constant DELEGATION_TYPEHASH = 103359069561928152843793640083012950350530901667116492021891118459870908603103;
    uint256 public constant DOMAIN_TYPEHASH = 63630494520926674092677056046569304749177344945028501797992170511073678501990;
    string public constant unresolved_06fdde03 = "Index";
    uint256 public constant unresolved_18160ddd = 10000000000000000000000000;
    uint256 public constant unresolved_313ce567 = 18;
    string public constant unresolved_95d89b41 = "INDEX";
    
    mapping(address => mapping(address => bytes32)) storage_map_b; // storage slot: 0x00
    mapping(address => bytes32) storage_map_d; // storage slot: 0x01
    mapping(address => address) public unresolved_587cde1e; // storage slot: 0x02
    mapping(address => uint32) storage_map_a; // storage slot: 0x03
    mapping(bytes32 => address) storage_map_e; // storage slot: 0x04
    mapping(address => uint256) public unresolved_7ecebe00; // storage slot: 0x05
    
    event DelegateChanged(address, address, address);
    event DelegateVotesChanged(address, uint256, uint256);
    event Event_8c5be1e5();
    event Transfer(address, address, uint256);
    
    /// @custom:selector    0xf1127ed8
    /// @custom:signature   checkpoints(address arg0, uint32 arg1) public view returns (bytes memory)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint32", "bytes4", "int32"]
    function checkpoints(address arg0, uint32 arg1) public view returns (bytes memory) {
        require(true);
        require(true);
        return abi.encodePacked(storage_map_a[arg0][arg1].field_0.field_0, uint96(storage_map_a[arg0][arg1] / 0x0100000000));
    }
    
    /// @custom:selector    0x095ea7b3
    /// @custom:signature   Unresolved_095ea7b3(address arg0, uint96 arg1) public payable returns (bool)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint96", "bytes12", "int96"]
    function Unresolved_095ea7b3(address arg0, uint96 arg1) public payable returns (bool) {
        require(true);
        if (arg1 != type(uint256).max) {
            require(arg1 < 0x01000000000000000000000000, "\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0");
            storage_map_b[msg.sender][arg0] = arg1 | 0xffffffffffffffffffffffffffffffffffffffff000000000000000000000000 & storage_map_b[msg.sender][arg0];
            emit Event_8c5be1e5(msg.sender, arg0, arg1);
        } else {
            storage_map_b[msg.sender][arg0] = 0xffffffffffffffffffffffff | 0xffffffffffffffffffffffffffffffffffffffff000000000000000000000000 & storage_map_b[msg.sender][arg0];
            emit Event_8c5be1e5(msg.sender, arg0, 0xffffffffffffffffffffffff);
        }
        return true;
    }
    
    /// @custom:selector    0x23b872dd
    /// @custom:signature   Unresolved_23b872dd(address arg0) public pure
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_23b872dd(address arg0) public pure {
        require(true);
    }
    
    /// @custom:selector    0x5c19a95c
    /// @custom:signature   Unresolved_5c19a95c(address arg0) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_5c19a95c(address arg0) public payable {
        require(true);
        storage_map_d[msg.sender] = arg0 | storage_map_d[msg.sender] & 0xffffffffffffffffffffffff0000000000000000000000000000000000000000;
        emit DelegateChanged(msg.sender, storage_map_d[msg.sender].field_0, arg0);
        if (storage_map_d[msg.sender].field_0.field_0 > 0) {
            require(storage_map_a[storage_map_e[storage_map_d[msg.sender].field_0.field_0].field_0.field_0][uint32(storage_map_a[storage_map_e[storage_map_d[msg.sender].field_0.field_0].field_0.field_0].field_0 + type(uint256).max)].field_0.field_0 <= uint96(storage_map_a[storage_map_e[storage_map_d[msg.sender].field_0.field_0].field_0.field_0][uint32(storage_map_a[storage_map_e[storage_map_d[msg.sender].field_0.field_0].field_0.field_0].field_0 + type(uint256).max)] / 0x0100000000), "\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0");
            require(block.number < 0x0100000000, "\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0");
            storage_map_a[storage_map_a[storage_map_a[storage_map_e[storage_map_d[msg.sender].field_0.field_0].field_0.field_0][uint32(storage_map_a[storage_map_e[storage_map_d[msg.sender].field_0.field_0].field_0.field_0].field_0 + type(uint256).max)].field_0.field_0][uint32(storage_map_a[storage_map_a[storage_map_e[storage_map_d[msg.sender].field_0.field_0].field_0.field_0][uint32(storage_map_a[storage_map_e[storage_map_d[msg.sender].field_0.field_0].field_0.field_0].field_0 + type(uint256).max)].field_0.field_0].field_0 + type(uint256).max)].field_0.field_0][uint32(storage_map_a[storage_map_a[storage_map_a[storage_map_e[storage_map_d[msg.sender].field_0.field_0].field_0.field_0][uint32(storage_map_a[storage_map_e[storage_map_d[msg.sender].field_0.field_0].field_0.field_0].field_0 + type(uint256).max)].field_0.field_0][uint32(storage_map_a[storage_map_a[storage_map_e[storage_map_d[msg.sender].field_0.field_0].field_0.field_0][uint32(storage_map_a[storage_map_e[storage_map_d[msg.sender].field_0.field_0].field_0.field_0].field_0 + type(uint256).max)].field_0.field_0].field_0 + type(uint256).max)].field_0.field_0].field_0 + type(uint256).max)] = uint96(uint96(storage_map_a[storage_map_a[storage_map_a[storage_map_e[storage_map_d[msg.sender].field_0.field_0].field_0.field_0][uint32(storage_map_a[storage_map_e[storage_map_d[msg.sender].field_0.field_0].field_0.field_0].field_0 + type(uint256).max)].field_0.field_0][uint32(storage_map_a[storage_map_a[storage_map_e[storage_map_d[msg.sender].field_0.field_0].field_0.field_0][uint32(storage_map_a[storage_map_e[storage_map_d[msg.sender].field_0.field_0].field_0.field_0].field_0 + type(uint256).max)].field_0.field_0].field_0 + type(uint256).max)].field_0.field_0][uint32(storage_map_a[storage_map_a[storage_map_a[storage_map_e[storage_map_d[msg.sender].field_0.field_0].field_0.field_0][uint32(storage_map_a[storage_map_e[storage_map_d[msg.sender].field_0.field_0].field_0.field_0].field_0 + type(uint256).max)].field_0.field_0][uint32(storage_map_a[storage_map_a[storage_map_e[storage_map_d[msg.sender].field_0.field_0].field_0.field_0][uint32(storage_map_a[storage_map_e[storage_map_d[msg.sender].field_0.field_0].field_0.field_0].field_0 + type(uint256).max)].field_0.field_0].field_0 + type(uint256).max)].field_0.field_0].field_0 + type(uint256).max)] / 0x0100000000) - storage_map_a[storage_map_a[storage_map_a[storage_map_e[storage_map_d[msg.sender].field_0.field_0].field_0.field_0][uint32(storage_map_a[storage_map_e[storage_map_d[msg.sender].field_0.field_0].field_0.field_0].field_0 + type(uint256).max)].field_0.field_0][uint32(storage_map_a[storage_map_a[storage_map_e[storage_map_d[msg.sender].field_0.field_0].field_0.field_0][uint32(storage_map_a[storage_map_e[storage_map_d[msg.sender].field_0.field_0].field_0.field_0].field_0 + type(uint256).max)].field_0.field_0].field_0 + type(uint256).max)].field_0.field_0][uint32(storage_map_a[storage_map_a[storage_map_a[storage_map_e[storage_map_d[msg.sender].field_0.field_0].field_0.field_0][uint32(storage_map_a[storage_map_e[storage_map_d[msg.sender].field_0.field_0].field_0.field_0].field_0 + type(uint256).max)].field_0.field_0][uint32(storage_map_a[storage_map_a[storage_map_e[storage_map_d[msg.sender].field_0.field_0].field_0.field_0][uint32(storage_map_a[storage_map_e[storage_map_d[msg.sender].field_0.field_0].field_0.field_0].field_0 + type(uint256).max)].field_0.field_0].field_0 + type(uint256).max)].field_0.field_0].field_0 + type(uint256).max)].field_0) * 0x0100000000 | 0xffffffffffffffffffffffffffffffff000000000000000000000000ffffffff & storage_map_a[storage_map_a[storage_map_a[storage_map_e[storage_map_d[msg.sender].field_0.field_0].field_0.field_0][uint32(storage_map_a[storage_map_e[storage_map_d[msg.sender].field_0.field_0].field_0.field_0].field_0 + type(uint256).max)].field_0.field_0][uint32(storage_map_a[storage_map_a[storage_map_e[storage_map_d[msg.sender].field_0.field_0].field_0.field_0][uint32(storage_map_a[storage_map_e[storage_map_d[msg.sender].field_0.field_0].field_0.field_0].field_0 + type(uint256).max)].field_0.field_0].field_0 + type(uint256).max)].field_0.field_0][uint32(storage_map_a[storage_map_a[storage_map_a[storage_map_e[storage_map_d[msg.sender].field_0.field_0].field_0.field_0][uint32(storage_map_a[storage_map_e[storage_map_d[msg.sender].field_0.field_0].field_0.field_0].field_0 + type(uint256).max)].field_0.field_0][uint32(storage_map_a[storage_map_a[storage_map_e[storage_map_d[msg.sender].field_0.field_0].field_0.field_0][uint32(storage_map_a[storage_map_e[storage_map_d[msg.sender].field_0.field_0].field_0.field_0].field_0 + type(uint256).max)].field_0.field_0].field_0 + type(uint256).max)].field_0.field_0].field_0 + type(uint256).max)];
            emit DelegateVotesChanged(storage_map_a[storage_map_a[storage_map_a[storage_map_e[storage_map_d[msg.sender].field_0.field_0].field_0.field_0][uint32(storage_map_a[storage_map_e[storage_map_d[msg.sender].field_0.field_0].field_0.field_0].field_0 + type(uint256).max)].field_0.field_0][uint32(storage_map_a[storage_map_a[storage_map_e[storage_map_d[msg.sender].field_0.field_0].field_0.field_0][uint32(storage_map_a[storage_map_e[storage_map_d[msg.sender].field_0.field_0].field_0.field_0].field_0 + type(uint256).max)].field_0.field_0].field_0 + type(uint256).max)].field_0.field_0][uint32(storage_map_a[storage_map_a[storage_map_a[storage_map_e[storage_map_d[msg.sender].field_0.field_0].field_0.field_0][uint32(storage_map_a[storage_map_e[storage_map_d[msg.sender].field_0.field_0].field_0.field_0].field_0 + type(uint256).max)].field_0.field_0][uint32(storage_map_a[storage_map_a[storage_map_e[storage_map_d[msg.sender].field_0.field_0].field_0.field_0][uint32(storage_map_a[storage_map_e[storage_map_d[msg.sender].field_0.field_0].field_0.field_0].field_0 + type(uint256).max)].field_0.field_0].field_0 + type(uint256).max)].field_0.field_0].field_0 + type(uint256).max)].field_0.field_0, uint96(storage_map_a[storage_map_a[storage_map_a[storage_map_e[storage_map_d[msg.sender].field_0.field_0].field_0.field_0][uint32(storage_map_a[storage_map_e[storage_map_d[msg.sender].field_0.field_0].field_0.field_0].field_0 + type(uint256).max)].field_0.field_0][uint32(storage_map_a[storage_map_a[storage_map_e[storage_map_d[msg.sender].field_0.field_0].field_0.field_0][uint32(storage_map_a[storage_map_e[storage_map_d[msg.sender].field_0.field_0].field_0.field_0].field_0 + type(uint256).max)].field_0.field_0].field_0 + type(uint256).max)].field_0.field_0][uint32(storage_map_a[storage_map_a[storage_map_a[storage_map_e[storage_map_d[msg.sender].field_0.field_0].field_0.field_0][uint32(storage_map_a[storage_map_e[storage_map_d[msg.sender].field_0.field_0].field_0.field_0].field_0 + type(uint256).max)].field_0.field_0][uint32(storage_map_a[storage_map_a[storage_map_e[storage_map_d[msg.sender].field_0.field_0].field_0.field_0][uint32(storage_map_a[storage_map_e[storage_map_d[msg.sender].field_0.field_0].field_0.field_0].field_0 + type(uint256).max)].field_0.field_0].field_0 + type(uint256).max)].field_0.field_0].field_0 + type(uint256).max)] / 0x0100000000), uint96(uint96(storage_map_a[storage_map_a[storage_map_a[storage_map_e[storage_map_d[msg.sender].field_0.field_0].field_0.field_0][uint32(storage_map_a[storage_map_e[storage_map_d[msg.sender].field_0.field_0].field_0.field_0].field_0 + type(uint256).max)].field_0.field_0][uint32(storage_map_a[storage_map_a[storage_map_e[storage_map_d[msg.sender].field_0.field_0].field_0.field_0][uint32(storage_map_a[storage_map_e[storage_map_d[msg.sender].field_0.field_0].field_0.field_0].field_0 + type(uint256).max)].field_0.field_0].field_0 + type(uint256).max)].field_0.field_0][uint32(storage_map_a[storage_map_a[storage_map_a[storage_map_e[storage_map_d[msg.sender].field_0.field_0].field_0.field_0][uint32(storage_map_a[storage_map_e[storage_map_d[msg.sender].field_0.field_0].field_0.field_0].field_0 + type(uint256).max)].field_0.field_0][uint32(storage_map_a[storage_map_a[storage_map_e[storage_map_d[msg.sender].field_0.field_0].field_0.field_0][uint32(storage_map_a[storage_map_e[storage_map_d[msg.sender].field_0.field_0].field_0.field_0].field_0 + type(uint256).max)].field_0.field_0].field_0 + type(uint256).max)].field_0.field_0].field_0 + type(uint256).max)] / 0x0100000000) - storage_map_a[storage_map_a[storage_map_a[storage_map_e[storage_map_d[msg.sender].field_0.field_0].field_0.field_0][uint32(storage_map_a[storage_map_e[storage_map_d[msg.sender].field_0.field_0].field_0.field_0].field_0 + type(uint256).max)].field_0.field_0][uint32(storage_map_a[storage_map_a[storage_map_e[storage_map_d[msg.sender].field_0.field_0].field_0.field_0][uint32(storage_map_a[storage_map_e[storage_map_d[msg.sender].field_0.field_0].field_0.field_0].field_0 + type(uint256).max)].field_0.field_0].field_0 + type(uint256).max)].field_0.field_0][uint32(storage_map_a[storage_map_a[storage_map_a[storage_map_e[storage_map_d[msg.sender].field_0.field_0].field_0.field_0][uint32(storage_map_a[storage_map_e[storage_map_d[msg.sender].field_0.field_0].field_0.field_0].field_0 + type(uint256).max)].field_0.field_0][uint32(storage_map_a[storage_map_a[storage_map_e[storage_map_d[msg.sender].field_0.field_0].field_0.field_0][uint32(storage_map_a[storage_map_e[storage_map_d[msg.sender].field_0.field_0].field_0.field_0].field_0 + type(uint256).max)].field_0.field_0].field_0 + type(uint256).max)].field_0.field_0].field_0 + type(uint256).max)].field_0));
        }
    }
    
    /// @custom:selector    0x6fcfff45
    /// @custom:signature   Unresolved_6fcfff45(address arg0) public view returns (uint32)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_6fcfff45(address arg0) public view returns (uint32) {
        require(true);
        return storage_map_e[arg0].field_0.field_0;
    }
    
    /// @custom:selector    0x70a08231
    /// @custom:signature   Unresolved_70a08231(address arg0) public view returns (uint96)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_70a08231(address arg0) public view returns (uint96) {
        require(true);
        return storage_map_d[arg0].field_0;
    }
    
    /// @custom:selector    0x782d6fe1
    /// @custom:signature   Unresolved_782d6fe1(address arg0, uint256 arg1) public view returns (uint96)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_782d6fe1(address arg0, uint256 arg1) public view returns (uint96) {
        require(true);
        require(arg1 < block.number, "INDEX.getPriorVotes: not yet determined");
        if (storage_map_e[arg0].field_0) {
            if (arg1 < storage_map_a[arg0][uint32(storage_map_a[arg0].field_0 + type(uint256).max)].field_0) {
                if (arg1 >= storage_map_a[arg0][0].field_0) {
                    if (uint32(storage_map_a[arg0][0].field_0 + type(uint256).max) <= 0) {
                        return uint96(storage_map_a[arg0][0] / 0x0100000000);
                    } else {
                        if (arg1 == storage_map_a[arg0][uint32(storage_map_a[arg0].field_0 + type(uint256).max - uint32(storage_map_a[arg0].field_0 + type(uint256).max) / 0x02)].field_0) {
                            return uint96(var_i);
                        }
                    }
                } else {
                    return 0;
                }
            } else {
                return uint96(storage_map_a[arg0][uint32(type(uint256).max + storage_map_a[arg0].field_0)] / 0x0100000000);
            }
        } else {
            return 0;
        }
    }
    
    /// @custom:selector    0xa9059cbb
    /// @custom:signature   Unresolved_a9059cbb(address arg0, uint96 arg1) public payable returns (bool)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint96", "bytes12", "int96"]
    function Unresolved_a9059cbb(address arg0, uint96 arg1) public payable returns (bool) {
        require(true);
        require(arg1 < 0x01000000000000000000000000, "\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0");
        require(msg.sender, "INDEX._transferTokens: cannot transfer from the zero address");
        require(arg0, "INDEX._transferTokens: cannot transfer to the zero address");
        require(arg1 <= storage_map_d[msg.sender].field_0.field_0, "\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0");
        storage_map_d[msg.sender] = uint96(storage_map_d[msg.sender].field_0 - arg1) | 0xffffffffffffffffffffffffffffffffffffffff000000000000000000000000 & storage_map_d[msg.sender];
        require(uint96(arg1 + storage_map_d[arg0].field_0) >= storage_map_d[arg0].field_0.field_0, "\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0");
        storage_map_d[arg0] = uint96(arg1 + storage_map_d[arg0].field_0) | 0xffffffffffffffffffffffffffffffffffffffff000000000000000000000000 & storage_map_d[arg0];
        emit Transfer(msg.sender, arg0, arg1);
        if (arg1 <= 0) {
            return true;
        } else {
            require(arg1 <= uint96(storage_map_a[storage_map_e[unresolved_587cde1e[arg0].field_0.field_0].field_0.field_0][uint32(storage_map_a[storage_map_e[unresolved_587cde1e[arg0].field_0.field_0].field_0.field_0].field_0 + type(uint256).max)] / 0x0100000000), "\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0");
            require(block.number < 0x0100000000, "\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0");
            storage_map_a[storage_map_a[storage_map_a[storage_map_e[unresolved_587cde1e[arg0].field_0.field_0].field_0.field_0][uint32(storage_map_a[storage_map_e[unresolved_587cde1e[arg0].field_0.field_0].field_0.field_0].field_0 + type(uint256).max)].field_0.field_0][uint32(storage_map_a[storage_map_a[storage_map_e[unresolved_587cde1e[arg0].field_0.field_0].field_0.field_0][uint32(storage_map_a[storage_map_e[unresolved_587cde1e[arg0].field_0.field_0].field_0.field_0].field_0 + type(uint256).max)].field_0.field_0].field_0 + type(uint256).max)].field_0.field_0][uint32(storage_map_a[storage_map_a[storage_map_a[storage_map_e[unresolved_587cde1e[arg0].field_0.field_0].field_0.field_0][uint32(storage_map_a[storage_map_e[unresolved_587cde1e[arg0].field_0.field_0].field_0.field_0].field_0 + type(uint256).max)].field_0.field_0][uint32(storage_map_a[storage_map_a[storage_map_e[unresolved_587cde1e[arg0].field_0.field_0].field_0.field_0][uint32(storage_map_a[storage_map_e[unresolved_587cde1e[arg0].field_0.field_0].field_0.field_0].field_0 + type(uint256).max)].field_0.field_0].field_0 + type(uint256).max)].field_0.field_0].field_0 + type(uint256).max)] = uint96(uint96(storage_map_a[storage_map_a[storage_map_a[storage_map_e[unresolved_587cde1e[arg0].field_0.field_0].field_0.field_0][uint32(storage_map_a[storage_map_e[unresolved_587cde1e[arg0].field_0.field_0].field_0.field_0].field_0 + type(uint256).max)].field_0.field_0][uint32(storage_map_a[storage_map_a[storage_map_e[unresolved_587cde1e[arg0].field_0.field_0].field_0.field_0][uint32(storage_map_a[storage_map_e[unresolved_587cde1e[arg0].field_0.field_0].field_0.field_0].field_0 + type(uint256).max)].field_0.field_0].field_0 + type(uint256).max)].field_0.field_0][uint32(storage_map_a[storage_map_a[storage_map_a[storage_map_e[unresolved_587cde1e[arg0].field_0.field_0].field_0.field_0][uint32(storage_map_a[storage_map_e[unresolved_587cde1e[arg0].field_0.field_0].field_0.field_0].field_0 + type(uint256).max)].field_0.field_0][uint32(storage_map_a[storage_map_a[storage_map_e[unresolved_587cde1e[arg0].field_0.field_0].field_0.field_0][uint32(storage_map_a[storage_map_e[unresolved_587cde1e[arg0].field_0.field_0].field_0.field_0].field_0 + type(uint256).max)].field_0.field_0].field_0 + type(uint256).max)].field_0.field_0].field_0 + type(uint256).max)] / 0x0100000000) - arg1) * 0x0100000000 | 0xffffffffffffffffffffffffffffffff000000000000000000000000ffffffff & storage_map_a[storage_map_a[storage_map_a[storage_map_e[unresolved_587cde1e[arg0].field_0.field_0].field_0.field_0][uint32(storage_map_a[storage_map_e[unresolved_587cde1e[arg0].field_0.field_0].field_0.field_0].field_0 + type(uint256).max)].field_0.field_0][uint32(storage_map_a[storage_map_a[storage_map_e[unresolved_587cde1e[arg0].field_0.field_0].field_0.field_0][uint32(storage_map_a[storage_map_e[unresolved_587cde1e[arg0].field_0.field_0].field_0.field_0].field_0 + type(uint256).max)].field_0.field_0].field_0 + type(uint256).max)].field_0.field_0][uint32(storage_map_a[storage_map_a[storage_map_a[storage_map_e[unresolved_587cde1e[arg0].field_0.field_0].field_0.field_0][uint32(storage_map_a[storage_map_e[unresolved_587cde1e[arg0].field_0.field_0].field_0.field_0].field_0 + type(uint256).max)].field_0.field_0][uint32(storage_map_a[storage_map_a[storage_map_e[unresolved_587cde1e[arg0].field_0.field_0].field_0.field_0][uint32(storage_map_a[storage_map_e[unresolved_587cde1e[arg0].field_0.field_0].field_0.field_0].field_0 + type(uint256).max)].field_0.field_0].field_0 + type(uint256).max)].field_0.field_0].field_0 + type(uint256).max)];
            emit DelegateVotesChanged(storage_map_a[storage_map_a[storage_map_a[storage_map_e[unresolved_587cde1e[arg0].field_0.field_0].field_0.field_0][uint32(storage_map_a[storage_map_e[unresolved_587cde1e[arg0].field_0.field_0].field_0.field_0].field_0 + type(uint256).max)].field_0.field_0][uint32(storage_map_a[storage_map_a[storage_map_e[unresolved_587cde1e[arg0].field_0.field_0].field_0.field_0][uint32(storage_map_a[storage_map_e[unresolved_587cde1e[arg0].field_0.field_0].field_0.field_0].field_0 + type(uint256).max)].field_0.field_0].field_0 + type(uint256).max)].field_0.field_0][uint32(storage_map_a[storage_map_a[storage_map_a[storage_map_e[unresolved_587cde1e[arg0].field_0.field_0].field_0.field_0][uint32(storage_map_a[storage_map_e[unresolved_587cde1e[arg0].field_0.field_0].field_0.field_0].field_0 + type(uint256).max)].field_0.field_0][uint32(storage_map_a[storage_map_a[storage_map_e[unresolved_587cde1e[arg0].field_0.field_0].field_0.field_0][uint32(storage_map_a[storage_map_e[unresolved_587cde1e[arg0].field_0.field_0].field_0.field_0].field_0 + type(uint256).max)].field_0.field_0].field_0 + type(uint256).max)].field_0.field_0].field_0 + type(uint256).max)].field_0.field_0, uint96(storage_map_a[storage_map_a[storage_map_a[storage_map_e[unresolved_587cde1e[arg0].field_0.field_0].field_0.field_0][uint32(storage_map_a[storage_map_e[unresolved_587cde1e[arg0].field_0.field_0].field_0.field_0].field_0 + type(uint256).max)].field_0.field_0][uint32(storage_map_a[storage_map_a[storage_map_e[unresolved_587cde1e[arg0].field_0.field_0].field_0.field_0][uint32(storage_map_a[storage_map_e[unresolved_587cde1e[arg0].field_0.field_0].field_0.field_0].field_0 + type(uint256).max)].field_0.field_0].field_0 + type(uint256).max)].field_0.field_0][uint32(storage_map_a[storage_map_a[storage_map_a[storage_map_e[unresolved_587cde1e[arg0].field_0.field_0].field_0.field_0][uint32(storage_map_a[storage_map_e[unresolved_587cde1e[arg0].field_0.field_0].field_0.field_0].field_0 + type(uint256).max)].field_0.field_0][uint32(storage_map_a[storage_map_a[storage_map_e[unresolved_587cde1e[arg0].field_0.field_0].field_0.field_0][uint32(storage_map_a[storage_map_e[unresolved_587cde1e[arg0].field_0.field_0].field_0.field_0].field_0 + type(uint256).max)].field_0.field_0].field_0 + type(uint256).max)].field_0.field_0].field_0 + type(uint256).max)] / 0x0100000000), uint96(uint96(storage_map_a[storage_map_a[storage_map_a[storage_map_e[unresolved_587cde1e[arg0].field_0.field_0].field_0.field_0][uint32(storage_map_a[storage_map_e[unresolved_587cde1e[arg0].field_0.field_0].field_0.field_0].field_0 + type(uint256).max)].field_0.field_0][uint32(storage_map_a[storage_map_a[storage_map_e[unresolved_587cde1e[arg0].field_0.field_0].field_0.field_0][uint32(storage_map_a[storage_map_e[unresolved_587cde1e[arg0].field_0.field_0].field_0.field_0].field_0 + type(uint256).max)].field_0.field_0].field_0 + type(uint256).max)].field_0.field_0][uint32(storage_map_a[storage_map_a[storage_map_a[storage_map_e[unresolved_587cde1e[arg0].field_0.field_0].field_0.field_0][uint32(storage_map_a[storage_map_e[unresolved_587cde1e[arg0].field_0.field_0].field_0.field_0].field_0 + type(uint256).max)].field_0.field_0][uint32(storage_map_a[storage_map_a[storage_map_e[unresolved_587cde1e[arg0].field_0.field_0].field_0.field_0][uint32(storage_map_a[storage_map_e[unresolved_587cde1e[arg0].field_0.field_0].field_0.field_0].field_0 + type(uint256).max)].field_0.field_0].field_0 + type(uint256).max)].field_0.field_0].field_0 + type(uint256).max)] / 0x0100000000) - arg1));
            if (!storage_map_a[storage_map_a[storage_map_a[storage_map_e[unresolved_587cde1e[arg0].field_0.field_0].field_0.field_0][uint32(storage_map_a[storage_map_e[unresolved_587cde1e[arg0].field_0.field_0].field_0.field_0].field_0 + type(uint256).max)].field_0.field_0][uint32(storage_map_a[storage_map_a[storage_map_e[unresolved_587cde1e[arg0].field_0.field_0].field_0.field_0][uint32(storage_map_a[storage_map_e[unresolved_587cde1e[arg0].field_0.field_0].field_0.field_0].field_0 + type(uint256).max)].field_0.field_0].field_0 + type(uint256).max)].field_0.field_0][uint32(storage_map_a[storage_map_a[storage_map_a[storage_map_e[unresolved_587cde1e[arg0].field_0.field_0].field_0.field_0][uint32(storage_map_a[storage_map_e[unresolved_587cde1e[arg0].field_0.field_0].field_0.field_0].field_0 + type(uint256).max)].field_0.field_0][uint32(storage_map_a[storage_map_a[storage_map_e[unresolved_587cde1e[arg0].field_0.field_0].field_0.field_0][uint32(storage_map_a[storage_map_e[unresolved_587cde1e[arg0].field_0.field_0].field_0.field_0].field_0 + type(uint256).max)].field_0.field_0].field_0 + type(uint256).max)].field_0.field_0].field_0 + type(uint256).max)].field_0.field_0) {
                return true;
            }
        }
    }
    
    /// @custom:selector    0xb4b5ea57
    /// @custom:signature   Unresolved_b4b5ea57(address arg0) public view returns (uint96)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_b4b5ea57(address arg0) public view returns (uint96) {
        require(true);
        if (storage_map_e[arg0].field_0) {
            return uint96(storage_map_a[arg0][uint32(storage_map_a[arg0].field_0 + type(uint256).max)] / 0x0100000000);
        } else {
            return 0;
        }
    }
    
    /// @custom:selector    0xc3cda520
    /// @custom:signature   Unresolved_c3cda520(address arg0, uint256 arg1, uint256 arg2, bool arg3, uint256 arg4, uint256 arg5) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["bool", "uint8", "bytes1", "int8"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    /// @param              arg5 ["uint256", "bytes32", "int256"]
    function Unresolved_c3cda520(address arg0, uint256 arg1, uint256 arg2, bool arg3, uint256 arg4, uint256 arg5) public payable {
        require(true);
        require(arg3 == uint8(arg3));
        uint256 var_d = 0x40 + var_d;
        uint256 var_d = 0x80 + (0x20 + var_d);
        uint256 var_d = 0x80 + (0x20 + var_d);
        uint256 var_d = 0x20 + var_d;
        require(memory[0x20]);
        require(address(var_y), "INDEX.delegateBySig: invalid signature");
        unresolved_7ecebe00[address(var_y)] += 0x01;
        require(arg1 == unresolved_7ecebe00[address(var_y)], "INDEX.delegateBySig: invalid nonce");
        require(block.timestamp <= arg2, "INDEX.delegateBySig: signature expired");
        storage_map_d[address(var_y)] = arg0 | storage_map_d[address(var_y)] & 0xffffffffffffffffffffffff0000000000000000000000000000000000000000;
        emit DelegateChanged(address(var_y), storage_map_d[address(var_y)].field_0, arg0);
        if (storage_map_d[address(var_y)].field_0.field_0 > 0) {
            require(storage_map_a[storage_map_e[storage_map_d[address(var_y)].field_0.field_0].field_0.field_0][uint32(storage_map_a[storage_map_e[storage_map_d[address(var_y)].field_0.field_0].field_0.field_0].field_0 + type(uint256).max)].field_0.field_0 <= uint96(storage_map_a[storage_map_e[storage_map_d[address(var_y)].field_0.field_0].field_0.field_0][uint32(storage_map_a[storage_map_e[storage_map_d[address(var_y)].field_0.field_0].field_0.field_0].field_0 + type(uint256).max)] / 0x0100000000), "\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0");
            require(block.number < 0x0100000000, "\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0");
            storage_map_a[storage_map_a[storage_map_a[storage_map_e[storage_map_d[address(var_y)].field_0.field_0].field_0.field_0][uint32(storage_map_a[storage_map_e[storage_map_d[address(var_y)].field_0.field_0].field_0.field_0].field_0 + type(uint256).max)].field_0.field_0][uint32(storage_map_a[storage_map_a[storage_map_e[storage_map_d[address(var_y)].field_0.field_0].field_0.field_0][uint32(storage_map_a[storage_map_e[storage_map_d[address(var_y)].field_0.field_0].field_0.field_0].field_0 + type(uint256).max)].field_0.field_0].field_0 + type(uint256).max)].field_0.field_0][uint32(storage_map_a[storage_map_a[storage_map_a[storage_map_e[storage_map_d[address(var_y)].field_0.field_0].field_0.field_0][uint32(storage_map_a[storage_map_e[storage_map_d[address(var_y)].field_0.field_0].field_0.field_0].field_0 + type(uint256).max)].field_0.field_0][uint32(storage_map_a[storage_map_a[storage_map_e[storage_map_d[address(var_y)].field_0.field_0].field_0.field_0][uint32(storage_map_a[storage_map_e[storage_map_d[address(var_y)].field_0.field_0].field_0.field_0].field_0 + type(uint256).max)].field_0.field_0].field_0 + type(uint256).max)].field_0.field_0].field_0 + type(uint256).max)] = uint96(uint96(storage_map_a[storage_map_a[storage_map_a[storage_map_e[storage_map_d[address(var_y)].field_0.field_0].field_0.field_0][uint32(storage_map_a[storage_map_e[storage_map_d[address(var_y)].field_0.field_0].field_0.field_0].field_0 + type(uint256).max)].field_0.field_0][uint32(storage_map_a[storage_map_a[storage_map_e[storage_map_d[address(var_y)].field_0.field_0].field_0.field_0][uint32(storage_map_a[storage_map_e[storage_map_d[address(var_y)].field_0.field_0].field_0.field_0].field_0 + type(uint256).max)].field_0.field_0].field_0 + type(uint256).max)].field_0.field_0][uint32(storage_map_a[storage_map_a[storage_map_a[storage_map_e[storage_map_d[address(var_y)].field_0.field_0].field_0.field_0][uint32(storage_map_a[storage_map_e[storage_map_d[address(var_y)].field_0.field_0].field_0.field_0].field_0 + type(uint256).max)].field_0.field_0][uint32(storage_map_a[storage_map_a[storage_map_e[storage_map_d[address(var_y)].field_0.field_0].field_0.field_0][uint32(storage_map_a[storage_map_e[storage_map_d[address(var_y)].field_0.field_0].field_0.field_0].field_0 + type(uint256).max)].field_0.field_0].field_0 + type(uint256).max)].field_0.field_0].field_0 + type(uint256).max)] / 0x0100000000) - storage_map_a[storage_map_a[storage_map_a[storage_map_e[storage_map_d[address(var_y)].field_0.field_0].field_0.field_0][uint32(storage_map_a[storage_map_e[storage_map_d[address(var_y)].field_0.field_0].field_0.field_0].field_0 + type(uint256).max)].field_0.field_0][uint32(storage_map_a[storage_map_a[storage_map_e[storage_map_d[address(var_y)].field_0.field_0].field_0.field_0][uint32(storage_map_a[storage_map_e[storage_map_d[address(var_y)].field_0.field_0].field_0.field_0].field_0 + type(uint256).max)].field_0.field_0].field_0 + type(uint256).max)].field_0.field_0][uint32(storage_map_a[storage_map_a[storage_map_a[storage_map_e[storage_map_d[address(var_y)].field_0.field_0].field_0.field_0][uint32(storage_map_a[storage_map_e[storage_map_d[address(var_y)].field_0.field_0].field_0.field_0].field_0 + type(uint256).max)].field_0.field_0][uint32(storage_map_a[storage_map_a[storage_map_e[storage_map_d[address(var_y)].field_0.field_0].field_0.field_0][uint32(storage_map_a[storage_map_e[storage_map_d[address(var_y)].field_0.field_0].field_0.field_0].field_0 + type(uint256).max)].field_0.field_0].field_0 + type(uint256).max)].field_0.field_0].field_0 + type(uint256).max)].field_0) * 0x0100000000 | 0xffffffffffffffffffffffffffffffff000000000000000000000000ffffffff & storage_map_a[storage_map_a[storage_map_a[storage_map_e[storage_map_d[address(var_y)].field_0.field_0].field_0.field_0][uint32(storage_map_a[storage_map_e[storage_map_d[address(var_y)].field_0.field_0].field_0.field_0].field_0 + type(uint256).max)].field_0.field_0][uint32(storage_map_a[storage_map_a[storage_map_e[storage_map_d[address(var_y)].field_0.field_0].field_0.field_0][uint32(storage_map_a[storage_map_e[storage_map_d[address(var_y)].field_0.field_0].field_0.field_0].field_0 + type(uint256).max)].field_0.field_0].field_0 + type(uint256).max)].field_0.field_0][uint32(storage_map_a[storage_map_a[storage_map_a[storage_map_e[storage_map_d[address(var_y)].field_0.field_0].field_0.field_0][uint32(storage_map_a[storage_map_e[storage_map_d[address(var_y)].field_0.field_0].field_0.field_0].field_0 + type(uint256).max)].field_0.field_0][uint32(storage_map_a[storage_map_a[storage_map_e[storage_map_d[address(var_y)].field_0.field_0].field_0.field_0][uint32(storage_map_a[storage_map_e[storage_map_d[address(var_y)].field_0.field_0].field_0.field_0].field_0 + type(uint256).max)].field_0.field_0].field_0 + type(uint256).max)].field_0.field_0].field_0 + type(uint256).max)];
            emit DelegateVotesChanged(storage_map_a[storage_map_a[storage_map_a[storage_map_e[storage_map_d[address(var_y)].field_0.field_0].field_0.field_0][uint32(storage_map_a[storage_map_e[storage_map_d[address(var_y)].field_0.field_0].field_0.field_0].field_0 + type(uint256).max)].field_0.field_0][uint32(storage_map_a[storage_map_a[storage_map_e[storage_map_d[address(var_y)].field_0.field_0].field_0.field_0][uint32(storage_map_a[storage_map_e[storage_map_d[address(var_y)].field_0.field_0].field_0.field_0].field_0 + type(uint256).max)].field_0.field_0].field_0 + type(uint256).max)].field_0.field_0][uint32(storage_map_a[storage_map_a[storage_map_a[storage_map_e[storage_map_d[address(var_y)].field_0.field_0].field_0.field_0][uint32(storage_map_a[storage_map_e[storage_map_d[address(var_y)].field_0.field_0].field_0.field_0].field_0 + type(uint256).max)].field_0.field_0][uint32(storage_map_a[storage_map_a[storage_map_e[storage_map_d[address(var_y)].field_0.field_0].field_0.field_0][uint32(storage_map_a[storage_map_e[storage_map_d[address(var_y)].field_0.field_0].field_0.field_0].field_0 + type(uint256).max)].field_0.field_0].field_0 + type(uint256).max)].field_0.field_0].field_0 + type(uint256).max)].field_0.field_0, uint96(storage_map_a[storage_map_a[storage_map_a[storage_map_e[storage_map_d[address(var_y)].field_0.field_0].field_0.field_0][uint32(storage_map_a[storage_map_e[storage_map_d[address(var_y)].field_0.field_0].field_0.field_0].field_0 + type(uint256).max)].field_0.field_0][uint32(storage_map_a[storage_map_a[storage_map_e[storage_map_d[address(var_y)].field_0.field_0].field_0.field_0][uint32(storage_map_a[storage_map_e[storage_map_d[address(var_y)].field_0.field_0].field_0.field_0].field_0 + type(uint256).max)].field_0.field_0].field_0 + type(uint256).max)].field_0.field_0][uint32(storage_map_a[storage_map_a[storage_map_a[storage_map_e[storage_map_d[address(var_y)].field_0.field_0].field_0.field_0][uint32(storage_map_a[storage_map_e[storage_map_d[address(var_y)].field_0.field_0].field_0.field_0].field_0 + type(uint256).max)].field_0.field_0][uint32(storage_map_a[storage_map_a[storage_map_e[storage_map_d[address(var_y)].field_0.field_0].field_0.field_0][uint32(storage_map_a[storage_map_e[storage_map_d[address(var_y)].field_0.field_0].field_0.field_0].field_0 + type(uint256).max)].field_0.field_0].field_0 + type(uint256).max)].field_0.field_0].field_0 + type(uint256).max)] / 0x0100000000), uint96(uint96(storage_map_a[storage_map_a[storage_map_a[storage_map_e[storage_map_d[address(var_y)].field_0.field_0].field_0.field_0][uint32(storage_map_a[storage_map_e[storage_map_d[address(var_y)].field_0.field_0].field_0.field_0].field_0 + type(uint256).max)].field_0.field_0][uint32(storage_map_a[storage_map_a[storage_map_e[storage_map_d[address(var_y)].field_0.field_0].field_0.field_0][uint32(storage_map_a[storage_map_e[storage_map_d[address(var_y)].field_0.field_0].field_0.field_0].field_0 + type(uint256).max)].field_0.field_0].field_0 + type(uint256).max)].field_0.field_0][uint32(storage_map_a[storage_map_a[storage_map_a[storage_map_e[storage_map_d[address(var_y)].field_0.field_0].field_0.field_0][uint32(storage_map_a[storage_map_e[storage_map_d[address(var_y)].field_0.field_0].field_0.field_0].field_0 + type(uint256).max)].field_0.field_0][uint32(storage_map_a[storage_map_a[storage_map_e[storage_map_d[address(var_y)].field_0.field_0].field_0.field_0][uint32(storage_map_a[storage_map_e[storage_map_d[address(var_y)].field_0.field_0].field_0.field_0].field_0 + type(uint256).max)].field_0.field_0].field_0 + type(uint256).max)].field_0.field_0].field_0 + type(uint256).max)] / 0x0100000000) - storage_map_a[storage_map_a[storage_map_a[storage_map_e[storage_map_d[address(var_y)].field_0.field_0].field_0.field_0][uint32(storage_map_a[storage_map_e[storage_map_d[address(var_y)].field_0.field_0].field_0.field_0].field_0 + type(uint256).max)].field_0.field_0][uint32(storage_map_a[storage_map_a[storage_map_e[storage_map_d[address(var_y)].field_0.field_0].field_0.field_0][uint32(storage_map_a[storage_map_e[storage_map_d[address(var_y)].field_0.field_0].field_0.field_0].field_0 + type(uint256).max)].field_0.field_0].field_0 + type(uint256).max)].field_0.field_0][uint32(storage_map_a[storage_map_a[storage_map_a[storage_map_e[storage_map_d[address(var_y)].field_0.field_0].field_0.field_0][uint32(storage_map_a[storage_map_e[storage_map_d[address(var_y)].field_0.field_0].field_0.field_0].field_0 + type(uint256).max)].field_0.field_0][uint32(storage_map_a[storage_map_a[storage_map_e[storage_map_d[address(var_y)].field_0.field_0].field_0.field_0][uint32(storage_map_a[storage_map_e[storage_map_d[address(var_y)].field_0.field_0].field_0.field_0].field_0 + type(uint256).max)].field_0.field_0].field_0 + type(uint256).max)].field_0.field_0].field_0 + type(uint256).max)].field_0));
        }
    }
    
    /// @custom:selector    0xdd62ed3e
    /// @custom:signature   Unresolved_dd62ed3e(address arg0) public pure
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_dd62ed3e(address arg0) public pure {
        require(true);
    }
}
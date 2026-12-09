// heimdall 0.9.2 decompile of 0xaa1b88034c2f5c695a9537009156efdf8275bf50, runtime code read at block 26,588,000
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
    bytes public constant unresolved_43753b4d = ;
    
    mapping(bytes32 => bytes32) storage_map_a;
    mapping(bytes32 => bytes32) storage_map_e;
    address public owner;
    uint256 public currentEpoch;
    bytes32 store_g;
    uint256 public regularValidatorCount;
    uint256 public minBlockConfirmation;
    
    event OwnershipTransferred(address, address);
    event ModBlockConfirmation(uint256, uint256);
    
    /// @custom:selector    0x02952ab6
    /// @custom:signature   blockInfos(bytes32 arg0, bytes32 arg1) public view returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function blockInfos(bytes32 arg0, bytes32 arg1) public view returns (uint256) {
        uint256 var_b = arg0;
        var_b = arg1;
        return storage_map_a[var_b];
    }
    
    /// @custom:selector    0x9d0167e7
    /// @custom:signature   setBlockConfirmation(uint256 arg0) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function setBlockConfirmation(uint256 arg0) public payable {
        require(msg.sender == (address(owner)), "Ownable: caller is not the owner");
        emit ModBlockConfirmation(minBlockConfirmation, arg0);
        minBlockConfirmation = arg0;
    }
    
    /// @custom:selector    0xdc3588ea
    /// @custom:signature   checkBlock(bytes32 arg0, bytes32 arg1) public view returns (bool)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function checkBlock(bytes32 arg0, bytes32 arg1) public view returns (bool) {
        var_a = arg1;
        require(!storage_map_e[var_a]);
        return 0x01;
        return 0;
    }
    
    /// @custom:selector    0x36fbafad
    /// @custom:signature   Unresolved_36fbafad(uint256 arg0) public pure
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_36fbafad(uint256 arg0) public pure {
        require(!arg0 > 0xffffffffffffffff);
        require(!(arg0) > 0xffffffffffffffff);
        var_a = 0x40 + var_a;
        var_a = 0x40 + var_a;
        require(0x01);
        var_a = 0x40 + var_a;
        var_a = 0x0160 + var_a;
        require(!(((0x20 + var_a) + var_a.length) - (0x20 + var_a)) < 0x0260);
        require(((0x20 + var_a) + 0x1f) < ((0x20 + var_a) + var_a.length));
        require(!((var_a + 0x40) < var_a) | ((var_a + 0x40) > 0xffffffffffffffff));
        var_a = var_a + 0x40;
        require(!((0x20 + var_a) + 0x40) > ((0x20 + var_a) + var_a.length));
        require(!(0x20 + var_a) < ((0x20 + var_a) + 0x40));
        require(((0x20 + var_a) + 0x5f) < ((0x20 + var_a) + var_a.length));
        var_a = 0x40 + var_a;
        if (0) {
        }
    }
    
    /// @custom:selector    0x8d19d82b
    /// @custom:signature   Unresolved_8d19d82b(uint256 arg0, uint256 arg1) public pure
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_8d19d82b(uint256 arg0, uint256 arg1) public pure {
        require(!arg0 > 0xffffffffffffffff);
        require(!(arg0) > 0xffffffffffffffff);
        require(!0 < (arg0));
        require(0 < (arg0));
        require(!((0x20 + (arg0)) + ((0x20 + (arg0)) + 0)) > 0xffffffffffffffff);
        var_a = 0x40 + var_a;
        var_a = 0x40 + var_a;
        require(0x01);
        var_a = 0x40 + var_a;
        var_a = 0x0160 + var_a;
        require(!(((0x20 + var_a) + var_a.length) - (0x20 + var_a)) < 0x0260);
        require(((0x20 + var_a) + 0x1f) < ((0x20 + var_a) + var_a.length));
        require(!((var_a + 0x40) < var_a) | ((var_a + 0x40) > 0xffffffffffffffff));
        var_a = var_a + 0x40;
        require(!((0x20 + var_a) + 0x40) > ((0x20 + var_a) + var_a.length));
        require(!(0x20 + var_a) < ((0x20 + var_a) + 0x40));
        require(((0x20 + var_a) + 0x5f) < ((0x20 + var_a) + var_a.length));
        var_a = 0x40 + var_a;
        if (0) {
        }
    }
    
    /// @custom:selector    0xbd043d88
    /// @custom:signature   validatorHashes(uint256 arg0) public view returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function validatorHashes(uint256 arg0) public view returns (uint256) {
        uint256 var_b = arg0;
        return storage_map_a[var_b];
    }
    
    /// @custom:selector    0x953537f8
    /// @custom:signature   initialize(uint256 arg0, uint256 arg1, uint256 arg2, bytes32 arg3, bytes32 arg4, bytes32 arg5, bytes32 arg6, uint256 arg7, uint256 arg8) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    /// @param              arg5 ["uint256", "bytes32", "int256"]
    /// @param              arg6 ["uint256", "bytes32", "int256"]
    /// @param              arg7 ["uint256", "bytes32", "int256"]
    /// @param              arg8 ["uint256", "bytes32", "int256"]
    function initialize(uint256 arg0, uint256 arg1, uint256 arg2, bytes32 arg3, bytes32 arg4, bytes32 arg5, bytes32 arg6, uint256 arg7, uint256 arg8) public payable {
        if (store_g / 0x0100) {
            require(!(!bytes1(store_g / 0x0100)), "Initializable: contract is not initializing");
            require(!(bytes1(store_g / 0x0100)), "Initializable: contract is not initializing");
            require(address(this).code.length, "Initializable: contract is not initializing");
            store_g = 0x01 | (uint248(store_g));
            require(0x01 == (bytes1(store_g)), "Initializable: contract is not initializing");
            require(!(!bytes1(store_g / 0x0100)), "Initializable: contract is not initializing");
            require(bytes1(store_g / 0x0100), "Initializable: contract is not initializing");
            owner = (address(msg.sender)) | (uint96(owner));
            emit OwnershipTransferred(address(owner), address(msg.sender));
            currentEpoch = arg0;
            uint256 var_a = arg0;
            storage_map_e[var_a] = arg3;
            require(bytes1(store_g / 0x0100), "Initializable: contract is not initializing");
            var_a = currentEpoch - 0x01;
            storage_map_e[var_a] = arg4;
            var_a = arg0;
            storage_map_e[var_a] = arg1;
            require(!((arg0 - 0x01) > arg0), "Initializable: contract is not initializing");
        }
        store_g = 0x0100 | (uint248(store_g));
        require(bytes1(store_g / 0x0100), "Initializable: contract is not initializing");
        require(bytes1(store_g / 0x0100), "Initializable: contract is not initializing");
        require(!(bytes1(store_g / 0x0100)), "Initializable: contract is already initialized");
    }
    
    /// @custom:selector    0x715018a6
    /// @custom:signature   renounceOwnership() public payable
    function renounceOwnership() public payable {
        require(msg.sender == (address(owner)), "Ownable: caller is not the owner");
        owner = 0 | (uint96(owner));
        emit OwnershipTransferred(address(owner), 0);
    }
    
    /// @custom:selector    0x48933b30
    /// @custom:signature   Unresolved_48933b30(uint256 arg0) public pure
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_48933b30(uint256 arg0) public pure {
        require(!arg0 > 0xffffffffffffffff);
        require(!(arg0) > 0xffffffffffffffff);
        var_a = 0x40 + var_a;
        var_a = 0x40 + var_a;
        require(0x01);
        var_a = 0x40 + var_a;
        var_a = 0x0160 + var_a;
        require(!(((0x20 + var_a) + var_a.length) - (0x20 + var_a)) < 0x0260);
        require(((0x20 + var_a) + 0x1f) < ((0x20 + var_a) + var_a.length));
        require(!((var_a + 0x40) < var_a) | ((var_a + 0x40) > 0xffffffffffffffff));
        var_a = var_a + 0x40;
        require(!((0x20 + var_a) + 0x40) > ((0x20 + var_a) + var_a.length));
        require(!(0x20 + var_a) < ((0x20 + var_a) + 0x40));
        require(((0x20 + var_a) + 0x5f) < ((0x20 + var_a) + var_a.length));
        var_a = 0x40 + var_a;
        if (0) {
        }
    }
    
    /// @custom:selector    0xcc373045
    /// @custom:signature   getValidatorCount(uint256 arg0) public view returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function getValidatorCount(uint256 arg0) public view returns (uint256) {
        uint256 var_a = arg0;
        require(!storage_map_e[var_a]);
        var_a = arg0;
        return storage_map_e[var_a];
        return regularValidatorCount;
    }
    
    /// @custom:selector    0x254252af
    /// @custom:signature   checkBlockConfirmation(bytes32 arg0, bytes32 arg1) public view returns (bool)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function checkBlockConfirmation(bytes32 arg0, bytes32 arg1) public view returns (bool) {
        var_a = arg1;
        require(!storage_map_e[var_a]);
        return abi.encodePacked(0x01, storage_map_e[var_a]);
        return abi.encodePacked(0, storage_map_e[var_a]);
    }
    
    /// @custom:selector    0x27143e88
    /// @custom:signature   Unresolved_27143e88(uint256 arg0, uint256 arg1) public pure
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_27143e88(uint256 arg0, uint256 arg1) public pure {
        require(!arg0 > 0xffffffffffffffff);
        require(!(arg0) > 0xffffffffffffffff);
        require(!0 < (arg0));
        require(0 < (arg0));
        require(!((0x20 + (arg0)) + ((0x20 + (arg0)) + 0)) > 0xffffffffffffffff);
        var_a = 0x40 + var_a;
        var_a = 0x40 + var_a;
        require(0x01);
        var_a = 0x40 + var_a;
        var_a = 0x0160 + var_a;
        require(!(((0x20 + var_a) + var_a.length) - (0x20 + var_a)) < 0x0260);
        require(((0x20 + var_a) + 0x1f) < ((0x20 + var_a) + var_a.length));
        require(!((var_a + 0x40) < var_a) | ((var_a + 0x40) > 0xffffffffffffffff));
        var_a = var_a + 0x40;
        require(!((0x20 + var_a) + 0x40) > ((0x20 + var_a) + var_a.length));
        require(!(0x20 + var_a) < ((0x20 + var_a) + 0x40));
        require(((0x20 + var_a) + 0x5f) < ((0x20 + var_a) + var_a.length));
        var_a = 0x40 + var_a;
        if (0) {
        }
    }
    
    /// @custom:selector    0xf2fde38b
    /// @custom:signature   transferOwnership(address arg0) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function transferOwnership(address arg0) public payable {
        require(arg0 == (address(arg0)));
        require(msg.sender == (address(owner)), "Ownable: caller is not the owner");
        require(address(arg0), "Ownable: new owner is the zero address");
        owner = (address(arg0)) | (uint96(owner));
        emit OwnershipTransferred(address(owner), address(arg0));
    }
}
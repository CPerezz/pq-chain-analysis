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
    bytes32[] store_j; // storage slot: 0x00
    address public unresolved_8da5cb5b; // storage slot: 0x02
    bytes32 store_i; // storage slot: 0x02
    address public domainOwner; // storage slot: 0x06
    bytes32 store_l; // storage slot: 0x06
    address public accountMetadataRegistry; // storage slot: 0x07
    bytes32 store_k; // storage slot: 0x07
    address public resolver; // storage slot: 0x08
    bytes32 store_n; // storage slot: 0x08
    address public registrationController; // storage slot: 0x09
    bytes32 store_m; // storage slot: 0x09
    
    mapping(uint256 => bytes32) storage_map_f; // storage slot: 0x03
    mapping(address => uint256) public nameOf; // storage slot: 0x04
    mapping(bytes32 => bytes32) storage_map_g; // storage slot: 0x05
    
    error CustomError_00000000();
    event AccountMetadataRegistryUpdated(address, address);
    event DomainOwnerUpdated(address, address);
    event Event_8be0079c();
    event NameChanged(address, bytes32, bytes32);
    event NameClaimed(address, bytes32, uint256, uint256, bytes);
    event RegistrationControllerUpdated(address, address);
    event ResolverUpdated(address, address);
    
    /// @custom:selector    0x294aa9de
    /// @custom:signature   Unresolved_294aa9de(uint256 arg0, address arg1, uint256 arg2) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    function Unresolved_294aa9de(uint256 arg0, address arg1, uint256 arg2) public payable {
        require(true);
        require(arg2 <= 0xffffffffffffffff);
        require(msg.sender == registrationController, CustomError_3f20b002());
        require(arg0, CustomError_edfaefb4());
        require(arg1, CustomError_c50e7445());
        require(!storage_map_f[arg0].field_0, CustomError_b7805d65());
        require(!nameOf[arg1], CustomError_e57c10e0());
        require(block.timestamp <= msg.data[0x20 + (0x04 + arg2)], CustomError_96afb828());
        require(!storage_map_g[msg.data[0x04 + arg2]].field_0, CustomError_2b377fc0());
        uint256 var_i = 0xc0 + var_i;
        if (0xc295c2cf67c2f9811f9815db5cf0f99e0312dcf6 == address(this)) {
            uint256 var_i = 0xc0 + var_i;
            require(msg.data[0x04 + arg2 + 0x40] < msg.data.length - (0x04 + arg2) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe1);
            require(msg.data[0x04 + arg2 + msg.data[0x04 + arg2 + 0x40]] <= 0xffffffffffffffff);
            require(0x20 + (0x04 + arg2 + msg.data[0x04 + arg2 + 0x40]) <= msg.data.length - msg.data[0x04 + arg2 + msg.data[0x04 + arg2 + 0x40]]);
            if (var_v <= 0x7fffffffffffffffffffffffffffffff5d576e7357a4501ddfe92f46681b20a0) {
                uint256 var_i = var_i + 0x20;
                require(memory[0x20]);
            } else {
                if (0x03 <= 0x03) {
                    if (0x03 <= 0x03) {
                        if (0x03 <= 0x03) {
                            require(0x03 > 0x03, CustomError_d78bce0c());
                            revert CustomError_fce698f7();
                        }
                        revert CustomError_f645eedf();
                    }
                    require(0 == domainOwner, CustomError_278e32a1());
                    storage_map_g[msg.data[0x04 + arg2]] = 0x01 | 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00 & storage_map_g[msg.data[0x04 + arg2]];
                    require(msg.data[0x04 + arg2 + 0x40] < msg.data.length - (0x04 + arg2) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe1);
                    require(msg.data[0x04 + arg2 + msg.data[0x04 + arg2 + 0x40]] <= 0xffffffffffffffff);
                    require(0x20 + (0x04 + arg2 + msg.data[0x04 + arg2 + 0x40]) <= msg.data.length - msg.data[0x04 + arg2 + msg.data[0x04 + arg2 + 0x40]]);
                    emit NameClaimed(arg1, arg0, msg.data[0x04 + arg2], msg.data[0x04 + arg2 + 0x20], 0x60, msg.data[0x04 + arg2 + msg.data[0x04 + arg2 + 0x40]]);
                    storage_map_f[arg0] = arg1 | storage_map_f[arg0] & 0xffffffffffffffffffffffff0000000000000000000000000000000000000000;
                    nameOf[arg1] = arg0;
                }
            }
        }
    }
    
    /// @custom:selector    0x49c2ce45
    /// @custom:signature   Unresolved_49c2ce45(address arg0, uint256 arg1, uint256 arg2) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    function Unresolved_49c2ce45(address arg0, uint256 arg1, uint256 arg2) public payable {
        require(true);
        require(arg2 <= 0xffffffffffffffff);
        require(msg.sender == registrationController, CustomError_3f20b002());
        require(arg1, CustomError_edfaefb4());
        require(!storage_map_f[arg1].field_0, CustomError_b7805d65());
        require(nameOf[arg0], CustomError_469d41bf());
        require(block.timestamp <= msg.data[0x20 + (0x04 + arg2)], CustomError_96afb828());
        require(!storage_map_g[msg.data[0x04 + arg2]].field_0, CustomError_2b377fc0());
        uint256 var_i = 0xc0 + var_i;
        if (0xc295c2cf67c2f9811f9815db5cf0f99e0312dcf6 == address(this)) {
            uint256 var_i = 0xc0 + var_i;
            require(msg.data[0x04 + arg2 + 0x40] < msg.data.length - (0x04 + arg2) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe1);
            require(msg.data[0x04 + arg2 + msg.data[0x04 + arg2 + 0x40]] <= 0xffffffffffffffff);
            require(0x20 + (0x04 + arg2 + msg.data[0x04 + arg2 + 0x40]) <= msg.data.length - msg.data[0x04 + arg2 + msg.data[0x04 + arg2 + 0x40]]);
            if (var_v <= 0x7fffffffffffffffffffffffffffffff5d576e7357a4501ddfe92f46681b20a0) {
                uint256 var_i = var_i + 0x20;
                require(memory[0x20]);
            } else {
                if (0x03 <= 0x03) {
                    if (0x03 <= 0x03) {
                        if (0x03 <= 0x03) {
                            require(0x03 > 0x03, CustomError_d78bce0c());
                            revert CustomError_fce698f7();
                        }
                        revert CustomError_f645eedf();
                    }
                    require(0 == domainOwner, CustomError_278e32a1());
                    storage_map_g[msg.data[0x04 + arg2]] = 0x01 | 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00 & storage_map_g[msg.data[0x04 + arg2]];
                    require(msg.data[0x04 + arg2 + 0x40] < msg.data.length - (0x04 + arg2) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe1);
                    require(msg.data[0x04 + arg2 + msg.data[0x04 + arg2 + 0x40]] <= 0xffffffffffffffff);
                    require(0x20 + (0x04 + arg2 + msg.data[0x04 + arg2 + 0x40]) <= msg.data.length - msg.data[0x04 + arg2 + msg.data[0x04 + arg2 + 0x40]]);
                    emit NameClaimed(arg0, arg1, msg.data[0x04 + arg2], msg.data[0x04 + arg2 + 0x20], 0x60, msg.data[0x04 + arg2 + msg.data[0x04 + arg2 + 0x40]]);
                    storage_map_f[storage_map_g[msg.data[0x04 + arg2]]] = 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & storage_map_f[storage_map_g[msg.data[0x04 + arg2]]];
                    storage_map_f[arg1] = arg0 | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & storage_map_f[arg1];
                    nameOf[arg0] = arg1;
                    emit NameChanged(arg0, nameOf[arg0], arg1);
                }
            }
        }
    }
    
    /// @custom:selector    0x715018a6
    /// @custom:signature   Unresolved_715018a6() public payable
    function Unresolved_715018a6() public payable {
        require(unresolved_8da5cb5b == msg.sender, CustomError_118cdaa7());
        store_i = store_i & 0xffffffffffffffffffffffff0000000000000000000000000000000000000000;
        emit Event_8be0079c(unresolved_8da5cb5b, 0);
    }
    
    /// @custom:selector    0x7dd56411
    /// @custom:signature   Unresolved_7dd56411(uint256 arg0) public view returns (address)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_7dd56411(uint256 arg0) public view returns (address) {
        return storage_map_f[arg0].field_0.field_0;
    }
    
    /// @custom:selector    0x84b0196e
    /// @custom:signature   Unresolved_84b0196e() public view returns (uint256)
    function Unresolved_84b0196e() public view returns (uint256) {
        if ((store_j & 0x01) - (store_j >> 0x01 < 0x20) && (store_j & 0x01) - (store_j >> 0x01 < 0x20)) {
            require(0x01 <= 0x1f, CustomError_b3512b0c());
            uint256 var_a = var_a + 0x20;
            return abi.encodePacked(0x0f00000000000000000000000000000000000000000000000000000000000000, 0xe0, var_a + 0xe0 + (var_k + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) + 0x20 - var_a, block.chainid, address(this), 0, var_a + 0xe0 + (var_k + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) + 0x20 + (var_k + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) + 0x20 - var_a, var_k, var_k, var_k);
        }
    }
    
    /// @custom:selector    0xf2fde38b
    /// @custom:signature   Unresolved_f2fde38b(address arg0) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_f2fde38b(address arg0) public payable {
        require(true);
        require(unresolved_8da5cb5b == msg.sender, CustomError_118cdaa7());
        require(arg0, CustomError_1e4fbdf7());
        store_i = arg0 | store_i & 0xffffffffffffffffffffffff0000000000000000000000000000000000000000;
        emit Event_8be0079c(unresolved_8da5cb5b, arg0);
    }
    
    /// @custom:selector    0x2497bdef
    /// @custom:signature   updateAccountMetadataRegistry(address arg0) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function updateAccountMetadataRegistry(address arg0) public payable {
        require(true);
        require(unresolved_8da5cb5b == msg.sender, CustomError_118cdaa7());
        require(arg0, CustomError_5e24ffd2());
        emit AccountMetadataRegistryUpdated(accountMetadataRegistry, arg0);
        store_k = arg0 | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_k;
    }
    
    /// @custom:selector    0xee71a7fb
    /// @custom:signature   updateDomainOwner(address arg0) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function updateDomainOwner(address arg0) public payable {
        require(true);
        require(unresolved_8da5cb5b == msg.sender, CustomError_118cdaa7());
        emit DomainOwnerUpdated(domainOwner, arg0);
        store_l = arg0 | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_l;
    }
    
    /// @custom:selector    0xe3d0d01e
    /// @custom:signature   updateRegistrationController(address arg0) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function updateRegistrationController(address arg0) public payable {
        require(true);
        require(unresolved_8da5cb5b == msg.sender, CustomError_118cdaa7());
        require(arg0, CustomError_42c99395());
        emit RegistrationControllerUpdated(registrationController, arg0);
        store_m = arg0 | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_m;
    }
    
    /// @custom:selector    0xe6fe39ed
    /// @custom:signature   updateResolver(address arg0) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function updateResolver(address arg0) public payable {
        require(true);
        require(unresolved_8da5cb5b == msg.sender, CustomError_118cdaa7());
        require(arg0, CustomError_31e30ea1());
        emit ResolverUpdated(resolver, arg0);
        store_n = arg0 | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_n;
    }
    
    /// @custom:selector    0x11b85404
    /// @custom:signature   usedDomainOwnerNonces(uint256 arg0) public view returns (bool)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function usedDomainOwnerNonces(uint256 arg0) public view returns (bool) {
        return storage_map_g[arg0].field_0;
    }
}
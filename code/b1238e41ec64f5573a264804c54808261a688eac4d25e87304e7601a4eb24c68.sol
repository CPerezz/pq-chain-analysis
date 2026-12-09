// heimdall 0.9.2 decompile of 0xe0E862f25d6209d48164a4F0DA7ea624152e7432, runtime code read at block 26588000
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
    uint256 public constant proxiableUUID = 3963877391197344453575983046348115674221700746820753546331534351508065746944;
    
    bytes32 store_k;
    bytes public unresolved_c125de45;
    address public owner;
    uint256 store_b;
    address store_e;
    address public tpmAttestation;
    address store_g;
    bytes32 store_f;
    address public dcapAttestation;
    mapping(bytes32 => bytes32) storage_map_j;
    address public snpAttestation;
    
    event Event_74156392();
    event Upgraded(address);
    event Event_75794b51();
    error CustomError_00000000();
    event Initialized(uint8);
    event OwnershipTransferred(address, address);
    
    /// @custom:selector    0x053cc66f
    /// @custom:signature   Unresolved_053cc66f(address arg0, uint256 arg1, uint256 arg2, uint256 arg3, uint256 arg4, bool arg5, uint256 arg6, uint256 arg7) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    /// @param              arg5 ["bool", "uint8", "bytes1", "int8"]
    /// @param              arg6 ["uint256", "bytes32", "int256"]
    /// @param              arg7 ["uint256", "bytes32", "int256"]
    function Unresolved_053cc66f(address arg0, uint256 arg1, uint256 arg2, uint256 arg3, uint256 arg4, bool arg5, uint256 arg6, uint256 arg7) public payable {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0xa0);
        require(arg0 - (address(arg0)));
        require(arg3 > 0xffffffffffffffff);
        require(arg3 > 0xffffffffffffffff);
        require(arg4 > 0xffffffffffffffff);
        require(arg4 > 0xffffffffffffffff);
        require(msg.sender - (address(owner)), "Ownable: caller is not the owner");
        require(!(address(arg0)), CustomError_5c7058cd());
        snpAttestation = (uint96(snpAttestation)) | (address(arg0));
        require(arg1, CustomError_5c7058cd());
        require(!arg2, CustomError_5c7058cd());
        require(((var_e + 0x40) > 0xffffffffffffffff) | ((var_e + 0x40) < var_e), CustomError_5c7058cd());
        uint256 var_e = var_e + 0x40;
        require(((var_e + 0x40) > 0xffffffffffffffff) | ((var_e + 0x40) < var_e), CustomError_5c7058cd());
        var_e = var_e + 0x40;
        unresolved_c125de45 = arg1;
        store_b = arg2;
        emit Event_74156392(var_e.length, var_p, arg1, arg2);
        require(arg3, CustomError_5c7058cd());
        require(!(arg3 == (arg4)), CustomError_5c7058cd());
        require(!0 < (arg3));
        require(((arg3 + 0x20) + 0) - (bytes1((arg3 + 0x20) + 0)));
        require(bytes1((arg3 + 0x20) + 0) > 0x03, CustomError_79e64c1b());
        require(0 & (0x01 << (bytes1((arg3 + 0x20) + 0))), CustomError_24ab7c6b());
        require(!0 < (arg4));
        require(((var_e + 0xe0) > 0xffffffffffffffff) | ((var_e + 0xe0) < var_e));
        var_e = var_e + 0xe0;
        require(((arg4 + 0x20) + 0) - (uint64((arg4 + 0x20) + 0)));
        require((((arg4 + 0x20) + 0) + 0x20) - (bytes1(((arg4 + 0x20) + 0) + 0x20)));
        require((((arg4 + 0x20) + 0) + 0x40) - (bytes1(((arg4 + 0x20) + 0) + 0x40)));
        require((((arg4 + 0x20) + 0) + 0x60) - (bytes1(((arg4 + 0x20) + 0) + 0x60)));
        require((((arg4 + 0x20) + 0) + 0x80) - (bytes1(((arg4 + 0x20) + 0) + 0x80)));
        require((((arg4 + 0x20) + 0) + 0xa0) - (((arg4 + 0x20) + 0) + 0xa0));
        require((((arg4 + 0x20) + 0) + 0xc0) - (((arg4 + 0x20) + 0) + 0xc0));
        require(!(((arg4 + 0x20) + 0) + 0xa0), CustomError_5c7058cd());
        require(((var_e + 0xe0) > 0xffffffffffffffff) | ((var_e + 0xe0) < var_e), CustomError_5c7058cd());
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff1, CustomError_5c7058cd());
        require(0 > 0x03, CustomError_5c7058cd());
        require(!(arg3), CustomError_5c7058cd());
    }
    
    /// @custom:selector    0x1a39c807
    /// @custom:signature   Unresolved_1a39c807(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3, uint256 arg4) public pure
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    function Unresolved_1a39c807(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3, uint256 arg4) public pure {
        require((msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc) < 0xa0);
        require(!arg0 < 0x03);
        require(!arg1 < 0x04);
        require(!arg2 < 0x03);
        require(arg3 > 0xffffffffffffffff);
        require(arg3 > 0xffffffffffffffff);
        require(arg4 > 0xffffffffffffffff);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + (msg.data.length - arg4)) < 0xc0);
        require(((var_a + 0xa0) > 0xffffffffffffffff) | ((var_a + 0xa0) < var_a));
        uint256 var_a = var_a + 0xa0;
        require(((var_a + 0x40) > 0xffffffffffffffff) | ((var_a + 0x40) < var_a));
        var_a = var_a + 0x40;
        require(((var_a + 0x60) > 0xffffffffffffffff) | ((var_a + 0x60) < var_a));
        var_a = var_a + 0x60;
        require(((var_a + 0xc0) > 0xffffffffffffffff) | ((var_a + 0xc0) < var_a));
        var_a = var_a + 0xc0;
        require(((var_a + 0x40) > 0xffffffffffffffff) | ((var_a + 0x40) < var_a));
    }
    
    /// @custom:selector    0x4f1ef286
    /// @custom:signature   Unresolved_4f1ef286(address arg0, uint256 arg1) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_4f1ef286(address arg0, uint256 arg1) public payable {
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x40);
        require(arg0 - (address(arg0)));
        require(arg1 > 0xffffffffffffffff);
        require(arg1 > 0xffffffffffffffff, "Function must be called through delegatecall");
        require(((var_c + (uint248((0x20 + (0x1f + (arg1))) + 0x1f))) > 0xffffffffffffffff) | ((var_c + (uint248((0x20 + (0x1f + (arg1))) + 0x1f))) < var_c), "Function must be called through delegatecall");
        uint256 var_c = var_c + (uint248((0x20 + (0x1f + (arg1))) + 0x1f));
        require(!(!address(this) == 0xe0e862f25d6209d48164a4f0da7ea624152e7432), "Function must be called through delegatecall");
        require(!(address(store_e) == 0xe0e862f25d6209d48164a4f0da7ea624152e7432), "Ownable: caller is not the owner");
        require(msg.sender - (address(owner)), "Ownable: caller is not the owner");
        require(!(address(arg0)), "ERC1967: new implementation is not a contract");
        require(!(bytes1(store_f)), "ERC1967: new implementation is not a contract");
        require(!address(arg0).code.length, "ERC1967: new implementation is not a contract");
        store_e = (uint96(store_e)) | (address(arg0));
        (bool success, bytes memory ret0) = address(arg0).proxiableUUID(); // staticcall
        var_a = var_a;
        require(var_a - 0, "ERC1967: new implementation is not a contract");
        require(!address(arg0).code.length, "ERC1967: new implementation is not a contract");
        store_e = (uint96(store_e)) | (address(arg0));
        emit Upgraded(address(arg0));
        require(!var_c.length, "Address: delegate call to non-contract");
        require(var_c.length, "Address: delegate call to non-contract");
        require(!address(arg0).code.length, "Address: delegate call to non-contract");
        (bool success, bytes memory ret0) = address(arg0).Unresolved_(var_k); // delegatecall
        if (!ret0.length) {
        }
        require(0x01, "ERC1967Upgrade: unsupported proxiableUUID");
        require(0x20 > ret0.length);
        require(((var_c + 0x20) > 0xffffffffffffffff) | ((var_c + 0x20) < var_c));
        var_c = var_c + 0x20;
        require(((var_c + 0x20) - var_c) < 0x20);
    }
    
    /// @custom:selector    0x8cfa5aa9
    /// @custom:signature   Unresolved_8cfa5aa9(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3) public pure
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    function Unresolved_8cfa5aa9(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3) public pure {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x40);
        require(arg0 > 0xffffffffffffffff);
        require(((msg.data.length - arg0) + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc) < 0x0240);
        require(((var_a + 0xa0) > 0xffffffffffffffff) | ((var_a + 0xa0) < var_a));
        uint256 var_a = var_a + 0xa0;
        require(((msg.data.length - arg0) + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc) < 0x40);
        require(((var_a + 0x40) > 0xffffffffffffffff) | ((var_a + 0x40) < var_a));
        var_a = var_a + 0x40;
        require(msg.data[arg0 + 0x64] > 0xffffffffffffffff);
        require(((msg.data.length - (arg0 + (msg.data[arg0 + 0x64]))) + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc) < 0x60);
        require(((var_a + 0x60) > 0xffffffffffffffff) | ((var_a + 0x60) < var_a));
        require((arg0 + (msg.data[arg0 + 0x64]))  - (uint16((arg0 + (msg.data[arg0 + 0x64])) )));
    }
    
    /// @custom:selector    0x4877507e
    /// @custom:signature   Unresolved_4877507e(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3, uint256 arg4) public pure
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    function Unresolved_4877507e(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3, uint256 arg4) public pure {
        require((msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc) < 0xa0);
        require(!arg0 < 0x03);
        require(!arg1 < 0x04);
        require(!arg2 < 0x03);
        require(arg3 > 0xffffffffffffffff);
        require(arg3 > 0xffffffffffffffff);
        require(arg4 > 0xffffffffffffffff);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + (msg.data.length - arg4)) < 0xc0);
        require(((var_a + 0xa0) > 0xffffffffffffffff) | ((var_a + 0xa0) < var_a));
        uint256 var_a = var_a + 0xa0;
        require(((var_a + 0x40) > 0xffffffffffffffff) | ((var_a + 0x40) < var_a));
        var_a = var_a + 0x40;
        require(((var_a + 0x60) > 0xffffffffffffffff) | ((var_a + 0x60) < var_a));
        var_a = var_a + 0x60;
        require(((var_a + 0xc0) > 0xffffffffffffffff) | ((var_a + 0xc0) < var_a));
        var_a = var_a + 0xc0;
        require(((var_a + 0x40) > 0xffffffffffffffff) | ((var_a + 0x40) < var_a));
    }
    
    /// @custom:selector    0x33da9f33
    /// @custom:signature   Unresolved_33da9f33(uint256 arg0, uint256 arg1) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_33da9f33(uint256 arg0, uint256 arg1) public payable {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x40, "Ownable: caller is not the owner");
        require(msg.sender - (address(owner)), "Ownable: caller is not the owner");
        require(arg0, CustomError_39a5b8c9());
        require(!arg1, CustomError_39a5b8c9());
        require(((var_e + 0x40) > 0xffffffffffffffff) | ((var_e + 0x40) < var_e), CustomError_39a5b8c9());
        uint256 var_e = var_e + 0x40;
        require(((var_e + 0x40) > 0xffffffffffffffff) | ((var_e + 0x40) < var_e), CustomError_39a5b8c9());
        var_e = var_e + 0x40;
        unresolved_c125de45 = arg0;
        store_b = arg1;
        emit Event_74156392(var_e.length, var_p, arg0, arg1);
    }
    
    /// @custom:selector    0x3659cfe6
    /// @custom:signature   upgradeTo(address arg0) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function upgradeTo(address arg0) public payable {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20);
        require(arg0 - (address(arg0)));
        require(!(!address(this) == 0xe0e862f25d6209d48164a4f0da7ea624152e7432), "Function must be called through delegatecall");
        require(!(address(store_g) == 0xe0e862f25d6209d48164a4f0da7ea624152e7432), "Ownable: caller is not the owner");
        require(msg.sender - (address(owner)), "Ownable: caller is not the owner");
        require(!(address(arg0)), "ERC1967: new implementation is not a contract");
        require(((var_g + 0x20) > 0xffffffffffffffff) | ((var_g + 0x20) < var_g), "ERC1967: new implementation is not a contract");
        uint256 var_g = var_g + 0x20;
        require(!(bytes1(store_f)), "ERC1967: new implementation is not a contract");
        require(!address(arg0).code.length, "ERC1967: new implementation is not a contract");
        store_g = (uint96(store_g)) | (address(arg0));
        (bool success, bytes memory ret0) = address(arg0).proxiableUUID(); // staticcall
        var_f = var_f;
        require(var_f - 0, "ERC1967: new implementation is not a contract");
        require(!address(arg0).code.length, "ERC1967: new implementation is not a contract");
        store_g = (uint96(store_g)) | (address(arg0));
        emit Upgraded(address(arg0));
        require(!var_g.length, "Address: delegate call to non-contract");
        require(var_g.length, "Address: delegate call to non-contract");
        require(!address(arg0).code.length, "Address: delegate call to non-contract");
        (bool success, bytes memory ret0) = address(arg0).Unresolved_(var_l); // delegatecall
        require(!ret0.length);
        require(((var_g + 0x60) > 0xffffffffffffffff) | ((var_g + 0x60) < var_g));
        var_g = var_g + 0x60;
        require(!var_o);
        require(ret0.length > 0xffffffffffffffff, "ERC1967Upgrade: unsupported proxiableUUID");
        require(0x20 > ret0.length);
        require(((var_g + 0x20) > 0xffffffffffffffff) | ((var_g + 0x20) < var_g));
        var_g = var_g + 0x20;
        require(((var_g + 0x20) - var_g) < 0x20);
    }
    
    /// @custom:selector    0xce8e2277
    /// @custom:signature   Unresolved_ce8e2277(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3, uint256 arg4) public pure
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    function Unresolved_ce8e2277(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3, uint256 arg4) public pure {
        require((msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc) < 0xa0);
        require(!arg0 < 0x03);
        require(!arg1 < 0x04);
        require(!arg2 < 0x03);
        require(arg3 > 0xffffffffffffffff);
        require(arg3 > 0xffffffffffffffff);
        require(arg4 > 0xffffffffffffffff);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + (msg.data.length - arg4)) < 0xc0);
        require(((var_a + 0x60) > 0xffffffffffffffff) | ((var_a + 0x60) < var_a));
        uint256 var_a = var_a + 0x60;
        require(((var_a + 0xc0) > 0xffffffffffffffff) | ((var_a + 0xc0) < var_a));
        var_a = var_a + 0xc0;
        require(((var_a + 0x40) > 0xffffffffffffffff) | ((var_a + 0x40) < var_a));
    }
    
    /// @custom:selector    0xd1e71a28
    /// @custom:signature   updateDependencies(address arg0, address arg1, address arg2) public payable returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg2 ["address", "uint160", "bytes20", "int160"]
    function updateDependencies(address arg0, address arg1, address arg2) public payable returns (uint256) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x60);
        require(arg0 - (address(arg0)));
        require(arg1 - (address(arg1)));
        require(arg2 - (address(arg2)));
        require(msg.sender - (address(owner)), "Ownable: caller is not the owner");
        require(!(address(arg0)), CustomError_eac0d389());
        require(!(address(arg1)), CustomError_eac0d389());
        require(!(address(arg2)), CustomError_eac0d389());
        dcapAttestation = (uint96(dcapAttestation)) | (address(arg0));
        snpAttestation = (uint96(snpAttestation)) | (address(arg1));
        tpmAttestation = (uint96(tpmAttestation)) | (address(arg2));
        return ;
    }
    
    /// @custom:selector    0x175b462e
    /// @custom:signature   Unresolved_175b462e(uint256 arg0, uint256 arg1) public pure
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_175b462e(uint256 arg0, uint256 arg1) public pure {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x40);
        require(!arg0 < 0x03);
        require(arg1 > 0xffffffffffffffff);
        require(arg1 > 0xffffffffffffffff);
        require(((var_c + (uint248((0x20 + (0x1f + (arg1))) + 0x1f))) > 0xffffffffffffffff) | ((var_c + (uint248((0x20 + (0x1f + (arg1))) + 0x1f))) < var_c));
        uint256 var_c = var_c + (uint248((0x20 + (0x1f + (arg1))) + 0x1f));
        require(((var_c + 0xa0) > 0xffffffffffffffff) | ((var_c + 0xa0) < var_c));
        var_c = var_c + 0xa0;
        require(((var_c + 0x40) > 0xffffffffffffffff) | ((var_c + 0x40) < var_c));
        var_c = var_c + 0x40;
        require(((var_c + 0x60) > 0xffffffffffffffff) | ((var_c + 0x60) < var_c));
        var_c = var_c + 0x60;
        require(((var_c + 0xc0) > 0xffffffffffffffff) | ((var_c + 0xc0) < var_c));
        var_c = var_c + 0xc0;
        require(((var_c + 0x40) > 0xffffffffffffffff) | ((var_c + 0x40) < var_c));
    }
    
    /// @custom:selector    0x03fb2999
    /// @custom:signature   Unresolved_03fb2999(uint256 arg0) public pure
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_03fb2999(uint256 arg0) public pure {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20);
        require(arg0 > 0xffffffffffffffff);
        require(arg0 > 0xffffffffffffffff);
        require(((var_a + 0x60) > 0xffffffffffffffff) | ((var_a + 0x60) < var_a));
        uint256 var_a = var_a + 0x60;
        require(arg0 > 0xffffffffffffffff);
        require(((var_a + (uint248((0x20 + (0x1f + (arg0))) + 0x1f))) > 0xffffffffffffffff) | ((var_a + (uint248((0x20 + (0x1f + (arg0))) + 0x1f))) < var_a));
    }
    
    /// @custom:selector    0x2764d514
    /// @custom:signature   Unresolved_2764d514(uint256 arg0, uint256 arg1, bool arg2, bool arg3, bool arg4, bool arg5, uint256 arg6, uint256 arg7) public view
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["bool", "uint8", "bytes1", "int8"]
    /// @param              arg3 ["bool", "uint8", "bytes1", "int8"]
    /// @param              arg4 ["bool", "uint8", "bytes1", "int8"]
    /// @param              arg5 ["bool", "uint8", "bytes1", "int8"]
    /// @param              arg6 ["uint256", "bytes32", "int256"]
    /// @param              arg7 ["uint256", "bytes32", "int256"]
    function Unresolved_2764d514(uint256 arg0, uint256 arg1, bool arg2, bool arg3, bool arg4, bool arg5, uint256 arg6, uint256 arg7) public view {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x40);
        require(arg0 > 0xffffffffffffffff);
        require(arg0 > 0xffffffffffffffff);
        require(arg1 > 0xffffffffffffffff);
        require(arg1 > 0xffffffffffffffff);
        require(msg.sender - (address(owner)), "Ownable: caller is not the owner");
        require(arg0, CustomError_5c7058cd());
        require(!(arg0 == (arg1)), CustomError_5c7058cd());
        require(!0 < (arg0));
        require(((arg0 + 0x20) + 0) - (bytes1((arg0 + 0x20) + 0)));
        require(bytes1((arg0 + 0x20) + 0) > 0x03, CustomError_79e64c1b());
        require(0 & (0x01 << (bytes1((arg0 + 0x20) + 0))), CustomError_24ab7c6b());
        require(!0 < (arg1));
        require(((var_g + 0xe0) > 0xffffffffffffffff) | ((var_g + 0xe0) < var_g));
        uint256 var_g = var_g + 0xe0;
        require(((arg1 + 0x20) + 0) - (uint64((arg1 + 0x20) + 0)));
        require((((arg1 + 0x20) + 0) + 0x20) - (bytes1(((arg1 + 0x20) + 0) + 0x20)));
        require((((arg1 + 0x20) + 0) + 0x40) - (bytes1(((arg1 + 0x20) + 0) + 0x40)));
        require((((arg1 + 0x20) + 0) + 0x60) - (bytes1(((arg1 + 0x20) + 0) + 0x60)));
        require((((arg1 + 0x20) + 0) + 0x80) - (bytes1(((arg1 + 0x20) + 0) + 0x80)));
        require((((arg1 + 0x20) + 0) + 0xa0) - (((arg1 + 0x20) + 0) + 0xa0));
        require((((arg1 + 0x20) + 0) + 0xc0) - (((arg1 + 0x20) + 0) + 0xc0));
        require(!(((arg1 + 0x20) + 0) + 0xa0), CustomError_5c7058cd());
        require(((var_g + 0xe0) > 0xffffffffffffffff) | ((var_g + 0xe0) < var_g), CustomError_5c7058cd());
        require(!(arg0), CustomError_5c7058cd());
    }
    
    /// @custom:selector    0x715018a6
    /// @custom:signature   renounceOwnership() public payable
    function renounceOwnership() public payable {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        require(msg.sender - (address(owner)), "Ownable: caller is not the owner");
        owner = uint96(owner);
        emit OwnershipTransferred(address(owner), 0);
    }
    
    /// @custom:selector    0xa1f83252
    /// @custom:signature   Unresolved_a1f83252(bool arg0) public pure
    /// @param              arg0 ["bool", "uint8", "bytes1", "int8"]
    function Unresolved_a1f83252(bool arg0) public pure {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20);
        require(arg0 - (bytes1(arg0)));
        require(((var_a + 0xe0) > 0xffffffffffffffff) | ((var_a + 0xe0) < var_a));
    }
    
    /// @custom:selector    0xf2fde38b
    /// @custom:signature   transferOwnership(address arg0) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function transferOwnership(address arg0) public payable {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20);
        require(arg0 - (address(arg0)));
        require(msg.sender - (address(owner)), "Ownable: caller is not the owner");
        require(!(address(arg0)), "Ownable: new owner is the zero address");
        owner = (uint96(owner)) | (address(arg0));
        emit OwnershipTransferred(address(owner), address(arg0));
    }
    
    /// @custom:selector    0xcf732d94
    /// @custom:signature   Unresolved_cf732d94(bool arg0) public payable
    /// @param              arg0 ["bool", "uint8", "bytes1", "int8"]
    function Unresolved_cf732d94(bool arg0) public payable {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20);
        require(arg0 - (bytes1(arg0)));
        require(msg.sender - (address(owner)), "Ownable: caller is not the owner");
        require(bytes1(arg0) > 0x03, CustomError_79e64c1b());
        require(((var_h + 0xe0) > 0xffffffffffffffff) | ((var_h + 0xe0) < var_h));
        var_e = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        uint256 var_h = var_h + 0xe0;
        var_e = bytes1(arg0);
        storage_map_j[var_e] = 0;
        var_e = bytes1(arg0);
        emit Event_75794b51(bytes1(arg0), uint64(var_h.length), bytes1(var_ai), bytes1(var_aj), bytes1(var_ak), bytes1(var_al), !(!var_am), !(!var_an), uint64(storage_map_j[var_e]), bytes1(storage_map_j[var_e] >> 0x40), bytes1(storage_map_j[var_e] >> 0x48), bytes1(storage_map_j[var_e] >> 0x50), bytes1(storage_map_j[var_e] >> 0x58), !(!bytes1(storage_map_j[var_e] >> 0x60)), (bytes1(storage_map_j[var_e] >> 0x68)));
    }
    
    /// @custom:selector    0xf8c8765e
    /// @custom:signature   initialize(address arg0, address arg1, address arg2, address arg3) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg2 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg3 ["address", "uint160", "bytes20", "int160"]
    function initialize(address arg0, address arg1, address arg2, address arg3) public payable {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x80);
        require(arg0 - (address(arg0)));
        require(arg1 - (address(arg1)));
        require(arg2 - (address(arg2)));
        require(arg3 - (address(arg3)));
        require(!(bytes1(store_k >> 0x08)), CustomError_eac0d389());
        require(!(!bytes1(store_k >> 0x08)), CustomError_eac0d389());
        require(address(this).code.length, CustomError_eac0d389());
        require(!(bytes1(store_k) == 0x01), CustomError_eac0d389());
        store_k = 0x01 | (uint248(store_k));
        require(!(bytes1(store_k >> 0x08)), CustomError_eac0d389());
        require(!(address(arg1)), CustomError_eac0d389());
        require(!(address(arg2)), CustomError_eac0d389());
        require(!(address(arg3)), CustomError_eac0d389());
        dcapAttestation = (uint96(dcapAttestation)) | (address(arg1));
        snpAttestation = (uint96(snpAttestation)) | (address(arg2));
        tpmAttestation = (uint96(tpmAttestation)) | (address(arg3));
        owner = (uint96(owner)) | (address(arg0));
        emit OwnershipTransferred(address(owner), address(arg0));
        require(!(bytes1(store_k >> 0x08)), CustomError_eac0d389());
        store_k = uint248(store_k);
        emit Initialized(0x01);
        require(!(!bytes1(store_k >> 0x08)), "Initializable: contract is already initialized");
    }
}
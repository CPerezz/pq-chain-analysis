// heimdall 0.9.2; decompiled from the runtime code of 0x0x24e2e2596213664828128bb4036c5a0b6b271802, read at block 26590000.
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
    uint256 public constant FUNDS_MANAGER_ROLE = 71283139872627033272169795514178172349867713094718855057824771758088735893497;
    uint256 public constant unresolved_1d470c70 = 362821600982230884547139707938355504409548633994;
    uint256 public constant OPS_ROLE = 45984615112054064301727814760168295607689388987285636228917571191563910220800;
    uint256 public constant ADMIN_ROLE = 74447917106227587185069542233768419360415527974423666340979253117352358844277;
    uint256 public constant accountToken = 917551056842671309452305380979543736893630245704;
    
    mapping(bytes32 => bytes32) storage_map_a;
    uint256 public unresolved_572bbc01;
    address public bufferBalance;
    address public unresolved_34abd246;
    address public permissionsRegistry;
    address public unresolved_9c5fe7a8;
    address public unresolved_1e6b129b;
    
    error CustomError_00000000();
    
    /// @custom:selector    0x1626ba7e
    /// @custom:signature   Unresolved_1626ba7e(uint256 arg0, uint256 arg1) public payable returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_1626ba7e(uint256 arg0, uint256 arg1) public payable returns (uint256) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x40);
        require(arg1 > 0xffffffffffffffff);
        require(arg1 > 0xffffffffffffffff);
        require(((var_c + (uint248((0x20 + (0x1f + (arg1))) + 0x1f))) < var_c) | ((var_c + (uint248((0x20 + (0x1f + (arg1))) + 0x1f))) > 0xffffffffffffffff));
        uint256 var_c = var_c + (uint248((0x20 + (0x1f + (arg1))) + 0x1f));
        uint256 var_g = arg0;
        (bool success, bytes memory ret0) = address(0x3c04183a959bcc35823421c6e0be1783d5b74ce2).Unresolved_97aba7f9(var_g); // delegatecall
        if (0) {
            var_a = var_a;
            require(0);
            return 0x1626ba7e00000000000000000000000000000000000000000000000000000000;
            return 0xffffffff00000000000000000000000000000000000000000000000000000000;
            require(!bytes1(storage_map_a[var_a]));
        }
    }
    
    /// @custom:selector    0xd8e13fcd
    /// @custom:signature   Unresolved_d8e13fcd(uint256 arg0, address arg1, uint32 arg2, uint256 arg3) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg2 ["uint32", "bytes4", "int32"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    function Unresolved_d8e13fcd(uint256 arg0, address arg1, uint32 arg2, uint256 arg3) public payable {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x80);
        require(arg1 - (address(arg1)));
        require(arg2 - (uint32(arg2)));
        require(arg3 - arg3);
        address var_a = address(msg.sender);
        require(!(bytes1(storage_map_a[var_a])), CustomError_075fd2b1());
        require(!(bytes1(storage_map_a[var_a])), CustomError_075fd2b1());
        var_a = address(arg1);
        var_a = uint32(arg2);
        storage_map_a[var_a] = (bytes1(arg3)) | (uint248(storage_map_a[var_a]));
        require(!(address(unresolved_34abd246) == (address(msg.sender))), CustomError_075fd2b1());
        var_a = address(arg1);
        var_a = uint32(arg2);
        storage_map_a[var_a] = (bytes1(arg3)) | (uint248(storage_map_a[var_a]));
    }
    
    /// @custom:selector    0x4fd0faeb
    /// @custom:signature   Unresolved_4fd0faeb(uint256 arg0, address arg1, uint32 arg2) public view returns (bool)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg2 ["uint32", "bytes4", "int32"]
    function Unresolved_4fd0faeb(uint256 arg0, address arg1, uint32 arg2) public view returns (bool) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x60);
        require(arg1 - (address(arg1)));
        require(arg2 - (uint32(arg2)));
        var_a = address(arg1);
        var_a = uint32(arg2);
        return !(!bytes1(storage_map_a[var_a]));
    }
    
    /// @custom:selector    0xe5993b80
    /// @custom:signature   Unresolved_e5993b80(address arg0) public payable
    /// @param              arg0 ["address", "uint128", "bytes16", "int128"]
    function Unresolved_e5993b80(address arg0) public payable {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20, CustomError_075fd2b1());
        address var_a = address(msg.sender);
        require(!(bytes1(storage_map_a[var_a])), CustomError_075fd2b1());
        require(!(bytes1(storage_map_a[var_a])), CustomError_075fd2b1());
        unresolved_9c5fe7a8 = (address(arg0)) | (address(unresolved_9c5fe7a8));
        require(!(address(unresolved_34abd246) == (address(msg.sender))), CustomError_075fd2b1());
        unresolved_9c5fe7a8 = (address(arg0)) | (address(unresolved_9c5fe7a8));
    }
    
    /// @custom:selector    0x11b4d566
    /// @custom:signature   Unresolved_11b4d566(uint256 arg0, uint256 arg1, uint256 arg2) public view
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    function Unresolved_11b4d566(uint256 arg0, uint256 arg1, uint256 arg2) public view {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x40);
        require(arg0 > 0xffffffffffffffff);
        require(arg0 > 0xffffffffffffffff);
        require(arg1 > 0xffffffffffffffff);
        require(arg1 > 0xffffffffffffffff);
        address var_a = address(msg.sender);
        require(!(bytes1(storage_map_a[var_a])), CustomError_5547877e());
        require(!(bytes1(storage_map_a[var_a])), CustomError_5547877e());
        require(arg1 - (arg0), CustomError_5547877e());
        require(arg0 > 0xffffffffffffffff);
        require(((var_d + (uint248(((arg0 << 0x05) + 0x20) + 0x1f))) < var_d) | ((var_d + (uint248(((arg0 << 0x05) + 0x20) + 0x1f))) > 0xffffffffffffffff));
        uint256 var_d = var_d + (uint248(((arg0 << 0x05) + 0x20) + 0x1f));
        require(((0x04 + arg0) + 0x20) < (((0x04 + arg0) + 0x20) + (arg0 << 0x05)));
        require((arg0 + 0x20) > 0xffffffffffffffff);
        require(((var_d + 0x40) > 0xffffffffffffffff) | ((var_d + 0x40) < var_d));
        var_d = var_d + 0x40;
        require(((arg0 + 0x20) + (arg0 + 0x20) + 0x20) > 0xffffffffffffffff);
        require((arg0 + 0x20) + (arg0 + 0x20) + ((arg0 + 0x20) + (arg0 + 0x20) + 0x20) > 0xffffffffffffffff);
        require(((var_d + (uint248((0x20 + (0x1f + ((arg0 + 0x20) + (arg0 + 0x20) + ((arg0 + 0x20) + (arg0 + 0x20) + 0x20)))) + 0x1f))) < var_d) | ((var_d + (uint248((0x20 + (0x1f + ((arg0 + 0x20) + (arg0 + 0x20) + ((arg0 + 0x20) + (arg0 + 0x20) + 0x20)))) + 0x1f))) > 0xffffffffffffffff));
        var_d = var_d + (uint248((0x20 + (0x1f + ((arg0 + 0x20) + (arg0 + 0x20) + ((arg0 + 0x20) + (arg0 + 0x20) + 0x20)))) + 0x1f));
        if (0 < (var_m)) {
        }
        require(!(address(unresolved_34abd246) == (address(msg.sender))), CustomError_075fd2b1());
    }
    
    /// @custom:selector    0x0c93d712
    /// @custom:signature   Unresolved_0c93d712(address arg0) public payable
    /// @param              arg0 ["address", "uint128", "bytes16", "int128"]
    function Unresolved_0c93d712(address arg0) public payable {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20);
        require(arg0 - (address(arg0)));
        address var_a = address(msg.sender);
        require(!(bytes1(storage_map_a[var_a])), CustomError_075fd2b1());
        require(!(bytes1(storage_map_a[var_a])), CustomError_075fd2b1());
        bufferBalance = (address(bufferBalance)) | (address(arg0));
        require(!(address(unresolved_34abd246) == (address(msg.sender))), CustomError_075fd2b1());
        bufferBalance = (address(bufferBalance)) | (address(arg0));
    }
    
    /// @custom:selector    0x4bc853c7
    /// @custom:signature   Unresolved_4bc853c7(address arg0) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_4bc853c7(address arg0) public payable {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20);
        require(arg0 - (address(arg0)));
        address var_a = address(msg.sender);
        require(!(bytes1(storage_map_a[var_a])), CustomError_538ba4f9());
        require(!(bytes1(storage_map_a[var_a])), CustomError_538ba4f9());
        require(!(address(arg0)), CustomError_538ba4f9());
        unresolved_1e6b129b = (uint96(unresolved_1e6b129b)) | (address(arg0));
        require(!(address(unresolved_34abd246) == (address(msg.sender))), CustomError_075fd2b1());
    }
    
    /// @custom:selector    0xf32469b4
    /// @custom:signature   Unresolved_f32469b4(uint256 arg0, uint256 arg1, uint256 arg2) public view
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    function Unresolved_f32469b4(uint256 arg0, uint256 arg1, uint256 arg2) public view {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20);
        require(arg0 > 0xffffffffffffffff);
        require(!(arg0 + 0x23) < msg.data.length);
        require(arg0 > 0xffffffffffffffff);
        require(((var_c + (uint248(((arg0 << 0x05) + 0x20) + 0x1f))) < var_c) | ((var_c + (uint248(((arg0 << 0x05) + 0x20) + 0x1f))) > 0xffffffffffffffff));
        uint256 var_c = var_c + (uint248(((arg0 << 0x05) + 0x20) + 0x1f));
        require((arg0 + 0x24) + (arg0 << 0x05) > msg.data.length);
        require((arg0 + 0x24) < ((arg0 + 0x24) + (arg0 << 0x05)));
        require(msg.data[arg0 + 0x24] > 0xffffffffffffffff);
        require((msg.data.length - ((arg0 + 0x24) + (msg.data[arg0 + 0x24]))) < 0x40);
        require(((var_c + 0x40) > 0xffffffffffffffff) | ((var_c + 0x40) < var_c));
        var_c = var_c + 0x40;
        require(msg.data[((arg0 + 0x24) + (msg.data[arg0 + 0x24])) + 0x20] > 0xffffffffffffffff);
        require(!((arg0 + 0x24) + (msg.data[arg0 + 0x24]) + (msg.data[((arg0 + 0x24) + (msg.data[arg0 + 0x24])) + 0x20]) + 0x1f) < msg.data.length);
        require(msg.data[((arg0 + 0x24) + (msg.data[arg0 + 0x24])) + (msg.data[((arg0 + 0x24) + (msg.data[arg0 + 0x24])) + 0x20])] > 0xffffffffffffffff);
        require(((var_c + (uint248((0x20 + (0x1f + (msg.data[((arg0 + 0x24) + (msg.data[arg0 + 0x24])) + (msg.data[((arg0 + 0x24) + (msg.data[arg0 + 0x24])) + 0x20])]))) + 0x1f))) < var_c) | ((var_c + (uint248((0x20 + (0x1f + (msg.data[((arg0 + 0x24) + (msg.data[arg0 + 0x24])) + (msg.data[((arg0 + 0x24) + (msg.data[arg0 + 0x24])) + 0x20])]))) + 0x1f))) > 0xffffffffffffffff));
        var_c = var_c + (uint248((0x20 + (0x1f + (msg.data[((arg0 + 0x24) + (msg.data[arg0 + 0x24])) + (msg.data[((arg0 + 0x24) + (msg.data[arg0 + 0x24])) + 0x20])]))) + 0x1f));
        require(((arg0 + 0x24) + (msg.data[arg0 + 0x24]) + (msg.data[((arg0 + 0x24) + (msg.data[arg0 + 0x24])) + 0x20]) + 0x20) + (msg.data[((arg0 + 0x24) + (msg.data[arg0 + 0x24])) + (msg.data[((arg0 + 0x24) + (msg.data[arg0 + 0x24])) + 0x20])]) > msg.data.length);
        address var_a = address(msg.sender);
        if (!storage_map_a[var_a]) {
            require(!(bytes1(storage_map_a[var_a])), CustomError_075fd2b1());
            require(!(bytes1(storage_map_a[var_a])), CustomError_075fd2b1());
        }
        require(!(address(unresolved_34abd246) == (address(msg.sender))), CustomError_075fd2b1());
    }
    
    /// @custom:selector    0x33832a6a
    /// @custom:signature   setPermissionsRegistry(address arg0) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function setPermissionsRegistry(address arg0) public payable {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20);
        require(arg0 - (address(arg0)));
        address var_a = address(msg.sender);
        require(!(bytes1(storage_map_a[var_a])), CustomError_075fd2b1());
        require(!(bytes1(storage_map_a[var_a])), CustomError_075fd2b1());
        permissionsRegistry = (address(arg0)) | (uint96(permissionsRegistry));
        require(!(address(unresolved_34abd246) == (address(msg.sender))), CustomError_075fd2b1());
        permissionsRegistry = (address(arg0)) | (uint96(permissionsRegistry));
    }
    
    /// @custom:selector    0x313ad985
    /// @custom:signature   Unresolved_313ad985(address arg0) public payable
    /// @param              arg0 ["address", "uint128", "bytes16", "int128"]
    function Unresolved_313ad985(address arg0) public payable {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20);
        require(arg0 - (address(arg0)));
        address var_a = address(msg.sender);
        require(!(bytes1(storage_map_a[var_a])), CustomError_8cab1f28());
        require(!(bytes1(storage_map_a[var_a])), CustomError_8cab1f28());
        require(address(unresolved_9c5fe7a8) < (address(arg0)), CustomError_8cab1f28());
        require(address(unresolved_9c5fe7a8) - (address(arg0)) > 0xffffffffffffffffffffffffffffffff, CustomError_075fd2b1());
        unresolved_9c5fe7a8 = (address(unresolved_9c5fe7a8 - (arg0))) | (address(unresolved_9c5fe7a8));
        require(!(address(unresolved_34abd246) == (address(msg.sender))), CustomError_075fd2b1());
    }
    
    /// @custom:selector    0xc728b5ac
    /// @custom:signature   Unresolved_c728b5ac(address arg0, uint256 arg1) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_c728b5ac(address arg0, uint256 arg1) public payable {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x40);
        require(arg0 - (address(arg0)));
        require(arg1 > 0xffffffffffffffff);
        require(!(arg1 + 0x23) < msg.data.length);
        require(arg1  > 0xffffffffffffffff);
        require(((arg1 + ((arg1 ))) + 0x24) > msg.data.length, "Execute function failed");
        require(((arg1 )) < 0x04, "Execute function failed");
        require(!(((arg1 ))), "Execute function failed");
        require(!((0x01 < ((arg1 )))), "Execute function failed");
        require(!((((arg1 )) > 0x02)), "Execute function failed");
        require(!((((arg1 )) > 0x03)), "Execute function failed");
        address var_a = address(msg.sender);
        require(!((bytes1(storage_map_a[var_a]))), "Execute function failed");
        require(!((bytes1(storage_map_a[var_a]))), "Execute function failed");
        require(!((bytes1(storage_map_a[var_a]))), "Execute function failed");
        require(!((bytes1(storage_map_a[var_a]))), "Execute function failed");
        require(((arg1 )) > 0xffffffffffffffff, "Execute function failed");
        require(((var_d + (uint248(((0x20 + (((0x1f + ((arg1 )))))) + 0x1f)))) < var_d) | ((var_d + (uint248(((0x20 + (((0x1f + ((arg1 )))))) + 0x1f)))) > 0xffffffffffffffff), "Execute function failed");
        require(((arg1 + 0x24) + ((arg1 ))) > msg.data.length, "Execute function failed");
        (bool success, bytes memory ret0) = address(arg0).transfer(0);
        require(!ret0.length, "Execute function failed");
        var_a = var_a;
        if (!storage_map_a[var_a]) {
            require(!(bytes1(storage_map_a[var_a])), CustomError_075fd2b1());
        }
        require(msg.sender == (address(unresolved_34abd246)), CustomError_075fd2b1());
        require(!(msg.sender == (address(unresolved_34abd246))), CustomError_075fd2b1());
        var_a = address(msg.sender);
        if (!storage_map_a[var_a]) {
            if (storage_map_a[var_a]) {
            }
            if (address(unresolved_34abd246) == (address(msg.sender))) {
                require(!(bytes1(storage_map_a[var_a])), CustomError_0b4203ae());
            }
            require(address(unresolved_34abd246) == (address(msg.sender)), CustomError_0b4203ae());
        }
    }
    
    /// @custom:selector    0x34adc3f4
    /// @custom:signature   Unresolved_34adc3f4() public payable
    function Unresolved_34adc3f4() public payable {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        require(msg.sender - (address(unresolved_1e6b129b)), CustomError_075fd2b1());
        unresolved_34abd246 = msg.sender | (uint96(unresolved_34abd246));
        unresolved_1e6b129b = uint96(unresolved_1e6b129b);
    }
    
    /// @custom:selector    0x1c7ef7f9
    /// @custom:signature   Unresolved_1c7ef7f9(uint256 arg0, address arg1, uint256 arg2) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    function Unresolved_1c7ef7f9(uint256 arg0, address arg1, uint256 arg2) public payable {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x60);
        require(arg1 - (address(arg1)));
        require(arg2 - arg2);
        address var_a = address(msg.sender);
        require(!(bytes1(storage_map_a[var_a])), CustomError_075fd2b1());
        require(!(bytes1(storage_map_a[var_a])), CustomError_075fd2b1());
        var_a = address(arg1);
        storage_map_a[var_a] = (bytes1(arg2)) | (uint248(storage_map_a[var_a]));
        require(!(address(unresolved_34abd246) == (address(msg.sender))), CustomError_075fd2b1());
        var_a = address(arg1);
        storage_map_a[var_a] = (bytes1(arg2)) | (uint248(storage_map_a[var_a]));
    }
    
    /// @custom:selector    0x4eed31c6
    /// @custom:signature   Unresolved_4eed31c6(uint256 arg0, address arg1) public view returns (bool)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_4eed31c6(uint256 arg0, address arg1) public view returns (bool) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x40);
        require(arg1 - (address(arg1)));
        var_a = address(arg1);
        return !(!bytes1(storage_map_a[var_a]));
    }
    
    /// @custom:selector    0x809dab6a
    /// @custom:signature   getAvailableBalance() public payable
    function getAvailableBalance() public payable {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        address var_b = address(this);
        (bool success, bytes memory ret0) = address(0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48).Unresolved_70a08231(var_b); // staticcall
        require((0 - (address(bufferBalance))) > 0);
        require(0x20 > ret0.length);
        require(((var_e + 0x20) < var_e) | ((var_e + 0x20) > 0xffffffffffffffff));
        uint256 var_e = var_e + 0x20;
        require(((var_e + 0x20) - var_e) < 0x20);
    }
}
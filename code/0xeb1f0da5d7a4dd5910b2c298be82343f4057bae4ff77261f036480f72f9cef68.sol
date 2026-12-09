// heimdall 0.9.2 decompile of 0x1d10ff0eeaf99c889aebc6ccacf90db66d00f0ea, runtime code at block 26,590,000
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
    uint256 public constant proxiableUUID = e07c8dba;
    bytes public constant UPGRADE_INTERFACE_VERSION = 0xBytes([53, 46, 48, 46, 48]);
    uint256 public constant DEFAULT_ADMIN_ROLE = 0;
    address public constant GM_IDENTIFIER = 0xAddress(0x428ecb70e90d1527a5f5e177789f51747b883f34);
    uint256 public constant unresolved_33336434 = 18;
    uint256 public constant UPGRADER_ROLE = 11128870393610018889017711989320518241583568488910388209170242875642230723299;
    uint256 public constant CONFIGURER_ROLE = 110527931953392917463639830387624298863872484639445023187422657135007723556909;
    uint256 public constant SIGNER_ROLE = 102655434171155357625921223596128619834448582336474538707449181985608080842608;
    uint256 public constant OPERATOR_ROLE = 68480234572564484000009739288816226232004483193032960564416004514937613957417;
    
    mapping(bytes32 => bytes32) storage_map_l;
    bytes32 store_a;
    bytes32 store_h;
    address store_c;
    mapping(bytes32 => bytes32) storage_map_b;
    uint256 public executionId;
    bytes32 store_g;
    uint256 store_f;
    mapping(bytes32 => bytes32) storage_map_i;
    mapping(bytes32 => bytes32) storage_map_j;
    mapping(bytes32 => bytes32) storage_map_k;
    address public vault;
    
    event Event_45cbe0e9();
    event RoleRevoked(bytes32, address, address);
    event RescueERC20(address, address, uint256);
    event ManagerUpdated(address, address);
    event Paused(address);
    event RescueETH(address, uint256);
    event Upgraded(address);
    event Event_861b3fa0();
    event RoleGranted(bytes32, address, address);
    error ETHTransferFailed();
    event Unpaused(address);
    event VaultUpdated(address, address);
    
    /// @custom:selector    0x1460e390
    /// @custom:signature   Unresolved_1460e390(address arg0, address arg1, address arg2, address arg3, address arg4, address arg5) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg2 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg3 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg4 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg5 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_1460e390(address arg0, address arg1, address arg2, address arg3, address arg4, address arg5) public payable {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0xe0);
        require(arg0 - (address(arg0)));
        require(arg1 - (address(arg1)));
        require(arg2 - (address(arg2)));
        require(arg3 - (address(arg3)));
        require(arg4 - (address(arg4)));
        require(arg5 - (address(arg5)));
        if (!uint64(store_a)) {
            require(!(uint64(store_a)), CustomError_d7e6bcf8());
            require(0x01 == (uint64(store_a)), CustomError_d7e6bcf8());
            require(!(!uint64(store_a)), CustomError_d7e6bcf8());
            store_a = (uint192(store_a)) | 0x01;
            require(address(this).code.length, CustomError_d7e6bcf8());
            require(!(bytes1(store_a >> 0x40)), CustomError_d7e6bcf8());
            require(!(address(arg0)), CustomError_d7e6bcf8());
            require(!(address(arg1)), CustomError_d7e6bcf8());
            require(!(address(arg2)), CustomError_d7e6bcf8());
            require(!(address(arg3)), CustomError_d7e6bcf8());
            require(!(bytes1(store_a >> 0x40)), CustomError_d7e6bcf8());
            require(!(bytes1(store_a >> 0x40)), CustomError_d7e6bcf8());
            uint256 var_c = var_c + 0x40;
            require(((var_c + 0x40) > 0xffffffffffffffff) | ((var_c + 0x40) < var_c), CustomError_d7e6bcf8());
            var_c = var_c + 0x40;
            require(((var_c + 0x40) > 0xffffffffffffffff) | ((var_c + 0x40) < var_c), CustomError_d7e6bcf8());
            require(!(bytes1(store_a >> 0x40)), CustomError_d7e6bcf8());
            require(!(bytes1(store_a >> 0x40)), CustomError_d7e6bcf8());
            require(var_c.length > 0xffffffffffffffff, CustomError_d7e6bcf8());
            require(!(bytes1(store_a)), CustomError_d7e6bcf8());
            require(((store_a >> 0x01) < 0x20) == (bytes1(store_a)), CustomError_d7e6bcf8());
            require((store_a >> 0x01) > 0x1f, CustomError_d7e6bcf8());
            var_a = var_a;
            require(var_c.length < 0x20, CustomError_d7e6bcf8());
            require((var_a + ((var_c.length + 0x1f) >> 0x05)) < (var_a + (((store_a >> 0x01) + 0x1f) >> 0x05)), CustomError_d7e6bcf8());
            require(0x01 == (var_c.length > 0x1f), CustomError_d7e6bcf8());
            require(0 < (uint248(var_c.length)), CustomError_d7e6bcf8());
            store_a = (var_c.length << 0x01) + 0x01;
            require(uint248(var_c.length) < var_c.length, CustomError_d7e6bcf8());
            require(var_c.length > 0xffffffffffffffff, CustomError_d7e6bcf8());
        }
        require(!(!uint64(store_a)), CustomError_f92ee8a9());
    }
    
    /// @custom:selector    0x4f1ef286
    /// @custom:signature   Unresolved_4f1ef286(address arg0, uint256 arg1) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_4f1ef286(address arg0, uint256 arg1) public payable {
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x40);
        require(arg0 - (address(arg0)));
        require(arg1 > 0xffffffffffffffff);
        require(!((arg1 + 0x23) < msg.data.length), CustomError_e07c8dba());
        require(arg1 > 0xffffffffffffffff, CustomError_e07c8dba());
        require(((var_c + (uint248((0x20 + (0x1f + (arg1))) + 0x1f))) > 0xffffffffffffffff) | ((var_c + (uint248((0x20 + (0x1f + (arg1))) + 0x1f))) < var_c), CustomError_e07c8dba());
        uint256 var_c = var_c + (uint248((0x20 + (0x1f + (arg1))) + 0x1f));
        uint256 var_d = (arg1);
        require((arg1 + 0x24) + var_d > msg.data.length, CustomError_e07c8dba());
        require(!(0x1d10ff0eeaf99c889aebc6ccacf90db66d00f0ea == address(this)), CustomError_e07c8dba());
        require(0x1d10ff0eeaf99c889aebc6ccacf90db66d00f0ea == address(this), CustomError_e07c8dba());
        var_a = var_a;
        require(!(bytes1(storage_map_b[var_a])), CustomError_4c9c8ce3());
        (bool success, bytes memory ret0) = address(arg0).proxiableUUID(); // staticcall
        require(0xc9f76b5ec45e5cdef99837d7b6d2467235c1df8933c8ca56df5c35afa2c7d444, CustomError_4c9c8ce3());
        require(!address(arg0).code.length, CustomError_4c9c8ce3());
        store_c = (address(arg0)) | (uint96(store_c));
        emit Upgraded(address(arg0));
        require(!var_c.length, CustomError_d6bda275());
        (bool success, bytes memory ret0) = address(arg0).Unresolved_(var_i); // delegatecall
        require(!ret0.length, CustomError_d6bda275());
        var_c = (var_c + ret0.length) + 0x20;
        if (ret0.length) {
        }
        require(msg.value, CustomError_b398979f());
        require(0x20 > ret0.length);
        require(((var_c + 0x20) > 0xffffffffffffffff) | ((var_c + 0x20) < var_c));
        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        var_c = var_c + 0x20;
        require(((var_c + 0x20) - var_c) < 0x20);
        require(!(address(store_c) == 0x1d10ff0eeaf99c889aebc6ccacf90db66d00f0ea), CustomError_e07c8dba());
    }
    
    /// @custom:selector    0xd0ebdbe7
    /// @custom:signature   setManager(address arg0) public payable returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function setManager(address arg0) public payable returns (uint256) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20);
        require(arg0 - (address(arg0)));
        address var_a = msg.sender;
        require(!(bytes1(storage_map_b[var_a])), CustomError_a741a045());
        require(!(address(arg0)), CustomError_a741a045());
        require(address(arg0) == (address(store_a)), CustomError_a741a045());
        store_a = (uint96(store_a)) | (address(arg0));
        emit ManagerUpdated(address(store_a), address(arg0));
        return ;
    }
    
    /// @custom:selector    0x6ff1c9bc
    /// @custom:signature   emergencyWithdraw(address arg0) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function emergencyWithdraw(address arg0) public payable {
        require(msg.value);
        require((msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc) < 0x20);
        require(arg0 - (address(arg0)));
        var_a = var_a;
        require(!(bytes1(storage_map_b[var_a])), CustomError_3ee5aeb5());
        var_a = var_a;
        require(transient[var_a], CustomError_3ee5aeb5());
        transient[var_a] = 0x01;
        require(!(address(vault)), CustomError_b12d13eb());
        require(!(address(arg0) == 0xeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee), CustomError_b12d13eb());
        require(!(address(arg0) == 0xeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee), CustomError_b12d13eb());
        require(address(this).balance, CustomError_b12d13eb());
        var_a = var_a;
        transient[var_a] = 0;
        (bool success, bytes memory ret0) = address(vault).transfer(address(this).balance);
        require(!ret0.length, CustomError_b12d13eb());
        emit RescueETH(address(vault), address(this).balance);
        var_a = var_a;
        transient[var_a] = 0;
        require(ret0.length > 0xffffffffffffffff);
        require(((var_e + (uint248((0x20 + (0x1f + ret0.length)) + 0x1f))) > 0xffffffffffffffff) | ((var_e + (uint248((0x20 + (0x1f + ret0.length)) + 0x1f))) < var_e));
        address var_f = address(this);
        (bool success, bytes memory ret0) = address(arg0).Unresolved_70a08231(var_f); // staticcall
        require(0, CustomError_5274afe7());
        var_a = 0xa9059cbb00000000000000000000000000000000000000000000000000000000;
        address var_d = address(vault);
        (bool success, bytes memory ret0) = address(arg0).many_msg_babbage(var_d); // call
        require(!(success & (var_a == 0x01)), CustomError_5274afe7());
        emit RescueERC20(address(arg0), address(vault), 0);
        var_a = var_a;
        transient[var_a] = 0;
        require(bytes1(!success));
        var_e = var_e;
        require(!((!ret0.length) & (address(arg0).code.length) & (success)), CustomError_5274afe7());
        emit RescueERC20(address(arg0), address(vault), 0);
        var_a = var_a;
        transient[var_a] = 0;
        var_a = var_a;
        transient[var_a] = 0;
        require(0x20 > ret0.length);
        require(((var_e + 0x20) > 0xffffffffffffffff) | ((var_e + 0x20) < var_e));
        uint256 var_e = var_e + 0x20;
        require(((var_e + 0x20) - var_e) < 0x20);
        require(var_e.length, CustomError_5274afe7());
        var_a = var_a;
        transient[var_a] = 0;
        var_a = 0xa9059cbb00000000000000000000000000000000000000000000000000000000;
        var_d = address(vault);
        var_g = var_e.length;
        (bool success, bytes memory ret0) = address(arg0).transfer(var_d, var_g); // call
        require(!(success & (var_a == 0x01)), CustomError_5274afe7());
        var_e = var_e;
        emit RescueERC20(address(arg0), address(vault), var_e.length);
        var_a = var_a;
        transient[var_a] = 0;
        require(bytes1(!success));
        var_e = var_e;
        require(!((!ret0.length) & (address(arg0).code.length) & (success)), CustomError_5274afe7());
        emit RescueERC20(address(arg0), address(vault), var_e.length);
        var_a = var_a;
        transient[var_a] = 0;
        if (address(arg0)) {
        }
    }
    
    /// @custom:selector    0xa5bd5847
    /// @custom:signature   Unresolved_a5bd5847(address arg0) public payable returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_a5bd5847(address arg0) public payable returns (uint256) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20);
        require(arg0 - (address(arg0)));
        var_a = var_a;
        require(!(bytes1(storage_map_b[var_a])), CustomError_a741a045());
        require(!(address(arg0)), CustomError_a741a045());
        var_a = address(arg0);
        require(bytes1(storage_map_b[var_a]), CustomError_a741a045());
        var_a = address(arg0);
        storage_map_b[var_a] = (uint248(storage_map_b[var_a])) | 0x01;
        emit Event_861b3fa0(address(arg0), 0x01);
        return ;
    }
    
    /// @custom:selector    0x462d7da5
    /// @custom:signature   Unresolved_462d7da5(address arg0) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_462d7da5(address arg0) public payable {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20);
        require(arg0 - (address(arg0)));
        address var_a = msg.sender;
        require(!(bytes1(storage_map_b[var_a])), CustomError_a741a045());
        require(!(address(arg0)), CustomError_a741a045());
        var_a = address(arg0);
        require(!(bytes1(storage_map_b[var_a])), CustomError_a741a045());
        var_a = address(arg0);
        storage_map_b[var_a] = uint248(storage_map_b[var_a]);
        emit Event_861b3fa0(address(arg0), 0);
    }
    
    /// @custom:selector    0xca15c873
    /// @custom:signature   getRoleMemberCount(bytes32 arg0) public view returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function getRoleMemberCount(bytes32 arg0) public view returns (uint256) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20);
        var_a = var_a;
        return storage_map_b[var_a];
    }
    
    /// @custom:selector    0x05e4797d
    /// @custom:signature   Unresolved_05e4797d(uint256 arg0) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_05e4797d(uint256 arg0) public payable {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20, CustomError_a741a045());
        address var_a = msg.sender;
        require(!(bytes1(storage_map_b[var_a])), CustomError_a741a045());
        require(!arg0, CustomError_a741a045());
        require(store_f == arg0, CustomError_a741a045());
        store_f = arg0;
        emit Event_45cbe0e9(store_f, arg0);
    }
    
    /// @custom:selector    0x02fdb21a
    /// @custom:signature   Unresolved_02fdb21a(address arg0) public view returns (bool)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_02fdb21a(address arg0) public view returns (bool) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20);
        require(arg0 - (address(arg0)));
        address var_a = address(arg0);
        return !(!bytes1(storage_map_b[var_a]));
    }
    
    /// @custom:selector    0xd0e6ceb0
    /// @custom:signature   Unresolved_d0e6ceb0(uint256 arg0, uint256 arg1, uint256 arg2) public pure
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg10 ["uint256", "bytes32", "int256"]
    /// @param              arg11 ["uint256", "bytes32", "int256"]
    function Unresolved_d0e6ceb0(uint256 arg0, uint256 arg1, uint256 arg2) public pure {
        require(msg.value);
        require((msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc) < 0x0180);
        require(0x0140 > (msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc));
        require(arg10 > 0xffffffffffffffff);
        require(arg10 > 0xffffffffffffffff);
        require(arg11 > 0xffffffffffffffff);
    }
    
    /// @custom:selector    0x84b0196e
    /// @custom:signature   eip712Domain() public view
    function eip712Domain() public view {
        require(msg.value);
        require((msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc) < 0);
        require(!store_g, "EIP712: Uninitialized");
        require(store_g, "EIP712: Uninitialized");
        if (!store_h) {
            if (((store_h >> 0x01) < 0x20) == (store_h)) {
                if (!store_h) {
                    if (0x01 == (store_h)) {
                        if (0 < (store_h >> 0x01)) {
                            if (((var_g + (uint248(((0x20 + (var_g + 0)) - var_g) + 0x1f))) > 0xffffffffffffffff) | ((var_g + (uint248(((0x20 + (var_g + 0)) - var_g) + 0x1f))) < var_g)) {
                                uint248 var_g = var_g + (uint248(((0x20 + (var_g + 0)) - var_g) + 0x1f));
                                if (!store_h) {
                                    if (((store_h >> 0x01) < 0x20) == (store_h)) {
                                        if (!store_h) {
                                            if (0x01 == (store_h)) {
                                                if (0 < (store_h >> 0x01)) {
                                                    if (((var_g + (uint248(((0x20 + (var_g + 0)) - var_g) + 0x1f))) > 0xffffffffffffffff) | ((var_g + (uint248(((0x20 + (var_g + 0)) - var_g) + 0x1f))) < var_g)) {
                                                        var_g = var_g + (uint248(((0x20 + (var_g + 0)) - var_g) + 0x1f));
                                                        if (((var_g + 0x20) > 0xffffffffffffffff) | ((var_g + 0x20) < var_g)) {
                                                            var_g = var_g + 0x20;
                                                            if (((var_g + (uint248((0 - var_g) + 0x1f))) > 0xffffffffffffffff) | ((var_g + (uint248((0 - var_g) + 0x1f))) < var_g)) {
                                                            }
                                                        }
                                                    }
                                                }
                                            }
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
    }
    
    /// @custom:selector    0x01ffc9a7
    /// @custom:signature   supportsInterface(bytes4 arg0) public pure returns (bool)
    /// @param              arg0 ["uint32", "bytes4", "int32"]
    function supportsInterface(bytes4 arg0) public pure returns (bool) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20);
        require(arg0 - (uint32(arg0)));
        require(!(uint32(arg0)) == 0x5a05180f00000000000000000000000000000000000000000000000000000000);
        return !(!(uint32(arg0)) == 0x5a05180f00000000000000000000000000000000000000000000000000000000);
        require(!(uint32(arg0)) == 0x7965db0b00000000000000000000000000000000000000000000000000000000);
        return !(!(uint32(arg0)) == 0x7965db0b00000000000000000000000000000000000000000000000000000000);
        return !(!0x01ffc9a700000000000000000000000000000000000000000000000000000000 == (uint32(arg0)));
    }
    
    /// @custom:selector    0x801e6da3
    /// @custom:signature   Unresolved_801e6da3(uint256 arg0, uint256 arg1, uint256 arg2) public pure
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg10 ["uint256", "bytes32", "int256"]
    /// @param              arg11 ["uint256", "bytes32", "int256"]
    function Unresolved_801e6da3(uint256 arg0, uint256 arg1, uint256 arg2) public pure {
        require(msg.value);
        require((msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc) < 0x0180);
        require(0x0140 > (msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc));
        require(arg10 > 0xffffffffffffffff);
        require(arg10 > 0xffffffffffffffff);
        require(arg11 > 0xffffffffffffffff);
    }
    
    /// @custom:selector    0x6817031b
    /// @custom:signature   setVault(address arg0) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function setVault(address arg0) public payable {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20);
        require(arg0 - (address(arg0)));
        address var_a = msg.sender;
        require(!(bytes1(storage_map_b[var_a])), CustomError_a741a045());
        require(!(address(arg0)), CustomError_a741a045());
        require(address(arg0) == (address(vault)), CustomError_a741a045());
        vault = (uint96(vault)) | (address(arg0));
        emit VaultUpdated(address(vault), address(arg0));
    }
    
    /// @custom:selector    0x248a9ca3
    /// @custom:signature   getRoleAdmin(bytes32 arg0) public view returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function getRoleAdmin(bytes32 arg0) public view returns (uint256) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20);
        var_a = var_a;
        return storage_map_i[var_a];
    }
    
    /// @custom:selector    0x8456cb59
    /// @custom:signature   pause() public payable returns (uint256)
    function pause() public payable returns (uint256) {
        require(msg.value);
        require((msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc) < 0);
        var_a = var_a;
        require(!(bytes1(storage_map_b[var_a])), CustomError_d93c0665());
        require(bytes1(store_a), CustomError_d93c0665());
        var_a = var_a;
        store_a = (uint248(store_a)) | 0x01;
        emit Paused(msg.sender);
        return ;
    }
    
    /// @custom:selector    0x5c975abb
    /// @custom:signature   paused() public view returns (bool)
    function paused() public view returns (bool) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        return !(!bytes1(store_a));
    }
    
    /// @custom:selector    0x481c6a75
    /// @custom:signature   manager() public view returns (address)
    function manager() public view returns (address) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        return address(store_a);
    }
    
    /// @custom:selector    0x2f2ff15d
    /// @custom:signature   grantRole(bytes32 arg0, address arg1) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    function grantRole(bytes32 arg0, address arg1) public payable {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x40);
        require(arg1 - (address(arg1)));
        var_a = var_a;
        var_a = var_a;
        var_a = msg.sender;
        require(!(bytes1(storage_map_b[var_a])), CustomError_e2517d3f());
        var_a = var_a;
        var_a = address(arg1);
        require(0 == (!bytes1(storage_map_b[var_a])), CustomError_e2517d3f());
        require(0, CustomError_e2517d3f());
        var_a = var_a;
        var_a = address(arg1);
        require(0 == !storage_map_b[var_a], CustomError_e2517d3f());
        require(!(storage_map_b[var_a] < 0x010000000000000000), CustomError_e2517d3f());
        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        storage_map_b[var_a] = storage_map_b[var_a] + 0x01;
        require(!(storage_map_b[var_a] < storage_map_b[var_a]), CustomError_e2517d3f());
        var_a = keccak256(var_a);
        storage_map_j[var_a] = (0 & (storage_map_j[var_a])) | (address(arg1) << 0);
        var_a = address(arg1);
        storage_map_b[var_a] = storage_map_b[var_a];
        var_a = arg0;
        var_a = address(arg1);
        storage_map_b[var_a] = (uint248(storage_map_b[var_a])) | 0x01;
        var_a = var_a;
        emit RoleGranted(arg0, address(arg1), msg.sender);
        require(0x01, CustomError_e2517d3f());
    }
    
    /// @custom:selector    0x91d14854
    /// @custom:signature   hasRole(bytes32 arg0, address arg1) public view returns (bool)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    function hasRole(bytes32 arg0, address arg1) public view returns (bool) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x40);
        require(arg1 - (address(arg1)));
        var_a = var_a;
        var_a = address(arg1);
        return !(!bytes1(storage_map_b[var_a]));
    }
    
    /// @custom:selector    0xa3246ad3
    /// @custom:signature   getRoleMembers(bytes32 arg0) public view returns (bytes memory)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function getRoleMembers(bytes32 arg0) public view returns (bytes memory) {
        require(msg.value);
        require((msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc) < 0x20);
        var_a = var_a;
        var_a = keccak256(var_a);
        require(0 < storage_map_b[var_a]);
        require(((var_d + (uint248(((var_d + 0x20) - var_d) + 0x1f))) > 0xffffffffffffffff) | ((var_d + (uint248(((var_d + 0x20) - var_d) + 0x1f))) < var_d));
        uint248 var_d = var_d + (uint248(((var_d + 0x20) - var_d) + 0x1f));
        return abi.encodePacked(0x20, var_d.length);
    }
    
    /// @custom:selector    0x50aaef5a
    /// @custom:signature   executedAttestationIds(uint256 arg0) public view returns (bool)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function executedAttestationIds(uint256 arg0) public view returns (bool) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20);
        uint256 var_a = arg0;
        return abi.encodePacked(!(!bytes1(storage_map_b[var_a])), uint64(storage_map_b[var_a] >> 0x08));
    }
    
    /// @custom:selector    0x3f4ba83a
    /// @custom:signature   unpause() public payable
    function unpause() public payable {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        address var_a = msg.sender;
        require(!(bytes1(storage_map_b[var_a])), CustomError_8dfc202b());
        require(!(bytes1(store_a)), CustomError_8dfc202b());
        store_a = uint248(store_a);
        emit Unpaused(msg.sender);
    }
    
    /// @custom:selector    0x9010d07c
    /// @custom:signature   getRoleMember(bytes32 arg0, uint256 arg1) public view returns (address)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function getRoleMember(bytes32 arg0, uint256 arg1) public view returns (address) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x40);
        var_a = var_a;
        require(!arg1 < storage_map_b[var_a]);
        var_a = keccak256(var_a);
        return address(storage_map_k[var_a] >> 0);
    }
    
    /// @custom:selector    0x36568abe
    /// @custom:signature   renounceRole(bytes32 arg0, address arg1) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    function renounceRole(bytes32 arg0, address arg1) public payable {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x40);
        require(arg1 - (address(arg1)));
        require(address(arg1) - msg.sender, CustomError_6697b232());
        var_b = var_b;
        var_b = address(arg1);
        require(0 == (bytes1(storage_map_l[var_b])));
        var_b = arg0;
        var_b = address(arg1);
        storage_map_l[var_b] = uint248(storage_map_l[var_b]);
        emit RoleRevoked(arg0, address(arg1), msg.sender);
        require(0x01);
        var_b = var_b;
        var_b = address(arg1);
        require(0 == storage_map_l[var_b]);
        require((0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff + storage_map_l[var_b]) > storage_map_l[var_b]);
        require((storage_map_l[var_b] + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff) > storage_map_l[var_b]);
        require((0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff + storage_map_l[var_b]) - (storage_map_l[var_b] + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff));
        require(!(storage_map_l[var_b] + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff) < storage_map_l[var_b]);
        var_b = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        require(!storage_map_l[var_b]);
        require(0);
    }
    
    /// @custom:selector    0xd547741f
    /// @custom:signature   revokeRole(bytes32 arg0, address arg1) public payable returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    function revokeRole(bytes32 arg0, address arg1) public payable returns (uint256) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x40);
        require(arg1 - (address(arg1)));
        var_a = var_a;
        var_a = var_a;
        var_a = msg.sender;
        require(!(bytes1(storage_map_b[var_a])), CustomError_e2517d3f());
        var_a = var_a;
        var_a = address(arg1);
        require(0 == (bytes1(storage_map_b[var_a])), CustomError_e2517d3f());
        var_a = arg0;
        var_a = address(arg1);
        storage_map_b[var_a] = uint248(storage_map_b[var_a]);
        emit RoleRevoked(arg0, address(arg1), msg.sender);
        require(0x01, CustomError_e2517d3f());
        return ;
        var_a = var_a;
        var_a = address(arg1);
        require(0 == storage_map_b[var_a], CustomError_e2517d3f());
        require((0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff + storage_map_b[var_a]) > storage_map_b[var_a], CustomError_e2517d3f());
        require((storage_map_b[var_a] + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff) > storage_map_b[var_a], CustomError_e2517d3f());
        require((0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff + storage_map_b[var_a]) - (storage_map_b[var_a] + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff), CustomError_e2517d3f());
        require(!((storage_map_b[var_a] + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff) < storage_map_b[var_a]), CustomError_e2517d3f());
        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        require(!storage_map_b[var_a], CustomError_e2517d3f());
        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        return ;
        require(0, CustomError_e2517d3f());
        return ;
    }
}
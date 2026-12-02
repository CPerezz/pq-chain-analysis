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
    uint256 public constant ACCOUNT_STORAGE_SLOT = 102040749678464358501302846090778674892554819563037136972802284783777972954639;
    uint256 public constant ENTRY_POINT_V07 = 150797238586684342137401109178576904242;
    uint256 public constant ERC1271_MAGICVALUE = 10019309979067222254582373821846632475949454479833780424560900009889672200192;
    uint256 public constant ERC165_INTERFACE_ID = 904250603428552709895185118199468575982109441609966099573332780532423983104;
    uint256 public constant ERC173_INTERFACE_ID = 57599495989298107534300073205192772797077253199030104738665644732659288506368;
    uint256 public constant storageSlot = 102040749678464358501302846090778674892554819563037136972802284783777972954639;
    uint256 public constant unresolved_b0d691fe = 150797238586684342137401109178576904242;
    
    address public verifyingAccount; // storage slot: 0xe199048347f9c89f7cd4f856dc3bcc386cb5ce9df2c034c6991af445d2a72611
    bytes32 store_i; // storage slot: 0xe199048347f9c89f7cd4f856dc3bcc386cb5ce9df2c034c6991af445d2a72611
    address public ccipRouter; // storage slot: 0xe199048347f9c89f7cd4f856dc3bcc386cb5ce9df2c034c6991af445d2a72612
    bytes32 store_j; // storage slot: 0xe199048347f9c89f7cd4f856dc3bcc386cb5ce9df2c034c6991af445d2a72612
    uint256 public factorySalt; // storage slot: 0xe199048347f9c89f7cd4f856dc3bcc386cb5ce9df2c034c6991af445d2a72613
    bytes32 store_g; // storage slot: 0xe199048347f9c89f7cd4f856dc3bcc386cb5ce9df2c034c6991af445d2a72615
    uint8 store_f; // storage slot: 0xe199048347f9c89f7cd4f856dc3bcc386cb5ce9df2c034c6991af445d2a72615
    address store_e; // storage slot: var_a
    bytes32 store_h; // storage slot: var_a
    uint64 store_k; // storage slot: var_a
    
    mapping(uint64 => address) storage_map_l; // storage slot: 0xe199048347f9c89f7cd4f856dc3bcc386cb5ce9df2c034c6991af445d2a72617
    mapping(uint256 => uint8) storage_map_a; // storage slot: 0xe199048347f9c89f7cd4f856dc3bcc386cb5ce9df2c034c6991af445d2a72618
    
    error CustomError_00000000();
    event CCIPRouterUpdated(address, address);
    event CCIPTrustedSenderUpdated(uint64, bytes32);
    event Event_8be0079c();
    event Executed(address, uint256, bytes4);
    event FactoryIdentityUpdated(bytes32, address);
    event GuardUpdated(address, address, uint64);
    
    /// @custom:selector    0x54d789e7
    /// @custom:signature   ccipMessageReceived(bytes32 arg0) public view returns (bool)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function ccipMessageReceived(bytes32 arg0) public view returns (bool) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x20);
        var_c = storage_map_a[arg0].field_0;
        return var_c;
    }
    
    /// @custom:selector    0xe681c162
    /// @custom:signature   cctpBurnToVerifyingAccount(address arg0, address arg1, uint256 arg2, uint32 arg3, uint256 arg4, uint32 arg5) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint32", "bytes4", "int32"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    /// @param              arg5 ["uint32", "bytes4", "int32"]
    function cctpBurnToVerifyingAccount(address arg0, address arg1, uint256 arg2, uint32 arg3, uint256 arg4, uint32 arg5) public payable {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0xc0);
        require(!(arg0 - arg0));
        require(!(arg1 - arg1));
        require(!(arg3 - arg3));
        require(!(arg5 - arg5));
        require(msg.sender != address(this), CustomError_8e4a23d6());
        require(msg.sender == 0x71727de22e5e9d8baf0edac6f37da032, CustomError_8e4a23d6());
        require(arg1, CustomError_82d5d76a());
        if (verifyingAccount) {
            address var_d = var_i;
            if (!(var_g + 0x80 > 0xffffffffffffffff | var_g + 0x80 < var_g)) {
                (bool success, bytes memory ret0) = address(arg1).Unresolved_095ea7b3(var_d); // call
                if (!ret0.length) {
                    require(success, CustomError_3337e731());
                    if (!var_h) {
                        require(0x60 + var_h + 0x20 - 0x80 >= 0x20);
                        require(0x44 - 0x44);
                    }
                }
            }
        }
    }
    
    /// @custom:selector    0x7ceab3b1
    /// @custom:signature   guard() public view returns (address)
    function guard() public view returns (address) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0);
        return store_e;
    }
    
    /// @custom:selector    0x1bd6bdba
    /// @custom:signature   initializeAccount(address arg0, bytes32 arg1, address arg2) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["address", "uint160", "bytes20", "int160"]
    function initializeAccount(address arg0, bytes32 arg1, address arg2) public payable {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x60);
        require(!(arg0 - arg0));
        require(!(arg2 - arg2));
        require(!store_f, CustomError_0dc149f0());
        require(msg.sender != address(this), CustomError_8e4a23d6());
        require(msg.sender == 0x71727de22e5e9d8baf0edac6f37da032, CustomError_8e4a23d6());
        if (!arg0) {
            if (!arg2) {
                store_g = store_g & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00 | 0x01;
                store_h = store_h & 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 | address(this);
                factorySalt = arg1;
                store_i = store_i & 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 | address(this);
                emit Event_8be0079c(0, address(this));
                emit FactoryIdentityUpdated(arg1, address(this));
            } else {
                store_g = store_g & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00 | 0x01;
                store_h = store_h & 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 | address(this);
                factorySalt = arg1;
                store_i = store_i & 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 | arg2;
                emit Event_8be0079c(0, address(this));
                emit FactoryIdentityUpdated(arg1, arg2);
            }
        } else {
            if (!arg2) {
                store_g = store_g & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00 | 0x01;
                store_h = store_h & 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 | arg0;
                factorySalt = arg1;
                store_i = store_i & 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 | address(this);
                emit Event_8be0079c(0, arg0);
                emit FactoryIdentityUpdated(arg1, address(this));
            } else {
                store_g = store_g & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00 | 0x01;
                store_h = store_h & 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 | arg0;
                factorySalt = arg1;
                store_i = store_i & 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 | arg2;
                emit Event_8be0079c(0, arg0);
                emit FactoryIdentityUpdated(arg1, arg2);
            }
        }
    }
    
    /// @custom:selector    0x31c1e16a
    /// @custom:signature   setCCIPRouter(address arg0) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function setCCIPRouter(address arg0) public payable {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x20);
        require(!(arg0 - arg0));
        require(msg.sender == address(this), CustomError_8e4a23d6());
        store_j = arg0 | store_j & 0xffffffffffffffffffffffff0000000000000000000000000000000000000000;
        emit CCIPRouterUpdated(ccipRouter, arg0);
    }
    
    /// @custom:selector    0xcc56a4ee
    /// @custom:signature   setFactoryIdentity(bytes32 arg0, address arg1) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    function setFactoryIdentity(bytes32 arg0, address arg1) public payable {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x40);
        require(!(arg1 - arg1));
        require(msg.sender == address(this), CustomError_8e4a23d6());
        require(arg1, CustomError_82d5d76a());
        factorySalt = arg0;
        store_i = store_i & 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 | arg1;
        emit FactoryIdentityUpdated(arg0, arg1);
    }
    
    /// @custom:selector    0xe19a9dd9
    /// @custom:signature   setGuard(address arg0) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function setGuard(address arg0) public payable {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x20);
        require(!(arg0 - arg0));
        require(msg.sender == address(this), CustomError_8e4a23d6());
        store_h = uint64(0x01 + store_k) | store_h & 0xffffffffffffffffffffffffffffffffffffffffffffffff0000000000000000;
        store_h = arg0 | store_h & 0xffffffffffffffffffffffff0000000000000000000000000000000000000000;
        emit GuardUpdated(store_e, arg0, uint64(0x01 + store_k));
    }
    
    /// @custom:selector    0x1cf5865f
    /// @custom:signature   setTrustedCCIPSender(uint64 arg0, address arg1) public payable
    /// @param              arg0 ["uint64", "bytes8", "int64"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    function setTrustedCCIPSender(uint64 arg0, address arg1) public payable {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x40);
        require(!(arg0 - arg0));
        require(!(arg1 - arg1));
        require(msg.sender == address(this), CustomError_8e4a23d6());
        require(arg1, CustomError_82d5d76a());
        storage_map_l[arg0] = arg1;
        emit CCIPTrustedSenderUpdated(arg0, storage_map_l[arg0]);
    }
    
    /// @custom:selector    0x437c0bd8
    /// @custom:signature   trustedCCIPSender(uint64 arg0) public view returns (uint256)
    /// @param              arg0 ["uint64", "bytes8", "int64"]
    function trustedCCIPSender(uint64 arg0) public view returns (uint256) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x20);
        require(!(arg0 - arg0));
        var_c = storage_map_l[arg0];
        return var_c;
    }
    
    /// @custom:selector    0x01ffc9a7
    /// @custom:signature   Unresolved_01ffc9a7(uint32 arg0) public pure returns (bool)
    /// @param              arg0 ["uint32", "bytes4", "int32"]
    function Unresolved_01ffc9a7(uint32 arg0) public pure returns (bool) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x20);
        require(!(arg0 - (arg0 & 0xffffffff00000000000000000000000000000000000000000000000000000000)));
        if ((arg0 & 0xffffffff00000000000000000000000000000000000000000000000000000000) != 0x01ffc9a700000000000000000000000000000000000000000000000000000000) {
            return 0x7f5828d000000000000000000000000000000000000000000000000000000000 == (arg0 & 0xffffffff00000000000000000000000000000000000000000000000000000000);
        } else {
            return (arg0 & 0xffffffff00000000000000000000000000000000000000000000000000000000) == 0x01ffc9a700000000000000000000000000000000000000000000000000000000;
        }
    }
    
    /// @custom:selector    0x1626ba7e
    /// @custom:signature   Unresolved_1626ba7e(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3) public payable returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    function Unresolved_1626ba7e(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3) public payable returns (uint256) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x40);
        require(arg1 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg1] <= 0xffffffffffffffff);
        if (!store_e) {
            if (msg.data[0x04 + arg1 + 0x20 + 0x40] < 0x1b && uint8(msg.data[0x04 + arg1 + 0x20 + 0x40]) + 0x1b <= 0xff) {
                uint8 var_d = uint8(uint8(msg.data[0x04 + arg1 + 0x20 + 0x40]) + 0x1b);
                uint256 var_e = msg.data[0x04 + arg1 + 0x20];
                uint256 var_f = msg.data[0x04 + arg1 + 0x20 + 0x20];
                revert();
            }
        } else {
            if (msg.data[0x04 + arg1 + 0x20 + 0x20] > 0x7fffffffffffffffffffffffffffffff5d576e7357a4501ddfe92f46681b20a0) {
                if (store_e == 0) {
                    if (!0x01) {
                        return 0xffffffff00000000000000000000000000000000000000000000000000000000;
                    } else {
                        return 0x1626ba7e00000000000000000000000000000000000000000000000000000000;
                    }
                }
            } else {
                if (msg.data[0x04 + arg1 + 0x20 + 0x40] >= 0x1b) {
                    uint8 var_d = uint8(msg.data[0x04 + arg1 + 0x20 + 0x40]);
                    uint256 var_e = msg.data[0x04 + arg1 + 0x20];
                    uint256 var_f = msg.data[0x04 + arg1 + 0x20 + 0x20];
                    revert();
                }
            }
        }
    }
    
    /// @custom:selector    0x19822f7c
    /// @custom:signature   Unresolved_19822f7c(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3, uint256 arg4) public payable returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg8 ["uint256", "bytes32", "int256"]
    function Unresolved_19822f7c(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3, uint256 arg4) public payable returns (uint256) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x60);
        require(arg0 <= 0xffffffffffffffff);
        require(msg.data.length - arg0 + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc >= 0x0120);
        require(!(msg.sender - 0x71727de22e5e9d8baf0edac6f37da032), CustomError_8e4a23d6());
        require(!(address(msg.data[0x04 + arg0]) - msg.data[0x04 + arg0]));
        if (address(this) == address(msg.data[0x04 + arg0])) {
            require(msg.data[0x04 + arg0 + 0x0100] < msg.data.length - (0x04 + arg0) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe1);
            require(msg.data[0x04 + arg0 + msg.data[0x04 + arg0 + 0x0100]] <= 0xffffffffffffffff);
            require(0x20 + (0x04 + arg0 + msg.data[0x04 + arg0 + 0x0100]) <= msg.data.length - msg.data[0x04 + arg0 + msg.data[0x04 + arg0 + 0x0100]]);
            if (!store_e) {
                if (msg.data[0x20 + (0x04 + arg0 + msg.data[0x04 + arg0 + 0x0100]) + 0x40] < 0x1b && uint8(msg.data[0x20 + (0x04 + arg0 + msg.data[0x04 + arg0 + 0x0100]) + 0x40]) + 0x1b <= 0xff) {
                    uint8 var_d = uint8(uint8(msg.data[0x20 + (0x04 + arg0 + msg.data[0x04 + arg0 + 0x0100]) + 0x40]) + 0x1b);
                    uint256 var_e = msg.data[0x20 + (0x04 + arg0 + msg.data[0x04 + arg0 + 0x0100])];
                    uint256 var_f = msg.data[0x20 + (0x04 + arg0 + msg.data[0x04 + arg0 + 0x0100]) + 0x20];
                    revert();
                }
            } else {
                if (msg.data[0x20 + (0x04 + arg0 + msg.data[0x04 + arg0 + 0x0100]) + 0x20] <= 0x7fffffffffffffffffffffffffffffff5d576e7357a4501ddfe92f46681b20a0 && msg.data[0x20 + (0x04 + arg0 + msg.data[0x04 + arg0 + 0x0100]) + 0x40] >= 0x1b) {
                    uint8 var_d = uint8(msg.data[0x20 + (0x04 + arg0 + msg.data[0x04 + arg0 + 0x0100]) + 0x40]);
                    uint256 var_e = msg.data[0x20 + (0x04 + arg0 + msg.data[0x04 + arg0 + 0x0100])];
                    uint256 var_f = msg.data[0x20 + (0x04 + arg0 + msg.data[0x04 + arg0 + 0x0100]) + 0x20];
                    revert();
                }
            }
        } else {
            if (address(this) != address(msg.data[0x04 + arg0])) {
                return 0x01;
            } else {
                if (arg2) {
                    payable(address(msg.sender)).transfer(arg2);
                    if (!ret0.length) {
                        return 0;
                    } else {
                        if (ret0.length <= 0xffffffffffffffff && !(var_h + (0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + ret0.length) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) > 0xffffffffffffffff | var_h + (0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + ret0.length) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < var_h)) {
                            return 0;
                        }
                    }
                } else {
                    return 0;
                }
            }
        }
    }
    
    /// @custom:selector    0x2bdcbd6a
    /// @custom:signature   Unresolved_2bdcbd6a(address arg0, uint256 arg1, uint256 arg2) public view
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    function Unresolved_2bdcbd6a(address arg0, uint256 arg1, uint256 arg2) public view {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x60);
        require(!(arg0 - arg0));
        require(arg1 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg1] <= 0xffffffffffffffff);
        require(arg2 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg2] <= 0xffffffffffffffff);
        require(msg.sender != address(this), CustomError_8e4a23d6());
        require(msg.sender == 0x71727de22e5e9d8baf0edac6f37da032, CustomError_8e4a23d6());
        require(arg0, CustomError_82d5d76a());
        if (msg.data[0x04 + arg1] <= 0xffffffffffffffff && !(var_c + (0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + msg.data[0x04 + arg1]) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) > 0xffffffffffffffff | var_c + (0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + msg.data[0x04 + arg1]) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < var_c)) {
            uint256 var_c = var_c + (0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + msg.data[0x04 + arg1]) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
            require(0x04 + arg1 + 0x20 + msg.data[0x04 + arg1] > msg.data.length, CustomError_730ac1e2());
        }
    }
    
    /// @custom:selector    0x8da5cb5b
    /// @custom:signature   Unresolved_8da5cb5b() public view returns (address)
    function Unresolved_8da5cb5b() public view returns (address) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0);
        if (!store_e) {
            return address(this);
        } else {
            return store_e;
        }
    }
    
    /// @custom:selector    0xabb22e90
    /// @custom:signature   Unresolved_abb22e90(uint256 arg0, uint256 arg1, address arg2) public view
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_abb22e90(uint256 arg0, uint256 arg1, address arg2) public view {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x20);
        require(arg0 <= 0xffffffffffffffff);
        require(msg.data.length - arg0 + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc >= 0xc0);
        require(!(msg.sender - ccipRouter), CustomError_a5ac7c70());
        require(!storage_map_a[msg.data[0x04 + arg0]].field_0, CustomError_730ac1e2());
        if (verifyingAccount) {
            require(!(address(msg.data[arg0 + 0x64]) - msg.data[arg0 + 0x64]));
            if (address(msg.data[arg0 + 0x64]) - address(this)) {
                require(address(msg.data[arg0 + 0x64]) - msg.data[arg0 + 0x64], CustomError_abd36269());
            } else {
                require(msg.data[arg0 + 0x44] < msg.data.length - (0x04 + arg0) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe1);
                require(msg.data[0x04 + arg0 + msg.data[arg0 + 0x44]] <= 0xffffffffffffffff);
                require(0x20 + (0x04 + arg0 + msg.data[arg0 + 0x44]) > msg.data.length - msg.data[0x04 + arg0 + msg.data[arg0 + 0x44]], CustomError_82d5d76a());
            }
        }
    }
    
    /// @custom:selector    0xb61d27f6
    /// @custom:signature   Unresolved_b61d27f6(address arg0, uint256 arg1, uint256 arg2) public payable returns (bytes memory)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    function Unresolved_b61d27f6(address arg0, uint256 arg1, uint256 arg2) public payable returns (bytes memory) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x60);
        require(!(arg0 - arg0));
        require(arg2 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg2] <= 0xffffffffffffffff);
        require(msg.sender != address(this), CustomError_8e4a23d6());
        require(msg.sender == 0x71727de22e5e9d8baf0edac6f37da032, CustomError_8e4a23d6());
        if (msg.data[0x04 + arg2] <= 0xffffffffffffffff && !(var_c + (0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + msg.data[0x04 + arg2]) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) > 0xffffffffffffffff | var_c + (0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + msg.data[0x04 + arg2]) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < var_c)) {
            uint256 var_c = var_c + (0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + msg.data[0x04 + arg2]) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
            uint256 var_e = msg.data[0x04 + arg2 + 0x20:0x04 + arg2 + 0x20 + msg.data[0x04 + arg2]];
            require(arg0, CustomError_82d5d76a());
            require(store_e.code.length);
            (bool success, bytes memory ret0) = address(store_e).Unresolved_a904036a(address(this)); // call
            require(success);
            payable(address(arg0)).transfer(arg1);
            if (!ret0.length) {
                require(store_e.code.length);
                (bool success, bytes memory ret0) = address(store_e).Unresolved_7088bd07(address(this)); // call
                require(success);
                if (success) {
                    if (!(var_c > 0xffffffffffffffff | var_c < var_c)) {
                        uint256 var_c = var_c;
                        require(var_c - var_c < 0);
                    }
                } else {
                    require(success, CustomError_15fcd675());
                    if (var_l >= 0x04) {
                        emit Executed(arg0, 0xffffffff00000000000000000000000000000000000000000000000000000000 & var_e, arg1);
                    } else {
                        emit Executed(arg0, 0, arg1);
                    }
                    return abi.encodePacked(0x20, var_o);
                }
            } else {
                if (ret0.length <= 0xffffffffffffffff && !(var_c + (0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + ret0.length) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) > 0xffffffffffffffff | var_c + (0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + ret0.length) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < var_c)) {
                    require(store_e.code.length);
                    (bool success, bytes memory ret0) = address(store_e).Unresolved_7088bd07(address(this)); // call
                    require(!success, CustomError_15fcd675());
                }
            }
        }
    }
    
    /// @custom:selector    0xf2fde38b
    /// @custom:signature   Unresolved_f2fde38b(address arg0) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_f2fde38b(address arg0) public payable {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x20);
        require(!(arg0 - arg0));
        require(msg.sender == address(this), CustomError_8e4a23d6());
        require(arg0, CustomError_49e27cff());
        if (!store_e) {
            store_h = store_h & 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 | arg0;
            emit Event_8be0079c(address(this), arg0);
        } else {
            store_h = store_h & 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 | arg0;
            emit Event_8be0079c(store_e, arg0);
        }
    }
}
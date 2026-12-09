// heimdall 0.9.2 decompile of 0x0f705f788fe7495f1411e1b9ca7e337a81215042, runtime code at block 26,590,000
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
    uint256 public constant contractKind = 34350649664420510084354351847152385397290254970670526074089577890588691323975;
    bytes public constant UPGRADE_INTERFACE_VERSION = 0xBytes([53, 46, 48, 46, 48]);
    
    mapping(bytes32 => bytes32) storage_map_g;
    bytes32 store_a;
    bytes32 store_c;
    bool public unresolved_b6c366bf;
    uint256 public availableRevenue;
    mapping(bytes32 => bytes32) storage_map_f;
    bytes32 store_d;
    
    event PauseChanged(uint8, bool);
    event Upgraded(address);
    error InvalidPromotion();
    
    /// @custom:selector    0xc4d66de8
    /// @custom:signature   initialize(address arg0) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function initialize(address arg0) public {
        require(arg0 == (address(arg0)));
        require(!(!uint64(store_a)), CustomError_c52a9bd3());
        require(!(0x01 == (uint64(store_a))), CustomError_c52a9bd3());
        require(!(uint64(store_a)), CustomError_c52a9bd3());
        require(!address(this).code.length, CustomError_c52a9bd3());
        store_a = 0x01 | (uint192(store_a));
        require(!(!bytes1(store_a / 0x010000000000000000)), CustomError_c52a9bd3());
        require(bytes1(store_a / 0x010000000000000000), CustomError_c52a9bd3());
        require(!(address(arg0).code.length), CustomError_c52a9bd3());
        require(!(address(arg0).code.length), CustomError_c52a9bd3());
        require(!(address(arg0).code.length), CustomError_c52a9bd3());
        require(!(!address(arg0).code.length), CustomError_c52a9bd3());
        unresolved_b6c366bf = (address(arg0)) | (uint96(unresolved_b6c366bf));
        var_a = 0x40 + var_a;
        if (store_a / 0x010000000000000000) {
            if (store_a / 0x010000000000000000) {
                require(bytes1(store_a / 0x010000000000000000), CustomError_d7e6bcf8());
                require(bytes1(store_a / 0x010000000000000000), CustomError_d7e6bcf8());
                require(!(var_a.length > 0xffffffffffffffff), CustomError_d7e6bcf8());
                require(bytes1(store_c), CustomError_d7e6bcf8());
                require(bytes1(store_c) - ((store_c >> 0x01) < 0x20), CustomError_d7e6bcf8());
                require(!((store_c >> 0x01) > 0x1f), CustomError_d7e6bcf8());
                require(!(var_a.length < 0x20), CustomError_d7e6bcf8());
                var_f = 0xa16a46d94261c7517cc8ff89f61c0ce93598e3c849801011dee649a6a557d102;
                require(!(keccak256(var_f) + ((var_a.length + 0x1f) >> 0x05) < (keccak256(var_f) + (((store_c >> 0x01) + 0x1f) >> 0x05))), CustomError_d7e6bcf8());
                require((var_a.length > 0x1f) == 0x01, CustomError_d7e6bcf8());
            }
            require(!(0 < (uint248(var_a.length))), CustomError_d7e6bcf8());
        }
        (bool success, bytes memory ret0) = address(arg0).treasury(); // staticcall
        var_a = var_a + (uint248(ret0.length + 0x1f));
        require(!(((var_a + ret0.length) - var_a) < 0x20), CustomError_c52a9bd3());
        require(var_a.length == (address(var_a.length)), CustomError_c52a9bd3());
        require(!(address(var_a.length) == (address(this))), CustomError_c52a9bd3());
        (bool success, bytes memory ret0) = address(arg0).owner(); // staticcall
        (bool success, bytes memory ret0) = address(arg0).contractKind(); // staticcall
        var_a = var_a + (uint248(ret0.length + 0x1f));
        require(!((var_a + ret0.length) - var_a) < 0x20);
        require(!var_a.length == 0xb15052c2ff6eedc268db647318bea782512d78aef0a24367f237b7af0c2e31f3);
        (bool success, bytes memory ret0) = address(arg0).owner(); // staticcall
        require(!var_a.length == 0xb15052c2ff6eedc268db647318bea782512d78aef0a24367f237b7af0c2e31f3);
        (bool success, bytes memory ret0) = address(arg0).treasury(); // staticcall
        require(!(uint64(store_a)), CustomError_f92ee8a9());
        require(!(uint64(store_a)), CustomError_f92ee8a9());
        require(!(uint64(store_a)), CustomError_f92ee8a9());
        store_a = 0x01 | (uint192(store_a));
        if (store_a / 0x010000000000000000) {
        }
        if (!0x01 == (uint64(store_a))) {
        }
    }
    
    /// @custom:selector    0x4f1ef286
    /// @custom:signature   Unresolved_4f1ef286(address arg0, uint256 arg1) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_4f1ef286(address arg0, uint256 arg1) public {
        require(arg0 == (address(arg0)));
        require(!arg1 > 0xffffffffffffffff);
        require(!(arg1 > 0xffffffffffffffff), CustomError_e07c8dba());
        require(!(((var_c + (uint248((0x20 + (arg1 + 0x1f)) + 0x1f))) < var_c) | ((var_c + (uint248((0x20 + (arg1 + 0x1f)) + 0x1f))) > 0xffffffffffffffff)), CustomError_e07c8dba());
        require(0x0f705f788fe7495f1411e1b9ca7e337a81215042 == address(this), CustomError_e07c8dba());
        require(!(0x0f705f788fe7495f1411e1b9ca7e337a81215042 == address(this)), CustomError_e07c8dba());
        (bool success, bytes memory ret0) = address(unresolved_b6c366bf).owner(); // staticcall
        var_c = var_c + (uint248(ret0.length + 0x1f));
        require(!(((var_c + ret0.length) - var_c) < 0x20), CustomError_0d0d217e());
        require(var_c.length == (address(var_c.length)), CustomError_0d0d217e());
        require(address(var_c.length) == msg.sender, CustomError_0d0d217e());
        (bool success, bytes memory ret0) = address(arg0).contractKind(); // staticcall
        var_c = var_c + (uint248(ret0.length + 0x1f));
        require(!(((var_c + ret0.length) - var_c) < 0x20), CustomError_4c9c8ce3());
        require(var_c.length == 0x4bf1c75a275db57855d42dd7d3160c6802f92115cc250e6a9da689dfc400dc47, CustomError_4c9c8ce3());
        (bool success, bytes memory ret0) = address(arg0).proxiableUUID(); // staticcall
        var_a = var_a;
        require(var_c == var_a, CustomError_4c9c8ce3());
        require(0 - address(0x0302).code.length, CustomError_4c9c8ce3());
        var_i = 0x0302;
        store_d = var_i | (uint96(store_d));
        emit Upgraded(0x0302);
        require(!var_j, CustomError_d6bda275());
        (bool success, bytes memory ret0) = address(0x0302).Unresolved_(var_k); // delegatecall
        require(!ret0.length, CustomError_d6bda275());
        var_c = var_c + (0x20 + ret0.length);
        if (ret0.length > 0) {
        }
        require(!(!(address(store_d)) == 0x0f705f788fe7495f1411e1b9ca7e337a81215042), CustomError_e07c8dba());
    }
    
    /// @custom:selector    0x8470d0f0
    /// @custom:signature   Unresolved_8470d0f0(uint256 arg0, uint256 arg1, uint256 arg2, uint32 arg3, bool arg4, address arg5, uint64 arg6, uint256 arg7) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint32", "bytes4", "int32"]
    /// @param              arg4 ["bool", "uint8", "bytes1", "int8"]
    /// @param              arg5 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg7 ["uint64", "bytes8", "int64"]
    /// @param              arg8 ["uint256", "bytes32", "int256"]
    function Unresolved_8470d0f0(uint256 arg0, uint256 arg1, uint256 arg2, uint32 arg3, bool arg4, address arg5, uint64 arg6, uint256 arg7) public {
        require(!arg8 > 0xffffffffffffffff);
        require(!(arg8) > 0xffffffffffffffff);
        require(!transient[0x9b779b17422d0df92223018b32b4d1fa46e071723d6817e2486d003becc55f00], CustomError_3ee5aeb5());
        transient[0x9b779b17422d0df92223018b32b4d1fa46e071723d6817e2486d003becc55f00] = 0x01;
        require(!(bytes1(unresolved_b6c366bf / 0x010000000000000000000000000000000000000000)), CustomError_8f121e43());
        require(0 < 0x02, CustomError_8f121e43());
        uint256 var_d = 0;
        require(!0x20 < 0x20);
        require(arg5 == (address(arg5)));
        require(address(arg5) == msg.sender, CustomError_0d0d217e());
        require(0 - arg1);
        require(!0x20 < 0x20);
        require(arg7 == (uint64(arg7)));
        require(block.timestamp < (uint64(arg7)));
        require(!0x20 < 0x20);
        require(arg2 < 0x03);
        require(!arg2 > 0x02);
        require(arg2 - 0x02);
        require(!0x20 < 0x20);
        require(arg4 == (bytes1(arg4)));
        require(!bytes1(arg4));
        require(!0x20 < 0x20);
        require(arg4 == (bytes1(arg4)));
        require(bytes1(arg4) > 0x05, CustomError_57447900());
        require(!(bytes1(arg4) > 0x05), CustomError_57447900());
        (bool success, bytes memory ret0) = address(unresolved_b6c366bf).Unresolved_926a2ede(var_d); // staticcall
        uint256 var_e = var_e + (uint248(ret0.length + 0x1f));
        require(!((var_e + ret0.length) - var_e) < 0x40);
        require(!((var_e + 0x40) < var_e) | ((var_e + 0x40) > 0xffffffffffffffff));
        var_e = var_e + 0x40;
        require(var_e.length == (address(var_e.length)));
        require(!0x20 < 0x20);
        require(arg3 == (uint32(arg3)));
        require(!(0x7080 > (block.timestamp + 0x7080)), CustomError_57447900());
        require(0x015180, CustomError_57447900());
        require(!(((block.timestamp + 0x7080) / 0x015180) > (uint32(arg3))), CustomError_57447900());
        if (!arg4) {
        }
    }
    
    /// @custom:selector    0x4f573cb2
    /// @custom:signature   withdrawRevenue() public
    function withdrawRevenue() public {
        require(!transient[0x9b779b17422d0df92223018b32b4d1fa46e071723d6817e2486d003becc55f00], CustomError_3ee5aeb5());
        transient[0x9b779b17422d0df92223018b32b4d1fa46e071723d6817e2486d003becc55f00] = 0x01;
        require(!(bytes1(unresolved_b6c366bf / 0x01000000000000000000000000000000000000000000)), CustomError_8f121e43());
        require(0x01 < 0x02, CustomError_8f121e43());
        var_d = 0x01;
        (bool success, bytes memory ret0) = address(unresolved_b6c366bf / 0x01).Unresolved_30fc5c19(var_d); // staticcall
        uint256 var_e = var_e + (uint248(ret0.length + 0x1f));
        require(!((var_e + ret0.length) - var_e) < 0x60);
        require(var_e.length == (address(var_e.length)));
        require(var_f == (address(var_f)));
    }
    
    /// @custom:selector    0x6dc59d80
    /// @custom:signature   Unresolved_6dc59d80(uint256 arg0, uint256 arg1) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_6dc59d80(uint256 arg0, uint256 arg1) public {
        require(arg0 < 0x02);
        require(arg1 == arg1);
        (bool success, bytes memory ret0) = address(unresolved_b6c366bf).owner(); // staticcall
        uint256 var_b = var_b + (uint248(ret0.length + 0x1f));
        require(!(((var_b + ret0.length) - var_b) < 0x20), CustomError_0d0d217e());
        require(var_b.length == (address(var_b.length)), CustomError_0d0d217e());
        require(address(var_b.length) == msg.sender, CustomError_0d0d217e());
        require(!arg0 > 0x01);
        require(arg0 - 0);
        unresolved_b6c366bf = (arg1 * 0x01000000000000000000000000000000000000000000) | (uint248(unresolved_b6c366bf));
        require(!arg0 > 0x01);
        emit PauseChanged(arg0, arg1);
    }
    
    /// @custom:selector    0x84b0196e
    /// @custom:signature   eip712Domain() public view
    function eip712Domain() public view {
        if (store_c) {
            if (store_c - ((store_c >> 0x01) < 0x20)) {
                uint256 var_c = var_c + (0x20 + (((0x1f + (store_c >> 0x01)) / 0x20) * 0x20));
                if (store_c) {
                    if (store_c - ((store_c >> 0x01) < 0x20)) {
                        if (!store_c >> 0x01) {
                            if (0x1f < (store_c >> 0x01)) {
                                var_a = 0xa16a46d94261c7517cc8ff89f61c0ce93598e3c849801011dee649a6a557d102;
                                if ((0x20 + var_c) + (store_c >> 0x01) > (0x20 + (0x20 + var_c))) {
                                }
                            }
                        }
                    }
                }
            }
        }
    }
    
    /// @custom:selector    0x877b954a
    /// @custom:signature   orderUsed(bytes32 arg0) public view returns (bool)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function orderUsed(bytes32 arg0) public view returns (bool) {
        uint256 var_b = arg0;
        return !(!bytes1(storage_map_g[var_b]));
    }
}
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
    uint256 public constant BPS = 10000;
    uint256 public constant CONFIGURATION_TYPEHASH = 2065664300139581368718398595328781396152636556982002090916963090715786429028;
    uint256 public constant configurationHash = 52669579119995145245867449339335196112345789284309095145439943407621117657274;
    uint256 public constant deploymentChainId = 1;
    uint256 public constant IMPLEMENTATION_VERSION = 4207213981336422045545992336281152820469370891042181342801026044113812538404;
    uint256 public constant MAX_SIGNATURE_LIFETIME = 900;
    uint256 public constant maximumAge = 86400;
    uint256 public constant maximumDeviationBps = 500;
    uint256 public constant maximumPrice = 9667721600000000000000;
    uint256 public constant minimumPrice = 604232600000000000000;
    uint256 public constant signerA = 1212979385461827676228591568964864159807723490283;
    uint256 public constant signerB = 703579042199066307280361550544281638196094903436;
    uint256 public constant unresolved_3644e515 = 96558094113874897676911391031187520388068216521512909064640786105500476319969;
    uint256 public constant unresolved_38d52e0f = 1097077688018008265106216665536940668749033598146;
    uint256 public constant UPDATE_TYPEHASH = 4016974581451581803004070991470379770543915853523410613480147548092111369799;
    
    bytes32 store_d; // storage slot: 0x00
    uint64 public updatedAt; // storage slot: 0x01
    bytes32 store_e; // storage slot: 0x02
    uint8 store_b; // storage slot: 0x03
    bytes32 store_a; // storage slot: 0x04
    
    
    /// @custom:selector    0xa30fdc8e
    /// @custom:signature   evidenceHash() public view returns (uint256)
    function evidenceHash() public view returns (uint256) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0);
        return store_a;
    }
    
    /// @custom:selector    0x516cf5fa
    /// @custom:signature   explicitlyPaused() public view returns (bool)
    function explicitlyPaused() public view returns (bool) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0);
        return store_b;
    }
    
    /// @custom:selector    0xa087a87e
    /// @custom:signature   read(address arg0) public view returns (bool)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function read(address arg0) public view returns (bool) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x20);
        require(!(arg0 - arg0));
        require(!(0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2 - arg0), "ASSET");
        if (block.timestamp >= updatedAt) {
            if (block.timestamp - updatedAt <= block.timestamp) {
                if (!store_b) {
                    return abi.encodePacked(store_d, updatedAt, 0x015180 < block.timestamp - updatedAt);
                } else {
                    return abi.encodePacked(store_d, updatedAt, store_b);
                }
            }
        } else {
            if (!store_b) {
                return abi.encodePacked(store_d, updatedAt, block.timestamp < updatedAt);
            } else {
                return abi.encodePacked(store_d, updatedAt, store_b);
            }
        }
    }
    
    /// @custom:selector    0x529d15cc
    /// @custom:signature   sequence() public view returns (uint256)
    function sequence() public view returns (uint256) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0);
        return store_e;
    }
    
    /// @custom:selector    0xb9b00d50
    /// @custom:signature   Unresolved_b9b00d50(uint256 arg0, address arg1, uint256 arg2, uint64 arg3, uint64 arg4, uint256 arg5, uint256 arg6, uint256 arg7, uint256 arg8, uint256 arg9, uint256 arg10) public view
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint64", "bytes8", "int64"]
    /// @param              arg4 ["uint64", "bytes8", "int64"]
    /// @param              arg5 ["uint256", "bytes32", "int256"]
    /// @param              arg6 ["uint256", "bytes32", "int256"]
    /// @param              arg7 ["uint256", "bytes32", "int256"]
    /// @param              arg8 ["uint256", "bytes32", "int256"]
    /// @param              arg9 ["uint256", "bytes32", "int256"]
    /// @param              arg10 ["uint256", "bytes32", "int256"]
    function Unresolved_b9b00d50(uint256 arg0, address arg1, uint256 arg2, uint64 arg3, uint64 arg4, uint256 arg5, uint256 arg6, uint256 arg7, uint256 arg8, uint256 arg9, uint256 arg10) public view {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x0160);
        require(0x0120 <= 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length);
        require(arg9 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg9] <= 0xffffffffffffffff);
        require(arg10 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg10] <= 0xffffffffffffffff);
        if (block.chainid == 0x01) {
            require(arg0 - address(arg0));
        } else {
            if (block.chainid == 0x01) {
                require(!(arg1 - arg1));
            } else {
                require(block.chainid != 0x01, "DOMAIN");
                require(block.chainid == 0x01, "DOMAIN");
                require(!(arg4 - arg4));
                require(block.timestamp <= arg4, "DEADLINE");
                require(!(arg3 - arg3));
                if (arg3 >= updatedAt) {
                    require(arg3 - arg3);
                } else {
                    if (arg3 >= updatedAt) {
                        require(arg3 - arg3);
                    } else {
                        require(arg3 >= updatedAt, "OBSERVATION");
                        if (store_e <= store_e + 0x01) {
                            require(arg7, "SEQUENCE");
                            require(arg2 >= 0x20c1696c56a6b18000, "PRICE_BOUND");
                            require(arg2 <= 0x020c1696c56a6b180000, "PRICE_BOUND");
                            if (arg2 - store_d <= arg2 && 0x2710 > store_d * 0x01f4 % type(uint256).max - store_d * 0x01f4 - (store_d * 0x01f4 % type(uint256).max < store_d * 0x01f4)) {
                                require((store_d * 0x01f4 - store_d * 0x01f4 % 0x2710 >> 0x04 | store_d * 0x01f4 % type(uint256).max - store_d * 0x01f4 - (store_d * 0x01f4 % type(uint256).max < store_d * 0x01f4) - (store_d * 0x01f4 % 0x2710 > store_d * 0x01f4) << 0xfc) * 0xbc01a36e2eb1c432ca57a786c226809d495182a9930be0ded288ce703afb7e91 >= arg2 - store_d, "PRICE_DEVIATION");
                                require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x0120);
                                if (!(var_h + 0x0120 > 0xffffffffffffffff | var_h + 0x0120 < var_h)) {
                                    require(!(arg0 - address(arg0)));
                                    require(!(arg1 - arg1));
                                    require(!(arg3 - arg3));
                                    require(!(arg4 - arg4));
                                    require(!(arg6 - arg6));
                                }
                            }
                        }
                    }
                }
            }
        }
    }
    
    /// @custom:selector    0xbf3f154c
    /// @custom:signature   Unresolved_bf3f154c(address arg0, address arg1, uint256 arg2, uint64 arg3, uint64 arg4, uint256 arg5, uint256 arg6, uint256 arg7, uint256 arg8) public pure
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint64", "bytes8", "int64"]
    /// @param              arg4 ["uint64", "bytes8", "int64"]
    /// @param              arg5 ["uint256", "bytes32", "int256"]
    /// @param              arg6 ["uint256", "bytes32", "int256"]
    /// @param              arg7 ["uint256", "bytes32", "int256"]
    /// @param              arg8 ["uint256", "bytes32", "int256"]
    function Unresolved_bf3f154c(address arg0, address arg1, uint256 arg2, uint64 arg3, uint64 arg4, uint256 arg5, uint256 arg6, uint256 arg7, uint256 arg8) public pure {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x0120);
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x0120);
        if (!(var_a + 0x0120 > 0xffffffffffffffff | var_a + 0x0120 < var_a)) {
            require(!(arg0 - arg0));
            require(!(arg1 - arg1));
            require(!(arg3 - arg3));
            require(!(arg4 - arg4));
            require(!(arg6 - arg6));
        }
    }
    
    /// @custom:selector    0x1321e098
    /// @custom:signature   usdPerToken() public view returns (uint256)
    function usdPerToken() public view returns (uint256) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0);
        return store_d;
    }
}
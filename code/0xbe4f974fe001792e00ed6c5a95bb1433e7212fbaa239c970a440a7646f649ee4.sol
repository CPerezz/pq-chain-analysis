// heimdall 0.9.2 (decompile), runtime code of 0xc398a26bd997168c3c966763b0a97829d14db655, read at block 26,588,000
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
    uint256 public constant unresolved_4c3146ce = 4096;
    uint256 public constant programVKey = 38320402532794269732342118841209497954180880174091341449272863678549106055;
    uint256 public constant unresolved_84cfbc32 = 16689625630026645884395559228250761891222218254935807025837624849965949563907;
    uint256 public constant routeEpoch = 10;
    uint256 public constant sp1Verifier = 328141483816269651717040660200867169276697041563;
    uint256 public constant unresolved_4c20de85 = 104087423207476349268653603007640289122883678399987884753422316028607707925504;
    uint256 public constant unresolved_5d1e7914 = 4096;
    uint256 public constant unresolved_c4a01cda = 25970546800869123665984214671544837347168806088804257446903191426509292737560;
    uint256 public constant token = 917551056842671309452305380979543736893630245704;
    uint256 public constant unresolved_4d334c6b = 1;
    uint256 public constant tokenRuntimeCodeHash = 97723065294270074007022664741789269006358987114180305847983717803874556581125;
    uint256 public constant unresolved_681e9cde = 6745751703302052235591811830318437974579638221074230002558699659183377424398;
    uint256 public constant vaultRuntimeCodeHash = 89946147483348121975819900516156866289977380045181885730252415750518833048837;
    uint256 public constant arbitrumChainId = 1;
    
    mapping(bytes32 => bytes32) storage_map_a;
    uint256 public unresolved_d668f62f;
    uint256 public unresolved_1acadc76;
    uint64 public unresolved_a09d3879;
    
    error CustomError_00000000();
    
    /// @custom:selector    0xf9ec4dcc
    /// @custom:signature   Unresolved_f9ec4dcc(uint256 arg0) public view returns (bool)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_f9ec4dcc(uint256 arg0) public view returns (bool) {
        uint256 var_b = arg0;
        return !(!bytes1(storage_map_a[var_b]));
    }
    
    /// @custom:selector    0xf19c58e6
    /// @custom:signature   Unresolved_f19c58e6(uint256 arg0, uint256 arg1) public pure
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_f19c58e6(uint256 arg0, uint256 arg1) public pure {
        require(!arg0 > 0xffffffffffffffff);
        require(!(arg0) > 0xffffffffffffffff);
        require(!arg1 > 0xffffffffffffffff);
    }
    
    /// @custom:selector    0x6d650b6c
    /// @custom:signature   Unresolved_6d650b6c(uint256 arg0) public view returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_6d650b6c(uint256 arg0) public view returns (uint256) {
        uint256 var_b = arg0;
        return storage_map_a[var_b];
    }
    
    /// @custom:selector    0xfa176c68
    /// @custom:signature   Unresolved_fa176c68(uint256 arg0) public view returns (bool)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_fa176c68(uint256 arg0) public view returns (bool) {
        uint256 var_b = arg0;
        return !(!bytes1(storage_map_a[var_b]));
    }
    
    /// @custom:selector    0x54b83fbf
    /// @custom:signature   Unresolved_54b83fbf(uint256 arg0, uint256 arg1) public pure
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_54b83fbf(uint256 arg0, uint256 arg1) public pure {
        require(!arg0 > 0xffffffffffffffff);
        require(!(arg0) > 0xffffffffffffffff);
        require(!arg1 > 0xffffffffffffffff);
    }
    
    /// @custom:selector    0xd99844f4
    /// @custom:signature   Unresolved_d99844f4(uint256 arg0) public view returns (bool)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_d99844f4(uint256 arg0) public view returns (bool) {
        uint256 var_b = arg0;
        return !(!bytes1(storage_map_a[var_b]));
    }
    
    /// @custom:selector    0x2a5ceeff
    /// @custom:signature   Unresolved_2a5ceeff(uint256 arg0) public pure
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_2a5ceeff(uint256 arg0) public pure {
        require(!arg0 > 0xffffffffffffffff);
        require(!(arg0) > 0xffffffffffffffff);
        var_a = 0x40 + var_a;
        require(!0x04 > (var_a.length + 0x04));
        require(!(arg0) < (var_a.length + 0x04));
        require(!0 > 0x11);
        require(!(0x11 > (arg0)), CustomError_f14c4389());
        uint256 var_bl = msg.data[36:53];
        require(keccak256(var_bl) == 0xfc48fced132918413f83a4011852a7020a3f0495a5cd1866e0930993a355b41f, CustomError_f14c4389());
        var_a = 0x40 + var_a;
        require(!(0x04 > (var_a.length + 0x04)), CustomError_f14c4389());
        require(!((var_a.length + 0x04) > (arg0)), CustomError_f14c4389());
    }
}
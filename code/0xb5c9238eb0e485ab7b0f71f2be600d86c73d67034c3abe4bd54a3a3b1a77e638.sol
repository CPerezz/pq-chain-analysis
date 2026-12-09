// heimdall 0.9.2 decompile of 0xbeac0377d6fe8b753767616749aee539e80f6be6, runtime code read at block 26,588,000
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
    uint256 public constant MIN_ROUND_BUFFER = 7;
    bytes public constant PUBLIC_KEY = 000000000000000000000000000000000d1fec758c921cc22b0e17e63aaf4bcb5ed66304de9cf809bd274ca73bab4af5a6e9c76a4bc09e76eae8991ef5ece45a0000000000000000000000000000000003cf0f2896adee7eb8b5f01fcad3912212c437e0073e911fb90022d3e760183c8c4b450b6a0a6c3ac6a5776a2d106451000000000000000000000000000000000e5db2b6bfbb01c867749cadffca88b36c24f3012ba09fc4d3022c5c37dce0f977d3adb5d183c7477c442b1f045152730000000000000000000000000000000001a714f2edb74119a2f2b0d5a7c75ba902d163700a61bc224ededd8e63aef7be1aaf8e93d7a9718b047ccddb3eb5d68b;
    
    mapping(bytes32 => bytes32) storage_map_b;
    uint64 public minRequestableRound;
    
    error BeaconExists();
    
    /// @custom:selector    0x19123a0c
    /// @custom:signature   Unresolved_19123a0c(uint64 arg0, uint256 arg1) public payable
    /// @param              arg0 ["uint64", "bytes8", "int64"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_19123a0c(uint64 arg0, uint256 arg1) public payable {
        require(arg0 == (uint64(arg0)));
        require(!arg1 > 0xffffffffffffffff);
        require(!(arg1) > 0xffffffffffffffff);
        uint64 var_a = uint64(arg0);
        uint256 var_b = 0;
        require(!storage_map_b[var_a], CustomError_56a31e90());
        var_d = 0x80 + var_d;
        require(0x30 == var_d.length, "unsupported: point at infinity");
        require(0 - (uint0(var_h >> 0xf8)), "unsupported: point at infinity");
        require(!(uint0(var_h >> 0xf8)), "unsupported: point at infinity");
        var_j = 0x20;
        var_k = 0x1e;
        var_l = 0x756e737570706f727465643a20706f696e7420617420696e66696e6974790000;
        var_a = var_a;
        (bool success, bytes memory ret0) = address(0x05).cehbdjakgfi(var_j, var_k, var_l, var_u); // staticcall
        var_v = 0x01;
        require(!(0x04 + (var_h)) < 0x04);
        var_a = var_a;
        (bool success, bytes memory ret0) = address(0x05).f_a00690601b1(var_j, var_k, var_l, var_u, var_z, var_aa, var_ab, var_ac); // staticcall
        var_a = var_a;
        require(var_h > var_a);
        require(var_d.length > ((0x1a0111ea397fe69a4b1ba7b6434bacd7 - var_d.length) - 0x01));
        require((uint0(var_h >> 0xf8)) == (var_d.length > ((0x1a0111ea397fe69a4b1ba7b6434bacd7 - var_d.length) - 0x01)));
        var_d = var_d + 0x80;
        var_d = 0x60 + var_d;
        var_e = this.code[4540:4583];
        require(var_b);
        var_d = var_d + (uint248(ret0.length + 0x1f));
        require(!(((var_d + ret0.length) - var_d) < 0x20), "DST too long");
        var_d = 0x80 + var_d;
        require(var_d.length < 0x0100, "DST too long");
        var_d = (0x01 + ((0x20 + var_d) + var_d.length)) + 0x60;
        require(var_b);
        var_d = var_d + (uint248(ret0.length + 0x1f));
        require(!((var_d + ret0.length) - var_d) < 0x20);
        var_d = var_d + 0xa0;
        var_h = msg.data[4:132];
        require(var_b);
        var_d = var_d + (uint248(ret0.length + 0x1f));
        require(!(((var_d + ret0.length) - var_d) < 0x20), "hash-to-curve failed");
        require(!0x03, "hash-to-curve failed");
        require(!(0 < 0x02), "hash-to-curve failed");
        (bool success, bytes memory ret0) = address(0x0b).Unresolved_(var_bm); // staticcall
        require(bytes1(success), "hash-to-curve failed");
        var_d = 0x0300 + var_d;
        require(0 < 0x04);
        require(0x01 < 0x04);
        require(0x02 < 0x04);
        require(0x03 < 0x04);
        require(0 < 0x04);
        require(0x01 < 0x04);
        require(0x02 < 0x04);
        require(0x02);
        require(var_b);
        var_d = var_d + (uint248(ret0.length + 0x1f));
        require(!((var_d + ret0.length) - var_d) < 0x20);
        if (!var_d.length == ((0x1a0111ea397fe69a4b1ba7b6434bacd7 - var_d.length) - 0x01)) {
        }
        var_a = var_a;
        (bool success, bytes memory ret0) = address(0x05).f_a00690601b1(var_j, var_k, var_l, var_u, var_z, var_aa, var_ab, var_ac); // staticcall
    }
    
    /// @custom:selector    0x8a19c8bc
    /// @custom:signature   currentRound() public view returns (uint256)
    function currentRound() public view returns (uint256) {
        if (block.timestamp > 0x64e62127) {
            return 0x01;
            if (!(block.timestamp - 0x64e62127) > block.timestamp) {
                if (0x03) {
                    if (!0x01 > (((block.timestamp - 0x64e62127) / 0x03) + 0x01)) {
                        return uint64(((block.timestamp - 0x64e62127) / 0x03) + 0x01);
                    }
                }
            }
        }
    }
    
    /// @custom:selector    0x0e5a4ff3
    /// @custom:signature   roundAt(uint256 arg0) public pure returns (uint64)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function roundAt(uint256 arg0) public pure returns (uint64) {
        require(arg0 > 0x64e62127);
        require(!(arg0 - 0x64e62127) > arg0);
        require(0x03);
        require(!0x01 > (((arg0 - 0x64e62127) / 0x03) + 0x01));
        return uint64(((arg0 - 0x64e62127) / 0x03) + 0x01);
        return 0x01;
    }
    
    /// @custom:selector    0x8d6092aa
    /// @custom:signature   roundTimestamp(uint64 arg0) public pure returns (uint64)
    /// @param              arg0 ["uint64", "bytes8", "int64"]
    function roundTimestamp(uint64 arg0) public pure returns (uint64) {
        require(arg0 == (uint64(arg0)));
        require(!(uint64(arg0) - 0x01) > (uint64(arg0)));
        require((0x03 == ((0x03 * (uint64(arg0) - 0x01)) / (uint64(arg0) - 0x01))) | (!(uint64(arg0)) - 0x01));
        require(!0x64e62127 > ((0x03 * (uint64(arg0) - 0x01)) + 0x64e62127));
        return (0x03 * (uint64(arg0) - 0x01)) + 0x64e62127;
    }
    
    /// @custom:selector    0x1edb4fbc
    /// @custom:signature   randomnessOf(uint64 arg0) public view returns (uint256)
    /// @param              arg0 ["uint64", "bytes8", "int64"]
    function randomnessOf(uint64 arg0) public view returns (uint256) {
        require(arg0 == (uint64(arg0)));
        uint64 var_a = uint64(arg0);
        return storage_map_b[var_a];
    }
}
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
    uint256 public constant BURN_TOKEN = 495620241378026925824345876948515310945836396644;
    uint256 public constant CLAIM_RECEIPT_TYPEHASH = 41296413389359474462510980459995846588467720247463829983768860721551203296709;
    uint256 public constant FEE_RECIPIENT = 1162751798549547509059684476938078454825618589290;
    uint256 public constant MAX_BATCH_CLAIMS = 20;
    uint256 public constant MINT_FEE_BP = 200;
    uint256 public constant PROTOCOL_OPERATOR = 297848101064270187143289614843247545907934923297;
    uint256 public constant SOURCE_BALANCE = 0;
    uint256 public constant SOURCE_WHOLE_PARTIAL = 1;
    
    bytes32[] store_a; // storage slot: 0x00
    
    error CustomError_00000000();
    
    /// @custom:selector    0x9f58dd7a
    /// @custom:signature   batchClaimDeposit((address,uint256,bytes32,uint256,uint8,uint256,uint64)[] arg0, bytes[] arg1, bytes[] arg2) public pure
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    function batchClaimDeposit((address,uint256,bytes32,uint256,uint8,uint256,uint64)[] arg0, bytes[] arg1, bytes[] arg2) public pure {
        require(arg0 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg0] <= 0xffffffffffffffff);
        require(arg1 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg1] <= 0xffffffffffffffff);
        require(arg2 <= 0xffffffffffffffff);
    }
    
    /// @custom:selector    0x317484fe
    /// @custom:signature   claimed(bytes32 arg0, uint256 arg1) public payable returns (bool)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function claimed(bytes32 arg0, uint256 arg1) public payable returns (bool) {
        (bool success, bytes memory ret0) = address(0x56d06158bb8d2e42a6c5994a9a12a5c6d642f064).Unresolved_a20a00de(arg0); // staticcall
        require(success);
        uint256 var_d = var_d + (ret0.length + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
        require(var_d + ret0.length - var_d >= 0x20);
        return var_f;
    }
    
    /// @custom:selector    0x3644e515
    /// @custom:signature   Unresolved_3644e515() public view returns (uint256)
    function Unresolved_3644e515() public view returns (uint256) {
        if (0xbf7fe109f674ab1341d69e67a262e50ce87eb7c1 != address(this)) {
            if (0xbf7fe109f674ab1341d69e67a262e50ce87eb7c1 != address(this)) {
                uint256 var_g = 0xc0 + var_g;
                return keccak256(memory[0x20 + var_g:0x20 + var_g + var_i]);
            } else {
                return 0x1dac8b838c3d562357c91fca7317311c952e8bdeb546cb94836269a55e6d8a46;
            }
        } else {
            if (block.chainid != 0x01) {
                uint256 var_g = 0xc0 + var_g;
                return keccak256(memory[0x20 + var_g:0x20 + var_g + var_i]);
            } else {
                return 0x1dac8b838c3d562357c91fca7317311c952e8bdeb546cb94836269a55e6d8a46;
            }
        }
    }
    
    /// @custom:selector    0x550ffa11
    /// @custom:signature   Unresolved_550ffa11(uint256 arg0, uint256 arg1, uint256 arg2) public pure
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg7 ["uint256", "bytes32", "int256"]
    /// @param              arg8 ["uint256", "bytes32", "int256"]
    function Unresolved_550ffa11(uint256 arg0, uint256 arg1, uint256 arg2) public pure {
        require(arg7 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg7] <= 0xffffffffffffffff);
        require(arg8 <= 0xffffffffffffffff);
    }
    
    /// @custom:selector    0x84b0196e
    /// @custom:signature   Unresolved_84b0196e() public view returns (uint256)
    function Unresolved_84b0196e() public view returns (uint256) {
        if ((store_a & 0x01) - (store_a >> 0x01 < 0x20) && (store_a & 0x01) - (store_a >> 0x01 < 0x20)) {
            require(0x01 <= 0x1f, CustomError_b3512b0c());
            uint256 var_a = var_a + 0x20;
            return abi.encodePacked(0x0f00000000000000000000000000000000000000000000000000000000000000, 0xe0, var_a + 0xe0 + (var_k + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) + 0x20 - var_a, block.chainid, address(this), 0, var_a + 0xe0 + (var_k + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) + 0x20 + (var_k + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) + 0x20 - var_a, var_k, var_k, var_k);
        }
    }
    
    /// @custom:selector    0xfded4a81
    /// @custom:signature   Unresolved_fded4a81(address arg0, uint256 arg1, uint256 arg2, uint256 arg3, bool arg4, uint256 arg5, uint64 arg6) public view returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["bool", "uint8", "bytes1", "int8"]
    /// @param              arg5 ["uint256", "bytes32", "int256"]
    /// @param              arg6 ["uint64", "bytes8", "int64"]
    function Unresolved_fded4a81(address arg0, uint256 arg1, uint256 arg2, uint256 arg3, bool arg4, uint256 arg5, uint64 arg6) public view returns (uint256) {
        require(0x20 >= 0x20);
        require(true);
        require(0x20 >= 0x20);
        require(arg4 == uint8(arg4));
        require(0x20 >= 0x20);
        require(true);
        uint256 var_j = 0x0120 + var_j;
        if (0xbf7fe109f674ab1341d69e67a262e50ce87eb7c1 != address(this)) {
            if (0xbf7fe109f674ab1341d69e67a262e50ce87eb7c1 != address(this)) {
                uint256 var_j = 0xc0 + var_j;
            }
        } else {
            if (block.chainid != 0x01) {
                uint256 var_j = 0xc0 + var_j;
            }
        }
        return keccak256(memory[var_j:var_j + 0x42]);
    }
}
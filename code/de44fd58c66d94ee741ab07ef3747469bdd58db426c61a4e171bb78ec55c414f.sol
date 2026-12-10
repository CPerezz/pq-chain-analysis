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
/// @custom:address   0x95fdea9f2343814ae5dd4bd71557dc0f91cccd1c
/// @custom:block     26590000
/// @custom:github    You can find the open-source decompiler here:
///                       https://heimdall.rs

contract DecompiledContract {
    uint256 public constant CCTP_TOKEN_MINTER = 1447071536707305370813162704693120712889815388162;
    uint256 public constant ORDER_REGISTRY = 49295930446717841988727558384829534328081923718;
    uint256 public constant QUOTE_SIGNER = 371569185349148111370739520940262776952621290750;
    uint256 public constant PREFUNDED_ADAPTER = 692521569440363055999046042357659800748470323860;
    uint256 public constant QUOTE_DOMAIN_SEPARATOR = 68204148345031785791752572175398227733923144684186134485701473496288936708206;
    
    error ZeroExclusiveExecutor();
    
    /// @custom:selector    0x0ca30308
    /// @custom:signature   Unresolved_0ca30308(uint256 arg0, uint256 arg1, uint256 arg2) public pure returns (bytes memory)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    function Unresolved_0ca30308(uint256 arg0, uint256 arg1, uint256 arg2) public pure returns (bytes memory) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x60);
        var_d = 0x60;
        require((0x0100 > 0xffffffffffffffff) | (0x0100 < 0x80));
        return abi.encodePacked(0x20, var_d);
    }
    
    /// @custom:selector    0x9e732873
    /// @custom:signature   Unresolved_9e732873(uint256 arg0, uint64 arg1) public pure
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint64", "bytes8", "int64"]
    function Unresolved_9e732873(uint256 arg0, uint64 arg1) public pure {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x60);
        require(arg0 > 0xffffffffffffffff);
        require(((msg.data.length - arg0) + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc) < 0x0140);
        require((0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffdc + msg.data.length) < 0x40);
        require(msg.data[arg0 + 0x24] - (uint64(msg.data[arg0 + 0x24])));
    }
    
    /// @custom:selector    0xedf3409b
    /// @custom:signature   Unresolved_edf3409b(uint256 arg0, address arg1, uint256 arg2) public pure
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg5 ["uint256", "bytes32", "int256"]
    function Unresolved_edf3409b(uint256 arg0, address arg1, uint256 arg2) public pure {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x80);
        require(arg0 > 0xffffffffffffffff);
        require(((msg.data.length - arg0) + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc) < 0xe0, CustomError_9f03a026());
        require((0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffdc + msg.data.length) < 0x60, CustomError_9f03a026());
        require(0x95fdea9f2343814ae5dd4bd71557dc0f91cccd1c == address(this), CustomError_9f03a026());
        require(msg.data[arg0 + 0x64] - (address(msg.data[arg0 + 0x64])));
        require(!address(msg.data[arg0 + 0x64]));
        require(arg0 + (msg.data[arg0 + 0xa4]) > 0xffffffffffffffff);
        require(0x60 > (arg0 + (msg.data[arg0 + 0xa4])), CustomError_074c5120());
    }
}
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
/// @custom:address   0xf277f3412aec614b2972f90e83bfbbceb9eaf0cc
/// @custom:block     26590000
/// @custom:github    You can find the open-source decompiler here:
///                       https://heimdall.rs

contract DecompiledContract {
    uint256 public constant DEPOSITORY = 438523092368751169615231821000759563503007218737;
    uint256 public constant ORDER_REGISTRY = 1155751542999154784121780241555305471898731106962;
    uint256 public constant QUOTE_SIGNER = 1410425392916258954824992095144275378304893311983;
    uint256 public constant NATIVE_VERIFIER = 40897009282607343820836059000538588109443864567;
    
    error ZeroExclusiveExecutor();
    
    /// @custom:selector    0x75862c79
    /// @custom:signature   originChainSlug() public view returns (bytes memory)
    function originChainSlug() public view returns (bytes memory) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        require(block.chainid == 0x01, CustomError_9637fa93());
        require(block.chainid == 0x0a, CustomError_9637fa93());
        require(((var_a + 0x40) > 0xffffffffffffffff) | ((var_a + 0x40) < var_a), CustomError_9637fa93());
        uint256 var_a = var_a + 0x40;
        return abi.encodePacked(0x20, var_a.length);
        require(block.chainid == 0x19, CustomError_9637fa93());
        require(((var_a + 0x40) > 0xffffffffffffffff) | ((var_a + 0x40) < var_a), CustomError_9637fa93());
        var_a = var_a + 0x40;
        return abi.encodePacked(0x20, var_a.length);
        require(block.chainid == 0x38, CustomError_9637fa93());
        require(((var_a + 0x40) > 0xffffffffffffffff) | ((var_a + 0x40) < var_a), CustomError_9637fa93());
        var_a = var_a + 0x40;
        return abi.encodePacked(0x20, var_a.length);
        require(block.chainid == 0x64, CustomError_9637fa93());
        require(((var_a + 0x40) > 0xffffffffffffffff) | ((var_a + 0x40) < var_a), CustomError_9637fa93());
        var_a = var_a + 0x40;
        return abi.encodePacked(0x20, var_a.length);
        require(block.chainid == 0x82, CustomError_9637fa93());
        require(block.chainid == 0x89, CustomError_9637fa93());
        require(block.chainid == 0x8f, CustomError_9637fa93());
        require(block.chainid == 0x92, CustomError_9637fa93());
        require(block.chainid == 0xa9, CustomError_9637fa93());
        require(block.chainid == 0xc4, CustomError_9637fa93());
        require(block.chainid == 0x0120, CustomError_9637fa93());
        require(block.chainid == 0x0144, CustomError_9637fa93());
        require(block.chainid == 0x0168, CustomError_9637fa93());
        require(block.chainid == 0x01e0, CustomError_9637fa93());
        require(block.chainid == 0x02eb, CustomError_9637fa93());
        require(block.chainid == 0x03dc, CustomError_9637fa93());
        require(block.chainid == 0x03e7, CustomError_9637fa93());
        require(block.chainid == 0x0440, CustomError_9637fa93());
        require(block.chainid == 0x046f, CustomError_9637fa93());
        require(block.chainid == 0x074c, CustomError_9637fa93());
        require(block.chainid == 0x07e4, CustomError_9637fa93());
        require(block.chainid == 0x0ab5, CustomError_9637fa93());
        require(block.chainid == 0x0b02, CustomError_9637fa93());
        require(block.chainid == 0x1079, CustomError_9637fa93());
        require(block.chainid == 0x10e6, CustomError_9637fa93());
        require(block.chainid == 0x1237, CustomError_9637fa93());
        require(block.chainid == 0x1388, CustomError_9637fa93());
        require(block.chainid == 0x13a7, CustomError_9637fa93());
        require(block.chainid == 0x13b2, CustomError_9637fa93());
        require(block.chainid == 0x14d2, CustomError_9637fa93());
        require(block.chainid == 0x2105, CustomError_9637fa93());
        require(block.chainid == 0x2611, CustomError_9637fa93());
        require(block.chainid == 0x8173, CustomError_9637fa93());
        require(block.chainid == 0x868b, CustomError_9637fa93());
        require(block.chainid == 0xa422, CustomError_9637fa93());
        require(block.chainid == 0xa4b1, CustomError_9637fa93());
        require(block.chainid == 0xa4ec, CustomError_9637fa93());
        require(block.chainid == 0xa86a, CustomError_9637fa93());
        require(block.chainid == 0xbf04, CustomError_9637fa93());
        require(block.chainid == 0xdef1, CustomError_9637fa93());
        require(block.chainid == 0xe708, CustomError_9637fa93());
        require(block.chainid == 0xed88, CustomError_9637fa93());
        require(block.chainid == 0x0138de, CustomError_9637fa93());
        require(block.chainid == 0x013e31, CustomError_9637fa93());
        require(block.chainid == 0x017cc5, CustomError_9637fa93());
        require(block.chainid == 0x018232, CustomError_9637fa93());
        require(block.chainid == 0x082750, CustomError_9637fa93());
        require(block.chainid == 0x0a7679, CustomError_9637fa93());
        require(block.chainid == 0x0b67d2, CustomError_9637fa93());
        require(block.chainid == 0x4d454e, CustomError_9637fa93());
        require(block.chainid == 0x76adf1, CustomError_9637fa93());
    }
    
    /// @custom:selector    0x7bf35f51
    /// @custom:signature   Unresolved_7bf35f51(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3) public pure
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    /// @param              arg5 ["uint256", "bytes32", "int256"]
    function Unresolved_7bf35f51(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3) public pure {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x40);
        require(arg0 > 0xffffffffffffffff);
        require(((msg.data.length - arg0) + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc) < 0xe0);
        require(arg1 > 0xffffffffffffffff);
        require(!(arg1 + 0x23) < msg.data.length);
        require(arg1 > 0xffffffffffffffff);
        require(((arg1 + (arg1)) + 0x24) > msg.data.length);
        require(arg0 + (msg.data[arg0 + 0x84]) > 0xffffffffffffffff);
        require(arg0 + (msg.data[arg0 + 0x84]) - 0x01);
        require(arg0 + (msg.data[arg0 + 0xa4]) + (arg0 + (msg.data[arg0 + 0xa4]) + 0x20) > 0xffffffffffffffff);
        require(arg0 + (msg.data[arg0 + 0xa4]) + (arg0 + (msg.data[arg0 + 0xa4]) + 0x20) - 0x01, CustomError_4cee46cf());
    }
    
    /// @custom:selector    0xa15b2fd1
    /// @custom:signature   Unresolved_a15b2fd1(uint256 arg0) public pure
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_a15b2fd1(uint256 arg0) public pure {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20);
        require(arg0 > 0xffffffffffffffff);
        require(((msg.data.length - arg0) + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc) < 0xc0);
        require(arg0 + (arg0) > 0xffffffffffffffff);
    }
    
    /// @custom:selector    0xedf3409b
    /// @custom:signature   Unresolved_edf3409b(uint256 arg0, uint256 arg1, address arg2, uint256 arg3, uint256 arg4) public pure
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg5 ["uint256", "bytes32", "int256"]
    /// @param              arg6 ["uint256", "bytes32", "int256"]
    function Unresolved_edf3409b(uint256 arg0, uint256 arg1, address arg2, uint256 arg3, uint256 arg4) public pure {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x80);
        require(arg0 > 0xffffffffffffffff);
        require(((msg.data.length - arg0) + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc) < 0xe0, CustomError_9f03a026());
        require((0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffdc + msg.data.length) < 0x60, CustomError_9f03a026());
        require(0xf277f3412aec614b2972f90e83bfbbceb9eaf0cc == address(this), CustomError_9f03a026());
        require(msg.data[arg0 + 0x64] - (address(msg.data[arg0 + 0x64])));
        require(!address(msg.data[arg0 + 0x64]));
        require(arg0 + (msg.data[arg0 + 0xa4]) > 0xffffffffffffffff);
        require(arg0 + (msg.data[arg0 + 0xa4]) < 0x20, CustomError_074c5120());
        require((0x20 + (arg0 + (msg.data[arg0 + 0xa4]))) > (arg0 + (msg.data[arg0 + 0xa4])), CustomError_074c5120());
        require(0xc0 > (arg0 + (msg.data[arg0 + 0xa4]) - (0x20 + (arg0 + (msg.data[arg0 + 0xa4])))), CustomError_074c5120());
        require(0 < 0x80, CustomError_074c5120());
        require((0x20 + (arg0 + (msg.data[arg0 + 0xa4]))) > ((0x20 + (arg0 + (msg.data[arg0 + 0xa4]))) + 0xa0), CustomError_074c5120());
        require(!(((0x20 + (arg0 + (msg.data[arg0 + 0xa4]))) + 0xa0) > (arg0 + (msg.data[arg0 + 0xa4]))), CustomError_074c5120());
        require(0x20 > (arg0 + (msg.data[arg0 + 0xa4]) - ((0x20 + (arg0 + (msg.data[arg0 + 0xa4]))) + 0xa0)), CustomError_074c5120());
        require((0x20 + (arg0 + (msg.data[arg0 + 0xa4]))) + ((0x20 + (arg0 + (msg.data[arg0 + 0xa4]))) + 0xa0) >> 0x20, CustomError_074c5120());
        require((0x20 + (arg0 + (msg.data[arg0 + 0xa4]))) > ((0x20 + (arg0 + (msg.data[arg0 + 0xa4]))) + 0x80), CustomError_074c5120());
        require(((0x20 + (arg0 + (msg.data[arg0 + 0xa4]))) + 0xa0) > (arg0 + (msg.data[arg0 + 0xa4])), CustomError_074c5120());
        require((0x20 + (arg0 + (msg.data[arg0 + 0xa4]))) > ((0x20 + (arg0 + (msg.data[arg0 + 0xa4]))) + 0), CustomError_074c5120());
        require(!(((0x20 + (arg0 + (msg.data[arg0 + 0xa4]))) + 0) > (arg0 + (msg.data[arg0 + 0xa4]))), CustomError_074c5120());
        require(((0x20 + (arg0 + (msg.data[arg0 + 0xa4]))) + 0) > (arg0 + (msg.data[arg0 + 0xa4])), CustomError_074c5120());
        require(arg0 + (msg.data[arg0 + 0xa4]) - (0x20 + (arg0 + (msg.data[arg0 + 0xa4]))) > (arg0 + (msg.data[arg0 + 0xa4])), CustomError_074c5120());
        require((0x20 + (arg0 + (msg.data[arg0 + 0xa4]))) + ((0x20 + (arg0 + (msg.data[arg0 + 0xa4]))) + 0) > (arg0 + (msg.data[arg0 + 0xa4]) - (0x20 + (arg0 + (msg.data[arg0 + 0xa4])))), CustomError_074c5120());
        require(0x20 > (arg0 + (msg.data[arg0 + 0xa4]) - ((0x20 + (arg0 + (msg.data[arg0 + 0xa4]))) + 0)), CustomError_074c5120());
    }
}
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
    uint256 public constant RATIO_BASE = 10000;
    uint256 public constant receiverA = 3344570891148217490070313071934537570328761208;
    uint256 public constant receiverB = 450362929716084926479185013718171068188664638428;
    uint256 public constant unresolved_b3f00674 = 1299121197967550279347313583456779453782347431171;
    
    address public unresolved_238ac933; // storage slot: 0x00
    bytes32 store_b; // storage slot: 0x02
    bytes32 store_c; // storage slot: 0x03
    address public contractAdmin; // storage slot: 0x04
    
    mapping(address => bytes32) storage_map_e; // storage slot: 0x01
    
    
    /// @custom:selector    0x9126a075
    /// @custom:signature   token1Ratio() public view returns (uint256)
    function token1Ratio() public view returns (uint256) {
        return store_b;
    }
    
    /// @custom:selector    0x79ee421d
    /// @custom:signature   token2Ratio() public view returns (uint256)
    function token2Ratio() public view returns (uint256) {
        return store_c;
    }
    
    /// @custom:selector    0x258ae582
    /// @custom:signature   Unresolved_258ae582(uint256 arg0, uint256 arg1) public payable returns (bool)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_258ae582(uint256 arg0, uint256 arg1) public payable returns (bool) {
        require(0x04 + (msg.data.length - 0x04) - 0x04 >= 0x40);
        require(arg1 <= 0xffffffffffffffff);
        require(0x04 + arg1 + 0x1f < 0x04 + (msg.data.length - 0x04));
        if (msg.data[0x04 + arg1] <= 0xffffffffffffffff && !(var_a + ((msg.data[0x04 + arg1] + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) + 0x20 + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) > 0xffffffffffffffff | var_a + ((msg.data[0x04 + arg1] + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) + 0x20 + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < var_a)) {
            uint256 var_a = var_a + ((msg.data[0x04 + arg1] + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) + 0x20 + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
            require(0x04 + arg1 + 0x20 + msg.data[0x04 + arg1] <= 0x04 + (msg.data.length - 0x04));
            uint256 var_c = msg.data[0x04 + arg1 + 0x20:0x04 + arg1 + 0x20 + msg.data[0x04 + arg1]];
            require(var_g == 0x41, "invalid signature length");
            uint256 var_a = 0x20 + var_a;
            address var_o = ecrecover(keccak256(memory[0x20 + var_a:0x20 + var_a + var_g]), uint8(var_k), var_c, var_n);
            require(memory[0x20]);
            return address(var_o) == unresolved_238ac933;
        }
    }
    
    /// @custom:selector    0x7ade1d5e
    /// @custom:signature   Unresolved_7ade1d5e(address arg0, uint256 arg1, uint256 arg2, uint256 arg3) public pure
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    function Unresolved_7ade1d5e(address arg0, uint256 arg1, uint256 arg2, uint256 arg3) public pure {
        if (0x04 + (msg.data.length - 0x04) - 0x04 >= 0x80) {
            require(arg2 <= 0xffffffffffffffff);
            require(0x04 + arg2 + 0x1f < 0x04 + (msg.data.length - 0x04));
            require(msg.data[0x04 + arg2] <= 0xffffffffffffffff);
            require(0x04 + arg2 + 0x20 + msg.data[0x04 + arg2] <= 0x04 + (msg.data.length - 0x04));
            require(arg3 <= 0xffffffffffffffff);
        }
        revert();
    }
    
    /// @custom:selector    0x7ecebe00
    /// @custom:signature   Unresolved_7ecebe00(address arg0) public view returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_7ecebe00(address arg0) public view returns (uint256) {
        require(0x04 + (msg.data.length - 0x04) - 0x04 >= 0x20);
        require(true);
        return storage_map_e[arg0];
    }
    
    /// @custom:selector    0x8dff17c5
    /// @custom:signature   Unresolved_8dff17c5(address arg0, uint256 arg1) public pure
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_8dff17c5(address arg0, uint256 arg1) public pure {
        revert();
    }
    
    /// @custom:selector    0x97aba7f9
    /// @custom:signature   Unresolved_97aba7f9(uint256 arg0, uint256 arg1) public payable returns (address)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_97aba7f9(uint256 arg0, uint256 arg1) public payable returns (address) {
        require(0x04 + (msg.data.length - 0x04) - 0x04 >= 0x40);
        require(arg1 <= 0xffffffffffffffff);
        require(0x04 + arg1 + 0x1f < 0x04 + (msg.data.length - 0x04));
        if (msg.data[0x04 + arg1] <= 0xffffffffffffffff && !(var_a + ((msg.data[0x04 + arg1] + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) + 0x20 + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) > 0xffffffffffffffff | var_a + ((msg.data[0x04 + arg1] + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) + 0x20 + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < var_a)) {
            require(0x04 + arg1 + 0x20 + msg.data[0x04 + arg1] <= 0x04 + (msg.data.length - 0x04));
            uint256 var_c = msg.data[0x04 + arg1 + 0x20:0x04 + arg1 + 0x20 + msg.data[0x04 + arg1]];
            require(var_e == 0x41, "invalid signature length");
            uint256 var_a = 0x20 + var_a;
            address var_l = ecrecover(arg0, uint8(var_h), var_c, var_k);
            require(memory[0x20]);
            return address(var_l);
        }
    }
    
    /// @custom:selector    0xa7bb5803
    /// @custom:signature   Unresolved_a7bb5803(uint256 arg0) public pure returns (bytes memory)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_a7bb5803(uint256 arg0) public pure returns (bytes memory) {
        require(0x04 + (msg.data.length - 0x04) - 0x04 >= 0x20);
        require(arg0 <= 0xffffffffffffffff);
        require(0x04 + arg0 + 0x1f < 0x04 + (msg.data.length - 0x04));
        if (msg.data[0x04 + arg0] <= 0xffffffffffffffff && !(var_a + ((msg.data[0x04 + arg0] + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) + 0x20 + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) > 0xffffffffffffffff | var_a + ((msg.data[0x04 + arg0] + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) + 0x20 + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < var_a)) {
            uint256 var_a = var_a + ((msg.data[0x04 + arg0] + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) + 0x20 + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
            require(0x04 + arg0 + 0x20 + msg.data[0x04 + arg0] <= 0x04 + (msg.data.length - 0x04));
            uint256 var_c = msg.data[0x04 + arg0 + 0x20:0x04 + arg0 + 0x20 + msg.data[0x04 + arg0]];
            require(var_e == 0x41, "invalid signature length");
            return abi.encodePacked(var_c, var_g, uint8(var_i));
        }
    }
    
    /// @custom:selector    0xef62bd6e
    /// @custom:signature   Unresolved_ef62bd6e(address arg0) public pure
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_ef62bd6e(address arg0) public pure {
        require(0x04 + (msg.data.length - 0x04) - 0x04 >= 0xe0);
        require(true);
    }
}
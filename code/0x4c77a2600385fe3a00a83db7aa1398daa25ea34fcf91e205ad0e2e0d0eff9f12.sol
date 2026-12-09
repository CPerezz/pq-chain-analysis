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
    uint256 public constant CALL_TYPEHASH = 41865831605811605484065649637897719420548801697199093971860379866989859266099;
    uint256 public constant PROPOSER_MULTICALL = 895156027917620341872145164378420018032426070676;
    uint256 public constant unresolved_117803e3 = 119210512287620784053976515604060684045426593705;
    uint256 public constant unresolved_8baee2ff = 527988038192232753729240569054333975675339093445;
    
    bytes32[] store_a; // storage slot: 0x38e43173794a5e57898b1f24f7c0ceda9a2f1736991fcd9a74d57704490bbb00
    
    error CustomError_00000000();
    
    /// @custom:selector    0x01e33667
    /// @custom:signature   Unresolved_01e33667(address arg0) public pure
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_01e33667(address arg0) public pure {
        require(true);
    }
    
    /// @custom:selector    0x20a35daa
    /// @custom:signature   Unresolved_20a35daa(uint256 arg0, uint256 arg1) public returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_20a35daa(uint256 arg0, uint256 arg1) public returns (uint256) {
        require(arg1 <= 0xffffffffffffffff);
        if (msg.data[0x04 + arg1] <= 0xffffffffffffffff && !(var_a + (0x3f + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & msg.data[0x04 + arg1] + 0x1f) & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < var_a | var_a + (0x3f + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & msg.data[0x04 + arg1] + 0x1f) & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) > 0xffffffffffffffff)) {
            require(msg.data.length >= 0x20 + (msg.data[0x04 + arg1] + (0x04 + arg1)));
            uint256 var_c = msg.data[0x04 + arg1 + 0x20:0x04 + arg1 + 0x20 + msg.data[0x04 + arg1]];
            if (var_e <= 0x7fffffffffffffffffffffffffffffff5d576e7357a4501ddfe92f46681b20a0) {
                require(memory[0x20]);
            } else {
                if (0x03 <= 0x03) {
                    require(0x03 == 0, CustomError_37e8456b());
                    return 0;
                }
            }
        }
    }
    
    /// @custom:selector    0x3055f0ac
    /// @custom:signature   Unresolved_3055f0ac(uint256 arg0, uint256 arg1) public view returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_3055f0ac(uint256 arg0, uint256 arg1) public view returns (uint256) {
        require(arg0 <= 0xffffffffffffffff);
        if (msg.data[0x04 + arg0] <= 0xffffffffffffffff && !(var_a + (0x3f + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & msg.data[0x04 + arg0] + 0x1f) & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < var_a | var_a + (0x3f + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & msg.data[0x04 + arg0] + 0x1f) & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) > 0xffffffffffffffff)) {
            uint256 var_a = var_a + (0x3f + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & msg.data[0x04 + arg0] + 0x1f) & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
            require(msg.data.length >= 0x20 + (msg.data[0x04 + arg0] + (0x04 + arg0)));
            uint256 var_a = 0x60 + (0x20 + var_a);
            if (0x44064ce49bf4b297e9524e293d27a138b66003af != address(this)) {
                if (0x44064ce49bf4b297e9524e293d27a138b66003af != address(this)) {
                    uint256 var_a = 0xc0 + var_a;
                }
            } else {
                if (block.chainid != 0x01) {
                    uint256 var_a = 0xc0 + var_a;
                }
            }
            return keccak256(memory[var_a:var_a + 0x42]);
        }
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
    
    /// @custom:selector    0xab98c5f8
    /// @custom:signature   Unresolved_ab98c5f8(address arg0, uint256 arg1, uint256 arg2, uint256 arg3) public returns (bool)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    function Unresolved_ab98c5f8(address arg0, uint256 arg1, uint256 arg2, uint256 arg3) public returns (bool) {
        require(true);
        require(arg1 <= 0xffffffffffffffff);
        require(msg.data.length > 0x04 + arg1 + 0x1f);
        require(msg.data[0x04 + arg1] <= 0xffffffffffffffff);
        require(0x9ccc2f3ecde026230e11a5c8799ac7524f2bb294 == msg.sender, CustomError_82b42900());
        uint256 var_a = 0x20 + (var_a + 0x20 * ((msg.data[0x20 + (0x04 + arg1) + msg.data[0x20 + (0x04 + arg1) + 0x20]] + 0x1f) / 0x20));
        uint256 var_c = msg.data[0x20 + (0x20 + (0x04 + arg1) + msg.data[0x20 + (0x04 + arg1) + 0x20]):0x20 + (0x20 + (0x04 + arg1) + msg.data[0x20 + (0x04 + arg1) + 0x20]) + msg.data[0x20 + (0x04 + arg1) + msg.data[0x20 + (0x04 + arg1) + 0x20]]];
        uint256 var_a = 0x60 + (0x20 + var_a);
        if (0x44064ce49bf4b297e9524e293d27a138b66003af == address(this)) {
            uint256 var_a = 0xc0 + var_a;
            if (var_t <= 0x7fffffffffffffffffffffffffffffff5d576e7357a4501ddfe92f46681b20a0) {
                uint256 var_a = var_a + 0x20;
                require(memory[0x20]);
            } else {
                if (0x03 <= 0x03) {
                    require(0x03 == 0, CustomError_37e8456b());
                    require(0 == address(this), CustomError_37e8456b());
                    payable(address(0x5c7bcd6e7de5423a257d81b442095a1a6ced35c5)).transfer(0);
                    require(success, CustomError_93cfa3ee());
                    return true;
                }
            }
        }
    }
    
    /// @custom:selector    0x813f3f44
    /// @custom:signature   withdrawGas(address arg0, uint256 arg1) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function withdrawGas(address arg0, uint256 arg1) public {
        require(true);
        require(0x14e1959161bf23a8ce548d91ab01e7dcfeff8fa9 == msg.sender, CustomError_82b42900());
        require(arg0, CustomError_d92e233d());
        payable(address(arg0)).transfer(arg1);
        require(success, CustomError_93cfa3ee());
    }
}
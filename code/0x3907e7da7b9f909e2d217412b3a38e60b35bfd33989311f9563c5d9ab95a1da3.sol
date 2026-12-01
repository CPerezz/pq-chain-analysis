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
    address public destination; // storage slot: 0x00
    bytes32 store_e; // storage slot: 0x00
    address public accountKey; // storage slot: 0x01
    address public backupKey; // storage slot: 0x02
    
    mapping(address => bytes32) storage_map_f; // storage slot: 0x03
    mapping(uint248 => bytes32) storage_map_d; // storage slot: 0x04
    mapping(uint256 => bytes32) storage_map_g; // storage slot: 0x05
    
    event DestinationChanged(address);
    event Event_a252ab3a();
    
    /// @custom:selector    0xea23c389
    /// @custom:signature   isUsedNonce(uint256 arg0) public view returns (bool)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function isUsedNonce(uint256 arg0) public view returns (bool) {
        return (0x01 << uint8(var_h) & storage_map_d[uint248(var_e)]) == 0x01 << uint8(var_h);
    }
    
    /// @custom:selector    0x0a0a05e6
    /// @custom:signature   setDestination(address arg0) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function setDestination(address arg0) public {
        require(true);
        require(address(this) == msg.sender, "!wallet");
        store_e = arg0 | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_e;
        emit DestinationChanged(arg0);
    }
    
    /// @custom:selector    0xe9bb84c2
    /// @custom:signature   transferEth(address arg0, uint256 arg1) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function transferEth(address arg0, uint256 arg1) public {
        require(true);
        require(address(this) == msg.sender, "!wallet");
        uint256 var_a = var_a + 0x60;
        if (address(var_e)) {
            payable(address(address(var_e))).transfer(0);
        } else {
            payable(address(address(var_p))).transfer(var_q);
        }
        require(success, "!_transfer");
    }
    
    /// @custom:selector    0x01ffc9a7
    /// @custom:signature   Unresolved_01ffc9a7(uint32 arg0) public pure returns (bool)
    /// @param              arg0 ["uint32", "bytes4", "int32"]
    function Unresolved_01ffc9a7(uint32 arg0) public pure returns (bool) {
        require(arg0 == (arg0 & 0xffffffff00000000000000000000000000000000000000000000000000000000));
        if (0x150b7a0200000000000000000000000000000000000000000000000000000000 == (arg0 & 0xffffffff00000000000000000000000000000000000000000000000000000000)) {
            return 0x150b7a0200000000000000000000000000000000000000000000000000000000 == (arg0 & 0xffffffff00000000000000000000000000000000000000000000000000000000);
        } else {
            return (arg0 & 0xffffffff00000000000000000000000000000000000000000000000000000000) == 0x01ffc9a700000000000000000000000000000000000000000000000000000000;
        }
    }
    
    /// @custom:selector    0x02906b27
    /// @custom:signature   Unresolved_02906b27(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3, uint256 arg4) public view
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    function Unresolved_02906b27(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3, uint256 arg4) public view {
        require(arg1 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg1] <= 0xffffffffffffffff);
        require(arg2 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg2] <= 0xffffffffffffffff);
        if (storage_map_f[msg.sender].field_0) {
            require(storage_map_f[msg.sender].field_0, "!key");
            require(storage_map_f[msg.sender].field_0, "!key");
            uint256 var_c = 0x40 + var_c;
            require((0x01 << uint8(var_g) & storage_map_d[uint248(var_f)]) != 0x01 << uint8(var_g), "used");
            if (msg.data[0x04 + arg2] <= 0xffffffffffffffff && !(var_c + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x20 + (msg.data[0x04 + arg2] << 0x05) + 0x1f) < var_c | var_c + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x20 + (msg.data[0x04 + arg2] << 0x05) + 0x1f) > 0xffffffffffffffff)) {
                uint256 var_c = var_c + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x20 + (msg.data[0x04 + arg2] << 0x05) + 0x1f);
                if (0 >= msg.data[0x04 + arg2]) {
                    if (0 < var_f) {
                        uint256 var_c = 0x54 + (var_r + (0x20 + var_c + var_s));
                    }
                } else {
                    if (!(var_c + 0x80 < var_c | var_c + 0x80 > 0xffffffffffffffff)) {
                        uint256 var_c = var_c + 0x80;
                        require(msg.data[0x04 + arg2 + 0x20 + msg.data[0x04 + arg2 + 0x20]] == address(msg.data[0x04 + arg2 + 0x20 + msg.data[0x04 + arg2 + 0x20]]));
                        require(msg.data[0x04 + arg2 + 0x20 + msg.data[0x04 + arg2 + 0x20] + 0x60] <= 0xffffffffffffffff);
                    }
                }
            }
        }
    }
    
    /// @custom:selector    0x150b7a02
    /// @custom:signature   Unresolved_150b7a02(address arg0) public pure
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_150b7a02(address arg0) public pure {
        require(true);
    }
    
    /// @custom:selector    0x19ef14c1
    /// @custom:signature   Unresolved_19ef14c1(uint256 arg0, uint256 arg1) public view
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    function Unresolved_19ef14c1(uint256 arg0, uint256 arg1) public view {
        require(arg0 <= 0xffffffffffffffff);
        require(address(this) == msg.sender, "!wallet");
        require(msg.data[0x04 + arg0 + 0x40] < msg.data.length - (0x04 + arg0) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe1);
        require(msg.data[0x04 + arg0 + msg.data[0x04 + arg0 + 0x40]] <= 0xffffffffffffffff);
        require(0x20 + (0x04 + arg0 + msg.data[0x04 + arg0 + 0x40]) <= msg.data.length - (msg.data[0x04 + arg0 + msg.data[0x04 + arg0 + 0x40]] << 0x05));
        if (msg.data[0x04 + arg0 + msg.data[0x04 + arg0 + 0x40]] > 0x01 && !(var_c + 0xa0 < var_c | var_c + 0xa0 > 0xffffffffffffffff)) {
            require(msg.data[0x04 + arg0] == address(msg.data[0x04 + arg0]));
        }
    }
    
    /// @custom:selector    0x1ea3a52d
    /// @custom:signature   Unresolved_1ea3a52d(uint256 arg0, address arg1) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_1ea3a52d(uint256 arg0, address arg1) public {
        require(true);
        require(storage_map_f[msg.sender].field_0, "!henesis");
        require(!storage_map_g[arg0].field_0, "exist");
        storage_map_g[arg0] = arg1 | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & storage_map_g[arg0];
    }
    
    /// @custom:selector    0x22c5c901
    /// @custom:signature   Unresolved_22c5c901(uint256 arg0, address arg1) public view
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_22c5c901(uint256 arg0, address arg1) public view {
        require(arg0 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg0] <= 0xffffffffffffffff);
        require(address(this) == msg.sender, "!wallet");
        if (0 < msg.data[0x04 + arg0] && 0 < msg.data[0x04 + arg0]) {
            require(0x04 + arg0 + 0x20 + (msg.data.length - (0x04 + arg0 + 0x20)) - (0x04 + arg0 + 0x20) >= 0x60);
            require(0x04 + arg0 + 0x20 + (msg.data.length - (0x04 + arg0 + 0x20)) - (0x04 + arg0 + 0x20) >= 0x60);
            if (!(var_a + 0x60 < var_a | var_a + 0x60 > 0xffffffffffffffff)) {
                require(msg.data[0x04 + arg0 + 0x20] == address(msg.data[0x04 + arg0 + 0x20]));
            }
        }
    }
    
    /// @custom:selector    0x2950c058
    /// @custom:signature   Unresolved_2950c058(uint256 arg0, address arg1) public view
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_2950c058(uint256 arg0, address arg1) public view {
        require(arg0 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg0] <= 0xffffffffffffffff);
        require(address(this) == msg.sender, "!wallet");
        if (0 < msg.data[0x04 + arg0] && 0 < msg.data[0x04 + arg0]) {
            require(0x04 + arg0 + 0x20 + (msg.data.length - (0x04 + arg0 + 0x20)) - (0x04 + arg0 + 0x20) >= 0x60);
            require(0x04 + arg0 + 0x20 + (msg.data.length - (0x04 + arg0 + 0x20)) - (0x04 + arg0 + 0x20) >= 0x60);
            if (!(var_a + 0x60 < var_a | var_a + 0x60 > 0xffffffffffffffff)) {
                require(msg.data[0x04 + arg0 + 0x20] == address(msg.data[0x04 + arg0 + 0x20]));
            }
        }
    }
    
    /// @custom:selector    0x3641e083
    /// @custom:signature   Unresolved_3641e083(uint256 arg0, address arg1) public pure
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_3641e083(uint256 arg0, address arg1) public pure {
        require(true);
    }
    
    /// @custom:selector    0x4867ba15
    /// @custom:signature   Unresolved_4867ba15(uint256 arg0, address arg1) public pure
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_4867ba15(uint256 arg0, address arg1) public pure {
        require(arg0 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg0] <= 0xffffffffffffffff);
        require(true);
    }
    
    /// @custom:selector    0x51acecc4
    /// @custom:signature   Unresolved_51acecc4(uint256 arg0, address arg1, uint256 arg2, uint256 arg3) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    function Unresolved_51acecc4(uint256 arg0, address arg1, uint256 arg2, uint256 arg3) public {
        require(arg0 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg0] <= 0xffffffffffffffff);
        if (0 < msg.data[0x04 + arg0] && 0 < msg.data[0x04 + arg0]) {
            require(0x04 + arg0 + 0x20 + (msg.data.length - (0x04 + arg0 + 0x20)) - (0x04 + arg0 + 0x20) >= 0x60);
            if (!(var_a + 0x60 < var_a | var_a + 0x60 > 0xffffffffffffffff)) {
                uint256 var_a = var_a + 0x60;
                require(msg.data[0x04 + arg0 + 0x20] == address(msg.data[0x04 + arg0 + 0x20]));
                uint256 var_a = var_a + 0x75;
                address var_s = address(keccak256(memory[0x20 + var_a:0x20 + var_a + var_t])).code[0:0x2d];
                if (var_t == var_s & var_u == var_v) {
                    uint256 var_a = 0x40 + var_a;
                    uint256 var_a = 0x64 + var_a;
                    payable(address(address(var_ab))).transfer(0);
                } else {
                    assembly { addr := create2(0, var_a, 0x37, var_n) }
                    require(address(245).code.length);
                }
            }
        }
    }
    
    /// @custom:selector    0x6e1021ea
    /// @custom:signature   Unresolved_6e1021ea(uint256 arg0) public view returns (address)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_6e1021ea(uint256 arg0) public view returns (address) {
        return storage_map_g[arg0].field_0.field_0;
    }
    
    /// @custom:selector    0x72494bd6
    /// @custom:signature   Unresolved_72494bd6(address arg0) public pure
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_72494bd6(address arg0) public pure {
        require(true);
    }
    
    /// @custom:selector    0x760b85a7
    /// @custom:signature   Unresolved_760b85a7(uint256 arg0, address arg1) public view
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_760b85a7(uint256 arg0, address arg1) public view {
        require(arg0 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg0] <= 0xffffffffffffffff);
        if (0 < msg.data[0x04 + arg0] && 0 < msg.data[0x04 + arg0]) {
            require(0x20 + (0x04 + arg0) + (msg.data.length - (0x20 + (0x04 + arg0))) - (0x20 + (0x04 + arg0)) >= 0x40);
            if (!(var_a + 0x40 < var_a | var_a + 0x40 > 0xffffffffffffffff)) {
                require(msg.data[0x20 + (0x04 + arg0)] == address(msg.data[0x20 + (0x04 + arg0)]));
            }
        }
    }
    
    /// @custom:selector    0x7d58d56c
    /// @custom:signature   Unresolved_7d58d56c(uint256 arg0, uint256 arg1) public view returns (address)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_7d58d56c(uint256 arg0, uint256 arg1) public view returns (address) {
        uint256 var_j = var_j + 0x75;
        return address(keccak256(memory[0x20 + var_j:0x20 + var_j + var_l]));
    }
    
    /// @custom:selector    0x82dd5ec4
    /// @custom:signature   Unresolved_82dd5ec4(uint256 arg0, uint256 arg1, uint256 arg2, address arg3, uint256 arg4) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    function Unresolved_82dd5ec4(uint256 arg0, uint256 arg1, uint256 arg2, address arg3, uint256 arg4) public {
        require(arg0 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg0] <= 0xffffffffffffffff);
        if (0 < msg.data[0x04 + arg0] && 0 < msg.data[0x04 + arg0]) {
            uint256 var_j = var_j + 0x75;
            address var_n = address(keccak256(memory[0x20 + var_j:0x20 + var_j + var_o])).code[0:0x2d];
            if (var_o == var_n & var_p == var_q) {
                uint256 var_j = 0x60 + var_j;
                require(0x40 + (0x20 + (0x04 + arg0)) + 0x20 - (0x40 + (0x20 + (0x04 + arg0))) >= 0x20);
                require(msg.data[0x40 + (0x20 + (0x04 + arg0))] == address(msg.data[0x40 + (0x20 + (0x04 + arg0))]));
                uint256 var_j = 0x84 + var_j;
                payable(address(address(var_y))).transfer(0);
            } else {
                assembly { addr := create2(0, var_j, 0x37, msg.data[0x20 + (0x04 + arg0) + 0x20]) }
                require(address(245).code.length);
            }
        }
    }
    
    /// @custom:selector    0x8d5cfb8a
    /// @custom:signature   Unresolved_8d5cfb8a(address arg0) public view
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_8d5cfb8a(address arg0) public view {
        require(address(this) == msg.sender, "!wallet");
        require(0x04 + (msg.data.length - 0x04) - 0x04 >= 0x60);
        require(0x04 + (msg.data.length - 0x04) - 0x04 >= 0x60);
        if (!(var_a + 0x60 < var_a | var_a + 0x60 > 0xffffffffffffffff)) {
            require(true);
        }
    }
    
    /// @custom:selector    0x8f8f0ab0
    /// @custom:signature   Unresolved_8f8f0ab0(uint256 arg0, uint256 arg1, uint256 arg2) public view
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    function Unresolved_8f8f0ab0(uint256 arg0, uint256 arg1, uint256 arg2) public view {
        require(arg0 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg0] <= 0xffffffffffffffff);
        require(address(this) == msg.sender, "!wallet");
        if (0 < msg.data[0x04 + arg0] && 0 < msg.data[0x04 + arg0]) {
            require(msg.data[0x04 + arg0 + 0x20] < msg.data.length - (0x04 + arg0 + 0x20) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff61);
            require(msg.data[msg.data[0x04 + arg0 + 0x20] + (0x04 + arg0 + 0x20) + 0x40] < msg.data.length - (msg.data[0x04 + arg0 + 0x20] + (0x04 + arg0 + 0x20)) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe1);
            require(msg.data[msg.data[0x04 + arg0 + 0x20] + (0x04 + arg0 + 0x20) + msg.data[msg.data[0x04 + arg0 + 0x20] + (0x04 + arg0 + 0x20) + 0x40]] <= 0xffffffffffffffff);
            require(0x20 + (msg.data[0x04 + arg0 + 0x20] + (0x04 + arg0 + 0x20) + msg.data[msg.data[0x04 + arg0 + 0x20] + (0x04 + arg0 + 0x20) + 0x40]) <= msg.data.length - (msg.data[msg.data[0x04 + arg0 + 0x20] + (0x04 + arg0 + 0x20) + msg.data[msg.data[0x04 + arg0 + 0x20] + (0x04 + arg0 + 0x20) + 0x40]] << 0x05));
            if (msg.data[msg.data[0x04 + arg0 + 0x20] + (0x04 + arg0 + 0x20) + msg.data[msg.data[0x04 + arg0 + 0x20] + (0x04 + arg0 + 0x20) + 0x40]] <= 0x01) {
                if (0 < msg.data[0x04 + arg0]) {
                    require(msg.data[0x04 + arg0 + 0x20] < msg.data.length - (0x04 + arg0 + 0x20) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff61);
                    require(msg.data.length - (msg.data[0x04 + arg0 + 0x20] + (0x04 + arg0 + 0x20)) >= 0xa0);
                }
            } else {
                if (0 < msg.data[0x04 + arg0]) {
                    require(msg.data[0x04 + arg0 + 0x20] < msg.data.length - (0x04 + arg0 + 0x20) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff61);
                    require(msg.data.length - (msg.data[0x04 + arg0 + 0x20] + (0x04 + arg0 + 0x20)) >= 0xa0);
                    if (!(var_c + 0xa0 < var_c | var_c + 0xa0 > 0xffffffffffffffff)) {
                        require(msg.data[msg.data[0x04 + arg0 + 0x20] + (0x04 + arg0 + 0x20)] == address(msg.data[msg.data[0x04 + arg0 + 0x20] + (0x04 + arg0 + 0x20)]));
                    }
                }
            }
        }
    }
    
    /// @custom:selector    0xacf854fc
    /// @custom:signature   Unresolved_acf854fc(address arg0) public view returns (bool)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_acf854fc(address arg0) public view returns (bool) {
        require(true);
        return storage_map_f[arg0].field_0;
    }
    
    /// @custom:selector    0xb5b66963
    /// @custom:signature   Unresolved_b5b66963(uint256 arg0, uint256 arg1, uint256 arg2, address arg3, uint256 arg4, uint256 arg5) public view
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    /// @param              arg5 ["uint256", "bytes32", "int256"]
    function Unresolved_b5b66963(uint256 arg0, uint256 arg1, uint256 arg2, address arg3, uint256 arg4, uint256 arg5) public view {
        require(arg0 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg0] <= 0xffffffffffffffff);
        if (0 < msg.data[0x04 + arg0] && 0 < msg.data[0x04 + arg0]) {
            require(msg.data[0x04 + arg0 + 0x20] < msg.data.length - (0x04 + arg0 + 0x20) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff41);
            require(msg.data.length - (msg.data[0x04 + arg0 + 0x20] + (0x04 + arg0 + 0x20)) >= 0xc0);
            if (!(var_a + 0xc0 < var_a | var_a + 0xc0 > 0xffffffffffffffff)) {
                uint256 var_a = var_a + 0xc0;
                require(msg.data[msg.data[0x04 + arg0 + 0x20] + (0x04 + arg0 + 0x20) + 0x40] == address(msg.data[msg.data[0x04 + arg0 + 0x20] + (0x04 + arg0 + 0x20) + 0x40]));
                require(msg.data[msg.data[0x04 + arg0 + 0x20] + (0x04 + arg0 + 0x20) + 0x60] <= 0xffffffffffffffff);
                require(msg.data[0x04 + arg0 + 0x20] + (0x04 + arg0 + 0x20) + msg.data[msg.data[0x04 + arg0 + 0x20] + (0x04 + arg0 + 0x20) + 0x60] + 0x1f < msg.data.length);
                if (msg.data[msg.data[0x04 + arg0 + 0x20] + (0x04 + arg0 + 0x20) + msg.data[msg.data[0x04 + arg0 + 0x20] + (0x04 + arg0 + 0x20) + 0x60]] <= 0xffffffffffffffff && !(var_a + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x20 + (msg.data[msg.data[0x04 + arg0 + 0x20] + (0x04 + arg0 + 0x20) + msg.data[msg.data[0x04 + arg0 + 0x20] + (0x04 + arg0 + 0x20) + 0x60]] << 0x05) + 0x1f) < var_a | var_a + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x20 + (msg.data[msg.data[0x04 + arg0 + 0x20] + (0x04 + arg0 + 0x20) + msg.data[msg.data[0x04 + arg0 + 0x20] + (0x04 + arg0 + 0x20) + 0x60]] << 0x05) + 0x1f) > 0xffffffffffffffff)) {
                    uint256 var_a = var_a + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x20 + (msg.data[msg.data[0x04 + arg0 + 0x20] + (0x04 + arg0 + 0x20) + msg.data[msg.data[0x04 + arg0 + 0x20] + (0x04 + arg0 + 0x20) + 0x60]] << 0x05) + 0x1f);
                    require(msg.data[0x04 + arg0 + 0x20] + (0x04 + arg0 + 0x20) + msg.data[msg.data[0x04 + arg0 + 0x20] + (0x04 + arg0 + 0x20) + 0x60] + (msg.data[msg.data[0x04 + arg0 + 0x20] + (0x04 + arg0 + 0x20) + msg.data[msg.data[0x04 + arg0 + 0x20] + (0x04 + arg0 + 0x20) + 0x60]] << 0x05) + 0x20 <= msg.data.length);
                    if (0 < msg.data[msg.data[0x04 + arg0 + 0x20] + (0x04 + arg0 + 0x20) + msg.data[msg.data[0x04 + arg0 + 0x20] + (0x04 + arg0 + 0x20) + 0x60]]) {
                        require(msg.data[msg.data[0x04 + arg0 + 0x20] + (0x04 + arg0 + 0x20) + 0x80] <= 0xffffffffffffffff);
                    }
                }
            }
        }
    }
    
    /// @custom:selector    0xbc197c81
    /// @custom:signature   Unresolved_bc197c81(address arg0) public pure
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_bc197c81(address arg0) public pure {
        require(true);
    }
    
    /// @custom:selector    0xc59edb61
    /// @custom:signature   Unresolved_c59edb61(uint256 arg0, uint256 arg1) public returns (address)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_c59edb61(uint256 arg0, uint256 arg1) public returns (address) {
        assembly { addr := create2(0, var_f, 0x37, arg1) }
        require(address(245).code.length);
        emit Event_a252ab3a(address(245));
        return address(245);
    }
    
    /// @custom:selector    0xd8bb2a8b
    /// @custom:signature   Unresolved_d8bb2a8b(uint256 arg0, address arg1) public view
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_d8bb2a8b(uint256 arg0, address arg1) public view {
        require(arg0 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg0] <= 0xffffffffffffffff);
        if (0 < msg.data[0x04 + arg0] && 0 < msg.data[0x04 + arg0]) {
            require(0x04 + arg0 + 0x20 + (msg.data.length - (0x04 + arg0 + 0x20)) - (0x04 + arg0 + 0x20) >= 0x60);
            require(0x04 + arg0 + 0x20 + (msg.data.length - (0x04 + arg0 + 0x20)) - (0x04 + arg0 + 0x20) >= 0x60);
            if (!(var_a + 0x60 < var_a | var_a + 0x60 > 0xffffffffffffffff)) {
                require(msg.data[0x04 + arg0 + 0x20] == address(msg.data[0x04 + arg0 + 0x20]));
            }
        }
    }
    
    /// @custom:selector    0xd9baf2cb
    /// @custom:signature   Unresolved_d9baf2cb(uint256 arg0, uint256 arg1) public view
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_d9baf2cb(uint256 arg0, uint256 arg1) public view {
        require(arg0 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg0] <= 0xffffffffffffffff);
        if (0 < msg.data[0x04 + arg0] && 0 < msg.data[0x04 + arg0]) {
            require(msg.data[0x04 + arg0 + 0x20] < msg.data.length - (0x04 + arg0 + 0x20) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff61);
            require(msg.data.length - (msg.data[0x04 + arg0 + 0x20] + (0x04 + arg0 + 0x20)) >= 0xa0);
            if (!(var_a + 0xa0 < var_a | var_a + 0xa0 > 0xffffffffffffffff)) {
                require(msg.data[msg.data[0x04 + arg0 + 0x20] + (0x04 + arg0 + 0x20)] == address(msg.data[msg.data[0x04 + arg0 + 0x20] + (0x04 + arg0 + 0x20)]));
            }
        }
    }
    
    /// @custom:selector    0xdc45d642
    /// @custom:signature   Unresolved_dc45d642(uint256 arg0, address arg1) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_dc45d642(uint256 arg0, address arg1) public {
        require(arg0 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg0] <= 0xffffffffffffffff);
        require(storage_map_f[msg.sender].field_0, "!henesis");
        if (0 < msg.data[0x04 + arg0] && 0 < msg.data[0x04 + arg0]) {
            require(0x04 + arg0 + 0x20 + 0x20 - (0x04 + arg0 + 0x20) >= 0x20);
            require(msg.data[0x04 + arg0 + 0x20] == address(msg.data[0x04 + arg0 + 0x20]));
            require(address(msg.data[0x04 + arg0 + 0x20]) != msg.sender, "cannot remove self");
            if (0 < msg.data[0x04 + arg0]) {
                require(0x04 + arg0 + 0x20 + 0x20 - (0x04 + arg0 + 0x20) >= 0x20);
                require(msg.data[0x04 + arg0 + 0x20] == address(msg.data[0x04 + arg0 + 0x20]));
                storage_map_f[address(msg.data[0x04 + arg0 + 0x20])] = 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00 & storage_map_f[address(msg.data[0x04 + arg0 + 0x20])];
            }
        }
    }
    
    /// @custom:selector    0xf0fd58a7
    /// @custom:signature   Unresolved_f0fd58a7(uint256 arg0, address arg1) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_f0fd58a7(uint256 arg0, address arg1) public {
        require(arg0 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg0] <= 0xffffffffffffffff);
        require(storage_map_f[msg.sender].field_0, "!henesis");
        if (0 < msg.data[0x04 + arg0] && 0 < msg.data[0x04 + arg0]) {
            require(0x04 + arg0 + 0x20 + 0x20 - (0x04 + arg0 + 0x20) >= 0x20);
            require(msg.data[0x04 + arg0 + 0x20] == address(msg.data[0x04 + arg0 + 0x20]));
            storage_map_f[address(msg.data[0x04 + arg0 + 0x20])] = 0x01 | 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00 & storage_map_f[address(msg.data[0x04 + arg0 + 0x20])];
        }
    }
    
    /// @custom:selector    0xf23a6e61
    /// @custom:signature   Unresolved_f23a6e61(address arg0) public pure
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_f23a6e61(address arg0) public pure {
        require(true);
    }
    
    /// @custom:selector    0xf5537ede
    /// @custom:signature   Unresolved_f5537ede(address arg0) public pure
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_f5537ede(address arg0) public pure {
        require(true);
    }
    
    /// @custom:selector    0xfbfbbfed
    /// @custom:signature   Unresolved_fbfbbfed(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3, uint256 arg4) public pure
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    function Unresolved_fbfbbfed(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3, uint256 arg4) public pure {
        require(arg0 <= 0xffffffffffffffff);
        require(msg.data.length > 0x04 + arg0 + 0x1f);
        if (msg.data[0x04 + arg0] <= 0xffffffffffffffff && !(var_a + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x20 + (msg.data[0x04 + arg0] << 0x05) + 0x1f) < var_a | var_a + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x20 + (msg.data[0x04 + arg0] << 0x05) + 0x1f) > 0xffffffffffffffff)) {
            uint256 var_a = var_a + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x20 + (msg.data[0x04 + arg0] << 0x05) + 0x1f);
            if (0 >= msg.data[0x04 + arg0]) {
                if (0 < var_c) {
                    uint256 var_a = 0x54 + (var_n + (0x20 + var_a + var_o));
                }
            } else {
                if (!(var_a + 0x80 < var_a | var_a + 0x80 > 0xffffffffffffffff)) {
                    uint256 var_a = var_a + 0x80;
                    require(msg.data[0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20]] == address(msg.data[0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20]]));
                    require(msg.data[0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20] + 0x60] <= 0xffffffffffffffff);
                }
            }
        }
    }
}
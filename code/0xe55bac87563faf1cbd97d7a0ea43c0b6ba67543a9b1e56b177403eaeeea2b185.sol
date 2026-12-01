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
    uint256 public constant unresolved_0e2fc359 = 61655059988254239924471038877627303326627700298233354119913638520020841514902;
    uint256 public constant unresolved_0ebaf130 = 60287382899394094760929937311293715872306104202597927991558435266821722081175;
    uint256 public constant unresolved_1d8bc7ff = 10455512371102067645830445707462326324068137005465964601171314193969534236244;
    uint256 public constant unresolved_33a593b9 = 97639421329410901799395526415969455272269180069672063417738882514467511579613;
    uint256 public constant unresolved_41a86316 = 76700727582282077077683213244446171958578970499327477653975583157746642639012;
    uint256 public constant unresolved_58782c62 = 67044188238661959004111479003670623039651117080941426193895699691926767363024;
    uint256 public constant unresolved_75b238fc = 74447917106227587185069542233768419360415527974423666340979253117352358844277;
    uint256 public constant unresolved_a2042ed0 = 33776171942974679043916714413369267918194741396733694509707322692138211954059;
    uint256 public constant unresolved_a217fddf = 0;
    uint256 public constant unresolved_ec87621c = 16337697238260307591802946810329725456473311843999814028699926413262675188488;
    
    uint256 store_c; // storage slot: 0x00
    uint256 public unresolved_5f24dca3; // storage slot: 0x01
    uint256 public unresolved_2b7832b3; // storage slot: 0x02
    uint256 public configNonce; // storage slot: 0x03
    address store_k; // storage slot: 0x04
    bytes store_g; // storage slot: 0x04
    bytes store_h; // storage slot: 0x05
    
    mapping(address => uint8) storage_map_b; // storage slot: 0x06
    mapping(bytes32 => bytes32) storage_map_l; // storage slot: 0x07
    mapping(bytes32 => mapping(address => bytes32)) storage_map_i; // storage slot: 0x08
    mapping(bytes32 => bytes32) storage_map_d; // storage slot: 0x0a
    mapping(uint256 => mapping(address => bytes32)) storage_map_f; // storage slot: 0x0b
    
    error CustomError_00000000();
    event AdminUpdated(address, bool, uint256);
    event EthWithdrawn(address, uint256);
    event Event_5fa336da();
    
    /// @custom:selector    0x04a344b3
    /// @custom:signature   Unresolved_04a344b3(address arg0) public view returns (bool)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_04a344b3(address arg0) public view returns (bool) {
        require(true);
        return abi.encodePacked(storage_map_b[arg0].field_0, uint8(storage_map_b[arg0] / 0x0100), storage_map_b[arg0].field_1);
    }
    
    /// @custom:selector    0x05ebeeb0
    /// @custom:signature   Unresolved_05ebeeb0(address arg0, uint256 arg1, uint256 arg2) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    function Unresolved_05ebeeb0(address arg0, uint256 arg1, uint256 arg2) public {
        require(true);
        require(arg2 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg2] <= 0xffffffffffffffff);
        require(store_c - 0x02, CustomError_3ee5aeb5());
        store_c = 0x02;
        require(arg0, CustomError_e6c4247b());
        require(0 - arg1, CustomError_2c5211c6());
        uint256 var_h = 0xe0 + var_h;
        require(!storage_map_d[keccak256(memory[0x20 + var_h:0x20 + var_h + var_j])].field_0, CustomError_8baa579f());
        require(msg.data[0x04 + arg2] >= unresolved_5f24dca3, CustomError_8baa579f());
        if (0 >= msg.data[0x04 + arg2]) {
            storage_map_d[keccak256(memory[0x20 + var_h:0x20 + var_h + var_j])] = 0x01 | 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00 & storage_map_d[keccak256(memory[0x20 + var_h:0x20 + var_h + var_j])];
            if (configNonce + 0x01) {
                configNonce += 0x01;
                payable(address(arg0)).transfer(arg1);
                require(success, "ETH transfer failed");
                emit EthWithdrawn(arg0, arg1);
                store_c = 0x01;
            }
        } else {
            if (0 < msg.data[0x04 + arg2]) {
                require(msg.data[0x04 + arg2 + 0x20] < msg.data.length - (0x04 + arg2 + 0x20) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe1);
                require(msg.data[0x04 + arg2 + 0x20 + msg.data[0x04 + arg2 + 0x20]] <= 0xffffffffffffffff);
                require(0x20 + (0x04 + arg2 + 0x20 + msg.data[0x04 + arg2 + 0x20]) <= msg.data.length - msg.data[0x04 + arg2 + 0x20 + msg.data[0x04 + arg2 + 0x20]]);
                if (var_t <= 0x7fffffffffffffffffffffffffffffff5d576e7357a4501ddfe92f46681b20a0) {
                    require(memory[0x20]);
                } else {
                    if (0x03 <= 0x03) {
                        if (0x03 <= 0x03) {
                            if (0x03 <= 0x03) {
                                require(0x03 > 0x03, CustomError_d78bce0c());
                                revert CustomError_fce698f7();
                            }
                            revert CustomError_f645eedf();
                        }
                        if (storage_map_f[0][0].field_0) {
                            revert CustomError_9079f69b();
                        } else {
                            revert CustomError_8baa579f();
                        }
                    }
                }
            }
        }
    }
    
    /// @custom:selector    0x08059607
    /// @custom:signature   Unresolved_08059607(uint256 arg0, uint256 arg1) public pure
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_08059607(uint256 arg0, uint256 arg1) public pure {
        require(arg0 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg0] <= 0xffffffffffffffff);
        require(arg1 <= 0xffffffffffffffff);
    }
    
    /// @custom:selector    0x15730cad
    /// @custom:signature   Unresolved_15730cad(address arg0, bool arg1, uint256 arg2, uint256 arg3) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["bool", "uint8", "bytes1", "int8"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    function Unresolved_15730cad(address arg0, bool arg1, uint256 arg2, uint256 arg3) public {
        require(true);
        require(arg1 == uint8(arg1));
        require(arg3 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg3] <= 0xffffffffffffffff);
        require(arg0, CustomError_e6c4247b());
        uint256 var_i = 0x0100 + var_i;
        require(!storage_map_d[keccak256(memory[0x20 + var_i:0x20 + var_i + var_k])].field_0, CustomError_8baa579f());
        require(msg.data[0x04 + arg3] >= unresolved_5f24dca3, CustomError_8baa579f());
        if (0 >= msg.data[0x04 + arg3]) {
            storage_map_d[keccak256(memory[0x20 + var_i:0x20 + var_i + var_k])] = 0x01 | 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00 & storage_map_d[keccak256(memory[0x20 + var_i:0x20 + var_i + var_k])];
            store_g = arg0 | store_g & 0xffffffffffffffffffffff000000000000000000000000000000000000000000 | 0x010000000000000000000000000000000000000000 * uint8(arg1);
            store_h = arg2;
            if (configNonce + 0x01) {
                configNonce += 0x01;
                emit Event_5fa336da(arg0, uint8(arg1), arg2);
            }
        } else {
            if (0 < msg.data[0x04 + arg3]) {
                require(msg.data[0x04 + arg3 + 0x20] < msg.data.length - (0x04 + arg3 + 0x20) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe1);
                require(msg.data[0x04 + arg3 + 0x20 + msg.data[0x04 + arg3 + 0x20]] <= 0xffffffffffffffff);
                require(0x20 + (0x04 + arg3 + 0x20 + msg.data[0x04 + arg3 + 0x20]) <= msg.data.length - msg.data[0x04 + arg3 + 0x20 + msg.data[0x04 + arg3 + 0x20]]);
                if (var_r <= 0x7fffffffffffffffffffffffffffffff5d576e7357a4501ddfe92f46681b20a0) {
                    require(memory[0x20]);
                } else {
                    if (0x03 <= 0x03) {
                        if (0x03 <= 0x03) {
                            if (0x03 <= 0x03) {
                                require(0x03 > 0x03, CustomError_d78bce0c());
                                revert CustomError_fce698f7();
                            }
                            revert CustomError_f645eedf();
                        }
                        if (storage_map_f[0][0].field_0) {
                            revert CustomError_9079f69b();
                        } else {
                            revert CustomError_8baa579f();
                        }
                    }
                }
            }
        }
    }
    
    /// @custom:selector    0x16dad98c
    /// @custom:signature   Unresolved_16dad98c(uint256 arg0, uint256 arg1) public pure
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_16dad98c(uint256 arg0, uint256 arg1) public pure {
        require(arg0 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg0] <= 0xffffffffffffffff);
        require(arg1 <= 0xffffffffffffffff);
    }
    
    /// @custom:selector    0x1ccada47
    /// @custom:signature   Unresolved_1ccada47(uint256 arg0, address arg1) public view returns (bytes memory)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_1ccada47(uint256 arg0, address arg1) public view returns (bytes memory) {
        require(true);
        return abi.encodePacked(storage_map_i[arg0][arg1], storage_map_i[arg0][arg1].field_1, storage_map_i[arg0][arg1].field_2);
    }
    
    /// @custom:selector    0x1fcaa6b5
    /// @custom:signature   Unresolved_1fcaa6b5(uint256 arg0) public view returns (bool)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_1fcaa6b5(uint256 arg0) public view returns (bool) {
        return storage_map_d[arg0].field_0;
    }
    
    /// @custom:selector    0x20b3f800
    /// @custom:signature   Unresolved_20b3f800(address arg0, uint256 arg1) public view returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_20b3f800(address arg0, uint256 arg1) public view returns (uint256) {
        require(true);
        uint256 var_h = 0xe0 + var_h;
        return keccak256(memory[0x20 + var_h:0x20 + var_h + var_j]);
    }
    
    /// @custom:selector    0x2d3f4b17
    /// @custom:signature   Unresolved_2d3f4b17(uint256 arg0, address arg1) public pure
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_2d3f4b17(uint256 arg0, address arg1) public pure {
        require(true);
    }
    
    /// @custom:selector    0x2d4f58cd
    /// @custom:signature   Unresolved_2d4f58cd(uint256 arg0, uint256 arg1) public pure
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_2d4f58cd(uint256 arg0, uint256 arg1) public pure {
        require(arg0 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg0] <= 0xffffffffffffffff);
        require(arg1 <= 0xffffffffffffffff);
    }
    
    /// @custom:selector    0x2fa2e69d
    /// @custom:signature   Unresolved_2fa2e69d(uint256 arg0) public pure returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_2fa2e69d(uint256 arg0) public pure returns (uint256) {
        require(arg0 <= 0xffffffffffffffff);
        if (msg.data[0x04 + arg0] <= 0xffffffffffffffff && !(var_a + (0x3f + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & msg.data[0x04 + arg0] + 0x1f) & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < var_a | var_a + (0x3f + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & msg.data[0x04 + arg0] + 0x1f) & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) > 0xffffffffffffffff)) {
            uint256 var_a = var_a + (0x3f + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & msg.data[0x04 + arg0] + 0x1f) & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
            return keccak256(memory[var_a + 0x20:var_a + 0x20 + var_e]);
        }
    }
    
    /// @custom:selector    0x329b8778
    /// @custom:signature   Unresolved_329b8778(uint256 arg0, uint256 arg1) public pure
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_329b8778(uint256 arg0, uint256 arg1) public pure {
        require(arg0 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg0] <= 0xffffffffffffffff);
        require(arg1 <= 0xffffffffffffffff);
    }
    
    /// @custom:selector    0x45de42f9
    /// @custom:signature   Unresolved_45de42f9(uint256 arg0, address arg1) public view returns (bytes memory)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_45de42f9(uint256 arg0, address arg1) public view returns (bytes memory) {
        require(arg0 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg0] <= 0xffffffffffffffff);
        require(true);
        uint256 var_a = var_a + (0x20 + (0x1f + msg.data[0x04 + arg0]) / 0x20 * 0x20);
        uint256 var_a = var_a + 0x60;
        return abi.encodePacked(var_i, var_o, var_q);
    }
    
    /// @custom:selector    0x530ed949
    /// @custom:signature   Unresolved_530ed949() public view returns (bool)
    function Unresolved_530ed949() public view returns (bool) {
        return uint8(store_g / 0x010000000000000000000000000000000000000000);
    }
    
    /// @custom:selector    0x5b402181
    /// @custom:signature   Unresolved_5b402181(uint256 arg0, uint256 arg1) public pure
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_5b402181(uint256 arg0, uint256 arg1) public pure {
        require(arg0 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg0] <= 0xffffffffffffffff);
        require(arg1 <= 0xffffffffffffffff);
    }
    
    /// @custom:selector    0x5b653ab5
    /// @custom:signature   Unresolved_5b653ab5(uint256 arg0) public returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_5b653ab5(uint256 arg0) public returns (uint256) {
        (bool success, bytes memory ret0) = address(store_k).Unresolved_feaf968c(var_b); // staticcall
        require(success);
        uint256 var_c = var_c + (ret0.length + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
        require(var_c + ret0.length - var_c >= 0xa0);
        require(var_d == uint80(var_d));
        require(var_e == uint80(var_e));
        require(var_f > 0, CustomError_1f8f95a0());
        require(store_h > 0, CustomError_08b9f95b());
        if (var_h <= store_h + var_h) {
            require(store_h + var_h >= block.timestamp, CustomError_08b9f95b());
            require(uint8(store_g / 0x010000000000000000000000000000000000000000) <= 0x24, CustomError_d25598a0());
            if (!(0x12 - uint8(store_g / 0x010000000000000000000000000000000000000000)) && var_f == var_f * arg0 / arg0 | !arg0) {
                return var_f * arg0 / 0x0de0b6b3a7640000;
            }
        }
    }
    
    /// @custom:selector    0x61f68be6
    /// @custom:signature   Unresolved_61f68be6(address arg0, uint256 arg1, uint256 arg2) public view returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    function Unresolved_61f68be6(address arg0, uint256 arg1, uint256 arg2) public view returns (uint256) {
        require(true);
        uint256 var_i = 0x0100 + var_i;
        return keccak256(memory[0x20 + var_i:0x20 + var_i + var_k]);
    }
    
    /// @custom:selector    0x7360a028
    /// @custom:signature   Unresolved_7360a028(uint256 arg0, uint256 arg1) public pure
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_7360a028(uint256 arg0, uint256 arg1) public pure {
        require(arg0 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg0] <= 0xffffffffffffffff);
        require(arg1 <= 0xffffffffffffffff);
    }
    
    /// @custom:selector    0x7f362d8a
    /// @custom:signature   Unresolved_7f362d8a(uint256 arg0, uint256 arg1) public pure
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_7f362d8a(uint256 arg0, uint256 arg1) public pure {
        require(arg0 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg0] <= 0xffffffffffffffff);
        require(arg1 <= 0xffffffffffffffff);
    }
    
    /// @custom:selector    0x8682ada1
    /// @custom:signature   Unresolved_8682ada1(address arg0, uint256 arg1, uint256 arg2) public view returns (bytes memory)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    function Unresolved_8682ada1(address arg0, uint256 arg1, uint256 arg2) public view returns (bytes memory) {
        require(true);
        require(arg2 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg2] <= 0xffffffffffffffff);
        require(storage_map_b[arg0].field_0, CustomError_beae313a());
        require(uint8(var_g) <= 0x24, CustomError_d25598a0());
        if (!(0x12 - uint8(var_g))) {
            uint256 var_c = var_c + (0x20 + (0x1f + msg.data[0x04 + arg2]) / 0x20 * 0x20);
            uint256 var_c = var_c + 0xa0;
            require(uint8(storage_map_l[keccak256(memory[var_c + 0x20:var_c + 0x20 + var_k])].field_1 / 0x0100), CustomError_61abbcb6());
            require(0 - var_k, CustomError_1140cf7f());
            if (0 == 0 * arg1 / arg1 | !arg1 && var_k) {
                return abi.encodePacked(arg1, 0 * arg1 / var_k);
            }
        }
    }
    
    /// @custom:selector    0x8b5134dd
    /// @custom:signature   Unresolved_8b5134dd(uint256 arg0) public view returns (bool)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_8b5134dd(uint256 arg0) public view returns (bool) {
        return abi.encodePacked(storage_map_l[arg0], storage_map_l[arg0].field_1.field_0.field_0, uint8(storage_map_l[arg0].field_1 / 0x0100), storage_map_l[arg0].field_2, storage_map_l[arg0].field_3);
    }
    
    /// @custom:selector    0x91d14854
    /// @custom:signature   Unresolved_91d14854(uint256 arg0, address arg1) public view returns (bool)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_91d14854(uint256 arg0, address arg1) public view returns (bool) {
        require(true);
        return storage_map_f[arg0][arg1].field_0;
    }
    
    /// @custom:selector    0x935e5485
    /// @custom:signature   Unresolved_935e5485() public view returns (uint256)
    function Unresolved_935e5485() public view returns (uint256) {
        return store_h;
    }
    
    /// @custom:selector    0x94e18ada
    /// @custom:signature   Unresolved_94e18ada(address arg0) public pure
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_94e18ada(address arg0) public pure {
        require(true);
    }
    
    /// @custom:selector    0x9e42ff90
    /// @custom:signature   Unresolved_9e42ff90() public view returns (address)
    function Unresolved_9e42ff90() public view returns (address) {
        return store_k;
    }
    
    /// @custom:selector    0x9eb197cf
    /// @custom:signature   Unresolved_9eb197cf(uint256 arg0, uint256 arg1) public pure
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_9eb197cf(uint256 arg0, uint256 arg1) public pure {
        require(arg0 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg0] <= 0xffffffffffffffff);
        require(arg1 <= 0xffffffffffffffff);
    }
    
    /// @custom:selector    0xa56562d3
    /// @custom:signature   Unresolved_a56562d3(uint256 arg0, uint256 arg1) public returns (bytes memory)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_a56562d3(uint256 arg0, uint256 arg1) public returns (bytes memory) {
        require(arg1 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg1] <= 0xffffffffffffffff);
        (bool success, bytes memory ret0) = address(store_g).Unresolved_feaf968c(var_b); // staticcall
        require(success);
        uint256 var_c = var_c + (ret0.length + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
        require(var_c + ret0.length - var_c >= 0xa0);
        require(var_d == uint80(var_d));
        require(var_e == uint80(var_e));
        require(var_f > 0, CustomError_1f8f95a0());
        require(store_h > 0, CustomError_08b9f95b());
        if (var_h <= store_h + var_h) {
            require(store_h + var_h >= block.timestamp, CustomError_08b9f95b());
            require(uint8(store_g / 0x010000000000000000000000000000000000000000) <= 0x24, CustomError_d25598a0());
            if (!(0x12 - uint8(store_g / 0x010000000000000000000000000000000000000000)) && var_f == var_f * arg0 / arg0 | !arg0) {
                uint256 var_c = var_c + (0x20 + (0x1f + msg.data[0x04 + arg1]) / 0x20 * 0x20);
                uint256 var_c = var_c + 0xa0;
                require(uint8(storage_map_l[keccak256(memory[var_c + 0x20:var_c + 0x20 + var_d])].field_1 / 0x0100), CustomError_61abbcb6());
                require(0 - var_d, CustomError_1140cf7f());
                if (0 == 0 * (var_f * arg0 / 0x0de0b6b3a7640000) / (var_f * arg0 / 0x0de0b6b3a7640000) | !(var_f * arg0 / 0x0de0b6b3a7640000) && var_d) {
                    return abi.encodePacked(var_f * arg0 / 0x0de0b6b3a7640000, 0 * (var_f * arg0 / 0x0de0b6b3a7640000) / var_d);
                }
            }
        }
    }
    
    /// @custom:selector    0xb6b71475
    /// @custom:signature   Unresolved_b6b71475(address arg0, bool arg1, uint256 arg2) public view returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["bool", "uint8", "bytes1", "int8"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    function Unresolved_b6b71475(address arg0, bool arg1, uint256 arg2) public view returns (uint256) {
        require(true);
        require(arg1 == uint8(arg1));
        uint256 var_i = 0x0100 + var_i;
        return keccak256(memory[0x20 + var_i:0x20 + var_i + var_k]);
    }
    
    /// @custom:selector    0xc52f5259
    /// @custom:signature   Unresolved_c52f5259(address arg0) public pure
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_c52f5259(address arg0) public pure {
        require(true);
    }
    
    /// @custom:selector    0xe3d0f129
    /// @custom:signature   Unresolved_e3d0f129(address arg0) public pure
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_e3d0f129(address arg0) public pure {
        require(true);
    }
    
    /// @custom:selector    0xeb91d37e
    /// @custom:signature   Unresolved_eb91d37e() public returns (uint256)
    function Unresolved_eb91d37e() public returns (uint256) {
        (bool success, bytes memory ret0) = address(store_g).Unresolved_feaf968c(var_b); // staticcall
        require(success);
        uint256 var_c = var_c + (ret0.length + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
        require(var_c + ret0.length - var_c >= 0xa0);
        require(var_d == uint80(var_d));
        require(var_e == uint80(var_e));
        require(var_f > 0, CustomError_1f8f95a0());
        require(store_h > 0, CustomError_08b9f95b());
        if (var_h <= store_h + var_h) {
            require(store_h + var_h >= block.timestamp, CustomError_08b9f95b());
            require(uint8(store_g / 0x010000000000000000000000000000000000000000) <= 0x24, CustomError_d25598a0());
            if (0x12 - uint8(store_g / 0x010000000000000000000000000000000000000000)) {
                if (uint8(store_g / 0x010000000000000000000000000000000000000000) >= 0x12 && uint8(store_g / 0x010000000000000000000000000000000000000000) - 0x12 <= 0xff) {
                    if (uint8(uint8(store_g / 0x010000000000000000000000000000000000000000) - 0x12)) {
                        return var_f / 0;
                    } else {
                        return var_f;
                    }
                }
            } else {
                return var_f;
            }
        }
    }
    
    /// @custom:selector    0xf0fe7121
    /// @custom:signature   Unresolved_f0fe7121(address arg0, uint256 arg1, uint256 arg2, uint256 arg3, uint256 arg4) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    function Unresolved_f0fe7121(address arg0, uint256 arg1, uint256 arg2, uint256 arg3, uint256 arg4) public {
        require(true);
        require(arg1 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg1] <= 0xffffffffffffffff);
        require(store_c - 0x02, CustomError_3ee5aeb5());
        store_c = 0x02;
        require(storage_map_f[msg.sender][msg.sender].field_0, CustomError_c0fc8a8a());
        require(arg0, CustomError_e6c4247b());
        require(msg.value, CustomError_2c5211c6());
        require(msg.value == arg2, CustomError_2c5211c6());
        require(arg4, CustomError_2c5211c6());
        uint256 var_d = var_d + (0x20 + (0x1f + msg.data[0x04 + arg1]) / 0x20 * 0x20);
    }
    
    /// @custom:selector    0xf3bbde75
    /// @custom:signature   Unresolved_f3bbde75(address arg0, uint256 arg1, uint256 arg2, uint256 arg3) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    function Unresolved_f3bbde75(address arg0, uint256 arg1, uint256 arg2, uint256 arg3) public {
        if (!msg.value) {
            require(arg3 <= 0xffffffffffffffff);
            require(msg.data[0x04 + arg3] <= 0xffffffffffffffff);
            require(arg0, CustomError_e6c4247b());
            uint256 var_i = 0x0100 + var_i;
            require(!storage_map_d[keccak256(memory[0x20 + var_i:0x20 + var_i + var_k])].field_0, CustomError_8baa579f());
            require(msg.data[0x04 + arg3] >= unresolved_5f24dca3, CustomError_8baa579f());
            if (0 >= msg.data[0x04 + arg3]) {
                storage_map_d[keccak256(memory[0x20 + var_i:0x20 + var_i + var_k])] = 0x01 | 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00 & storage_map_d[keccak256(memory[0x20 + var_i:0x20 + var_i + var_k])];
                if (arg1 && arg1) {
                    if (arg1) {
                        require(arg2, CustomError_1845300d());
                        require(arg2 <= unresolved_2b7832b3, CustomError_1845300d());
                        unresolved_2b7832b3 = unresolved_2b7832b3;
                        unresolved_5f24dca3 = arg2;
                        if (configNonce + 0x01) {
                            configNonce += 0x01;
                            emit AdminUpdated(arg0, arg1, arg2);
                        }
                    } else {
                        storage_map_f[arg0][arg0] = 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00 & storage_map_f[arg0][arg0];
                        if (unresolved_2b7832b3) {
                            require(arg2, CustomError_1845300d());
                            unresolved_2b7832b3 += type(uint256).max;
                            unresolved_5f24dca3 = arg2;
                            if (configNonce + 0x01) {
                                configNonce += 0x01;
                                emit AdminUpdated(arg0, arg1, arg2);
                            }
                        }
                    }
                }
            } else {
                if (0 < msg.data[0x04 + arg3]) {
                    require(msg.data[0x04 + arg3 + 0x20] < msg.data.length - (0x04 + arg3 + 0x20) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe1);
                    require(msg.data[0x04 + arg3 + 0x20 + msg.data[0x04 + arg3 + 0x20]] <= 0xffffffffffffffff);
                    require(0x20 + (0x04 + arg3 + 0x20 + msg.data[0x04 + arg3 + 0x20]) <= msg.data.length - msg.data[0x04 + arg3 + 0x20 + msg.data[0x04 + arg3 + 0x20]]);
                    if (var_r <= 0x7fffffffffffffffffffffffffffffff5d576e7357a4501ddfe92f46681b20a0) {
                        require(memory[0x20]);
                    } else {
                        if (0x03 <= 0x03) {
                            if (0x03 <= 0x03) {
                                if (0x03 <= 0x03) {
                                    require(0x03 > 0x03, CustomError_d78bce0c());
                                    revert CustomError_fce698f7();
                                }
                                revert CustomError_f645eedf();
                            }
                            if (storage_map_f[0][0].field_0) {
                                revert CustomError_9079f69b();
                            } else {
                                revert CustomError_8baa579f();
                            }
                        }
                    }
                }
            }
        }
        revert();
    }
    
    /// @custom:selector    0xf707b668
    /// @custom:signature   Unresolved_f707b668(uint256 arg0, uint256 arg1) public pure
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_f707b668(uint256 arg0, uint256 arg1) public pure {
        require(arg0 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg0] <= 0xffffffffffffffff);
        require(arg1 <= 0xffffffffffffffff);
    }
    
    /// @custom:selector    0xfb719b60
    /// @custom:signature   Unresolved_fb719b60(uint256 arg0, uint256 arg1) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_fb719b60(uint256 arg0, uint256 arg1) public {
        require(arg0 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg0] <= 0xffffffffffffffff);
        require(0 - msg.data[0x04 + arg0], CustomError_9d89020a());
        if (0 < msg.data[0x04 + arg0] && 0 < msg.data[0x04 + arg0]) {
            require(msg.data[0x04 + arg0 + 0x20] < msg.data.length - (0x04 + arg0 + 0x20) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe1);
            require(msg.data[0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20]] <= 0xffffffffffffffff);
            require(0x20 + (0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20]) <= msg.data.length - msg.data[0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20]]);
            (bool success, bytes memory ret0) = address(address(this)).Unresolved_(memory[var_a:var_a + (msg.data[0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20]] + var_a - var_a)]); // delegatecall
            revert CustomError_d0905dde();
        }
    }
}
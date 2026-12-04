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
    uint256 public constant roleStore = 600758297987029524232665040870919898532852589185;
    uint256 public constant unresolved_735aeae1 = 3027013375519784636410473986692378146641777144069264314034842631331751501855;
    uint256 public constant unresolved_cfdbf254 = 50;
    
    uint256 store_c; // storage slot: 0x00
    bytes32[] store_e; // storage slot: 0x01
    bytes store_a; // storage slot: 0x03
    
    mapping(address => uint256) storage_map_b; // storage slot: 0x04
    mapping(bytes32 => bytes32) storage_map_d; // storage slot: 0x05
    
    error CustomError_00000000();
    event Event_c9272159();
    event FundsAdded(address, uint256, address);
    event FundsTransferred(address, uint256, address);
    event TokenRegistered(address);
    event TokenUnregistered(address);
    
    /// @custom:selector    0xbc4b3365
    /// @custom:signature   addFunds(address arg0, uint256 arg1) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function addFunds(address arg0, uint256 arg1) public {
        require(true);
        uint256 var_e = 0x40 + var_e;
        var_j = keccak256(memory[0x20 + var_e:0x20 + var_e + var_k]);
        (bool success, bytes memory ret0) = address(0x693aef0bbbc1060cd55c858485c8bd939fece281).Unresolved_ac4ab3fb(msg.sender); // staticcall
        require(success);
        uint256 var_e = var_e + (ret0.length + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
        require(var_e + ret0.length - var_e >= 0x20);
        require(var_k, CustomError_a35b150b());
        require(arg0, CustomError_5f15c9a7());
        require(0 - arg1, CustomError_88967d2f());
        address var_l = var_j;
        (bool success, bytes memory ret0) = address(arg0).Unresolved_23b872dd(var_l); // call
        require(success);
        if (!ret0.length) {
            require(arg0.code.length, CustomError_5274afe7());
        } else {
            require(0x01 == var_t, CustomError_5274afe7());
        }
        emit FundsAdded(arg0, msg.sender, arg1);
    }
    
    /// @custom:selector    0x447e346f
    /// @custom:signature   addFundsNative() public payable
    function addFundsNative() public payable {
        uint256 var_e = 0x40 + var_e;
        (bool success, bytes memory ret0) = address(0x693aef0bbbc1060cd55c858485c8bd939fece281).Unresolved_ac4ab3fb(msg.sender); // staticcall
        require(success);
        uint256 var_e = var_e + (ret0.length + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
        require(var_e + ret0.length - var_e >= 0x20);
        require(var_k, CustomError_a35b150b());
        require(0 - msg.value, CustomError_88967d2f());
        emit FundsAdded(0, msg.sender, msg.value);
    }
    
    /// @custom:selector    0xed24911d
    /// @custom:signature   getDomainSeparator() public view returns (uint256)
    function getDomainSeparator() public view returns (uint256) {
        if (0x6fb5a99485621b695d5e895838ff882f41743a9a != address(this)) {
            if (0x6fb5a99485621b695d5e895838ff882f41743a9a != address(this)) {
                uint256 var_g = 0xc0 + var_g;
                return keccak256(memory[0x20 + var_g:0x20 + var_g + var_i]);
            } else {
                return 0xc7f60a3eca8236f6cd5b314a5dcb339a7610fa8150e1d0a2284d6bd7e6d98561;
            }
        } else {
            if (block.chainid != 0x01) {
                uint256 var_g = 0xc0 + var_g;
                return keccak256(memory[0x20 + var_g:0x20 + var_g + var_i]);
            } else {
                return 0xc7f60a3eca8236f6cd5b314a5dcb339a7610fa8150e1d0a2284d6bd7e6d98561;
            }
        }
    }
    
    /// @custom:selector    0xaa6ca808
    /// @custom:signature   getTokens() public view returns (bytes memory)
    function getTokens() public view returns (bytes memory) {
        return abi.encodePacked(0x20, var_f);
    }
    
    /// @custom:selector    0xc3c5a547
    /// @custom:signature   isRegistered(address arg0) public view returns (bool)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function isRegistered(address arg0) public view returns (bool) {
        require(true);
        return storage_map_b[arg0];
    }
    
    /// @custom:selector    0x09824a80
    /// @custom:signature   registerToken(address arg0) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function registerToken(address arg0) public {
        require(true);
        uint256 var_e = 0x40 + var_e;
        (bool success, bytes memory ret0) = address(0x693aef0bbbc1060cd55c858485c8bd939fece281).Unresolved_ac4ab3fb(msg.sender); // staticcall
        require(success);
        uint256 var_e = var_e + (ret0.length + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
        require(var_e + ret0.length - var_e >= 0x20);
        require(var_k, CustomError_a35b150b());
        require(arg0, CustomError_5f15c9a7());
        require(!storage_map_b[arg0], CustomError_4f4b634e());
        if (!storage_map_b[arg0]) {
            store_a += 0x01;
            store_a[store_a] = arg0;
            storage_map_b[arg0] = store_a;
        }
        emit TokenRegistered(arg0);
    }
    
    /// @custom:selector    0x77860cdd
    /// @custom:signature   unregisterToken(address arg0) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function unregisterToken(address arg0) public {
        if (!msg.value) {
            uint256 var_e = 0x40 + var_e;
            (bool success, bytes memory ret0) = address(0x693aef0bbbc1060cd55c858485c8bd939fece281).Unresolved_ac4ab3fb(msg.sender); // staticcall
            if (success) {
                uint256 var_e = var_e + (ret0.length + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
                if (var_e + ret0.length - var_e >= 0x20) {
                    require(var_k, CustomError_a35b150b());
                    require(storage_map_b[arg0], CustomError_ddef98d7());
                    if (!storage_map_b[arg0]) {
                        emit TokenUnregistered(arg0);
                    } else {
                        if (storage_map_b[arg0] - 0x01 <= storage_map_b[arg0] && (store_a - 0x01 <= store_a && (store_a - 0x01 < store_a && storage_map_b[arg0] - 0x01 < store_a))) {
                            store_a[storage_map_b[arg0] - 0x01] = store_a[store_a - 0x01];
                            storage_map_b[store_a[store_a - 0x01]] = storage_map_b[store_a[store_a - 0x01]];
                            if (store_a) {
                                store_a[store_a - 0x01] = 0;
                                store_a -= 0x01;
                                storage_map_b[arg0] = 0;
                                emit TokenUnregistered(arg0);
                            }
                        }
                    }
                }
            }
        }
        revert();
    }
    
    /// @custom:selector    0x56023336
    /// @custom:signature   Unresolved_56023336(address arg0) public pure
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_56023336(address arg0) public pure {
        require(true);
    }
    
    /// @custom:selector    0x5c9341c0
    /// @custom:signature   Unresolved_5c9341c0(address arg0) public pure
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_5c9341c0(address arg0) public pure {
        require(true);
    }
    
    /// @custom:selector    0x8490457e
    /// @custom:signature   Unresolved_8490457e(uint256 arg0, address arg1, uint256 arg2, uint256 arg3) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    function Unresolved_8490457e(uint256 arg0, address arg1, uint256 arg2, uint256 arg3) public {
        require(true);
        require(arg3 <= 0xffffffffffffffff);
        if (msg.data[0x04 + arg3] <= 0xffffffffffffffff && !(var_a + (0x3f + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & msg.data[0x04 + arg3] + 0x1f) & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < var_a | var_a + (0x3f + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & msg.data[0x04 + arg3] + 0x1f) & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) > 0xffffffffffffffff)) {
            uint256 var_a = var_a + (0x3f + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & msg.data[0x04 + arg3] + 0x1f) & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
            require(msg.data.length >= 0x20 + (msg.data[0x04 + arg3] + (0x04 + arg3)));
            uint256 var_c = msg.data[0x04 + arg3 + 0x20:0x04 + arg3 + 0x20 + msg.data[0x04 + arg3]];
            require(store_c - 0x02, CustomError_3ee5aeb5());
            store_c = 0x02;
            require(arg1, CustomError_5f15c9a7());
            require(0 - arg0, CustomError_88967d2f());
            require(block.timestamp <= arg2, CustomError_8baa579f());
            uint256 var_a = var_a + 0xc0;
            if (0x6fb5a99485621b695d5e895838ff882f41743a9a == address(this)) {
                require(block.chainid != 0x01, CustomError_900bb2c9());
                uint256 var_a = 0xc0 + var_a;
                require(!storage_map_d[keccak256(memory[var_a:var_a + 0x42])].field_0, CustomError_900bb2c9());
                if (var_v <= 0x7fffffffffffffffffffffffffffffff5d576e7357a4501ddfe92f46681b20a0) {
                    uint256 var_a = var_a + 0x20;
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
                        storage_map_d[keccak256(memory[var_a:var_a + 0x42])] = 0x01 | 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00 & storage_map_d[keccak256(memory[var_a:var_a + 0x42])];
                        (bool success, bytes memory ret0) = address(0x693aef0bbbc1060cd55c858485c8bd939fece281).Unresolved_ac4ab3fb(0); // staticcall
                        if (success) {
                            uint256 var_a = var_a + (ret0.length + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
                            if (var_a + ret0.length - var_a >= 0x20) {
                                require(var_r, CustomError_a35b150b());
                                require(address(this).balance >= arg0, CustomError_cf479181());
                                payable(address(arg1)).transfer(arg0);
                                require(success, CustomError_f4b3b1bc());
                                emit FundsTransferred(0, arg1, arg0);
                                store_c = 0x01;
                            }
                        }
                        revert();
                    }
                }
            }
        }
    }
    
    /// @custom:selector    0x84b0196e
    /// @custom:signature   Unresolved_84b0196e() public view returns (uint256)
    function Unresolved_84b0196e() public view returns (uint256) {
        if ((store_e & 0x01) - (store_e >> 0x01 < 0x20) && (store_e & 0x01) - (store_e >> 0x01 < 0x20)) {
            require(0x01 <= 0x1f, CustomError_b3512b0c());
            uint256 var_a = var_a + 0x20;
            return abi.encodePacked(0x0f00000000000000000000000000000000000000000000000000000000000000, 0xe0, var_a + 0xe0 + (var_k + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) + 0x20 - var_a, block.chainid, address(this), 0, var_a + 0xe0 + (var_k + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) + 0x20 + (var_k + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) + 0x20 - var_a, var_k, var_k, var_k);
        }
    }
    
    /// @custom:selector    0x881efde6
    /// @custom:signature   Unresolved_881efde6(address arg0) public pure
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_881efde6(address arg0) public pure {
        require(true);
    }
    
    /// @custom:selector    0xb211f9df
    /// @custom:signature   Unresolved_b211f9df(uint256 arg0, address arg1) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_b211f9df(uint256 arg0, address arg1) public {
        if (!msg.value && (arg0 <= 0xffffffffffffffff && (msg.data.length > 0x04 + arg0 + 0x1f && msg.data[0x04 + arg0] <= 0xffffffffffffffff))) {
            uint256 var_e = 0x40 + var_e;
            (bool success, bytes memory ret0) = address(0x693aef0bbbc1060cd55c858485c8bd939fece281).Unresolved_ac4ab3fb(msg.sender); // staticcall
            if (success) {
                uint256 var_e = var_e + (ret0.length + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
                if (var_e + ret0.length - var_e >= 0x20) {
                    require(var_k, CustomError_a35b150b());
                    require(msg.data[0x04 + arg0] <= 0x32, CustomError_bb1cb70b());
                    if (0 < msg.data[0x04 + arg0] && 0 < msg.data[0x04 + arg0]) {
                        require(0x20 + (0x04 + arg0) + 0x20 - (0x20 + (0x04 + arg0)) >= 0x20);
                        require(msg.data[0x20 + (0x04 + arg0)] == address(msg.data[0x20 + (0x04 + arg0)]));
                        require(address(msg.data[0x20 + (0x04 + arg0)]), CustomError_5f15c9a7());
                        require(!storage_map_b[address(msg.data[0x20 + (0x04 + arg0)])], CustomError_4f4b634e());
                    }
                }
            }
        }
        revert();
    }
    
    /// @custom:selector    0xc2bd0dc1
    /// @custom:signature   Unresolved_c2bd0dc1(uint256 arg0, address arg1) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_c2bd0dc1(uint256 arg0, address arg1) public {
        if (!msg.value) {
            uint256 var_e = 0x40 + var_e;
            (bool success, bytes memory ret0) = address(0x693aef0bbbc1060cd55c858485c8bd939fece281).Unresolved_ac4ab3fb(msg.sender); // staticcall
            if (success) {
                uint256 var_e = var_e + (ret0.length + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
                if (var_e + ret0.length - var_e >= 0x20) {
                    require(var_k, CustomError_a35b150b());
                    require(store_c - 0x02, CustomError_3ee5aeb5());
                    store_c = 0x02;
                    require(arg1, CustomError_5f15c9a7());
                    require(0 - arg0, CustomError_88967d2f());
                    require(address(this).balance >= arg0, CustomError_cf479181());
                    payable(address(arg1)).transfer(arg0);
                    require(success, CustomError_f4b3b1bc());
                    emit Event_c9272159(0, arg1, arg0);
                    store_c = 0x01;
                }
            }
        }
        revert();
    }
    
    /// @custom:selector    0xf978fd61
    /// @custom:signature   usedSignatures(bytes32 arg0) public view returns (bool)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function usedSignatures(bytes32 arg0) public view returns (bool) {
        return storage_map_d[arg0].field_0;
    }
}
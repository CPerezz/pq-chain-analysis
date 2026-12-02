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
    uint256 public constant NATIVE_ADDRESS = 1364068194842176056990105843868530818345537040110;
    uint256 public constant unresolved_ea0caee1 = 30;
    
    address store_j; // storage slot: 0x00
    bytes32 store_aj; // storage slot: 0x00
    bytes store_e; // storage slot: 0x02
    uint256 public signatureThreshold; // storage slot: 0x05
    bytes store_an; // storage slot: 0x08
    bytes store_m; // storage slot: 0x0a
    bytes store_l; // storage slot: 0x0c
    uint256 public nextSwapNonce; // storage slot: 0x0f
    bytes32 store_ac; // storage slot: 0x10
    uint8 store_a; // storage slot: 0x10
    bytes public tokenIdentifier; // storage slot: 0x11
    bytes store_n; // storage slot: 0x14
    bytes store_o; // storage slot: 0x15
    address public unresolved_7b103999; // storage slot: 0x16
    bytes32 store_z; // storage slot: 0x16
    uint256 public totalClaimableIntegratorFees; // storage slot: 0x1a
    uint256 public unresolved_795bffca; // storage slot: 0x1b
    bytes32 store_ae; // storage slot: storage_map_g[address(msg.data[arg0 + 0x24])] * 0x05 + keccak256(keccak256(address(msg.data[arg0 + 0x24]), 0x04)) + 0x01
    bytes32 store_af; // storage slot: storage_map_g[address(msg.data[arg0 + 0x24])] * 0x05 + keccak256(keccak256(address(msg.data[arg0 + 0x24]), 0x04)) + 0x02
    bytes32 store_ag; // storage slot: storage_map_g[address(msg.data[arg0 + 0x24])] * 0x05 + keccak256(keccak256(address(msg.data[arg0 + 0x24]), 0x04)) + 0x03
    bytes32 store_ah; // storage slot: storage_map_g[address(msg.data[arg0 + 0x24])] * 0x05 + keccak256(keccak256(address(msg.data[arg0 + 0x24]), 0x04)) + 0x04
    bytes32 store_u; // storage slot: storage_map_g[address(arg0)] * 0x05 + keccak256(keccak256(address(arg0), 0x04)) + 0x01
    bytes32 store_v; // storage slot: storage_map_g[address(arg0)] * 0x05 + keccak256(keccak256(address(arg0), 0x04)) + 0x02
    bytes32 store_w; // storage slot: storage_map_g[address(arg0)] * 0x05 + keccak256(keccak256(address(arg0), 0x04)) + 0x03
    bytes32 store_x; // storage slot: storage_map_g[address(arg0)] * 0x05 + keccak256(keccak256(address(arg0), 0x04)) + 0x04
    uint256 store_b; // storage slot: var_a
    
    mapping(address => mapping(bytes32 => bytes32)) storage_map_f; // storage slot: 0x01
    mapping(address => uint8) storage_map_d; // storage slot: 0x03
    mapping(address => bytes) storage_map_g; // storage slot: 0x04
    mapping(address => bytes32) storage_map_am; // storage slot: 0x07
    mapping(address => bytes32) storage_map_q; // storage slot: 0x09
    mapping(address => bytes32) storage_map_p; // storage slot: 0x0b
    mapping(uint256 => bytes32) storage_map_c; // storage slot: 0x0d
    mapping(uint256 => uint8) storage_map_r; // storage slot: 0x0e
    mapping(uint256 => uint256) storage_map_k; // storage slot: 0x12
    mapping(address => bytes32) storage_map_i; // storage slot: 0x13
    mapping(address => uint256) storage_map_ak; // storage slot: 0x17
    mapping(uint256 => bytes32) storage_map_ad; // storage slot: 0x18
    mapping(address => uint256) storage_map_ai; // storage slot: 0x19
    mapping(bytes32 => uint256) storage_map_y; // storage slot: 0x1c
    
    error InvalidRelayerAddress();
    event Event_0d755ae8();
    event Event_2dd70571();
    event Event_31e382eb();
    event Event_526578e6();
    event Event_5db9ee0a();
    event Event_6223aaf2();
    event Event_62e78cea();
    event Event_68dba119();
    event Event_8be0079c();
    event Event_e8cc8bb9();
    event FeeRateUpdated(uint256, uint256, uint256);
    event OperatorUpdated(address, bool);
    event RegistryUpdated(address, address);
    event RelayerUpdated(address, bool);
    event SignatureThresholdUpdated(uint256, uint256);
    event SignerUpdated(address, bool);
    event SwapLimitsUpdated(uint256, uint256);
    event TokenUpdated(uint256, address);
    
    /// @custom:selector    0x51c6590a
    /// @custom:signature   addLiquidity(uint256 arg0) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function addLiquidity(uint256 arg0) public payable {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x20);
        require(!store_a, CustomError_ab35696f());
        require(store_b != 0x02, CustomError_3ee5aeb5());
        store_b = 0x02;
        require(arg0, CustomError_2c5211c6());
        require(storage_map_c[block.chainid].field_0, CustomError_2c5211c6());
        (bool success, bytes memory ret0) = address(storage_map_c[block.chainid].field_0).Unresolved_23b872dd{ value: 0 }(msg.sender, address(this)); // call
        if (!(success & 0x23b872dd00000000000000000000000000000000000000000000000000000000 == 0x01)) {
            require(!success & 0x01, CustomError_5274afe7());
        } else {
            var_f = var_f;
            require(success, CustomError_5274afe7());
            if (!storage_map_d[msg.sender].field_0) {
                if (store_e < 0x010000000000000000) {
                    store_e += 0x01;
                }
            } else {
                if (storage_map_f[msg.sender][block.chainid].field_1.field_0 && storage_map_f[msg.sender][block.chainid] <= storage_map_f[msg.sender][block.chainid] + arg0) {
                    storage_map_f[msg.sender][block.chainid] += arg0;
                    if (!(var_f + 0xa0 > 0xffffffffffffffff | var_f + 0xa0 < var_f) && storage_map_g[msg.sender] < 0x010000000000000000) {
                        storage_map_g[msg.sender] += 0x01;
                    }
                }
            }
        }
    }
    
    /// @custom:selector    0x399570a3
    /// @custom:signature   availableBalance(uint256 arg0) public payable returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function availableBalance(uint256 arg0) public payable returns (uint256) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x20);
        (bool success, bytes memory ret0) = address(storage_map_c[arg0].field_0).Unresolved_70a08231(address(this)); // staticcall
        require(success);
        if (success) {
            if (!(var_e + 0x20 > 0xffffffffffffffff | var_e + 0x20 < var_e)) {
                uint256 var_e = var_e + 0x20;
                require(var_e + 0x20 - var_e >= 0x20);
                return 0;
            }
        } else {
            if (0 <= totalClaimableIntegratorFees) {
                return 0;
            } else {
                if (0 - totalClaimableIntegratorFees <= 0) {
                    return 0 - totalClaimableIntegratorFees;
                }
            }
        }
    }
    
    /// @custom:selector    0x4f84d9fd
    /// @custom:signature   calculateFee(uint256 arg0, uint256 arg1, address arg2) public view returns (bytes memory)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["address", "uint160", "bytes20", "int160"]
    function calculateFee(uint256 arg0, uint256 arg1, address arg2) public view returns (bytes memory) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x60);
        require(!(arg2 - arg2));
        if (!(var_c + 0x40 > 0xffffffffffffffff | var_c + 0x40 < var_c)) {
            var_e = storage_map_i[0x4e487b7100000000000000000000000000000000000000000000000000000000];
            if (!var_g) {
                return abi.encodePacked(0, arg1, 0);
            } else {
                if (arg1 * var_g / arg1 == var_g | !arg1 && arg1 - arg1 * var_g / 0x2710 <= arg1) {
                    uint256 var_h = arg1 * var_g / 0x2710;
                    return abi.encodePacked(var_h, arg1 - var_h, var_g);
                }
            }
        }
    }
    
    /// @custom:selector    0x95ccea67
    /// @custom:signature   emergencyWithdraw(address arg0, uint256 arg1) public payable returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function emergencyWithdraw(address arg0, uint256 arg1) public payable returns (uint256) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x40);
        require(!(arg0 - arg0));
        require(!(msg.sender - store_j), CustomError_118cdaa7());
        if (arg0) {
            (bool success, bytes memory ret0) = address(arg0).Unresolved_70a08231(address(this)); // staticcall
            require(success);
            if (success) {
                if (!(var_e + 0x20 > 0xffffffffffffffff | var_e + 0x20 < var_e)) {
                    uint256 var_e = var_e + 0x20;
                    require(var_e + 0x20 - var_e >= 0x20);
                    require(var_f, CustomError_bb55fd27());
                }
            } else {
                require(0, CustomError_bb55fd27());
                require(arg1 <= 0, CustomError_bb55fd27());
                (bool success, bytes memory ret0) = address(arg0).Unresolved_a9059cbb{ value: 0 }(store_j, arg1); // call
                if (!(success & 0xa9059cbb00000000000000000000000000000000000000000000000000000000 == 0x01)) {
                    require(!(!success & 0x01));
                    require(!ret0.length & arg0.code.length & success, CustomError_5274afe7());
                } else {
                    require(success, CustomError_5274afe7());
                }
                return ;
            }
        } else {
            require(address(this).balance, CustomError_bb55fd27());
            require(address(this).balance >= arg1, CustomError_bb55fd27());
            payable(address(store_j)).transfer(arg1);
            if (!ret0.length) {
                require(success, CustomError_3022f2e4());
                return ;
            }
        }
    }
    
    /// @custom:selector    0x389ffd61
    /// @custom:signature   getAllLiquidityProviders() public view returns (bytes memory)
    function getAllLiquidityProviders() public view returns (bytes memory) {
        require(msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc >= 0);
        if (!(var_c + (var_c + 0x20 - var_c + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) > 0xffffffffffffffff | var_c + (var_c + 0x20 - var_c + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < var_c)) {
            return abi.encodePacked(0x20, var_g);
        }
    }
    
    /// @custom:selector    0xd2aaef4e
    /// @custom:signature   getFeeRate(uint256 arg0) public view returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function getFeeRate(uint256 arg0) public view returns (uint256) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x20);
        var_c = storage_map_k[arg0];
        return var_c;
    }
    
    /// @custom:selector    0x740ad12a
    /// @custom:signature   getLiquidity(address arg0, uint256 arg1) public view returns (bool)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function getLiquidity(address arg0, uint256 arg1) public view returns (bool) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x40);
        require(!(arg0 - arg0));
        if (!(var_c + 0x40 > 0xffffffffffffffff | var_c + 0x40 < var_c)) {
            var_e = storage_map_f[arg0][arg1];
            return abi.encodePacked(var_h, var_j);
        }
    }
    
    /// @custom:selector    0xcca2e03f
    /// @custom:signature   getLiquidityProviders(uint256 arg0, uint256 arg1) public view returns (bytes memory)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function getLiquidityProviders(uint256 arg0, uint256 arg1) public view returns (bytes memory) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x40);
        if (arg0 <= arg0 + arg1 && (store_e - arg0 <= store_e && (store_e - arg0 <= 0xffffffffffffffff && (!(var_c + (0x20 + (store_e - arg0 << 0x05) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) > 0xffffffffffffffff | var_c + (0x20 + (store_e - arg0 << 0x05) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < var_c) && (store_e - arg0 <= 0xffffffffffffffff && 0 >= store_e - arg0))))) {
            return abi.encodePacked(0x20, var_h);
        }
    }
    
    /// @custom:selector    0x27a099d8
    /// @custom:signature   getOperators() public view returns (bytes memory)
    function getOperators() public view returns (bytes memory) {
        require(msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc >= 0);
        if (!(var_c + (var_c + 0x20 - var_c + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) > 0xffffffffffffffff | var_c + (var_c + 0x20 - var_c + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < var_c)) {
            return abi.encodePacked(0x20, var_g);
        }
    }
    
    /// @custom:selector    0xed1375d5
    /// @custom:signature   getPoolBalance(uint256 arg0) public payable returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function getPoolBalance(uint256 arg0) public payable returns (uint256) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x20);
        if (storage_map_c[arg0].field_0) {
            (bool success, bytes memory ret0) = address(storage_map_c[arg0].field_0).Unresolved_70a08231(address(this)); // staticcall
            require(success);
            if (success) {
                if (!(var_e + 0x20 > 0xffffffffffffffff | var_e + 0x20 < var_e)) {
                    uint256 var_e = var_e + 0x20;
                    require(var_e + 0x20 - var_e >= 0x20);
                    return var_h;
                }
            } else {
                return 0;
            }
        } else {
            return address(this).balance;
        }
    }
    
    /// @custom:selector    0x179ff4b2
    /// @custom:signature   getRelayers() public view returns (bytes memory)
    function getRelayers() public view returns (bytes memory) {
        require(msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc >= 0);
        if (!(var_c + (var_c + 0x20 - var_c + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) > 0xffffffffffffffff | var_c + (var_c + 0x20 - var_c + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < var_c)) {
            return abi.encodePacked(0x20, var_g);
        }
    }
    
    /// @custom:selector    0x2a50cf31
    /// @custom:signature   getSwapLimits() public view returns (bytes memory)
    function getSwapLimits() public view returns (bytes memory) {
        require(msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc >= 0);
        return abi.encodePacked(store_n, store_o);
    }
    
    /// @custom:selector    0xc71c5ef3
    /// @custom:signature   getUserLiquidityHistory(address arg0) public view returns (bytes memory)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function getUserLiquidityHistory(address arg0) public view returns (bytes memory) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x20);
        require(!(arg0 - arg0));
        if (storage_map_g[arg0] <= 0xffffffffffffffff && !(var_d + (0x20 + (storage_map_g[arg0] << 0x05) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) > 0xffffffffffffffff | var_d + (0x20 + (storage_map_g[arg0] << 0x05) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < var_d)) {
            uint256 var_d = var_d + (0x20 + (storage_map_g[0x4e487b7100000000000000000000000000000000000000000000000000000000] << 0x05) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
            if (0 >= storage_map_g[arg0] && 0 >= var_h) {
                return abi.encodePacked(0x20, var_h);
            }
        }
    }
    
    /// @custom:selector    0x6d70f7ae
    /// @custom:signature   isOperator(address arg0) public view returns (bool)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function isOperator(address arg0) public view returns (bool) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x20);
        require(!(arg0 - arg0));
        var_c = storage_map_p[arg0].field_0;
        return var_c;
    }
    
    /// @custom:selector    0x541d5548
    /// @custom:signature   isRelayer(address arg0) public view returns (bool)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function isRelayer(address arg0) public view returns (bool) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x20);
        require(!(arg0 - arg0));
        var_c = storage_map_q[arg0].field_0;
        return var_c;
    }
    
    /// @custom:selector    0x4ff66ca8
    /// @custom:signature   isSwapIdUsed(bytes32 arg0) public payable returns (bool)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function isSwapIdUsed(bytes32 arg0) public payable returns (bool) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x20);
        if (!storage_map_r[arg0].field_0) {
            if (unresolved_7b103999) {
                (bool success, bytes memory ret0) = address(unresolved_7b103999).Unresolved_4ff66ca8(arg0); // staticcall
                require(success);
                if (success) {
                    if (!(var_e + 0x20 > 0xffffffffffffffff | var_e + 0x20 < var_e)) {
                        uint256 var_e = var_e + 0x20;
                        require(var_e + 0x20 - var_e >= 0x20);
                        require(!(var_g - var_g));
                        return var_g;
                    }
                } else {
                    return false;
                }
            } else {
                return unresolved_7b103999;
            }
        } else {
            var_c = storage_map_r[arg0].field_0;
            return var_c;
        }
    }
    
    /// @custom:selector    0xcce987d4
    /// @custom:signature   maxSwapAmount() public view returns (uint256)
    function maxSwapAmount() public view returns (uint256) {
        require(msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc >= 0);
        return store_o;
    }
    
    /// @custom:selector    0x338246e2
    /// @custom:signature   minSwapAmount() public view returns (uint256)
    function minSwapAmount() public view returns (uint256) {
        require(msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc >= 0);
        return store_n;
    }
    
    /// @custom:selector    0x11d93fb4
    /// @custom:signature   rebalanceDeposit(address arg0, uint256 arg1) public returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function rebalanceDeposit(address arg0, uint256 arg1) public returns (uint256) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x40);
        require(!(arg0 - arg0));
        require(storage_map_p[msg.sender].field_0, CustomError_3d9adf1c());
        require(store_b != 0x02, CustomError_3ee5aeb5());
        store_b = 0x02;
        if (arg0) {
            require(arg1, CustomError_2c5211c6());
            (bool success, bytes memory ret0) = address(arg0).Unresolved_23b872dd{ value: 0 }(msg.sender, address(this)); // call
            if (!(success & 0x23b872dd00000000000000000000000000000000000000000000000000000000 == 0x01)) {
                require(!(!success & 0x01));
                require(!ret0.length & arg0.code.length & success, CustomError_5274afe7());
            } else {
                require(success, CustomError_5274afe7());
            }
            emit Event_0d755ae8(arg0, msg.sender, arg1, block.timestamp);
        } else {
            require(msg.value, CustomError_2c5211c6());
            emit Event_0d755ae8(arg0, msg.sender, msg.value, block.timestamp);
        }
        store_b = 0x01;
        return ;
    }
    
    /// @custom:selector    0x771f7c19
    /// @custom:signature   rebalanceWithdraw(address arg0, address arg1, uint256 arg2) public payable returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    function rebalanceWithdraw(address arg0, address arg1, uint256 arg2) public payable returns (uint256) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x60);
        require(!(arg0 - arg0));
        require(!(arg1 - arg1));
        require(storage_map_p[msg.sender].field_0, CustomError_3d9adf1c());
        require(store_b != 0x02, CustomError_3ee5aeb5());
        store_b = 0x02;
        require(storage_map_p[arg1].field_0, CustomError_3d9adf1c());
        require(arg2, CustomError_2c5211c6());
        if (arg0) {
            (bool success, bytes memory ret0) = address(arg0).Unresolved_70a08231(address(this)); // staticcall
            require(success);
            if (success) {
                if (!(var_e + 0x20 > 0xffffffffffffffff | var_e + 0x20 < var_e)) {
                    uint256 var_e = var_e + 0x20;
                    require(var_e + 0x20 - var_e < 0x20);
                }
            } else {
                require(0 >= arg2, CustomError_bb55fd27());
                (bool success, bytes memory ret0) = address(arg0).Unresolved_a9059cbb{ value: 0 }(arg1, arg2, var_h); // call
                if (!(success & 0xa9059cbb00000000000000000000000000000000000000000000000000000000 == 0x01)) {
                    require(!(!success & 0x01));
                    require(!ret0.length & arg0.code.length & success, CustomError_5274afe7());
                } else {
                    require(success, CustomError_5274afe7());
                }
                emit Event_68dba119(arg0, arg0, arg2, block.timestamp);
                store_b = 0x01;
                return ;
            }
        } else {
            require(address(this).balance >= arg2, CustomError_bb55fd27());
            payable(address(arg0)).transfer(arg2);
            if (!ret0.length) {
                require(success, CustomError_3022f2e4());
                emit Event_68dba119(arg0, arg0, arg2, block.timestamp);
                store_b = 0x01;
                return ;
            }
        }
    }
    
    /// @custom:selector    0x9c8f9f23
    /// @custom:signature   removeLiquidity(uint256 arg0) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function removeLiquidity(uint256 arg0) public payable {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x20);
        require(!store_a, CustomError_ab35696f());
        require(store_b != 0x02, CustomError_3ee5aeb5());
        store_b = 0x02;
        require(arg0, CustomError_2c5211c6());
        if (!(var_c + 0x40 > 0xffffffffffffffff | var_c + 0x40 < var_c)) {
            uint256 var_c = var_c + 0x40;
            var_e = storage_map_f[msg.sender][block.chainid];
            require(var_g, CustomError_c301e07e());
            require(arg0 <= var_h, CustomError_bb55fd27());
            require(storage_map_f[msg.sender][block.chainid].field_1.field_0, CustomError_c301e07e());
            require(storage_map_f[msg.sender][block.chainid] >= arg0, CustomError_bb55fd27());
            if (storage_map_f[msg.sender][block.chainid] - arg0 <= storage_map_f[msg.sender][block.chainid] && (!(var_c + 0xa0 > 0xffffffffffffffff | var_c + 0xa0 < var_c) && storage_map_g[msg.sender] < 0x010000000000000000)) {
                storage_map_g[msg.sender] += 0x01;
            }
        }
    }
    
    /// @custom:selector    0xf2d2a751
    /// @custom:signature   setFeeRate(uint256 arg0, uint256 arg1) public payable returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function setFeeRate(uint256 arg0, uint256 arg1) public payable returns (uint256) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x40);
        require(!(msg.sender - store_j), CustomError_118cdaa7());
        require(arg1 <= 0x03e8, CustomError_e30ce51e());
        storage_map_k[arg0] = arg1;
        var_e = storage_map_k[arg0];
        emit FeeRateUpdated(arg0, var_e, arg1);
        return ;
    }
    
    /// @custom:selector    0xf4069cba
    /// @custom:signature   setLiquidity(address arg0, uint256 arg1) public payable returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function setLiquidity(address arg0, uint256 arg1) public payable returns (uint256) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x40);
        require(!(arg0 - arg0));
        require(!(msg.sender - store_j), CustomError_118cdaa7());
        require(!store_a, CustomError_ab35696f());
        require(arg0, CustomError_9c8d2cd2());
        if (!(var_d + 0x40 > 0xffffffffffffffff | var_d + 0x40 < var_d)) {
            uint256 var_d = var_d + 0x40;
            var_e = storage_map_f[arg0][block.chainid];
            require(arg0, CustomError_a00b9822());
            require(arg1, CustomError_2c5211c6());
            if (!storage_map_d[arg0].field_0) {
                if (store_e < 0x010000000000000000) {
                    store_e += 0x01;
                }
            } else {
                if (!(var_d + 0x40 > 0xffffffffffffffff | var_d + 0x40 < var_d)) {
                    uint256 var_d = var_d + 0x40;
                    var_i.field_1 = uint8(var_j) | var_i.field_1 & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00;
                    if (!(var_d + 0xa0 > 0xffffffffffffffff | var_d + 0xa0 < var_d)) {
                        uint256 var_d = var_d + 0xa0;
                        if (storage_map_g[arg0] < 0x010000000000000000) {
                            storage_map_g[0x4e487b7100000000000000000000000000000000000000000000000000000000] += 0x01;
                            if (storage_map_g[arg0] < storage_map_g[arg0] + 0x01 && (0x03 > var_i && 0x03 > var_i)) {
                                storage_map_g[arg0][storage_map_g[arg0] * 0x05] = uint8(var_i) | storage_map_g[arg0][storage_map_g[arg0] * 0x05] & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00;
                                store_u = var_j;
                                store_v = var_p;
                                store_w = var_q;
                                store_x = var_r;
                                emit Event_e8cc8bb9(arg0, block.chainid, arg1);
                                if (arg1 > var_i && (arg1 - var_i <= arg1 && storage_map_y[block.chainid] <= storage_map_y[block.chainid] + (arg1 - var_i))) {
                                    storage_map_y[block.chainid] += arg1 - var_i;
                                    (bool success, bytes memory ret0) = address(storage_map_c[block.chainid].field_0).Unresolved_70a08231(address(this), var_v); // staticcall
                                    require(success);
                                    if (success) {
                                        if (!(var_d + 0x20 > 0xffffffffffffffff | var_d + 0x20 < var_d)) {
                                            uint256 var_d = var_d + 0x20;
                                            require(var_d + 0x20 - var_d < 0x20);
                                        }
                                    } else {
                                        require(0 >= storage_map_c[block.chainid], CustomError_73df82e0());
                                        return ;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
    }
    
    /// @custom:selector    0xa91ee0dc
    /// @custom:signature   setRegistry(address arg0) public payable returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function setRegistry(address arg0) public payable returns (uint256) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x20);
        require(!(arg0 - arg0));
        require(!(msg.sender - store_j), CustomError_118cdaa7());
        require(arg0, CustomError_7bfd2e83());
        require(!unresolved_7b103999, CustomError_07a554d9());
        store_z = arg0 | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_z;
        emit RegistryUpdated(unresolved_7b103999, arg0);
        return ;
    }
    
    /// @custom:selector    0xbbde5374
    /// @custom:signature   setSignatureThreshold(uint256 arg0) public payable returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function setSignatureThreshold(uint256 arg0) public payable returns (uint256) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x20);
        require(!(msg.sender - store_j), CustomError_118cdaa7());
        require(arg0, CustomError_aabd5a09());
        require(arg0 <= 0x0a, CustomError_e56d58cf());
        signatureThreshold = arg0;
        emit SignatureThresholdUpdated(signatureThreshold, arg0);
        return ;
    }
    
    /// @custom:selector    0x940cc475
    /// @custom:signature   setSwapLimits(uint256 arg0, uint256 arg1) public payable returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function setSwapLimits(uint256 arg0, uint256 arg1) public payable returns (uint256) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x40);
        require(!(msg.sender - store_j), CustomError_118cdaa7());
        require(arg0 <= arg1, CustomError_4d66d3ef());
        store_n = arg0;
        store_o = arg1;
        emit SwapLimitsUpdated(arg0, arg1);
        return ;
    }
    
    /// @custom:selector    0xaf906cf3
    /// @custom:signature   setToken(uint256 arg0, address arg1) public payable returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    function setToken(uint256 arg0, address arg1) public payable returns (uint256) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x40);
        require(!(arg1 - arg1));
        require(!(msg.sender - store_j), CustomError_118cdaa7());
        require(arg1, CustomError_1eb00b06());
        if (storage_map_c[arg0].field_0) {
            (bool success, bytes memory ret0) = address(storage_map_c[arg0].field_0).Unresolved_70a08231(address(this)); // staticcall
            require(success);
            if (success) {
                if (!(var_f + 0x20 > 0xffffffffffffffff | var_f + 0x20 < var_f)) {
                    uint256 var_f = var_f + 0x20;
                    require(var_f + 0x20 - var_f >= 0x20);
                    require(!var_g, CustomError_b7d6d81e());
                    storage_map_c[arg0] = var_h | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & storage_map_c[arg0];
                    emit TokenUpdated(arg0, arg0);
                    return ;
                }
            } else {
                storage_map_c[arg0] = arg0 | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & storage_map_c[arg0];
                emit TokenUpdated(arg0, arg1);
                return ;
            }
        } else {
            storage_map_c[arg0] = arg1 | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & storage_map_c[arg0];
            emit TokenUpdated(arg0, arg1);
            return ;
        }
    }
    
    /// @custom:selector    0x095ff22d
    /// @custom:signature   Unresolved_095ff22d(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3, address arg4, address arg5) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg5 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_095ff22d(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3, address arg4, address arg5) public payable {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0xc0);
        require(arg2 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg2] <= 0xffffffffffffffff);
        require(arg3 < 0x03);
        require(!(arg4 - arg4));
        require(!store_a, CustomError_ab35696f());
        require(store_b != 0x02, CustomError_3ee5aeb5());
        store_b = 0x02;
        if (0x03 > arg3) {
            require(arg3, CustomError_9c8d2cd2());
            if (0x03 > arg3) {
                require(!(msg.data[0x04 + arg2] - 0x20), CustomError_9c8d2cd2());
                require(arg4, CustomError_8562eb45());
                require(arg1, CustomError_2c5211c6());
                require(arg0, CustomError_7a47c9a2());
                require(block.chainid != arg0, CustomError_56f1a2f0());
                require(arg1 >= store_n, CustomError_2fcd1a0f());
                require(arg1 <= store_o, CustomError_ea5d71ed());
                require(unresolved_7b103999, CustomError_e048e710());
                require(arg5 <= 0xffffffffffffffffffffffffffffffffffffffff, CustomError_bba61778());
                (bool success, bytes memory ret0) = address(unresolved_7b103999).Unresolved_eb26cec7(arg5); // staticcall
                require(success);
                if (!success) {
                    require(var_f, CustomError_0ee8b4d7());
                    require(uint16(0x0ee8b4d700000000000000000000000000000000000000000000000000000000) <= 0x1e, CustomError_3d2d12bf());
                    require(storage_map_c[block.chainid].field_0, CustomError_2c5211c6());
                    (bool success, bytes memory ret0) = address(storage_map_c[block.chainid].field_0).Unresolved_23b872dd{ value: 0 }(msg.sender, address(this)); // call
                    if (!(success & 0x23b872dd00000000000000000000000000000000000000000000000000000000 == 0x01)) {
                        require(!success & 0x01, CustomError_5274afe7());
                    } else {
                        var_f = var_f;
                        require(success, CustomError_5274afe7());
                        if (nextSwapNonce != type(uint256).max) {
                            nextSwapNonce += 0x01;
                        }
                    }
                }
            }
        }
    }
    
    /// @custom:selector    0x161f9a49
    /// @custom:signature   Unresolved_161f9a49(address arg0, uint256 arg1) public payable returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_161f9a49(address arg0, uint256 arg1) public payable returns (uint256) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x40);
        require(!(arg0 - arg0));
        require(!(msg.sender - store_j), CustomError_118cdaa7());
        require(arg0, CustomError_1eb00b06());
        require(arg1 <= 0x03e8, CustomError_e30ce51e());
        if (!(var_d + 0x40 > 0xffffffffffffffff | var_d + 0x40 < var_d)) {
            storage_map_i[arg0] = var_g;
            storage_map_i[arg0].field_1 = uint8(var_h) | storage_map_i[arg0].field_1 & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00;
            var_i = storage_map_i[arg0];
            emit Event_31e382eb(arg0, var_i, arg1);
            return ;
        }
    }
    
    /// @custom:selector    0x272f9c0b
    /// @custom:signature   Unresolved_272f9c0b(address arg0) public view returns (bool)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_272f9c0b(address arg0) public view returns (bool) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x20);
        require(!(arg0 - arg0));
        var_c = storage_map_i[arg0];
        return abi.encodePacked(var_c, var_c.field_1.field_0);
    }
    
    /// @custom:selector    0x2afe93f6
    /// @custom:signature   Unresolved_2afe93f6() public view returns (uint256)
    function Unresolved_2afe93f6() public view returns (uint256) {
        require(msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc >= 0);
        return store_e;
    }
    
    /// @custom:selector    0x3f4ba83a
    /// @custom:signature   Unresolved_3f4ba83a() public payable returns (uint256)
    function Unresolved_3f4ba83a() public payable returns (uint256) {
        require(msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc >= 0);
        require(!(msg.sender - store_j), CustomError_118cdaa7());
        require(store_a, CustomError_6cd60201());
        store_ac = 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00 & store_ac;
        emit Event_5db9ee0a(msg.sender);
        return ;
    }
    
    /// @custom:selector    0x4321b8b5
    /// @custom:signature   Unresolved_4321b8b5(uint256 arg0) public view returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_4321b8b5(uint256 arg0) public view returns (uint256) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x20);
        var_c = storage_map_ad[arg0];
        return var_c;
    }
    
    /// @custom:selector    0x47807ab8
    /// @custom:signature   Unresolved_47807ab8(uint256 arg0, address arg1, uint256 arg2) public payable returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    function Unresolved_47807ab8(uint256 arg0, address arg1, uint256 arg2) public payable returns (uint256) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x20);
        require(arg0 <= 0xffffffffffffffff);
        require(arg0 + 0x23 < msg.data.length);
        require(msg.data[0x04 + arg0] <= 0xffffffffffffffff);
        require((msg.data[0x04 + arg0] << 0x06) + arg0 + 0x24 <= msg.data.length);
        require(!(msg.sender - store_j), CustomError_118cdaa7());
        require(!store_a, CustomError_ab35696f());
        require(msg.data[0x04 + arg0], CustomError_e5239090());
        if (0 < msg.data[0x04 + arg0]) {
            if (0 < msg.data[0x04 + arg0]) {
                require(!(msg.data[arg0 + 0x24] - address(msg.data[arg0 + 0x24])));
                if (0 < msg.data[0x04 + arg0]) {
                    require(address(msg.data[arg0 + 0x24]), CustomError_9c8d2cd2());
                    if (!(var_d + 0x40 > 0xffffffffffffffff | var_d + 0x40 < var_d)) {
                        uint256 var_d = var_d + 0x40;
                        require(address(msg.data[arg0 + 0x24]), CustomError_a00b9822());
                        require(msg.data[arg0 + 0x24 + 0x20], CustomError_2c5211c6());
                        if (!storage_map_d[address(msg.data[arg0 + 0x24])].field_0) {
                            if (store_e < 0x010000000000000000) {
                                store_e += 0x01;
                            }
                        } else {
                            if (!(var_d + 0x40 > 0xffffffffffffffff | var_d + 0x40 < var_d)) {
                                uint256 var_d = var_d + 0x40;
                                storage_map_f[address(msg.data[arg0 + 0x24])][block.chainid] = var_i;
                                storage_map_f[address(msg.data[arg0 + 0x24])][block.chainid].field_1 = uint8(var_j) | storage_map_f[address(msg.data[arg0 + 0x24])][block.chainid].field_1 & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00;
                                if (!(var_d + 0xa0 > 0xffffffffffffffff | var_d + 0xa0 < var_d)) {
                                    uint256 var_d = var_d + 0xa0;
                                    if (storage_map_g[address(msg.data[arg0 + 0x24])] < 0x010000000000000000) {
                                        storage_map_g[0x4e487b7100000000000000000000000000000000000000000000000000000000] += 0x01;
                                        if (storage_map_g[address(msg.data[arg0 + 0x24])] < storage_map_g[address(msg.data[arg0 + 0x24])] + 0x01 && (0x03 > var_i && 0x03 > var_i)) {
                                            storage_map_g[address(msg.data[arg0 + 0x24])][storage_map_g[address(msg.data[arg0 + 0x24])] * 0x05] = uint8(var_i) | storage_map_g[address(msg.data[arg0 + 0x24])][storage_map_g[address(msg.data[arg0 + 0x24])] * 0x05] & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00;
                                            store_ae = var_j;
                                            store_af = var_p;
                                            store_ag = var_q;
                                            store_ah = var_r;
                                            uint256 var_t = msg.data[arg0 + 0x24 + 0x20];
                                            emit Event_e8cc8bb9(address(msg.data[arg0 + 0x24]), block.chainid, var_t);
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
        } else {
            (bool success, bytes memory ret0) = address(storage_map_c[block.chainid].field_0).Unresolved_70a08231(address(this), var_v); // staticcall
            require(success);
            if (success) {
                if (!(var_d + 0x20 > 0xffffffffffffffff | var_d + 0x20 < var_d)) {
                    uint256 var_d = var_d + 0x20;
                    require(var_d + 0x20 - var_d < 0x20);
                }
            } else {
                require(0 >= storage_map_c[block.chainid], CustomError_73df82e0());
                return ;
            }
        }
    }
    
    /// @custom:selector    0x4d7f42f4
    /// @custom:signature   Unresolved_4d7f42f4(uint256 arg0) public view returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_4d7f42f4(uint256 arg0) public view returns (uint256) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x20);
        var_c = storage_map_ai[arg0];
        return var_c;
    }
    
    /// @custom:selector    0x558a7297
    /// @custom:signature   Unresolved_558a7297(address arg0, uint256 arg1) public payable returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_558a7297(address arg0, uint256 arg1) public payable returns (uint256) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x40);
        require(!(arg0 - arg0));
        require(!(arg1 - arg1));
        require(!(msg.sender - store_j), CustomError_118cdaa7());
        require(arg0, CustomError_eb32d3bf());
        if (!arg1) {
            require(storage_map_p[arg0].field_0, CustomError_ae4207eb());
            storage_map_p[var_d] = 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00 & storage_map_p[var_d];
            if (0 >= store_l) {
                emit OperatorUpdated(arg0, arg1);
                return ;
            }
        } else {
            require(!storage_map_p[arg0].field_0, CustomError_289c9494());
            storage_map_p[arg0] = 0x01 | 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00 & storage_map_p[arg0];
            if (store_l < 0x010000000000000000) {
                store_l += 0x01;
                if (store_l < store_l) {
                    store_l[store_l] = 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_l[store_l] | arg0;
                    emit OperatorUpdated(arg0, arg1);
                    return ;
                }
            }
        }
    }
    
    /// @custom:selector    0x5b30b8e5
    /// @custom:signature   Unresolved_5b30b8e5(uint256 arg0, uint256 arg1) public view returns (bytes memory)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_5b30b8e5(uint256 arg0, uint256 arg1) public view returns (bytes memory) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x20);
        require(arg0 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg0] <= 0xffffffffffffffff);
        require((msg.data[0x04 + arg0] << 0x05) + (0x04 + arg0) + 0x20 <= msg.data.length);
        if (msg.data[0x04 + arg0] <= 0xffffffffffffffff && !(var_c + (0x20 + (msg.data[0x04 + arg0] << 0x05) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) > 0xffffffffffffffff | var_c + (0x20 + (msg.data[0x04 + arg0] << 0x05) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < var_c)) {
            uint256 var_d = msg.data[0x04 + arg0];
            if (msg.data[0x04 + arg0] <= 0xffffffffffffffff) {
                return abi.encodePacked(0x20, var_h);
            }
        }
    }
    
    /// @custom:selector    0x5c975abb
    /// @custom:signature   Unresolved_5c975abb() public view returns (bool)
    function Unresolved_5c975abb() public view returns (bool) {
        require(msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc >= 0);
        return store_a;
    }
    
    /// @custom:selector    0x6119659d
    /// @custom:signature   Unresolved_6119659d(address arg0) public view returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_6119659d(address arg0) public view returns (uint256) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x20);
        require(!(arg0 - arg0));
        var_c = storage_map_g[arg0];
        return var_c;
    }
    
    /// @custom:selector    0x715018a6
    /// @custom:signature   Unresolved_715018a6() public payable returns (uint256)
    function Unresolved_715018a6() public payable returns (uint256) {
        require(msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc >= 0);
        require(!(msg.sender - store_j), CustomError_118cdaa7());
        store_aj = store_aj & 0xffffffffffffffffffffffff0000000000000000000000000000000000000000;
        emit Event_8be0079c(store_j, 0);
        return ;
    }
    
    /// @custom:selector    0x761dc663
    /// @custom:signature   Unresolved_761dc663(address arg0) public payable returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_761dc663(address arg0) public payable returns (uint256) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x20);
        require(store_b != 0x02, CustomError_3ee5aeb5());
        store_b = 0x02;
        require(unresolved_7b103999, CustomError_e048e710());
        require(arg0 <= 0xffffffffffffffffffffffffffffffffffffffff, CustomError_bba61778());
        (bool success, bytes memory ret0) = address(unresolved_7b103999).Unresolved_eb26cec7(arg0); // staticcall
        require(success);
        if (!success) {
            require(var_d, CustomError_0ee8b4d7());
            require(msg.sender != arg0, CustomError_c8e8d392());
            require(storage_map_p[msg.sender].field_0, CustomError_c8e8d392());
            if (!storage_map_ak[arg0]) {
                store_b = 0x01;
                return 0;
            } else {
                require(storage_map_ak[arg0] >= unresolved_795bffca, CustomError_3d60b8b0());
                storage_map_ak[arg0] = 0;
                if (storage_map_ai[arg0] <= storage_map_ai[arg0] + storage_map_ai[arg0]) {
                    storage_map_ai[arg0] += storage_map_ai[arg0];
                    if (totalClaimableIntegratorFees - storage_map_ai[arg0] <= totalClaimableIntegratorFees) {
                        totalClaimableIntegratorFees -= storage_map_ai[arg0];
                        if (storage_map_c[block.chainid].field_0) {
                            if (storage_map_c[block.chainid].field_0) {
                                var_f = storage_map_c[block.chainid];
                                (bool success, bytes memory ret0) = address(storage_map_c[block.chainid].field_0).Unresolved_a9059cbb{ value: 0 }(arg0, var_f); // call
                                if (!(success & 0xa9059cbb00000000000000000000000000000000000000000000000000000000 == 0x01)) {
                                    require(!(!success & 0x01));
                                    require(!ret0.length & storage_map_c[block.chainid].field_0.field_0.code.length & success, CustomError_5274afe7());
                                } else {
                                    require(success, CustomError_5274afe7());
                                }
                                emit Event_526578e6(arg0, storage_map_c[block.chainid].field_0.field_0, arg0, storage_map_c[block.chainid], msg.sender);
                                store_b = 0x01;
                                return storage_map_c[block.chainid];
                            } else {
                                payable(address(arg0)).transfer(storage_map_c[block.chainid]);
                                if (!ret0.length) {
                                    require(success, CustomError_3022f2e4());
                                    emit Event_526578e6(arg0, storage_map_c[block.chainid].field_0.field_0, arg0, storage_map_c[block.chainid], msg.sender);
                                    store_b = 0x01;
                                    return storage_map_c[block.chainid];
                                }
                            }
                        } else {
                            if (storage_map_c[block.chainid].field_0) {
                                var_f = storage_map_c[block.chainid];
                                (bool success, bytes memory ret0) = address(storage_map_c[block.chainid].field_0).Unresolved_a9059cbb{ value: 0 }(arg0, var_f, var_i); // call
                                if (!(success & 0xa9059cbb00000000000000000000000000000000000000000000000000000000 == 0x01)) {
                                    require(!(!success & 0x01));
                                    require(!ret0.length & storage_map_c[block.chainid].field_0.field_0.code.length & success, CustomError_5274afe7());
                                    emit Event_526578e6(arg0, 0xeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee, arg0, storage_map_c[block.chainid], msg.sender);
                                    store_b = 0x01;
                                    return storage_map_c[block.chainid];
                                } else {
                                    require(success, CustomError_5274afe7());
                                    var_b = storage_map_c[block.chainid];
                                    emit Event_526578e6(arg0, 0xeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee, arg0, var_b, msg.sender);
                                    store_b = 0x01;
                                    var_b = storage_map_c[block.chainid];
                                    return var_b;
                                }
                            } else {
                                payable(address(arg0)).transfer(var_b);
                                if (!ret0.length) {
                                    require(success, CustomError_3022f2e4());
                                    var_b = storage_map_c[block.chainid];
                                    emit Event_526578e6(arg0, 0xeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee, arg0, var_b, msg.sender);
                                    store_b = 0x01;
                                    var_b = storage_map_c[block.chainid];
                                    return var_b;
                                }
                            }
                        }
                    }
                }
            }
        }
    }
    
    /// @custom:selector    0x7c66d142
    /// @custom:signature   Unresolved_7c66d142(uint256 arg0) public view returns (address)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_7c66d142(uint256 arg0) public view returns (address) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x20);
        var_c = storage_map_c[arg0].field_0;
        return var_c;
    }
    
    /// @custom:selector    0x7df73e27
    /// @custom:signature   Unresolved_7df73e27(address arg0) public view returns (bool)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_7df73e27(address arg0) public view returns (bool) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x20);
        require(!(arg0 - arg0));
        var_c = storage_map_am[arg0].field_0;
        return var_c;
    }
    
    /// @custom:selector    0x81f74639
    /// @custom:signature   Unresolved_81f74639(address arg0) public view returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_81f74639(address arg0) public view returns (uint256) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x20);
        require(!(arg0 - arg0));
        var_c = storage_map_i[arg0];
        return var_c;
    }
    
    /// @custom:selector    0x83fc3c2f
    /// @custom:signature   Unresolved_83fc3c2f(uint256 arg0) public payable returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_83fc3c2f(uint256 arg0) public payable returns (uint256) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x20);
        require(!(msg.sender - store_j), CustomError_118cdaa7());
        unresolved_795bffca = arg0;
        emit Event_2dd70571(unresolved_795bffca, arg0);
        return ;
    }
    
    /// @custom:selector    0x8456cb59
    /// @custom:signature   Unresolved_8456cb59() public payable returns (uint256)
    function Unresolved_8456cb59() public payable returns (uint256) {
        require(msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc >= 0);
        require(!(msg.sender - store_j), CustomError_118cdaa7());
        require(!store_a, CustomError_1785c681());
        store_ac = 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00 & store_ac | 0x01;
        emit Event_62e78cea(msg.sender);
        return ;
    }
    
    /// @custom:selector    0x8da5cb5b
    /// @custom:signature   Unresolved_8da5cb5b() public view returns (address)
    function Unresolved_8da5cb5b() public view returns (address) {
        require(msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc >= 0);
        return store_j;
    }
    
    /// @custom:selector    0x8e208caf
    /// @custom:signature   Unresolved_8e208caf(address arg0, uint256 arg1, uint256 arg2, address arg3, uint256 arg4, uint16 arg5, uint256 arg6, uint256 arg7, uint256 arg8) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    /// @param              arg5 ["uint16", "bytes2", "int16"]
    /// @param              arg6 ["uint256", "bytes32", "int256"]
    /// @param              arg7 ["uint256", "bytes32", "int256"]
    /// @param              arg8 ["uint256", "bytes32", "int256"]
    function Unresolved_8e208caf(address arg0, uint256 arg1, uint256 arg2, address arg3, uint256 arg4, uint16 arg5, uint256 arg6, uint256 arg7, uint256 arg8) public payable {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x0120);
        require(!(arg0 - arg0));
        require(!(arg3 - arg3));
        require(!(arg5 - arg5));
        require(arg7 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg7] <= 0xffffffffffffffff);
        require((msg.data[0x04 + arg7] << 0x05) + (0x04 + arg7) + 0x20 <= msg.data.length);
        require(arg8 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg8] <= 0xffffffffffffffff);
        require(storage_map_q[msg.sender].field_0, CustomError_17fb2066());
        require(!store_a, CustomError_ab35696f());
        require(store_b != 0x02, CustomError_3ee5aeb5());
        store_b = 0x02;
        require(arg6, CustomError_e5239090());
        require(arg1, CustomError_7a47c9a2());
        require(arg5 <= 0x1e, CustomError_3d2d12bf());
        require(storage_map_c[block.chainid].field_0, CustomError_1a9ebd1f());
        require(storage_map_c[block.chainid].field_0 == arg3, CustomError_e0d6e6db());
        require(!msg.data[0x04 + arg8], CustomError_a4bf61c5());
    }
    
    /// @custom:selector    0x94cf795e
    /// @custom:signature   Unresolved_94cf795e() public view returns (bytes memory)
    function Unresolved_94cf795e() public view returns (bytes memory) {
        require(msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc >= 0);
        if (!(var_c + (var_c + 0x20 - var_c + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) > 0xffffffffffffffff | var_c + (var_c + 0x20 - var_c + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < var_c)) {
            return abi.encodePacked(0x20, var_g);
        }
    }
    
    /// @custom:selector    0x9dbf5eca
    /// @custom:signature   Unresolved_9dbf5eca(address arg0, uint256 arg1) public payable returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_9dbf5eca(address arg0, uint256 arg1) public payable returns (uint256) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x40);
        require(!(arg0 - arg0));
        require(!(arg1 - arg1));
        require(!(msg.sender - store_j), CustomError_118cdaa7());
        require(arg0, CustomError_fe16c3c5());
        if (!arg1) {
            if (storage_map_q[arg0].field_0) {
                storage_map_q[var_d] = 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00 & storage_map_q[var_d];
                if (0 >= store_m) {
                    emit RelayerUpdated(arg0, arg1);
                    return ;
                }
            } else {
                emit RelayerUpdated(arg0, arg1);
                return ;
            }
        } else {
            if (!storage_map_q[arg0].field_0) {
                storage_map_q[arg0] = 0x01 | 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00 & storage_map_q[arg0];
                if (store_m < 0x010000000000000000) {
                    store_m += 0x01;
                    if (store_m < store_m) {
                        store_m[store_m] = 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_m[store_m] | arg0;
                        emit RelayerUpdated(arg0, arg1);
                        return ;
                    }
                }
            } else {
                emit RelayerUpdated(arg0, arg1);
                return ;
            }
        }
    }
    
    /// @custom:selector    0x9e1a0d55
    /// @custom:signature   Unresolved_9e1a0d55(address arg0, address arg1, uint16 arg2, uint256 arg3) public pure
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg4 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg6 ["uint16", "bytes2", "int16"]
    /// @param              arg8 ["uint256", "bytes32", "int256"]
    function Unresolved_9e1a0d55(address arg0, address arg1, uint16 arg2, uint256 arg3) public pure {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x0120);
        require(!(arg0 - arg0));
        require(!(arg4 - arg4));
        require(!(arg6 - arg6));
        require(arg8 <= 0xffffffffffffffff);
        require(msg.data[arg8 + 0x04] <= 0xffffffffffffffff);
        require((msg.data[arg8 + 0x04] << 0x05) + (arg8 + 0x04) + 0x20 <= msg.data.length);
    }
    
    /// @custom:selector    0xa8eed730
    /// @custom:signature   Unresolved_a8eed730(address arg0, uint256 arg1, uint256 arg2) public view
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    function Unresolved_a8eed730(address arg0, uint256 arg1, uint256 arg2) public view {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x60);
        require(!(arg0 - arg0));
        if (storage_map_g[arg0] <= 0xffffffffffffffff && !(var_d + (0x20 + (storage_map_g[arg0] << 0x05) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) > 0xffffffffffffffff | var_d + (0x20 + (storage_map_g[arg0] << 0x05) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < var_d)) {
            uint256 var_d = var_d + (0x20 + (storage_map_g[0x4e487b7100000000000000000000000000000000000000000000000000000000] << 0x05) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
        }
    }
    
    /// @custom:selector    0xc0bda9e9
    /// @custom:signature   Unresolved_c0bda9e9(uint256 arg0) public view returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_c0bda9e9(uint256 arg0) public view returns (uint256) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x20);
        var_c = storage_map_ak[arg0];
        return var_c;
    }
    
    /// @custom:selector    0xc287dded
    /// @custom:signature   Unresolved_c287dded(uint256 arg0) public view returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_c287dded(uint256 arg0) public view returns (uint256) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x20);
        require(arg0 >= store_n, CustomError_2fcd1a0f());
        require(arg0 <= store_o, CustomError_ea5d71ed());
        return ;
    }
    
    /// @custom:selector    0xc4c47ea5
    /// @custom:signature   Unresolved_c4c47ea5(uint256 arg0) public view returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_c4c47ea5(uint256 arg0) public view returns (uint256) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x20);
        var_c = storage_map_y[arg0];
        return var_c;
    }
    
    /// @custom:selector    0xd0fc29c1
    /// @custom:signature   Unresolved_d0fc29c1(uint256 arg0) public view returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_d0fc29c1(uint256 arg0) public view returns (uint256) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x20);
        var_c = storage_map_k[arg0];
        return var_c;
    }
    
    /// @custom:selector    0xd3d78b0a
    /// @custom:signature   Unresolved_d3d78b0a(address arg0) public pure returns (address)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_d3d78b0a(address arg0) public pure returns (address) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x20);
        require(arg0 <= 0xffffffffffffffffffffffffffffffffffffffff, CustomError_bba61778());
        return arg0;
    }
    
    /// @custom:selector    0xd9df4000
    /// @custom:signature   Unresolved_d9df4000(address arg0, uint256 arg1, uint256 arg2, address arg3, uint256 arg4, uint16 arg5, uint256 arg6, uint256 arg7) public pure
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    /// @param              arg5 ["uint16", "bytes2", "int16"]
    /// @param              arg6 ["uint256", "bytes32", "int256"]
    /// @param              arg7 ["uint256", "bytes32", "int256"]
    function Unresolved_d9df4000(address arg0, uint256 arg1, uint256 arg2, address arg3, uint256 arg4, uint16 arg5, uint256 arg6, uint256 arg7) public pure {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x0100);
        require(!(arg0 - arg0));
        require(!(arg3 - arg3));
        require(!(arg5 - arg5));
        require(arg7 <= 0xffffffffffffffff);
        require(msg.data[arg7 + 0x04] <= 0xffffffffffffffff);
        require((msg.data[arg7 + 0x04] << 0x05) + (arg7 + 0x04) + 0x20 <= msg.data.length);
    }
    
    /// @custom:selector    0xf2fde38b
    /// @custom:signature   Unresolved_f2fde38b(address arg0) public payable returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_f2fde38b(address arg0) public payable returns (uint256) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x20);
        require(!(arg0 - arg0));
        require(!(msg.sender - store_j), CustomError_118cdaa7());
        require(arg0, CustomError_1e4fbdf7());
        store_aj = arg0 | store_aj & 0xffffffffffffffffffffffff0000000000000000000000000000000000000000;
        emit Event_8be0079c(store_j, arg0);
        return ;
    }
    
    /// @custom:selector    0xf3e66cb7
    /// @custom:signature   Unresolved_f3e66cb7(uint256 arg0) public view returns (address)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_f3e66cb7(uint256 arg0) public view returns (address) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x20);
        var_c = storage_map_c[arg0].field_0;
        return var_c;
    }
    
    /// @custom:selector    0xf460590b
    /// @custom:signature   Unresolved_f460590b(address arg0, uint256 arg1) public payable returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_f460590b(address arg0, uint256 arg1) public payable returns (uint256) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x40);
        require(!(arg0 - arg0));
        require(!(arg1 - arg1));
        require(!(msg.sender - store_j), CustomError_118cdaa7());
        require(arg0, CustomError_4501a919());
        if (!arg1) {
            if (storage_map_am[arg0].field_0) {
                storage_map_am[var_d] = 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00 & storage_map_am[var_d];
                if (0 >= store_an) {
                    emit SignerUpdated(arg0, arg1);
                    return ;
                }
            } else {
                emit SignerUpdated(arg0, arg1);
                return ;
            }
        } else {
            if (!storage_map_am[arg0].field_0) {
                storage_map_am[arg0] = 0x01 | 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00 & storage_map_am[arg0];
                if (store_an < 0x010000000000000000) {
                    store_an += 0x01;
                    if (store_an < store_an) {
                        store_an[store_an] = 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_an[store_an] | arg0;
                        emit SignerUpdated(arg0, arg1);
                        return ;
                    }
                }
            } else {
                emit SignerUpdated(arg0, arg1);
                return ;
            }
        }
    }
    
    /// @custom:selector    0xf6382d31
    /// @custom:signature   Unresolved_f6382d31(address arg0) public payable returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_f6382d31(address arg0) public payable returns (uint256) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x20);
        require(!(msg.sender - store_j), CustomError_118cdaa7());
        require(unresolved_7b103999, CustomError_e048e710());
        require(arg0 <= 0xffffffffffffffffffffffffffffffffffffffff, CustomError_bba61778());
        (bool success, bytes memory ret0) = address(unresolved_7b103999).Unresolved_eb26cec7(arg0); // staticcall
        require(success);
        if (success) {
            if (!(var_e + 0x60 > 0xffffffffffffffff | var_e + 0x60 < var_e)) {
                uint256 var_e = var_e + 0x60;
                require(var_e + 0x60 - var_e >= 0x60);
                if (!(var_e + 0x60 < var_e | var_e + 0x60 > 0xffffffffffffffff)) {
                    require(!(var_f - uint16(var_f)));
                    require(var_h - var_h);
                }
            }
        } else {
            require(!var_i, CustomError_0ee8b4d7());
            require(storage_map_ak[arg0], CustomError_8506f9d7());
            storage_map_ak[arg0] = 0;
            if (storage_map_ai[arg0] <= storage_map_ai[arg0] + storage_map_ai[arg0]) {
                storage_map_ai[arg0] += storage_map_ai[arg0];
                if (totalClaimableIntegratorFees - storage_map_ai[arg0] <= totalClaimableIntegratorFees) {
                    totalClaimableIntegratorFees -= storage_map_ai[arg0];
                    var_c = storage_map_ai[arg0];
                    emit Event_6223aaf2(arg0, arg0, var_c, msg.sender);
                    var_c = storage_map_ai[arg0];
                    return var_c;
                }
            }
        }
    }
    
    /// @custom:selector    0xfbed5f84
    /// @custom:signature   Unresolved_fbed5f84(uint256 arg0, uint256 arg1, address arg2, uint256 arg3, uint16 arg4) public view
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["uint16", "bytes2", "int16"]
    function Unresolved_fbed5f84(uint256 arg0, uint256 arg1, address arg2, uint256 arg3, uint16 arg4) public view {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0xa0);
        require(!(arg2 - arg2));
        require(!(arg4 - arg4));
        if (!(var_c + 0x40 > 0xffffffffffffffff | var_c + 0x40 < var_c)) {
            var_e = storage_map_i[0x4e487b7100000000000000000000000000000000000000000000000000000000];
        }
    }
    
    /// @custom:selector    0x3b3d6706
    /// @custom:signature   usedSwapIds(bytes32 arg0) public view returns (bool)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function usedSwapIds(bytes32 arg0) public view returns (bool) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x20);
        var_c = storage_map_r[arg0].field_0;
        return var_c;
    }
}
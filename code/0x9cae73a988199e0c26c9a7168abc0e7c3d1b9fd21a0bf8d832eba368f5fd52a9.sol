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
    uint256 public constant unresolved_313ce567 = 18;
    uint256 public constant unresolved_38d52e0f = 996101235222674412020337938588541139382869425796;
    uint256 public constant unresolved_46904840 = 1018927646376017683266844397449058814096012809745;
    uint256 public constant unresolved_8596c226 = 1018927646376017683266844397449058814096012809745;
    uint256 public constant unresolved_c1fe3e48 = 996101235222674412020337938588541139382869425796;
    uint256 public constant unresolved_c714d0f7 = 500;
    uint256 public constant unresolved_e1e158a5 = 1000000000000000;
    
    bytes store_a; // storage slot: 0x02
    string public unresolved_06fdde03; // storage slot: 0x03
    string public unresolved_95d89b41; // storage slot: 0x04
    address public unresolved_8da5cb5b; // storage slot: 0x05
    bytes32 store_h; // storage slot: 0x05
    uint256 store_e; // storage slot: 0x06
    uint256 public unresolved_931679a2; // storage slot: 0x07
    
    mapping(address => uint256) storage_map_g; // storage slot: 0x00
    mapping(address => mapping(address => uint256)) storage_map_c; // storage slot: 0x01
    mapping(bytes32 => bytes32) storage_map_f; // storage slot: 0x08
    
    error CustomError_00000000();
    event Event_8be0079c();
    event Event_8c5be1e5();
    event Event_8d3aaa0c();
    event Event_ba5f43b6();
    event Event_dcbc1c05();
    event Transfer(address, address, uint256);
    
    /// @custom:selector    0xc63d75b6
    /// @custom:signature   maxMint(address arg0) public pure returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function maxMint(address arg0) public pure returns (uint256) {
        require(true);
        return type(uint256).max;
    }
    
    /// @custom:selector    0xef8b30f7
    /// @custom:signature   previewDeposit(uint256 arg0) public payable returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function previewDeposit(uint256 arg0) public payable returns (uint256) {
        if (store_a <= store_a) {
            (bool success, bytes memory ret0) = address(0xae7ab96520de3a18e5e111b5eaab095312d7fe84).Unresolved_70a08231(address(this)); // staticcall
            require(success);
            uint256 var_e = var_e + (ret0.length + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
            require(var_e + ret0.length - var_e >= 0x20);
            if (0x01 <= var_f + 0x01 && (0 <= 0x03 && 0x01 == 0) && (var_f + 0x01 && !(0 - (arg0 * store_a % type(uint256).max - store_a * arg0 - (arg0 * store_a % type(uint256).max < store_a * arg0))) && (var_f + 0x01 && store_a * arg0 / (var_f + 0x01) <= (arg0 * store_a % (var_f + 0x01) > 0) + store_a * arg0 / (var_f + 0x01)))) {
                return (arg0 * store_a % (var_f + 0x01) > 0) + store_a * arg0 / (var_f + 0x01);
            }
        }
    }
    
    /// @custom:selector    0x0a28a477
    /// @custom:signature   previewWithdraw(uint256 arg0) public payable returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function previewWithdraw(uint256 arg0) public payable returns (uint256) {
        if (store_a <= store_a) {
            (bool success, bytes memory ret0) = address(0xae7ab96520de3a18e5e111b5eaab095312d7fe84).Unresolved_70a08231(address(this)); // staticcall
            require(success);
            uint256 var_e = var_e + (ret0.length + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
            require(var_e + ret0.length - var_e >= 0x20);
            if (0x01 <= var_f + 0x01 && (0x01 <= 0x03 && !(0 - (arg0 * store_a % type(uint256).max - store_a * arg0 - (arg0 * store_a % type(uint256).max < store_a * arg0)))) && (var_f + 0x01 && store_a * arg0 / (var_f + 0x01) <= true + store_a * arg0 / (var_f + 0x01))) {
                return true + store_a * arg0 / (var_f + 0x01);
            }
        }
    }
    
    /// @custom:selector    0x01e1d114
    /// @custom:signature   Unresolved_01e1d114() public payable returns (uint256)
    function Unresolved_01e1d114() public payable returns (uint256) {
        (bool success, bytes memory ret0) = address(0xae7ab96520de3a18e5e111b5eaab095312d7fe84).Unresolved_70a08231(address(this)); // staticcall
        require(success);
        uint256 var_c = var_c + (ret0.length + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
        require(var_c + ret0.length - var_c >= 0x20);
        return var_e;
    }
    
    /// @custom:selector    0x07a2d13a
    /// @custom:signature   Unresolved_07a2d13a(uint256 arg0) public payable returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_07a2d13a(uint256 arg0) public payable returns (uint256) {
        (bool success, bytes memory ret0) = address(0xae7ab96520de3a18e5e111b5eaab095312d7fe84).Unresolved_70a08231(address(this)); // staticcall
        require(success);
        uint256 var_c = var_c + (ret0.length + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
        require(var_c + ret0.length - var_c >= 0x20);
        if (0x01 <= var_d + 0x01 && (store_a <= store_a && (0 <= 0x03 && 0x01 == 0)) && (store_a && !(0 - (arg0 * (var_d + 0x01) % type(uint256).max - (var_d + 0x01) * arg0 - (arg0 * (var_d + 0x01) % type(uint256).max < (var_d + 0x01) * arg0))) && (store_a && (var_d + 0x01) * arg0 / store_a <= (arg0 * (var_d + 0x01) % store_a > 0) + (var_d + 0x01) * arg0 / store_a))) {
            return (arg0 * (var_d + 0x01) % store_a > 0) + (var_d + 0x01) * arg0 / store_a;
        }
    }
    
    /// @custom:selector    0x095ea7b3
    /// @custom:signature   Unresolved_095ea7b3(address arg0, uint256 arg1) public payable returns (bool)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_095ea7b3(address arg0, uint256 arg1) public payable returns (bool) {
        require(true);
        require(msg.sender, CustomError_e602df05());
        require(arg0, CustomError_94280d62());
        storage_map_c[msg.sender][arg0] = arg1;
        if (0x01) {
            emit Event_8c5be1e5(msg.sender, arg0, arg1);
        }
        return true;
    }
    
    /// @custom:selector    0x18160ddd
    /// @custom:signature   Unresolved_18160ddd() public view returns (uint256)
    function Unresolved_18160ddd() public view returns (uint256) {
        return store_a;
    }
    
    /// @custom:selector    0x23b872dd
    /// @custom:signature   Unresolved_23b872dd(address arg0) public pure
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_23b872dd(address arg0) public pure {
        require(true);
    }
    
    /// @custom:selector    0x401d4482
    /// @custom:signature   Unresolved_401d4482(address arg0, uint256 arg1) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_401d4482(address arg0, uint256 arg1) public payable {
        require(true);
        require(msg.sender == unresolved_8da5cb5b, CustomError_118cdaa7());
        require(arg0, CustomError_d92e233d());
        require(0 - arg1, CustomError_1f2a2005());
        (bool success, bytes memory ret0) = address(0xae7ab96520de3a18e5e111b5eaab095312d7fe84).Unresolved_a9059cbb{ value: 0 }(arg0); // call
        require(success);
        if (!ret0.length) {
            require(address(0xae7ab96520de3a18e5e111b5eaab095312d7fe84).code.length, CustomError_5274afe7());
        } else {
            require(0x01 == var_i, CustomError_5274afe7());
        }
    }
    
    /// @custom:selector    0x402d267d
    /// @custom:signature   Unresolved_402d267d(address arg0) public pure returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_402d267d(address arg0) public pure returns (uint256) {
        require(true);
        return type(uint256).max;
    }
    
    /// @custom:selector    0x4cdad506
    /// @custom:signature   Unresolved_4cdad506(uint256 arg0) public payable returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_4cdad506(uint256 arg0) public payable returns (uint256) {
        (bool success, bytes memory ret0) = address(0xae7ab96520de3a18e5e111b5eaab095312d7fe84).Unresolved_70a08231(address(this)); // staticcall
        require(success);
        uint256 var_c = var_c + (ret0.length + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
        require(var_c + ret0.length - var_c >= 0x20);
        if (0x01 <= var_d + 0x01 && (store_a <= store_a && (0 <= 0x03 && 0x01 == 0)) && (store_a && !(0 - (arg0 * (var_d + 0x01) % type(uint256).max - (var_d + 0x01) * arg0 - (arg0 * (var_d + 0x01) % type(uint256).max < (var_d + 0x01) * arg0))) && (store_a && (var_d + 0x01) * arg0 / store_a <= (arg0 * (var_d + 0x01) % store_a > 0) + (var_d + 0x01) * arg0 / store_a))) {
            return (arg0 * (var_d + 0x01) % store_a > 0) + (var_d + 0x01) * arg0 / store_a;
        }
    }
    
    /// @custom:selector    0x62846a34
    /// @custom:signature   Unresolved_62846a34(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    function Unresolved_62846a34(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3) public payable {
        require(arg3 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg3] <= 0xffffffffffffffff);
        require(store_e - 0x02, CustomError_3ee5aeb5());
        store_e = 0x02;
        require(0 - arg1, CustomError_1f2a2005());
        uint256 var_f = 0x74 + (0x20 + var_f);
        if (var_n <= 0x7fffffffffffffffffffffffffffffff5d576e7357a4501ddfe92f46681b20a0) {
            uint256 var_f = var_f + 0x20;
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
                require(0 == 0xb27a4bbe877615ea09b8811fe76d4ce945251611, "Invalid signature");
                require(!storage_map_f[keccak256(memory[0x20 + var_f:0x20 + var_f + var_i])].field_0, "Already claimed");
                var_w = keccak256(memory[0x20 + var_f:0x20 + var_f + var_i]);
                storage_map_f[keccak256(memory[0x20 + var_f:0x20 + var_f + var_i])] = 0x01 | 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00 & storage_map_f[keccak256(memory[0x20 + var_f:0x20 + var_f + var_i])];
                (bool success, bytes memory ret0) = address(0xae7ab96520de3a18e5e111b5eaab095312d7fe84).Unresolved_a9059cbb{ value: 0 }(msg.sender, arg1, var_ab); // call
                require(success);
                if (!ret0.length) {
                    require(address(0xae7ab96520de3a18e5e111b5eaab095312d7fe84).code.length, CustomError_5274afe7());
                } else {
                    require(0x01 == var_w, CustomError_5274afe7());
                }
                emit Event_ba5f43b6(msg.sender, arg1, arg0, arg2);
                store_e = 0x01;
            }
        }
    }
    
    /// @custom:selector    0x6e553f65
    /// @custom:signature   Unresolved_6e553f65(uint256 arg0, address arg1) public payable returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_6e553f65(uint256 arg0, address arg1) public payable returns (uint256) {
        require(true);
        if (store_a <= store_a) {
            (bool success, bytes memory ret0) = address(0xae7ab96520de3a18e5e111b5eaab095312d7fe84).Unresolved_70a08231(address(this)); // staticcall
            require(success);
            uint256 var_e = var_e + (ret0.length + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
            require(var_e + ret0.length - var_e >= 0x20);
            if (0x01 <= var_f + 0x01 && (0 <= 0x03 && 0x01 == 0) && (var_f + 0x01 && !(0 - (arg0 * store_a % type(uint256).max - store_a * arg0 - (arg0 * store_a % type(uint256).max < store_a * arg0))) && (var_f + 0x01 && store_a * arg0 / (var_f + 0x01) <= (arg0 * store_a % (var_f + 0x01) > 0) + store_a * arg0 / (var_f + 0x01)))) {
                (bool success, bytes memory ret0) = address(0xae7ab96520de3a18e5e111b5eaab095312d7fe84).Unresolved_23b872dd{ value: 0 }(msg.sender); // call
                require(success);
                require(!ret0.length, CustomError_5274afe7());
                require(address(0xae7ab96520de3a18e5e111b5eaab095312d7fe84).code.length, CustomError_5274afe7());
                require(arg1, CustomError_ec442f05());
                require(storage_map_g[0] >= (arg0 * store_a % (var_f + 0x01) > 0) + store_a * arg0 / (var_f + 0x01), CustomError_e450d38c());
                storage_map_g[0] -= (arg0 * store_a % (var_f + 0x01) > 0) + store_a * arg0 / (var_f + 0x01);
                if (arg1) {
                    storage_map_g[arg1] += (arg0 * store_a % (var_f + 0x01) > 0) + store_a * arg0 / (var_f + 0x01);
                } else {
                    store_a -= (arg0 * store_a % (var_f + 0x01) > 0) + store_a * arg0 / (var_f + 0x01);
                }
                emit Transfer(0, arg1, (arg0 * store_a % (var_f + 0x01) > 0) + store_a * arg0 / (var_f + 0x01));
                emit Event_dcbc1c05(msg.sender, arg1, arg0, (arg0 * store_a % (var_f + 0x01) > 0) + store_a * arg0 / (var_f + 0x01));
                return (arg0 * store_a % (var_f + 0x01) > 0) + store_a * arg0 / (var_f + 0x01);
            }
        }
    }
    
    /// @custom:selector    0x70a08231
    /// @custom:signature   Unresolved_70a08231(address arg0) public view returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_70a08231(address arg0) public view returns (uint256) {
        require(true);
        return storage_map_g[arg0];
    }
    
    /// @custom:selector    0x715018a6
    /// @custom:signature   Unresolved_715018a6() public payable
    function Unresolved_715018a6() public payable {
        require(msg.sender == unresolved_8da5cb5b, CustomError_118cdaa7());
        store_h = store_h & 0xffffffffffffffffffffffff0000000000000000000000000000000000000000;
        emit Event_8be0079c(unresolved_8da5cb5b, 0);
    }
    
    /// @custom:selector    0x795db221
    /// @custom:signature   Unresolved_795db221(uint256 arg0, address arg1) public pure
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_795db221(uint256 arg0, address arg1) public pure {
        require(true);
    }
    
    /// @custom:selector    0x94bf804d
    /// @custom:signature   Unresolved_94bf804d(uint256 arg0, address arg1) public payable returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_94bf804d(uint256 arg0, address arg1) public payable returns (uint256) {
        require(true);
        (bool success, bytes memory ret0) = address(0xae7ab96520de3a18e5e111b5eaab095312d7fe84).Unresolved_70a08231(address(this)); // staticcall
        require(success);
        uint256 var_c = var_c + (ret0.length + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
        require(var_c + ret0.length - var_c >= 0x20);
        if (0x01 <= var_d + 0x01 && (store_a <= store_a && (0x01 <= 0x03 && !(0 - (arg0 * (var_d + 0x01) % type(uint256).max - (var_d + 0x01) * arg0 - (arg0 * (var_d + 0x01) % type(uint256).max < (var_d + 0x01) * arg0))))) && (store_a && (var_d + 0x01) * arg0 / store_a <= true + (var_d + 0x01) * arg0 / store_a)) {
            (bool success, bytes memory ret0) = address(0xae7ab96520de3a18e5e111b5eaab095312d7fe84).Unresolved_23b872dd{ value: 0 }(msg.sender); // call
            require(success);
            require(!ret0.length, CustomError_5274afe7());
            require(address(0xae7ab96520de3a18e5e111b5eaab095312d7fe84).code.length, CustomError_5274afe7());
            require(arg1, CustomError_ec442f05());
            require(storage_map_g[0] >= arg0, CustomError_e450d38c());
            storage_map_g[0] -= arg0;
            if (arg1) {
                storage_map_g[arg1] += arg0;
            } else {
                store_a -= arg0;
            }
            emit Transfer(0, arg1, arg0);
            emit Event_dcbc1c05(msg.sender, arg1, true + (var_d + 0x01) * arg0 / store_a, arg0);
            return true + (var_d + 0x01) * arg0 / store_a;
        }
    }
    
    /// @custom:selector    0xa59aa5a6
    /// @custom:signature   Unresolved_a59aa5a6() public payable returns (bytes memory)
    function Unresolved_a59aa5a6() public payable returns (bytes memory) {
        (bool success, bytes memory ret0) = address(0xae7ab96520de3a18e5e111b5eaab095312d7fe84).Unresolved_70a08231(address(this)); // staticcall
        require(success);
        uint256 var_c = var_c + (ret0.length + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
        require(var_c + ret0.length - var_c >= 0x20);
        if (store_a > 0) {
            if (var_d == var_d * 0x0de0b6b3a7640000 / 0x0de0b6b3a7640000 | !0x0de0b6b3a7640000 && store_a) {
                return abi.encodePacked(var_d, store_a, var_d * 0x0de0b6b3a7640000 / store_a);
            }
        } else {
            return abi.encodePacked(var_d, store_a, 0x0de0b6b3a7640000);
        }
    }
    
    /// @custom:selector    0xa9059cbb
    /// @custom:signature   Unresolved_a9059cbb(address arg0, uint256 arg1) public payable returns (bool)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_a9059cbb(address arg0, uint256 arg1) public payable returns (bool) {
        require(true);
        require(msg.sender, CustomError_96c6fd1e());
        require(arg0, CustomError_ec442f05());
        if (msg.sender) {
            require(storage_map_g[msg.sender] >= arg1, CustomError_e450d38c());
            storage_map_g[msg.sender] -= arg1;
            if (arg0) {
                storage_map_g[arg0] += arg1;
            } else {
                store_a -= arg1;
            }
            emit Transfer(msg.sender, arg0, arg1);
            return true;
        }
    }
    
    /// @custom:selector    0xb3d7f6b9
    /// @custom:signature   Unresolved_b3d7f6b9(uint256 arg0) public payable returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_b3d7f6b9(uint256 arg0) public payable returns (uint256) {
        (bool success, bytes memory ret0) = address(0xae7ab96520de3a18e5e111b5eaab095312d7fe84).Unresolved_70a08231(address(this)); // staticcall
        require(success);
        uint256 var_c = var_c + (ret0.length + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
        require(var_c + ret0.length - var_c >= 0x20);
        if (0x01 <= var_d + 0x01 && (store_a <= store_a && (0x01 <= 0x03 && !(0 - (arg0 * (var_d + 0x01) % type(uint256).max - (var_d + 0x01) * arg0 - (arg0 * (var_d + 0x01) % type(uint256).max < (var_d + 0x01) * arg0))))) && (store_a && (var_d + 0x01) * arg0 / store_a <= true + (var_d + 0x01) * arg0 / store_a)) {
            return true + (var_d + 0x01) * arg0 / store_a;
        }
    }
    
    /// @custom:selector    0xb460af94
    /// @custom:signature   Unresolved_b460af94(uint256 arg0, address arg1) public pure
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_b460af94(uint256 arg0, address arg1) public pure {
        require(true);
    }
    
    /// @custom:selector    0xba087652
    /// @custom:signature   Unresolved_ba087652(uint256 arg0, address arg1) public pure
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_ba087652(uint256 arg0, address arg1) public pure {
        require(true);
    }
    
    /// @custom:selector    0xc6e6f592
    /// @custom:signature   Unresolved_c6e6f592(uint256 arg0) public payable returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_c6e6f592(uint256 arg0) public payable returns (uint256) {
        if (store_a <= store_a) {
            (bool success, bytes memory ret0) = address(0xae7ab96520de3a18e5e111b5eaab095312d7fe84).Unresolved_70a08231(address(this)); // staticcall
            require(success);
            uint256 var_e = var_e + (ret0.length + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
            require(var_e + ret0.length - var_e >= 0x20);
            if (0x01 <= var_f + 0x01 && (0 <= 0x03 && 0x01 == 0) && (var_f + 0x01 && !(0 - (arg0 * store_a % type(uint256).max - store_a * arg0 - (arg0 * store_a % type(uint256).max < store_a * arg0))) && (var_f + 0x01 && store_a * arg0 / (var_f + 0x01) <= (arg0 * store_a % (var_f + 0x01) > 0) + store_a * arg0 / (var_f + 0x01)))) {
                return (arg0 * store_a % (var_f + 0x01) > 0) + store_a * arg0 / (var_f + 0x01);
            }
        }
    }
    
    /// @custom:selector    0xce96cb77
    /// @custom:signature   Unresolved_ce96cb77(address arg0) public payable returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_ce96cb77(address arg0) public payable returns (uint256) {
        require(true);
        (bool success, bytes memory ret0) = address(0xae7ab96520de3a18e5e111b5eaab095312d7fe84).Unresolved_70a08231(address(this)); // staticcall
        require(success);
        uint256 var_e = var_e + (ret0.length + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
        require(var_e + ret0.length - var_e >= 0x20);
        if (0x01 <= var_f + 0x01 && (store_a <= store_a && (0 <= 0x03 && 0x01 == 0)) && (store_a && !(0 - (storage_map_g[arg0] * (var_f + 0x01) % type(uint256).max - (var_f + 0x01) * storage_map_g[arg0] - (storage_map_g[arg0] * (var_f + 0x01) % type(uint256).max < (var_f + 0x01) * storage_map_g[arg0]))) && (store_a && (var_f + 0x01) * storage_map_g[arg0] / store_a <= (storage_map_g[arg0] * (var_f + 0x01) % store_a > 0) + (var_f + 0x01) * storage_map_g[arg0] / store_a))) {
            return (storage_map_g[arg0] * (var_f + 0x01) % store_a > 0) + (var_f + 0x01) * storage_map_g[arg0] / store_a;
        }
    }
    
    /// @custom:selector    0xd4f585e7
    /// @custom:signature   Unresolved_d4f585e7(uint256 arg0, address arg1, uint256 arg2) public payable returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    function Unresolved_d4f585e7(uint256 arg0, address arg1, uint256 arg2) public payable returns (uint256) {
        require(true);
        require(arg2 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg2] <= 0xffffffffffffffff);
        require(store_e - 0x02, CustomError_3ee5aeb5());
        store_e = 0x02;
        require(arg0 >= 0x038d7ea4c68000, CustomError_4a77f2fa());
        require(arg1, CustomError_d92e233d());
        require(0 - msg.data[0x04 + arg2], CustomError_1f2a2005());
        if (0x01f4 == 0x01f4 * arg0 / arg0 | !arg0 && arg0 - 0x01f4 * arg0 / 0x2710 <= arg0) {
            (bool success, bytes memory ret0) = address(0xae7ab96520de3a18e5e111b5eaab095312d7fe84).Unresolved_23b872dd{ value: 0 }(msg.sender); // call
            require(success);
            require(!ret0.length, CustomError_5274afe7());
            require(address(0xae7ab96520de3a18e5e111b5eaab095312d7fe84).code.length, CustomError_5274afe7());
            if (store_a <= store_a) {
                (bool success, bytes memory ret0) = address(0xae7ab96520de3a18e5e111b5eaab095312d7fe84).Unresolved_70a08231(address(this)); // staticcall
                require(success);
                uint256 var_e = var_e + (ret0.length + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
                require(var_e + ret0.length - var_e >= 0x20);
                if (0x01 <= var_l + 0x01 && (0 <= 0x03 && 0x01 == 0) && (var_l + 0x01 && !(0 - ((arg0 - 0x01f4 * arg0 / 0x2710) * store_a % type(uint256).max - store_a * (arg0 - 0x01f4 * arg0 / 0x2710) - ((arg0 - 0x01f4 * arg0 / 0x2710) * store_a % type(uint256).max < store_a * (arg0 - 0x01f4 * arg0 / 0x2710)))) && (var_l + 0x01 && store_a * (arg0 - 0x01f4 * arg0 / 0x2710) / (var_l + 0x01) <= ((arg0 - 0x01f4 * arg0 / 0x2710) * store_a % (var_l + 0x01) > 0) + store_a * (arg0 - 0x01f4 * arg0 / 0x2710) / (var_l + 0x01)))) {
                    require(arg1, CustomError_ec442f05());
                    require(storage_map_g[0] >= ((arg0 - 0x01f4 * arg0 / 0x2710) * store_a % (var_l + 0x01) > 0) + store_a * (arg0 - 0x01f4 * arg0 / 0x2710) / (var_l + 0x01), CustomError_e450d38c());
                    storage_map_g[0] -= ((arg0 - 0x01f4 * arg0 / 0x2710) * store_a % (var_l + 0x01) > 0) + store_a * (arg0 - 0x01f4 * arg0 / 0x2710) / (var_l + 0x01);
                    storage_map_g[arg1] += ((arg0 - 0x01f4 * arg0 / 0x2710) * store_a % (var_l + 0x01) > 0) + store_a * (arg0 - 0x01f4 * arg0 / 0x2710) / (var_l + 0x01);
                    emit Transfer(0, arg1, ((arg0 - 0x01f4 * arg0 / 0x2710) * store_a % (var_l + 0x01) > 0) + store_a * (arg0 - 0x01f4 * arg0 / 0x2710) / (var_l + 0x01));
                    if (unresolved_931679a2 + 0x01) {
                        unresolved_931679a2 += 0x01;
                        emit Event_8d3aaa0c(msg.sender, unresolved_931679a2, arg0 - 0x01f4 * arg0 / 0x2710, ((arg0 - 0x01f4 * arg0 / 0x2710) * store_a % (var_l + 0x01) > 0) + store_a * (arg0 - 0x01f4 * arg0 / 0x2710) / (var_l + 0x01), block.timestamp, 0x80, msg.data[0x04 + arg2]);
                        store_e = 0x01;
                        return ((arg0 - 0x01f4 * arg0 / 0x2710) * store_a % (var_l + 0x01) > 0) + store_a * (arg0 - 0x01f4 * arg0 / 0x2710) / (var_l + 0x01);
                    }
                }
            }
        }
    }
    
    /// @custom:selector    0xd905777e
    /// @custom:signature   Unresolved_d905777e(address arg0) public view returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_d905777e(address arg0) public view returns (uint256) {
        require(true);
        return storage_map_g[arg0];
    }
    
    /// @custom:selector    0xdd62ed3e
    /// @custom:signature   Unresolved_dd62ed3e(address arg0) public pure
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_dd62ed3e(address arg0) public pure {
        require(true);
    }
    
    /// @custom:selector    0xf2fde38b
    /// @custom:signature   Unresolved_f2fde38b(address arg0) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_f2fde38b(address arg0) public payable {
        require(true);
        require(msg.sender == unresolved_8da5cb5b, CustomError_118cdaa7());
        require(arg0, CustomError_1e4fbdf7());
        store_h = arg0 | store_h & 0xffffffffffffffffffffffff0000000000000000000000000000000000000000;
        emit Event_8be0079c(unresolved_8da5cb5b, arg0);
    }
    
    /// @custom:selector    0xfeb61724
    /// @custom:signature   usedNonces(bytes32 arg0) public view returns (bool)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function usedNonces(bytes32 arg0) public view returns (bool) {
        return storage_map_f[arg0].field_0;
    }
}
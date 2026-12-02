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
    uint256 public constant CASHIER_ROLE = 115430050418876316136203576799878447473655424508355766246702559056863596684286;
    uint256 public constant GUARD_ROLE = 1916312909036468299742918125853694755635742593463269954092739788025686025117;
    uint256 public constant MAX_ROLE_MEMBERS = 10;
    uint256 public constant PERMIT2 = 180847076211518657644945212059388835;
    uint256 public constant SIGNER_ROLE = 102655434171155357625921223596128619834448582336474538707449181985608080842608;
    uint256 public constant unresolved_022d63fb = 432000;
    uint256 public constant unresolved_50abbb3a = 20;
    uint256 public constant unresolved_721e5d72 = 20;
    uint256 public constant unresolved_a217fddf = 0;
    uint256 public constant unresolved_b8722d62 = 20;
    uint256 public constant unresolved_f47c84c5 = 100;
    
    address store_d; // storage slot: 0x00
    bytes store_o; // storage slot: 0x02
    bytes store_t; // storage slot: 0x04
    bytes store_x; // storage slot: 0x06
    address public unresolved_eb6d3a11; // storage slot: 0x0d
    bytes32 store_h; // storage slot: 0x0d
    address public unresolved_66d82bf7; // storage slot: 0x0e
    bytes32 store_f; // storage slot: 0x0e
    address store_v; // storage slot: 0x10
    bytes public unresolved_cf6eefb7; // storage slot: 0x10
    uint208 store_s; // storage slot: 0x10
    address store_p; // storage slot: 0x11
    address store_q; // storage slot: 0x11
    uint256 store_b; // storage slot: 0x12
    
    mapping(address => bytes32) storage_map_g; // storage slot: 0x01
    mapping(uint256 => bytes32) storage_map_i; // storage slot: 0x03
    mapping(address => bytes32) storage_map_j; // storage slot: 0x05
    mapping(address => uint256) storage_map_w; // storage slot: 0x07
    mapping(uint256 => bytes32) storage_map_u; // storage slot: 0x08
    mapping(bytes32 => bytes32) storage_map_k; // storage slot: 0x09
    mapping(address => bytes32) storage_map_n; // storage slot: 0x0a
    mapping(address => bytes32) storage_map_l; // storage slot: 0x0b
    mapping(address => bytes) storage_map_m; // storage slot: 0x0c
    mapping(uint256 => mapping(address => bytes32)) storage_map_a; // storage slot: 0x0f
    
    error CustomError_00000000();
    event EmergencyWithdrawFailed(address);
    event Event_141c8827();
    event Event_2b1fa2ed();
    event Event_2f878811();
    event Event_3377dc44();
    event Event_8886ebfc();
    event Event_d9ec4d73();
    event Event_f1038c18();
    event Event_f6391f5c();
    event NativeWithdrawn(address, uint256, address);
    event NativeWrapped(uint256);
    
    /// @custom:selector    0xdd191719
    /// @custom:signature   emergencyWithdrawAll() public
    function emergencyWithdrawAll() public {
        require(storage_map_a[var_n][msg.sender].field_0, CustomError_e2517d3f());
        require(store_b - 0x02, CustomError_3ee5aeb5());
        store_b = 0x02;
        require(unresolved_66d82bf7, CustomError_d92e233d());
        if (0 >= store_d) {
            uint256 var_e = 0x44 + var_e;
            (bool success, bytes memory ret0) = address(unresolved_eb6d3a11).Unresolved_70a08231(address(this)); // staticcall
            store_f = 0x010000000000000000000000000000000000000000 | 0xffffffffffffffffffffff00ffffffffffffffffffffffffffffffffffffffff & store_f;
            uint256 var_e = 0x44 + var_e;
            payable(address(unresolved_eb6d3a11)).transfer(0);
            store_f = 0xffffffffffffffffffffff00ffffffffffffffffffffffffffffffffffffffff & store_f;
            if (0 - address(this).balance) {
                payable(address(unresolved_66d82bf7)).transfer(address(this).balance);
                if (!success) {
                    emit EmergencyWithdrawFailed(0);
                } else {
                    emit NativeWithdrawn(unresolved_66d82bf7, var_n, address(this).balance);
                }
            }
            store_b = 0x01;
        } else {
            if (0 < store_d) {
                uint256 var_e = 0x44 + var_e;
                (bool success, bytes memory ret0) = address(store_d[0]).Unresolved_70a08231(address(this)); // staticcall
                uint256 var_e = 0x40 + (0x24 + var_e);
                (bool success, bytes memory ret0) = address(store_d[0].field_0).Unresolved_a9059cbb(unresolved_66d82bf7); // call
                (bool success, bytes memory ret0) = address(store_d[0].field_0).Unresolved_a9059cbb(unresolved_66d82bf7); // call
            }
        }
    }
    
    /// @custom:selector    0x0f6835b8
    /// @custom:signature   emergencyWithdrawNative(uint256 arg0) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function emergencyWithdrawNative(uint256 arg0) public {
        address var_a = var_d;
        require(storage_map_a[var_a][msg.sender].field_0, CustomError_e2517d3f());
        require(store_b - 0x02, CustomError_3ee5aeb5());
        store_b = 0x02;
        require(unresolved_66d82bf7, CustomError_d92e233d());
        require(unresolved_66d82bf7, CustomError_d92e233d());
        require(unresolved_eb6d3a11, CustomError_d92e233d());
        if (0 - arg0) {
            store_f = 0x010000000000000000000000000000000000000000 | 0xffffffffffffffffffffff00ffffffffffffffffffffffffffffffffffffffff & store_f;
            require(unresolved_eb6d3a11.code.length);
            (bool success, bytes memory ret0) = address(unresolved_eb6d3a11).Unresolved_2e1a7d4d(arg0); // call
            require(success);
            store_f = 0xffffffffffffffffffffff00ffffffffffffffffffffffffffffffffffffffff & store_f;
            payable(address(unresolved_66d82bf7)).transfer(arg0);
            require(success, CustomError_f4b3b1bc());
            emit NativeWithdrawn(unresolved_66d82bf7, arg0, arg0);
            store_b = 0x01;
        } else {
            (bool success, bytes memory ret0) = address(unresolved_eb6d3a11).Unresolved_70a08231(address(this)); // staticcall
            require(success);
            uint256 var_e = var_e + (ret0.length + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
            require(var_e + ret0.length - var_e >= 0x20);
            if (0 - var_f) {
                store_f = 0x010000000000000000000000000000000000000000 | 0xffffffffffffffffffffff00ffffffffffffffffffffffffffffffffffffffff & store_f;
                require(unresolved_eb6d3a11.code.length);
                (bool success, bytes memory ret0) = address(unresolved_eb6d3a11).Unresolved_2e1a7d4d(var_f); // call
                require(success);
                store_f = 0xffffffffffffffffffffff00ffffffffffffffffffffffffffffffffffffffff & store_f;
                payable(address(unresolved_66d82bf7)).transfer(var_f);
            } else {
                store_b = 0x01;
            }
        }
    }
    
    /// @custom:selector    0x5f5817e3
    /// @custom:signature   getActiveTokens() public view returns (bytes memory)
    function getActiveTokens() public view returns (bytes memory) {
        return abi.encodePacked(0x20, var_f);
    }
    
    /// @custom:selector    0x575c51c2
    /// @custom:signature   isActiveToken(address arg0) public view returns (bool)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function isActiveToken(address arg0) public view returns (bool) {
        require(true);
        return storage_map_g[arg0];
    }
    
    /// @custom:selector    0x52cb60ca
    /// @custom:signature   setWrappedNative(address arg0) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function setWrappedNative(address arg0) public {
        require(true);
        require(storage_map_a[0][msg.sender].field_0, CustomError_e2517d3f());
        require(arg0, CustomError_d92e233d());
        require(!unresolved_eb6d3a11, CustomError_a741a045());
        require(0 - arg0.code.length, CustomError_674520b6());
        store_h = arg0 | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_h;
        emit Event_141c8827(arg0);
    }
    
    /// @custom:selector    0x01ffc9a7
    /// @custom:signature   Unresolved_01ffc9a7(uint32 arg0) public pure returns (bool)
    /// @param              arg0 ["uint32", "bytes4", "int32"]
    function Unresolved_01ffc9a7(uint32 arg0) public pure returns (bool) {
        require(arg0 == (arg0 & 0xffffffff00000000000000000000000000000000000000000000000000000000));
        if (0x1626ba7e00000000000000000000000000000000000000000000000000000000 == (arg0 & 0xffffffff00000000000000000000000000000000000000000000000000000000)) {
            return 0x1626ba7e00000000000000000000000000000000000000000000000000000000 == (arg0 & 0xffffffff00000000000000000000000000000000000000000000000000000000);
        } else {
            if (0x3149878600000000000000000000000000000000000000000000000000000000 == (arg0 & 0xffffffff00000000000000000000000000000000000000000000000000000000)) {
                return 0x3149878600000000000000000000000000000000000000000000000000000000 == (arg0 & 0xffffffff00000000000000000000000000000000000000000000000000000000);
            } else {
                if (0x7965db0b00000000000000000000000000000000000000000000000000000000 == (arg0 & 0xffffffff00000000000000000000000000000000000000000000000000000000)) {
                    return 0x7965db0b00000000000000000000000000000000000000000000000000000000 == (arg0 & 0xffffffff00000000000000000000000000000000000000000000000000000000);
                } else {
                    return (arg0 & 0xffffffff00000000000000000000000000000000000000000000000000000000) == 0x01ffc9a700000000000000000000000000000000000000000000000000000000;
                }
            }
        }
    }
    
    /// @custom:selector    0x02381988
    /// @custom:signature   Unresolved_02381988(uint256 arg0, uint48 arg1) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint48", "bytes6", "int48"]
    function Unresolved_02381988(uint256 arg0, uint48 arg1) public {
        require(arg0 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg0] <= 0xffffffffffffffff);
        require(true);
        require(storage_map_a[0][msg.sender].field_0, CustomError_e2517d3f());
        require(store_b - 0x02, CustomError_3ee5aeb5());
        store_b = 0x02;
        require(arg1 > block.timestamp, CustomError_33c41b7d());
        require(0 - address(0x22d473030f116ddee9f6b43ac78ba3).code.length, CustomError_e70ff93c());
        require(storage_map_i[0x22d473030f116ddee9f6b43ac78ba3], CustomError_53be0a8c());
        uint256 var_e = msg.data[0x04 + arg0 + 0x20:0x04 + arg0 + 0x20 + 0x20 * msg.data[0x04 + arg0]];
        if (0 >= var_g) {
            store_b = 0x01;
        } else {
            if (0 < var_g) {
                require(address(var_e), CustomError_d92e233d());
                require(storage_map_j[address(var_e)], CustomError_f928763c());
                if (0 < store_d) {
                    require(arg1 > block.timestamp, CustomError_33c41b7d());
                    require(0 - address(0x22d473030f116ddee9f6b43ac78ba3).code.length, CustomError_e70ff93c());
                    require(storage_map_k[store_d[0].field_0].field_1[0x22d473030f116ddee9f6b43ac78ba3], CustomError_53be0a8c());
                    require(storage_map_l[store_d[0].field_0].field_1[address(var_e)], CustomError_01b4346e());
                    require(storage_map_l[store_d[0].field_0].field_1[address(var_e)], CustomError_01b4346e());
                    require(storage_map_m[address(var_e)].field_1[store_d[0].field_0], CustomError_01b4346e());
                    require(storage_map_m[address(var_e)].field_1[store_d[0].field_0], CustomError_01b4346e());
                    var_h = store_d[0].field_0;
                    require(address(0x22d473030f116ddee9f6b43ac78ba3).code.length);
                    (bool success, bytes memory ret0) = address(0x22d473030f116ddee9f6b43ac78ba3).Unresolved_87517c45(var_h); // call
                    require(success);
                    revert CustomError_1f2a2005();
                }
            }
        }
    }
    
    /// @custom:selector    0x035c350b
    /// @custom:signature   Unresolved_035c350b(uint256 arg0, address arg1) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_035c350b(uint256 arg0, address arg1) public {
        require(arg0 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg0] <= 0xffffffffffffffff);
        require(storage_map_a[var_p][msg.sender].field_0, CustomError_e2517d3f());
        require(store_b - 0x02, CustomError_3ee5aeb5());
        store_b = 0x02;
        if (0 >= msg.data[0x04 + arg0]) {
            store_b = 0x01;
        } else {
            if (0 < msg.data[0x04 + arg0]) {
                require(0x04 + arg0 + 0x20 + 0x20 - (0x04 + arg0 + 0x20) >= 0x20);
                require(msg.data[0x04 + arg0 + 0x20] == address(msg.data[0x04 + arg0 + 0x20]));
                require(storage_map_i[address(msg.data[0x04 + arg0 + 0x20])], CustomError_f928763c());
                if (storage_map_n[address(msg.data[0x04 + arg0 + 0x20])] - 0x01 <= storage_map_n[address(msg.data[0x04 + arg0 + 0x20])] && storage_map_n[address(msg.data[0x04 + arg0 + 0x20])] - 0x01 < storage_map_n[address(msg.data[0x04 + arg0 + 0x20])]) {
                    address var_c = address(msg.data[0x04 + arg0 + 0x20]);
                    uint256 var_f = var_f + 0x64;
                    (bool success, bytes memory ret0) = address(storage_map_n[address(msg.data[0x04 + arg0 + 0x20])][storage_map_n[address(msg.data[0x04 + arg0 + 0x20])] - 0x01].field_0).Unresolved_095ea7b3(var_c); // call
                    if (!success) {
                        address var_i = address(msg.data[0x04 + arg0 + 0x20]);
                        (bool success, bytes memory ret0) = address(storage_map_n[address(msg.data[0x04 + arg0 + 0x20])][storage_map_n[address(msg.data[0x04 + arg0 + 0x20])] - 0x01].field_0).Unresolved_095ea7b3(var_i); // call
                        require(success);
                        require(!ret0.length, CustomError_5274afe7());
                        require(storage_map_n[address(msg.data[0x04 + arg0 + 0x20])][storage_map_n[address(msg.data[0x04 + arg0 + 0x20])] - 0x01].field_0.field_0.field_0.code.length, CustomError_5274afe7());
                        (bool success, bytes memory ret0) = address(storage_map_n[address(msg.data[0x04 + arg0 + 0x20])][storage_map_n[address(msg.data[0x04 + arg0 + 0x20])] - 0x01].field_0).Unresolved_095ea7b3(var_c); // call
                        require(success);
                        require(!ret0.length, CustomError_5274afe7());
                        require(storage_map_n[address(msg.data[0x04 + arg0 + 0x20])][storage_map_n[address(msg.data[0x04 + arg0 + 0x20])] - 0x01].field_0.field_0.field_0.code.length, CustomError_5274afe7());
                        if (storage_map_k[storage_map_n[address(msg.data[0x04 + arg0 + 0x20])][storage_map_n[address(msg.data[0x04 + arg0 + 0x20])] - 0x01].field_0].field_1[address(msg.data[0x04 + arg0 + 0x20])] - 0x01 <= storage_map_k[storage_map_n[address(msg.data[0x04 + arg0 + 0x20])][storage_map_n[address(msg.data[0x04 + arg0 + 0x20])] - 0x01].field_0].field_1[address(msg.data[0x04 + arg0 + 0x20])] && (storage_map_k[storage_map_n[address(msg.data[0x04 + arg0 + 0x20])][storage_map_n[address(msg.data[0x04 + arg0 + 0x20])] - 0x01].field_0].field_1[address(msg.data[0x04 + arg0 + 0x20])] - 0x01 <= storage_map_k[storage_map_n[address(msg.data[0x04 + arg0 + 0x20])][storage_map_n[address(msg.data[0x04 + arg0 + 0x20])] - 0x01].field_0].field_1[address(msg.data[0x04 + arg0 + 0x20])] && (storage_map_k[storage_map_n[address(msg.data[0x04 + arg0 + 0x20])][storage_map_n[address(msg.data[0x04 + arg0 + 0x20])] - 0x01].field_0].field_1[address(msg.data[0x04 + arg0 + 0x20])] - 0x01 < storage_map_k[storage_map_n[address(msg.data[0x04 + arg0 + 0x20])][storage_map_n[address(msg.data[0x04 + arg0 + 0x20])] - 0x01].field_0].field_1[address(msg.data[0x04 + arg0 + 0x20])] && storage_map_k[storage_map_n[address(msg.data[0x04 + arg0 + 0x20])][storage_map_n[address(msg.data[0x04 + arg0 + 0x20])] - 0x01].field_0].field_1[address(msg.data[0x04 + arg0 + 0x20])] - 0x01 < storage_map_k[storage_map_n[address(msg.data[0x04 + arg0 + 0x20])][storage_map_n[address(msg.data[0x04 + arg0 + 0x20])] - 0x01].field_0].field_1[address(msg.data[0x04 + arg0 + 0x20])]))) {
                            storage_map_k[storage_map_n[address(msg.data[0x04 + arg0 + 0x20])][storage_map_n[address(msg.data[0x04 + arg0 + 0x20])] - 0x01].field_0].field_1[address(msg.data[0x04 + arg0 + 0x20])][storage_map_k[storage_map_n[address(msg.data[0x04 + arg0 + 0x20])][storage_map_n[address(msg.data[0x04 + arg0 + 0x20])] - 0x01].field_0].field_1[address(msg.data[0x04 + arg0 + 0x20])] - 0x01] = storage_map_k[storage_map_n[address(msg.data[0x04 + arg0 + 0x20])][storage_map_n[address(msg.data[0x04 + arg0 + 0x20])] - 0x01].field_0].field_1[address(msg.data[0x04 + arg0 + 0x20])][storage_map_k[storage_map_n[address(msg.data[0x04 + arg0 + 0x20])][storage_map_n[address(msg.data[0x04 + arg0 + 0x20])] - 0x01].field_0].field_1[address(msg.data[0x04 + arg0 + 0x20])] - 0x01];
                            storage_map_k[storage_map_n[address(msg.data[0x04 + arg0 + 0x20])][storage_map_n[address(msg.data[0x04 + arg0 + 0x20])] - 0x01].field_0].field_1[address(msg.data[0x04 + arg0 + 0x20])].field_1[storage_map_k[storage_map_n[address(msg.data[0x04 + arg0 + 0x20])][storage_map_n[address(msg.data[0x04 + arg0 + 0x20])] - 0x01].field_0].field_1[address(msg.data[0x04 + arg0 + 0x20])][storage_map_k[storage_map_n[address(msg.data[0x04 + arg0 + 0x20])][storage_map_n[address(msg.data[0x04 + arg0 + 0x20])] - 0x01].field_0].field_1[address(msg.data[0x04 + arg0 + 0x20])] - 0x01]] = storage_map_k[storage_map_n[address(msg.data[0x04 + arg0 + 0x20])][storage_map_n[address(msg.data[0x04 + arg0 + 0x20])] - 0x01].field_0].field_1[address(msg.data[0x04 + arg0 + 0x20])].field_1[storage_map_k[storage_map_n[address(msg.data[0x04 + arg0 + 0x20])][storage_map_n[address(msg.data[0x04 + arg0 + 0x20])] - 0x01].field_0].field_1[address(msg.data[0x04 + arg0 + 0x20])][storage_map_k[storage_map_n[address(msg.data[0x04 + arg0 + 0x20])][storage_map_n[address(msg.data[0x04 + arg0 + 0x20])] - 0x01].field_0].field_1[address(msg.data[0x04 + arg0 + 0x20])] - 0x01]];
                        }
                    }
                }
            }
        }
    }
    
    /// @custom:selector    0x03c21233
    /// @custom:signature   Unresolved_03c21233(address arg0) public pure
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_03c21233(address arg0) public pure {
        require(true);
    }
    
    /// @custom:selector    0x07e0f927
    /// @custom:signature   Unresolved_07e0f927() public
    function Unresolved_07e0f927() public {
        require(storage_map_a[var_s][msg.sender].field_0, CustomError_e2517d3f());
        require(store_b - 0x02, CustomError_3ee5aeb5());
        store_b = 0x02;
        if (0 < var_f) {
            if (0 >= var_f) {
                uint256 var_c = var_c + (0x20 + 0x20 * storage_map_m[address(var_g)]);
                if (0 < var_f) {
                    uint256 var_c = 0x80 + (0x24 + var_c);
                    payable(address(0x22d473030f116ddee9f6b43ac78ba3)).transfer(0);
                    if (storage_map_l[address(var_g)].field_1[address(var_g)] - 0x01 <= storage_map_l[address(var_g)].field_1[address(var_g)] && (storage_map_l[address(var_g)].field_1[address(var_g)] - 0x01 <= storage_map_l[address(var_g)].field_1[address(var_g)] && (storage_map_l[address(var_g)].field_1[address(var_g)] - 0x01 < storage_map_l[address(var_g)].field_1[address(var_g)] && storage_map_l[address(var_g)].field_1[address(var_g)] - 0x01 < storage_map_l[address(var_g)].field_1[address(var_g)]))) {
                        storage_map_l[address(var_g)].field_1[address(var_g)][storage_map_l[address(var_g)].field_1[address(var_g)] - 0x01] = storage_map_l[address(var_g)].field_1[address(var_g)][storage_map_l[address(var_g)].field_1[address(var_g)] - 0x01];
                        storage_map_l[address(var_g)].field_1[address(var_g)].field_1[storage_map_l[address(var_g)].field_1[address(var_g)][storage_map_l[address(var_g)].field_1[address(var_g)] - 0x01]] = storage_map_l[address(var_g)].field_1[address(var_g)].field_1[storage_map_l[address(var_g)].field_1[address(var_g)][storage_map_l[address(var_g)].field_1[address(var_g)] - 0x01]];
                    }
                }
            } else {
                if (0 < var_f) {
                    (bool success, bytes memory ret0) = address(var_g).Unresolved_095ea7b3(address(var_g), 0); // call
                    if (!success && (storage_map_k[address(var_g)].field_1[address(var_g)] - 0x01 <= storage_map_k[address(var_g)].field_1[address(var_g)] && (storage_map_k[address(var_g)].field_1[address(var_g)] - 0x01 <= storage_map_k[address(var_g)].field_1[address(var_g)] && (storage_map_k[address(var_g)].field_1[address(var_g)] - 0x01 < storage_map_k[address(var_g)].field_1[address(var_g)] && storage_map_k[address(var_g)].field_1[address(var_g)] - 0x01 < storage_map_k[address(var_g)].field_1[address(var_g)])))) {
                        storage_map_k[address(var_g)].field_1[address(var_g)][storage_map_k[address(var_g)].field_1[address(var_g)] - 0x01] = storage_map_k[address(var_g)].field_1[address(var_g)][storage_map_k[address(var_g)].field_1[address(var_g)] - 0x01];
                        storage_map_k[address(var_g)].field_1[address(var_g)].field_1[storage_map_k[address(var_g)].field_1[address(var_g)][storage_map_k[address(var_g)].field_1[address(var_g)] - 0x01]] = storage_map_k[address(var_g)].field_1[address(var_g)].field_1[storage_map_k[address(var_g)].field_1[address(var_g)][storage_map_k[address(var_g)].field_1[address(var_g)] - 0x01]];
                    }
                }
            }
        }
    }
    
    /// @custom:selector    0x0aa6220b
    /// @custom:signature   Unresolved_0aa6220b() public
    function Unresolved_0aa6220b() public {
        require(storage_map_a[0][msg.sender].field_0, CustomError_e2517d3f());
        if (uint48(store_p / 0x010000000000000000000000000000000000000000000000000000)) {
            if (uint48(store_p / 0x010000000000000000000000000000000000000000000000000000) >= block.timestamp) {
                emit Event_2b1fa2ed();
            } else {
                unresolved_cf6eefb7 = 0x010000000000000000000000000000000000000000000000000000 * uint48(store_p / 0x010000000000000000000000000000000000000000) | store_s;
            }
        }
        store_p = store_q;
    }
    
    /// @custom:selector    0x1626ba7e
    /// @custom:signature   Unresolved_1626ba7e(uint256 arg0, uint256 arg1) public returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_1626ba7e(uint256 arg0, uint256 arg1) public returns (uint256) {
        require(arg1 <= 0xffffffffffffffff);
        if (msg.data[0x04 + arg1] <= 0xffffffffffffffff && !(var_a + (0x3f + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & msg.data[0x04 + arg1] + 0x1f) & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < var_a | var_a + (0x3f + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & msg.data[0x04 + arg1] + 0x1f) & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) > 0xffffffffffffffff)) {
            uint256 var_c = msg.data[0x04 + arg1 + 0x20:0x04 + arg1 + 0x20 + msg.data[0x04 + arg1]];
            if (var_e <= 0x7fffffffffffffffffffffffffffffff5d576e7357a4501ddfe92f46681b20a0) {
                require(memory[0x20]);
            } else {
                if (0x03 <= 0x03) {
                    if (0x03 == 0) {
                        if (storage_map_a[0xe2f4eaae4a9751e85a3e4a7b9587827a877f29914755229b07a7b2da98285f70][0].field_0) {
                            return 0x1626ba7e00000000000000000000000000000000000000000000000000000000;
                        } else {
                            return 0xffffffff00000000000000000000000000000000000000000000000000000000;
                        }
                    } else {
                        return 0xffffffff00000000000000000000000000000000000000000000000000000000;
                    }
                }
            }
        }
    }
    
    /// @custom:selector    0x1fcb49f8
    /// @custom:signature   Unresolved_1fcb49f8(uint256 arg0, uint48 arg1) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint48", "bytes6", "int48"]
    function Unresolved_1fcb49f8(uint256 arg0, uint48 arg1) public {
        require(arg0 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg0] <= 0xffffffffffffffff);
        require(true);
        require(storage_map_a[0][msg.sender].field_0, CustomError_e2517d3f());
        require(store_b - 0x02, CustomError_3ee5aeb5());
        store_b = 0x02;
        if (0 >= msg.data[0x04 + arg0]) {
            store_b = 0x01;
        } else {
            if (0 < msg.data[0x04 + arg0]) {
                require(0x04 + arg0 + 0x20 + 0x20 - (0x04 + arg0 + 0x20) >= 0x20);
                require(msg.data[0x04 + arg0 + 0x20] == address(msg.data[0x04 + arg0 + 0x20]));
                require(address(msg.data[0x04 + arg0 + 0x20]), CustomError_d92e233d());
                require(0 - address(msg.data[0x04 + arg0 + 0x20]).code.length, CustomError_674520b6());
                require(!storage_map_g[address(msg.data[0x04 + arg0 + 0x20])], CustomError_5e25b1e5());
                require(store_d < 0x64, CustomError_01b4346e());
                if (0 >= store_o) {
                    require(0 - address(0x22d473030f116ddee9f6b43ac78ba3).code.length, CustomError_e70ff93c());
                    require(storage_map_i[0x22d473030f116ddee9f6b43ac78ba3], CustomError_53be0a8c());
                    if (0 < store_t) {
                        require(arg1 > block.timestamp, CustomError_33c41b7d());
                        require(0 - address(0x22d473030f116ddee9f6b43ac78ba3).code.length, CustomError_e70ff93c());
                        require(storage_map_k[address(msg.data[0x04 + arg0 + 0x20])].field_1[0x22d473030f116ddee9f6b43ac78ba3], CustomError_53be0a8c());
                        require(storage_map_l[address(msg.data[0x04 + arg0 + 0x20])].field_1[store_t[0].field_0], CustomError_01b4346e());
                        require(storage_map_l[address(msg.data[0x04 + arg0 + 0x20])].field_1[store_t[0].field_0], CustomError_01b4346e());
                        require(storage_map_m[store_t[0].field_0].field_1[address(msg.data[0x04 + arg0 + 0x20])], CustomError_01b4346e());
                        require(storage_map_m[store_t[0].field_0].field_1[address(msg.data[0x04 + arg0 + 0x20])], CustomError_01b4346e());
                        address var_d = address(msg.data[0x04 + arg0 + 0x20]);
                        require(address(0x22d473030f116ddee9f6b43ac78ba3).code.length);
                        (bool success, bytes memory ret0) = address(0x22d473030f116ddee9f6b43ac78ba3).Unresolved_87517c45(var_d); // call
                        require(success);
                        revert CustomError_1f2a2005();
                    }
                } else {
                    if (0 < store_o) {
                        require(storage_map_k[address(msg.data[0x04 + arg0 + 0x20])].field_1[store_o[0].field_0], CustomError_01b4346e());
                        require(storage_map_k[address(msg.data[0x04 + arg0 + 0x20])].field_1[store_o[0].field_0], CustomError_01b4346e());
                        require(storage_map_n[store_o[0].field_0].field_1[address(msg.data[0x04 + arg0 + 0x20])], CustomError_01b4346e());
                        require(storage_map_n[store_o[0].field_0].field_1[address(msg.data[0x04 + arg0 + 0x20])], CustomError_01b4346e());
                        var_e = store_o[0].field_0;
                        uint256 var_i = var_i + 0x64;
                        (bool success, bytes memory ret0) = address(address(msg.data[0x04 + arg0 + 0x20])).Unresolved_095ea7b3(var_e); // call
                        if (!success) {
                            var_l = store_o[0].field_0;
                            (bool success, bytes memory ret0) = address(address(msg.data[0x04 + arg0 + 0x20])).Unresolved_095ea7b3(var_l); // call
                            require(success);
                            require(!ret0.length, CustomError_5274afe7());
                            require(address(msg.data[0x04 + arg0 + 0x20]).code.length, CustomError_5274afe7());
                            (bool success, bytes memory ret0) = address(address(msg.data[0x04 + arg0 + 0x20])).Unresolved_095ea7b3(var_e); // call
                            require(success);
                            require(!ret0.length, CustomError_5274afe7());
                            require(address(msg.data[0x04 + arg0 + 0x20]).code.length, CustomError_5274afe7());
                        }
                        revert CustomError_1f2a2005();
                    }
                }
            }
        }
    }
    
    /// @custom:selector    0x248a9ca3
    /// @custom:signature   Unresolved_248a9ca3(uint256 arg0) public view returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_248a9ca3(uint256 arg0) public view returns (uint256) {
        return storage_map_a[arg0].field_1;
    }
    
    /// @custom:selector    0x25f5e9da
    /// @custom:signature   Unresolved_25f5e9da(address arg0) public view returns (bytes memory)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_25f5e9da(address arg0) public view returns (bytes memory) {
        require(true);
        return abi.encodePacked(0x20, var_g);
    }
    
    /// @custom:selector    0x29f0d7eb
    /// @custom:signature   Unresolved_29f0d7eb(address arg0) public pure
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_29f0d7eb(address arg0) public pure {
        require(true);
    }
    
    /// @custom:selector    0x2f2ff15d
    /// @custom:signature   Unresolved_2f2ff15d(uint256 arg0, address arg1) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_2f2ff15d(uint256 arg0, address arg1) public {
        require(true);
        require(arg0, CustomError_3fc3c27a());
        require(storage_map_a[storage_map_a[arg0].field_1][msg.sender].field_0, CustomError_e2517d3f());
        require(storage_map_a[arg0][arg1].field_0, CustomError_01b4346e());
        require(storage_map_a[arg0][arg1].field_0, CustomError_01b4346e());
        require(arg0, CustomError_3fc3c27a());
        if (storage_map_a[arg0][arg1].field_0) {
            if (0 && !storage_map_u[arg0].field_1[arg1]) {
                storage_map_u[arg0].field_1[arg1] += 0x01;
                storage_map_u[arg0].field_1[arg1][storage_map_u[arg0].field_1[arg1]] = arg1;
                storage_map_u[arg0].field_1[arg1].field_1[arg1] = storage_map_u[arg0].field_1[arg1].field_1[arg1];
            }
        } else {
            storage_map_a[arg0][arg1] = 0x01 | 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00 & storage_map_a[arg0][arg1];
            emit Event_2f878811(arg0, arg1, var_d);
            if (0x01 && !storage_map_u[arg0].field_1[arg1]) {
                storage_map_u[arg0].field_1[arg1] += 0x01;
                storage_map_u[arg0].field_1[arg1][storage_map_u[arg0].field_1[arg1]] = arg1;
                storage_map_u[arg0].field_1[arg1].field_1[arg1] = storage_map_u[arg0].field_1[arg1].field_1[arg1];
            }
        }
    }
    
    /// @custom:selector    0x36568abe
    /// @custom:signature   Unresolved_36568abe(uint256 arg0, address arg1) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_36568abe(uint256 arg0, address arg1) public {
        require(true);
        require(arg0, CustomError_19ca5ebb());
        require(msg.sender == arg1, CustomError_6697b232());
        if (storage_map_a[arg0][arg1].field_0) {
            storage_map_a[arg0][arg1] = 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00 & storage_map_a[arg0][arg1];
            emit Event_f6391f5c(arg0, arg1, msg.sender);
            if (0x01 && (storage_map_u[arg0].field_1[arg1] && (storage_map_u[arg0].field_1[arg1] - 0x01 <= storage_map_u[arg0].field_1[arg1] && (storage_map_u[arg0].field_1[arg1] - 0x01 <= storage_map_u[arg0].field_1[arg1] && (storage_map_u[arg0].field_1[arg1] - 0x01 < storage_map_u[arg0].field_1[arg1] && storage_map_u[arg0].field_1[arg1] - 0x01 < storage_map_u[arg0].field_1[arg1]))))) {
                storage_map_u[arg0].field_1[arg1][storage_map_u[arg0].field_1[arg1] - 0x01] = storage_map_u[arg0].field_1[arg1][storage_map_u[arg0].field_1[arg1] - 0x01];
                storage_map_u[arg0].field_1[arg1].field_1[storage_map_u[arg0].field_1[arg1][storage_map_u[arg0].field_1[arg1] - 0x01]] = storage_map_u[arg0].field_1[arg1].field_1[storage_map_u[arg0].field_1[arg1][storage_map_u[arg0].field_1[arg1] - 0x01]];
                if (storage_map_u[arg0].field_1[arg1].field_1[storage_map_u[arg0].field_1[arg1][storage_map_u[arg0].field_1[arg1] - 0x01]]) {
                    storage_map_u[arg0].field_1[arg1].field_1[storage_map_u[arg0].field_1[arg1][storage_map_u[arg0].field_1[arg1] - 0x01]][storage_map_u[arg0].field_1[arg1].field_1[storage_map_u[arg0].field_1[arg1][storage_map_u[arg0].field_1[arg1] - 0x01]] - 0x01] = 0;
                    storage_map_u[arg0].field_1[arg1].field_1[storage_map_u[arg0].field_1[arg1][storage_map_u[arg0].field_1[arg1] - 0x01]] -= 0x01;
                    storage_map_u[arg0].field_1[arg1].field_1[storage_map_u[arg0].field_1[arg1][storage_map_u[arg0].field_1[arg1] - 0x01]].field_1[arg1] = 0;
                }
            }
        }
    }
    
    /// @custom:selector    0x3daa8026
    /// @custom:signature   Unresolved_3daa8026(address arg0) public view returns (bytes memory)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_3daa8026(address arg0) public view returns (bytes memory) {
        require(true);
        return abi.encodePacked(0x20, var_g);
    }
    
    /// @custom:selector    0x431dc415
    /// @custom:signature   Unresolved_431dc415(address arg0) public view returns (bool)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_431dc415(address arg0) public view returns (bool) {
        require(true);
        return storage_map_i[arg0];
    }
    
    /// @custom:selector    0x46a7a285
    /// @custom:signature   Unresolved_46a7a285(address arg0) public pure
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_46a7a285(address arg0) public pure {
        require(true);
    }
    
    /// @custom:selector    0x4a214a20
    /// @custom:signature   Unresolved_4a214a20(uint256 arg0, address arg1) public view
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_4a214a20(uint256 arg0, address arg1) public view {
        require(arg0 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg0] <= 0xffffffffffffffff);
        require(storage_map_a[0][msg.sender].field_0, CustomError_e2517d3f());
        if (0 < msg.data[0x04 + arg0] && 0 < msg.data[0x04 + arg0]) {
            require(0x04 + arg0 + 0x20 + 0x20 - (0x04 + arg0 + 0x20) >= 0x20);
            require(msg.data[0x04 + arg0 + 0x20] == address(msg.data[0x04 + arg0 + 0x20]));
            require(address(msg.data[0x04 + arg0 + 0x20]), CustomError_d92e233d());
            require(!storage_map_w[address(msg.data[0x04 + arg0 + 0x20])], CustomError_9563f8f2());
            require(store_x < 0x14, CustomError_01b4346e());
        }
    }
    
    /// @custom:selector    0x4b3da209
    /// @custom:signature   Unresolved_4b3da209() public view returns (bytes memory)
    function Unresolved_4b3da209() public view returns (bytes memory) {
        return abi.encodePacked(0x20, var_f);
    }
    
    /// @custom:selector    0x4ecce622
    /// @custom:signature   Unresolved_4ecce622(uint256 arg0, uint256 arg1) public pure
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_4ecce622(uint256 arg0, uint256 arg1) public pure {
        require(arg0 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg0] <= 0xffffffffffffffff);
        require(arg1 <= 0xffffffffffffffff);
    }
    
    /// @custom:selector    0x566ac623
    /// @custom:signature   Unresolved_566ac623() public view returns (bytes memory)
    function Unresolved_566ac623() public view returns (bytes memory) {
        return abi.encodePacked(0x20, var_f);
    }
    
    /// @custom:selector    0x578c6234
    /// @custom:signature   Unresolved_578c6234(uint256 arg0, address arg1) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_578c6234(uint256 arg0, address arg1) public {
        require(arg0 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg0] <= 0xffffffffffffffff);
        require(storage_map_a[var_d][msg.sender].field_0, CustomError_e2517d3f());
        require(store_b - 0x02, CustomError_3ee5aeb5());
        store_b = 0x02;
        if (0 >= msg.data[0x04 + arg0]) {
            store_b = 0x01;
        } else {
            if (0 < msg.data[0x04 + arg0]) {
                require(0x04 + arg0 + 0x20 + 0x20 - (0x04 + arg0 + 0x20) >= 0x20);
                require(msg.data[0x04 + arg0 + 0x20] == address(msg.data[0x04 + arg0 + 0x20]));
                require(storage_map_j[address(msg.data[0x04 + arg0 + 0x20])], CustomError_f928763c());
                if (storage_map_m[address(msg.data[0x04 + arg0 + 0x20])] - 0x01 <= storage_map_m[address(msg.data[0x04 + arg0 + 0x20])] && storage_map_m[address(msg.data[0x04 + arg0 + 0x20])] - 0x01 < storage_map_m[address(msg.data[0x04 + arg0 + 0x20])]) {
                    require(0 - address(0x22d473030f116ddee9f6b43ac78ba3).code.length, CustomError_e70ff93c());
                    var_d = storage_map_m[address(msg.data[0x04 + arg0 + 0x20])][storage_map_m[address(msg.data[0x04 + arg0 + 0x20])] - 0x01].field_0;
                    require(address(0x22d473030f116ddee9f6b43ac78ba3).code.length);
                    (bool success, bytes memory ret0) = address(0x22d473030f116ddee9f6b43ac78ba3).Unresolved_87517c45(var_d); // call
                    require(success);
                    if (storage_map_l[storage_map_m[address(msg.data[0x04 + arg0 + 0x20])][storage_map_m[address(msg.data[0x04 + arg0 + 0x20])] - 0x01].field_0].field_1[address(msg.data[0x04 + arg0 + 0x20])] - 0x01 <= storage_map_l[storage_map_m[address(msg.data[0x04 + arg0 + 0x20])][storage_map_m[address(msg.data[0x04 + arg0 + 0x20])] - 0x01].field_0].field_1[address(msg.data[0x04 + arg0 + 0x20])] && (storage_map_l[storage_map_m[address(msg.data[0x04 + arg0 + 0x20])][storage_map_m[address(msg.data[0x04 + arg0 + 0x20])] - 0x01].field_0].field_1[address(msg.data[0x04 + arg0 + 0x20])] - 0x01 <= storage_map_l[storage_map_m[address(msg.data[0x04 + arg0 + 0x20])][storage_map_m[address(msg.data[0x04 + arg0 + 0x20])] - 0x01].field_0].field_1[address(msg.data[0x04 + arg0 + 0x20])] && (storage_map_l[storage_map_m[address(msg.data[0x04 + arg0 + 0x20])][storage_map_m[address(msg.data[0x04 + arg0 + 0x20])] - 0x01].field_0].field_1[address(msg.data[0x04 + arg0 + 0x20])] - 0x01 < storage_map_l[storage_map_m[address(msg.data[0x04 + arg0 + 0x20])][storage_map_m[address(msg.data[0x04 + arg0 + 0x20])] - 0x01].field_0].field_1[address(msg.data[0x04 + arg0 + 0x20])] && storage_map_l[storage_map_m[address(msg.data[0x04 + arg0 + 0x20])][storage_map_m[address(msg.data[0x04 + arg0 + 0x20])] - 0x01].field_0].field_1[address(msg.data[0x04 + arg0 + 0x20])] - 0x01 < storage_map_l[storage_map_m[address(msg.data[0x04 + arg0 + 0x20])][storage_map_m[address(msg.data[0x04 + arg0 + 0x20])] - 0x01].field_0].field_1[address(msg.data[0x04 + arg0 + 0x20])]))) {
                        storage_map_l[storage_map_m[address(msg.data[0x04 + arg0 + 0x20])][storage_map_m[address(msg.data[0x04 + arg0 + 0x20])] - 0x01].field_0].field_1[address(msg.data[0x04 + arg0 + 0x20])][storage_map_l[storage_map_m[address(msg.data[0x04 + arg0 + 0x20])][storage_map_m[address(msg.data[0x04 + arg0 + 0x20])] - 0x01].field_0].field_1[address(msg.data[0x04 + arg0 + 0x20])] - 0x01] = storage_map_l[storage_map_m[address(msg.data[0x04 + arg0 + 0x20])][storage_map_m[address(msg.data[0x04 + arg0 + 0x20])] - 0x01].field_0].field_1[address(msg.data[0x04 + arg0 + 0x20])][storage_map_l[storage_map_m[address(msg.data[0x04 + arg0 + 0x20])][storage_map_m[address(msg.data[0x04 + arg0 + 0x20])] - 0x01].field_0].field_1[address(msg.data[0x04 + arg0 + 0x20])] - 0x01];
                        storage_map_l[storage_map_m[address(msg.data[0x04 + arg0 + 0x20])][storage_map_m[address(msg.data[0x04 + arg0 + 0x20])] - 0x01].field_0].field_1[address(msg.data[0x04 + arg0 + 0x20])].field_1[storage_map_l[storage_map_m[address(msg.data[0x04 + arg0 + 0x20])][storage_map_m[address(msg.data[0x04 + arg0 + 0x20])] - 0x01].field_0].field_1[address(msg.data[0x04 + arg0 + 0x20])][storage_map_l[storage_map_m[address(msg.data[0x04 + arg0 + 0x20])][storage_map_m[address(msg.data[0x04 + arg0 + 0x20])] - 0x01].field_0].field_1[address(msg.data[0x04 + arg0 + 0x20])] - 0x01]] = storage_map_l[storage_map_m[address(msg.data[0x04 + arg0 + 0x20])][storage_map_m[address(msg.data[0x04 + arg0 + 0x20])] - 0x01].field_0].field_1[address(msg.data[0x04 + arg0 + 0x20])].field_1[storage_map_l[storage_map_m[address(msg.data[0x04 + arg0 + 0x20])][storage_map_m[address(msg.data[0x04 + arg0 + 0x20])] - 0x01].field_0].field_1[address(msg.data[0x04 + arg0 + 0x20])][storage_map_l[storage_map_m[address(msg.data[0x04 + arg0 + 0x20])][storage_map_m[address(msg.data[0x04 + arg0 + 0x20])] - 0x01].field_0].field_1[address(msg.data[0x04 + arg0 + 0x20])] - 0x01]];
                    }
                }
            }
        }
    }
    
    /// @custom:selector    0x634e93da
    /// @custom:signature   Unresolved_634e93da(address arg0) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_634e93da(address arg0) public {
        require(true);
        require(storage_map_a[0][msg.sender].field_0, CustomError_e2517d3f());
        if (uint48(store_p / 0x010000000000000000000000000000000000000000000000000000)) {
            require(uint48(store_p / 0x010000000000000000000000000000000000000000000000000000) >= block.timestamp, CustomError_6dfcc650());
            require(block.timestamp <= 0xffffffffffff, CustomError_6dfcc650());
            if (uint48(unresolved_cf6eefb7 / 0x010000000000000000000000000000000000000000000000000000) + uint48(block.timestamp) <= 0xffffffffffff) {
                unresolved_cf6eefb7 = arg0 | unresolved_cf6eefb7 & 0xffffffffffff0000000000000000000000000000000000000000000000000000 | 0x010000000000000000000000000000000000000000 * uint48(uint48(unresolved_cf6eefb7 / 0x010000000000000000000000000000000000000000000000000000) + uint48(block.timestamp));
                if (uint48(unresolved_cf6eefb7 / 0x010000000000000000000000000000000000000000)) {
                    emit Event_8886ebfc();
                }
                emit Event_3377dc44(arg0, uint48(uint48(unresolved_cf6eefb7 / 0x010000000000000000000000000000000000000000000000000000) + uint48(block.timestamp)));
            }
        }
    }
    
    /// @custom:selector    0x64204b1f
    /// @custom:signature   Unresolved_64204b1f(uint256 arg0, uint48 arg1) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint48", "bytes6", "int48"]
    function Unresolved_64204b1f(uint256 arg0, uint48 arg1) public {
        require(arg0 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg0] <= 0xffffffffffffffff);
        require(true);
        require(storage_map_a[0][msg.sender].field_0, CustomError_e2517d3f());
        require(store_b - 0x02, CustomError_3ee5aeb5());
        store_b = 0x02;
        require(arg1 > block.timestamp, CustomError_33c41b7d());
        require(0 - address(0x22d473030f116ddee9f6b43ac78ba3).code.length, CustomError_e70ff93c());
        require(storage_map_i[0x22d473030f116ddee9f6b43ac78ba3], CustomError_53be0a8c());
        if (0 >= msg.data[0x04 + arg0]) {
            store_b = 0x01;
        } else {
            if (0 < msg.data[0x04 + arg0]) {
                require(0x04 + arg0 + 0x20 + 0x20 - (0x04 + arg0 + 0x20) >= 0x20);
                require(msg.data[0x04 + arg0 + 0x20] == address(msg.data[0x04 + arg0 + 0x20]));
                require(address(msg.data[0x04 + arg0 + 0x20]), CustomError_d92e233d());
                require(0 - address(msg.data[0x04 + arg0 + 0x20]).code.length, CustomError_674520b6());
                require(!storage_map_j[address(msg.data[0x04 + arg0 + 0x20])], CustomError_230871b9());
                require(store_t < 0x14, CustomError_01b4346e());
                if (0 < store_d) {
                    require(arg1 > block.timestamp, CustomError_33c41b7d());
                    require(0 - address(0x22d473030f116ddee9f6b43ac78ba3).code.length, CustomError_e70ff93c());
                    require(storage_map_k[store_d[0].field_0].field_1[0x22d473030f116ddee9f6b43ac78ba3], CustomError_53be0a8c());
                    require(storage_map_l[store_d[0].field_0].field_1[address(msg.data[0x04 + arg0 + 0x20])], CustomError_01b4346e());
                    require(storage_map_l[store_d[0].field_0].field_1[address(msg.data[0x04 + arg0 + 0x20])], CustomError_01b4346e());
                    require(storage_map_m[address(msg.data[0x04 + arg0 + 0x20])].field_1[store_d[0].field_0], CustomError_01b4346e());
                    require(storage_map_m[address(msg.data[0x04 + arg0 + 0x20])].field_1[store_d[0].field_0], CustomError_01b4346e());
                    var_d = store_d[0].field_0;
                    require(address(0x22d473030f116ddee9f6b43ac78ba3).code.length);
                    (bool success, bytes memory ret0) = address(0x22d473030f116ddee9f6b43ac78ba3).Unresolved_87517c45(var_d); // call
                    require(success);
                    revert CustomError_1f2a2005();
                }
            }
        }
    }
    
    /// @custom:selector    0x649a5ec7
    /// @custom:signature   Unresolved_649a5ec7(uint48 arg0) public
    /// @param              arg0 ["uint48", "bytes6", "int48"]
    function Unresolved_649a5ec7(uint48 arg0) public {
        require(true);
        require(storage_map_a[0][msg.sender].field_0, CustomError_e2517d3f());
        if (uint48(store_p / 0x010000000000000000000000000000000000000000000000000000)) {
            if (arg0 > uint48(unresolved_cf6eefb7 / 0x010000000000000000000000000000000000000000000000000000)) {
                require(block.timestamp <= 0xffffffffffff, CustomError_6dfcc650());
                if (uint48(0x069780 ^ (arg0 < 0x069780) * (0x069780 ^ arg0)) + uint48(block.timestamp) <= 0xffffffffffff) {
                    if (uint48(store_p / 0x010000000000000000000000000000000000000000000000000000)) {
                        if (uint48(store_p / 0x010000000000000000000000000000000000000000000000000000) >= block.timestamp) {
                            emit Event_2b1fa2ed();
                        } else {
                            unresolved_cf6eefb7 = 0x010000000000000000000000000000000000000000000000000000 * uint48(store_p / 0x010000000000000000000000000000000000000000) | store_s;
                        }
                    }
                    store_p = uint48(uint48(0x069780 ^ (arg0 < 0x069780) * (0x069780 ^ arg0)) + uint48(block.timestamp)) * 0x010000000000000000000000000000000000000000000000000000 | (uint208(arg0 * 0x010000000000000000000000000000000000000000) | store_q);
                    emit Event_f1038c18(arg0, uint48(uint48(0x069780 ^ (arg0 < 0x069780) * (0x069780 ^ arg0)) + uint48(block.timestamp)));
                }
            } else {
                require(uint48(unresolved_cf6eefb7 / 0x010000000000000000000000000000000000000000000000000000) - arg0 > 0xffffffffffff, CustomError_6dfcc650());
            }
        }
    }
    
    /// @custom:selector    0x68d8f0b6
    /// @custom:signature   Unresolved_68d8f0b6(address arg0) public pure
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_68d8f0b6(address arg0) public pure {
        require(true);
    }
    
    /// @custom:selector    0x6977bcae
    /// @custom:signature   Unresolved_6977bcae(address arg0) public pure
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_6977bcae(address arg0) public pure {
        require(true);
    }
    
    /// @custom:selector    0x6ad481f3
    /// @custom:signature   Unresolved_6ad481f3() public
    function Unresolved_6ad481f3() public {
        require(store_b - 0x02, CustomError_3ee5aeb5());
        store_b = 0x02;
        require(unresolved_eb6d3a11, CustomError_d92e233d());
        require(0 - address(this).balance, CustomError_1f2a2005());
        require(unresolved_eb6d3a11.code.length);
        (bool success, bytes memory ret0) = address(unresolved_eb6d3a11).Unresolved_d0e30db0{ value: address(this).balance }(var_b); // call
        require(success);
        emit NativeWrapped(address(this).balance);
        store_b = 0x01;
    }
    
    /// @custom:selector    0x6c3824ef
    /// @custom:signature   Unresolved_6c3824ef(uint256 arg0, address arg1) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_6c3824ef(uint256 arg0, address arg1) public {
        require(arg0 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg0] <= 0xffffffffffffffff);
        require(storage_map_a[var_p][msg.sender].field_0, CustomError_e2517d3f());
        require(store_b - 0x02, CustomError_3ee5aeb5());
        store_b = 0x02;
        if (0 >= msg.data[0x04 + arg0]) {
            store_b = 0x01;
        } else {
            if (0 < msg.data[0x04 + arg0]) {
                require(0x04 + arg0 + 0x20 + 0x20 - (0x04 + arg0 + 0x20) >= 0x20);
                require(msg.data[0x04 + arg0 + 0x20] == address(msg.data[0x04 + arg0 + 0x20]));
                require(storage_map_g[address(msg.data[0x04 + arg0 + 0x20])], CustomError_f41181f6());
                if (storage_map_k[address(msg.data[0x04 + arg0 + 0x20])] && (storage_map_k[address(msg.data[0x04 + arg0 + 0x20])] - 0x01 <= storage_map_k[address(msg.data[0x04 + arg0 + 0x20])] && storage_map_k[address(msg.data[0x04 + arg0 + 0x20])] - 0x01 < storage_map_k[address(msg.data[0x04 + arg0 + 0x20])])) {
                    var_c = storage_map_k[address(msg.data[0x04 + arg0 + 0x20])][storage_map_k[address(msg.data[0x04 + arg0 + 0x20])] - 0x01].field_0;
                    uint256 var_f = var_f + 0x64;
                    (bool success, bytes memory ret0) = address(address(msg.data[0x04 + arg0 + 0x20])).Unresolved_095ea7b3(var_c); // call
                    if (!success) {
                        var_i = storage_map_k[address(msg.data[0x04 + arg0 + 0x20])][storage_map_k[address(msg.data[0x04 + arg0 + 0x20])] - 0x01].field_0;
                        (bool success, bytes memory ret0) = address(address(msg.data[0x04 + arg0 + 0x20])).Unresolved_095ea7b3(var_i); // call
                        require(success);
                        require(!ret0.length, CustomError_5274afe7());
                        require(address(msg.data[0x04 + arg0 + 0x20]).code.length, CustomError_5274afe7());
                        (bool success, bytes memory ret0) = address(address(msg.data[0x04 + arg0 + 0x20])).Unresolved_095ea7b3(var_c); // call
                        require(success);
                        require(!ret0.length, CustomError_5274afe7());
                        require(address(msg.data[0x04 + arg0 + 0x20]).code.length, CustomError_5274afe7());
                        if (storage_map_k[address(msg.data[0x04 + arg0 + 0x20])].field_1[storage_map_k[address(msg.data[0x04 + arg0 + 0x20])][storage_map_k[address(msg.data[0x04 + arg0 + 0x20])] - 0x01].field_0] - 0x01 <= storage_map_k[address(msg.data[0x04 + arg0 + 0x20])].field_1[storage_map_k[address(msg.data[0x04 + arg0 + 0x20])][storage_map_k[address(msg.data[0x04 + arg0 + 0x20])] - 0x01].field_0] && (storage_map_k[address(msg.data[0x04 + arg0 + 0x20])].field_1[storage_map_k[address(msg.data[0x04 + arg0 + 0x20])][storage_map_k[address(msg.data[0x04 + arg0 + 0x20])] - 0x01].field_0] - 0x01 <= storage_map_k[address(msg.data[0x04 + arg0 + 0x20])].field_1[storage_map_k[address(msg.data[0x04 + arg0 + 0x20])][storage_map_k[address(msg.data[0x04 + arg0 + 0x20])] - 0x01].field_0] && (storage_map_k[address(msg.data[0x04 + arg0 + 0x20])].field_1[storage_map_k[address(msg.data[0x04 + arg0 + 0x20])][storage_map_k[address(msg.data[0x04 + arg0 + 0x20])] - 0x01].field_0] - 0x01 < storage_map_k[address(msg.data[0x04 + arg0 + 0x20])].field_1[storage_map_k[address(msg.data[0x04 + arg0 + 0x20])][storage_map_k[address(msg.data[0x04 + arg0 + 0x20])] - 0x01].field_0] && storage_map_k[address(msg.data[0x04 + arg0 + 0x20])].field_1[storage_map_k[address(msg.data[0x04 + arg0 + 0x20])][storage_map_k[address(msg.data[0x04 + arg0 + 0x20])] - 0x01].field_0] - 0x01 < storage_map_k[address(msg.data[0x04 + arg0 + 0x20])].field_1[storage_map_k[address(msg.data[0x04 + arg0 + 0x20])][storage_map_k[address(msg.data[0x04 + arg0 + 0x20])] - 0x01].field_0]))) {
                            storage_map_k[address(msg.data[0x04 + arg0 + 0x20])].field_1[storage_map_k[address(msg.data[0x04 + arg0 + 0x20])][storage_map_k[address(msg.data[0x04 + arg0 + 0x20])] - 0x01].field_0][storage_map_k[address(msg.data[0x04 + arg0 + 0x20])].field_1[storage_map_k[address(msg.data[0x04 + arg0 + 0x20])][storage_map_k[address(msg.data[0x04 + arg0 + 0x20])] - 0x01].field_0] - 0x01] = storage_map_k[address(msg.data[0x04 + arg0 + 0x20])].field_1[storage_map_k[address(msg.data[0x04 + arg0 + 0x20])][storage_map_k[address(msg.data[0x04 + arg0 + 0x20])] - 0x01].field_0][storage_map_k[address(msg.data[0x04 + arg0 + 0x20])].field_1[storage_map_k[address(msg.data[0x04 + arg0 + 0x20])][storage_map_k[address(msg.data[0x04 + arg0 + 0x20])] - 0x01].field_0] - 0x01];
                            storage_map_k[address(msg.data[0x04 + arg0 + 0x20])].field_1[storage_map_k[address(msg.data[0x04 + arg0 + 0x20])][storage_map_k[address(msg.data[0x04 + arg0 + 0x20])] - 0x01].field_0].field_1[storage_map_k[address(msg.data[0x04 + arg0 + 0x20])].field_1[storage_map_k[address(msg.data[0x04 + arg0 + 0x20])][storage_map_k[address(msg.data[0x04 + arg0 + 0x20])] - 0x01].field_0][storage_map_k[address(msg.data[0x04 + arg0 + 0x20])].field_1[storage_map_k[address(msg.data[0x04 + arg0 + 0x20])][storage_map_k[address(msg.data[0x04 + arg0 + 0x20])] - 0x01].field_0] - 0x01]] = storage_map_k[address(msg.data[0x04 + arg0 + 0x20])].field_1[storage_map_k[address(msg.data[0x04 + arg0 + 0x20])][storage_map_k[address(msg.data[0x04 + arg0 + 0x20])] - 0x01].field_0].field_1[storage_map_k[address(msg.data[0x04 + arg0 + 0x20])].field_1[storage_map_k[address(msg.data[0x04 + arg0 + 0x20])][storage_map_k[address(msg.data[0x04 + arg0 + 0x20])] - 0x01].field_0][storage_map_k[address(msg.data[0x04 + arg0 + 0x20])].field_1[storage_map_k[address(msg.data[0x04 + arg0 + 0x20])][storage_map_k[address(msg.data[0x04 + arg0 + 0x20])] - 0x01].field_0] - 0x01]];
                        }
                    }
                }
            }
        }
    }
    
    /// @custom:selector    0x78778c93
    /// @custom:signature   Unresolved_78778c93(address arg0) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_78778c93(address arg0) public {
        require(true);
        require(storage_map_a[0][msg.sender].field_0, CustomError_e2517d3f());
        require(arg0, CustomError_d92e233d());
        require(arg0 - address(this), CustomError_643db482());
        store_f = arg0 | store_f & 0xffffffffffffffffffffffff0000000000000000000000000000000000000000;
        emit Event_d9ec4d73(unresolved_66d82bf7, arg0);
    }
    
    /// @custom:selector    0x84ef8ffc
    /// @custom:signature   Unresolved_84ef8ffc() public view returns (address)
    function Unresolved_84ef8ffc() public view returns (address) {
        return store_q;
    }
    
    /// @custom:selector    0x8da5cb5b
    /// @custom:signature   Unresolved_8da5cb5b() public view returns (address)
    function Unresolved_8da5cb5b() public view returns (address) {
        return store_q;
    }
    
    /// @custom:selector    0x8e98c1f2
    /// @custom:signature   Unresolved_8e98c1f2(address arg0) public view returns (bytes memory)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_8e98c1f2(address arg0) public view returns (bytes memory) {
        require(true);
        return abi.encodePacked(0x20, var_g);
    }
    
    /// @custom:selector    0x9010d07c
    /// @custom:signature   Unresolved_9010d07c(uint256 arg0, uint256 arg1) public view returns (address)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_9010d07c(uint256 arg0, uint256 arg1) public view returns (address) {
        if (arg1 < storage_map_u[arg0]) {
            return storage_map_u[arg0][arg1].field_0;
        }
    }
    
    /// @custom:selector    0x91d14854
    /// @custom:signature   Unresolved_91d14854(uint256 arg0, address arg1) public view returns (bool)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_91d14854(uint256 arg0, address arg1) public view returns (bool) {
        require(true);
        return storage_map_a[arg0][arg1].field_0;
    }
    
    /// @custom:selector    0x9b3b82cc
    /// @custom:signature   Unresolved_9b3b82cc(uint256 arg0, address arg1) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_9b3b82cc(uint256 arg0, address arg1) public {
        require(true);
        require(storage_map_a[0][msg.sender].field_0, CustomError_e2517d3f());
        require(store_b - 0x02, CustomError_3ee5aeb5());
        store_b = 0x02;
        require(arg1, CustomError_d92e233d());
        require(unresolved_eb6d3a11, CustomError_d92e233d());
        if (0 - arg0) {
            store_f = 0x010000000000000000000000000000000000000000 | 0xffffffffffffffffffffff00ffffffffffffffffffffffffffffffffffffffff & store_f;
            require(unresolved_eb6d3a11.code.length);
            (bool success, bytes memory ret0) = address(unresolved_eb6d3a11).Unresolved_2e1a7d4d(arg0); // call
            require(success);
            store_f = 0xffffffffffffffffffffff00ffffffffffffffffffffffffffffffffffffffff & store_f;
            payable(address(arg1)).transfer(arg0);
            require(success, CustomError_f4b3b1bc());
            emit NativeWithdrawn(arg1, arg0, arg0);
            store_b = 0x01;
        } else {
            (bool success, bytes memory ret0) = address(unresolved_eb6d3a11).Unresolved_70a08231(address(this)); // staticcall
            require(success);
            uint256 var_e = var_e + (ret0.length + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
            require(var_e + ret0.length - var_e >= 0x20);
            if (0 - var_f) {
                store_f = 0x010000000000000000000000000000000000000000 | 0xffffffffffffffffffffff00ffffffffffffffffffffffffffffffffffffffff & store_f;
                require(unresolved_eb6d3a11.code.length);
                (bool success, bytes memory ret0) = address(unresolved_eb6d3a11).Unresolved_2e1a7d4d(var_f); // call
                require(success);
                store_f = 0xffffffffffffffffffffff00ffffffffffffffffffffffffffffffffffffffff & store_f;
                payable(address(arg1)).transfer(var_f);
            } else {
                store_b = 0x01;
            }
        }
    }
    
    /// @custom:selector    0x9c66e0b9
    /// @custom:signature   Unresolved_9c66e0b9(uint256 arg0, address arg1) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_9c66e0b9(uint256 arg0, address arg1) public {
        require(arg0 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg0] <= 0xffffffffffffffff);
        require(storage_map_a[0][msg.sender].field_0, CustomError_e2517d3f());
        require(store_b - 0x02, CustomError_3ee5aeb5());
        store_b = 0x02;
        if (0 >= msg.data[0x04 + arg0]) {
            store_b = 0x01;
        } else {
            if (0 < msg.data[0x04 + arg0]) {
                require(0x04 + arg0 + 0x20 + 0x20 - (0x04 + arg0 + 0x20) >= 0x20);
                require(msg.data[0x04 + arg0 + 0x20] == address(msg.data[0x04 + arg0 + 0x20]));
                require(address(msg.data[0x04 + arg0 + 0x20]), CustomError_d92e233d());
                require(0 - address(msg.data[0x04 + arg0 + 0x20]).code.length, CustomError_674520b6());
                require(!storage_map_i[address(msg.data[0x04 + arg0 + 0x20])], CustomError_230871b9());
                require(store_o < 0x14, CustomError_01b4346e());
                if (0 < store_d) {
                    require(storage_map_k[store_d[0].field_0].field_1[address(msg.data[0x04 + arg0 + 0x20])], CustomError_01b4346e());
                    require(storage_map_k[store_d[0].field_0].field_1[address(msg.data[0x04 + arg0 + 0x20])], CustomError_01b4346e());
                    require(storage_map_n[address(msg.data[0x04 + arg0 + 0x20])].field_1[store_d[0].field_0], CustomError_01b4346e());
                    require(storage_map_n[address(msg.data[0x04 + arg0 + 0x20])].field_1[store_d[0].field_0], CustomError_01b4346e());
                    address var_c = address(msg.data[0x04 + arg0 + 0x20]);
                    uint256 var_f = var_f + 0x64;
                    (bool success, bytes memory ret0) = address(store_d[0].field_0).Unresolved_095ea7b3(var_c); // call
                    if (!success) {
                        address var_i = address(msg.data[0x04 + arg0 + 0x20]);
                        (bool success, bytes memory ret0) = address(store_d[0].field_0).Unresolved_095ea7b3(var_i); // call
                        require(success);
                        require(!ret0.length, CustomError_5274afe7());
                        require(store_d[0].field_0.field_0.field_0.code.length, CustomError_5274afe7());
                        (bool success, bytes memory ret0) = address(store_d[0].field_0).Unresolved_095ea7b3(var_c); // call
                        require(success);
                        require(!ret0.length, CustomError_5274afe7());
                        require(store_d[0].field_0.field_0.field_0.code.length, CustomError_5274afe7());
                    }
                    revert CustomError_1f2a2005();
                }
            }
        }
    }
    
    /// @custom:selector    0x9cd7b6fe
    /// @custom:signature   Unresolved_9cd7b6fe(uint256 arg0, uint256 arg1) public pure
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_9cd7b6fe(uint256 arg0, uint256 arg1) public pure {
        require(arg0 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg0] <= 0xffffffffffffffff);
        require(arg1 <= 0xffffffffffffffff);
    }
    
    /// @custom:selector    0xa02d1d9e
    /// @custom:signature   Unresolved_a02d1d9e() public
    function Unresolved_a02d1d9e() public {
        require(storage_map_a[0][msg.sender].field_0, CustomError_e2517d3f());
        require(store_b - 0x02, CustomError_3ee5aeb5());
        store_b = 0x02;
        uint256 var_c = var_c + (0x20 + 0x20 * store_o);
        if (0 >= var_f) {
            store_b = 0x01;
        } else {
            if (0 < var_f) {
                require(address(var_g), CustomError_d92e233d());
                require(storage_map_i[address(var_g)], CustomError_f928763c());
                if (0 < store_d) {
                    require(storage_map_k[store_d[0].field_0].field_1[address(var_g)], CustomError_01b4346e());
                    require(storage_map_k[store_d[0].field_0].field_1[address(var_g)], CustomError_01b4346e());
                    require(storage_map_n[address(var_g)].field_1[store_d[0].field_0], CustomError_01b4346e());
                    require(storage_map_n[address(var_g)].field_1[store_d[0].field_0], CustomError_01b4346e());
                    address var_h = address(var_g);
                    uint256 var_c = var_c + 0x64;
                    (bool success, bytes memory ret0) = address(store_d[0].field_0).Unresolved_095ea7b3(var_h); // call
                    if (!success) {
                        (bool success, bytes memory ret0) = address(store_d[0].field_0).Unresolved_095ea7b3(address(var_g)); // call
                        require(success);
                        require(!ret0.length, CustomError_5274afe7());
                        require(store_d[0].field_0.field_0.field_0.code.length, CustomError_5274afe7());
                        (bool success, bytes memory ret0) = address(store_d[0].field_0).Unresolved_095ea7b3(var_h); // call
                        require(success);
                        require(!ret0.length, CustomError_5274afe7());
                        require(store_d[0].field_0.field_0.field_0.code.length, CustomError_5274afe7());
                    }
                    revert CustomError_1f2a2005();
                }
            }
        }
    }
    
    /// @custom:selector    0xa1eda53c
    /// @custom:signature   Unresolved_a1eda53c() public view returns (bytes memory)
    function Unresolved_a1eda53c() public view returns (bytes memory) {
        if (uint48(store_p / 0x010000000000000000000000000000000000000000000000000000) >= block.timestamp) {
            return abi.encodePacked(uint48(store_p / 0x010000000000000000000000000000000000000000), uint48(store_p / 0x010000000000000000000000000000000000000000000000000000));
        } else {
            return abi.encodePacked(0, 0);
        }
    }
    
    /// @custom:selector    0xa3246ad3
    /// @custom:signature   Unresolved_a3246ad3(uint256 arg0) public view returns (bytes memory)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_a3246ad3(uint256 arg0) public view returns (bytes memory) {
        return abi.encodePacked(0x20, var_g);
    }
    
    /// @custom:selector    0xa7ea01a4
    /// @custom:signature   Unresolved_a7ea01a4(address arg0) public view returns (bytes memory)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_a7ea01a4(address arg0) public view returns (bytes memory) {
        require(true);
        return abi.encodePacked(0x20, var_g);
    }
    
    /// @custom:selector    0xaf34bd8b
    /// @custom:signature   Unresolved_af34bd8b(uint256 arg0, uint256 arg1) public pure
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_af34bd8b(uint256 arg0, uint256 arg1) public pure {
        require(arg0 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg0] <= 0xffffffffffffffff);
        require(arg1 <= 0xffffffffffffffff);
    }
    
    /// @custom:selector    0xb48b3aa7
    /// @custom:signature   Unresolved_b48b3aa7() public view returns (bytes memory)
    function Unresolved_b48b3aa7() public view returns (bytes memory) {
        return abi.encodePacked(0x20, var_f);
    }
    
    /// @custom:selector    0xc45644ff
    /// @custom:signature   Unresolved_c45644ff(uint48 arg0) public
    /// @param              arg0 ["uint48", "bytes6", "int48"]
    function Unresolved_c45644ff(uint48 arg0) public {
        require(true);
        require(storage_map_a[0][msg.sender].field_0, CustomError_e2517d3f());
        require(store_b - 0x02, CustomError_3ee5aeb5());
        store_b = 0x02;
        require(arg0 > block.timestamp, CustomError_33c41b7d());
        require(0 - address(0x22d473030f116ddee9f6b43ac78ba3).code.length, CustomError_e70ff93c());
        require(storage_map_i[0x22d473030f116ddee9f6b43ac78ba3], CustomError_53be0a8c());
        if (0 >= var_f) {
            store_b = 0x01;
        } else {
            if (0 < var_f) {
                require(address(var_g), CustomError_d92e233d());
                require(storage_map_j[address(var_g)], CustomError_f928763c());
                if (0 < store_d) {
                    require(arg0 > block.timestamp, CustomError_33c41b7d());
                    require(0 - address(0x22d473030f116ddee9f6b43ac78ba3).code.length, CustomError_e70ff93c());
                    require(storage_map_k[store_d[0].field_0].field_1[0x22d473030f116ddee9f6b43ac78ba3], CustomError_53be0a8c());
                    require(storage_map_l[store_d[0].field_0].field_1[address(var_g)], CustomError_01b4346e());
                    require(storage_map_l[store_d[0].field_0].field_1[address(var_g)], CustomError_01b4346e());
                    require(storage_map_m[address(var_g)].field_1[store_d[0].field_0], CustomError_01b4346e());
                    require(storage_map_m[address(var_g)].field_1[store_d[0].field_0], CustomError_01b4346e());
                    var_h = store_d[0].field_0;
                    require(address(0x22d473030f116ddee9f6b43ac78ba3).code.length);
                    (bool success, bytes memory ret0) = address(0x22d473030f116ddee9f6b43ac78ba3).Unresolved_87517c45(var_h); // call
                    require(success);
                    revert CustomError_1f2a2005();
                }
            }
        }
    }
    
    /// @custom:selector    0xca15c873
    /// @custom:signature   Unresolved_ca15c873(uint256 arg0) public view returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_ca15c873(uint256 arg0) public view returns (uint256) {
        return storage_map_u[arg0];
    }
    
    /// @custom:selector    0xcc8463c8
    /// @custom:signature   Unresolved_cc8463c8() public view returns (uint48)
    function Unresolved_cc8463c8() public view returns (uint48) {
        if (!uint48(store_p / 0x010000000000000000000000000000000000000000000000000000)) {
            if (uint48(store_p / 0x010000000000000000000000000000000000000000000000000000)) {
                return uint48(store_p / 0x010000000000000000000000000000000000000000);
            } else {
                return uint48(unresolved_cf6eefb7 / 0x010000000000000000000000000000000000000000000000000000);
            }
        } else {
            if (uint48(store_p / 0x010000000000000000000000000000000000000000000000000000) < block.timestamp) {
                return uint48(store_p / 0x010000000000000000000000000000000000000000);
            } else {
                return uint48(unresolved_cf6eefb7 / 0x010000000000000000000000000000000000000000000000000000);
            }
        }
    }
    
    /// @custom:selector    0xcefc1429
    /// @custom:signature   Unresolved_cefc1429() public
    function Unresolved_cefc1429() public {
        require(store_v == msg.sender, CustomError_c22c8022());
        require(uint48(unresolved_cf6eefb7 / 0x010000000000000000000000000000000000000000), CustomError_19ca5ebb());
        require(uint48(unresolved_cf6eefb7 / 0x010000000000000000000000000000000000000000) < block.timestamp, CustomError_19ca5ebb());
        if (storage_map_a[0][store_p].field_0) {
            storage_map_a[0][store_p] = 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00 & storage_map_a[0][store_p];
            emit Event_f6391f5c(0, store_p, msg.sender);
            if (!0x01) {
                require(storage_map_a[0][store_v].field_0, CustomError_01b4346e());
                if (storage_map_a[0][store_v].field_0) {
                    revert CustomError_3fc3c27a();
                } else {
                    revert CustomError_01b4346e();
                }
            } else {
                uint256 var_d = keccak256(0, 0x08) + 0x01;
                if (storage_map_u[0].field_1[store_p] - 0x01 <= storage_map_u[0].field_1[store_p] && (storage_map_u[0].field_1[store_p] - 0x01 <= storage_map_u[0].field_1[store_p] && (storage_map_u[0].field_1[store_p] - 0x01 < storage_map_u[0].field_1[store_p] && storage_map_u[0].field_1[store_p] - 0x01 < storage_map_u[0].field_1[store_p]))) {
                    storage_map_u[0].field_1[store_p][storage_map_u[0].field_1[store_p] - 0x01] = storage_map_u[0].field_1[store_p][storage_map_u[0].field_1[store_p] - 0x01];
                    storage_map_u[0].field_1[store_p].field_1[storage_map_u[0].field_1[store_p][storage_map_u[0].field_1[store_p] - 0x01]] = storage_map_u[0].field_1[store_p].field_1[storage_map_u[0].field_1[store_p][storage_map_u[0].field_1[store_p] - 0x01]];
                }
            }
        }
    }
    
    /// @custom:selector    0xcfa6e932
    /// @custom:signature   Unresolved_cfa6e932(uint256 arg0, address arg1) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_cfa6e932(uint256 arg0, address arg1) public {
        require(arg0 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg0] <= 0xffffffffffffffff);
        require(storage_map_a[var_r][msg.sender].field_0, CustomError_e2517d3f());
        require(store_b - 0x02, CustomError_3ee5aeb5());
        store_b = 0x02;
        if (0 >= msg.data[0x04 + arg0]) {
            store_b = 0x01;
        } else {
            if (0 < msg.data[0x04 + arg0]) {
                require(0x04 + arg0 + 0x20 + 0x20 - (0x04 + arg0 + 0x20) >= 0x20);
                require(msg.data[0x04 + arg0 + 0x20] == address(msg.data[0x04 + arg0 + 0x20]));
                require(address(msg.data[0x04 + arg0 + 0x20]), CustomError_d92e233d());
                if (0 < msg.data[0x04 + arg0]) {
                    require(0x04 + arg0 + 0x20 + 0x20 - (0x04 + arg0 + 0x20) >= 0x20);
                    require(msg.data[0x04 + arg0 + 0x20] == address(msg.data[0x04 + arg0 + 0x20]));
                    if (0 >= var_f) {
                        uint256 var_c = var_c + (0x20 + 0x20 * storage_map_m[address(msg.data[0x04 + arg0 + 0x20])]);
                        if (0 < var_f) {
                            uint256 var_c = 0x80 + (0x24 + var_c);
                            payable(address(0x22d473030f116ddee9f6b43ac78ba3)).transfer(0);
                            if (storage_map_l[address(var_i)].field_1[address(msg.data[0x04 + arg0 + 0x20])] - 0x01 <= storage_map_l[address(var_i)].field_1[address(msg.data[0x04 + arg0 + 0x20])] && (storage_map_l[address(var_i)].field_1[address(msg.data[0x04 + arg0 + 0x20])] - 0x01 <= storage_map_l[address(var_i)].field_1[address(msg.data[0x04 + arg0 + 0x20])] && (storage_map_l[address(var_i)].field_1[address(msg.data[0x04 + arg0 + 0x20])] - 0x01 < storage_map_l[address(var_i)].field_1[address(msg.data[0x04 + arg0 + 0x20])] && storage_map_l[address(var_i)].field_1[address(msg.data[0x04 + arg0 + 0x20])] - 0x01 < storage_map_l[address(var_i)].field_1[address(msg.data[0x04 + arg0 + 0x20])]))) {
                                storage_map_l[address(var_i)].field_1[address(msg.data[0x04 + arg0 + 0x20])][storage_map_l[address(var_i)].field_1[address(msg.data[0x04 + arg0 + 0x20])] - 0x01] = storage_map_l[address(var_i)].field_1[address(msg.data[0x04 + arg0 + 0x20])][storage_map_l[address(var_i)].field_1[address(msg.data[0x04 + arg0 + 0x20])] - 0x01];
                                storage_map_l[address(var_i)].field_1[address(msg.data[0x04 + arg0 + 0x20])].field_1[storage_map_l[address(var_i)].field_1[address(msg.data[0x04 + arg0 + 0x20])][storage_map_l[address(var_i)].field_1[address(msg.data[0x04 + arg0 + 0x20])] - 0x01]] = storage_map_l[address(var_i)].field_1[address(msg.data[0x04 + arg0 + 0x20])].field_1[storage_map_l[address(var_i)].field_1[address(msg.data[0x04 + arg0 + 0x20])][storage_map_l[address(var_i)].field_1[address(msg.data[0x04 + arg0 + 0x20])] - 0x01]];
                            }
                        }
                    } else {
                        if (0 < var_f) {
                            address var_q = address(msg.data[0x04 + arg0 + 0x20]);
                            (bool success, bytes memory ret0) = address(var_i).Unresolved_095ea7b3(var_q, 0); // call
                            if (!success && (storage_map_k[address(var_i)].field_1[address(msg.data[0x04 + arg0 + 0x20])] - 0x01 <= storage_map_k[address(var_i)].field_1[address(msg.data[0x04 + arg0 + 0x20])] && (storage_map_k[address(var_i)].field_1[address(msg.data[0x04 + arg0 + 0x20])] - 0x01 <= storage_map_k[address(var_i)].field_1[address(msg.data[0x04 + arg0 + 0x20])] && (storage_map_k[address(var_i)].field_1[address(msg.data[0x04 + arg0 + 0x20])] - 0x01 < storage_map_k[address(var_i)].field_1[address(msg.data[0x04 + arg0 + 0x20])] && storage_map_k[address(var_i)].field_1[address(msg.data[0x04 + arg0 + 0x20])] - 0x01 < storage_map_k[address(var_i)].field_1[address(msg.data[0x04 + arg0 + 0x20])])))) {
                                storage_map_k[address(var_i)].field_1[address(msg.data[0x04 + arg0 + 0x20])][storage_map_k[address(var_i)].field_1[address(msg.data[0x04 + arg0 + 0x20])] - 0x01] = storage_map_k[address(var_i)].field_1[address(msg.data[0x04 + arg0 + 0x20])][storage_map_k[address(var_i)].field_1[address(msg.data[0x04 + arg0 + 0x20])] - 0x01];
                                storage_map_k[address(var_i)].field_1[address(msg.data[0x04 + arg0 + 0x20])].field_1[storage_map_k[address(var_i)].field_1[address(msg.data[0x04 + arg0 + 0x20])][storage_map_k[address(var_i)].field_1[address(msg.data[0x04 + arg0 + 0x20])] - 0x01]] = storage_map_k[address(var_i)].field_1[address(msg.data[0x04 + arg0 + 0x20])].field_1[storage_map_k[address(var_i)].field_1[address(msg.data[0x04 + arg0 + 0x20])][storage_map_k[address(var_i)].field_1[address(msg.data[0x04 + arg0 + 0x20])] - 0x01]];
                            }
                        }
                    }
                }
            }
        }
    }
    
    /// @custom:selector    0xd547741f
    /// @custom:signature   Unresolved_d547741f(uint256 arg0, address arg1) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_d547741f(uint256 arg0, address arg1) public {
        require(true);
        require(arg0, CustomError_3fc3c27a());
        require(storage_map_a[storage_map_a[arg0].field_1][msg.sender].field_0, CustomError_e2517d3f());
        if (storage_map_a[arg0][arg1].field_0) {
            storage_map_a[arg0][arg1] = 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00 & storage_map_a[arg0][arg1];
            emit Event_f6391f5c(arg0, arg1, msg.sender);
            if (0x01 && (storage_map_u[arg0].field_1[arg1] && (storage_map_u[arg0].field_1[arg1] - 0x01 <= storage_map_u[arg0].field_1[arg1] && (storage_map_u[arg0].field_1[arg1] - 0x01 <= storage_map_u[arg0].field_1[arg1] && (storage_map_u[arg0].field_1[arg1] - 0x01 < storage_map_u[arg0].field_1[arg1] && storage_map_u[arg0].field_1[arg1] - 0x01 < storage_map_u[arg0].field_1[arg1]))))) {
                storage_map_u[arg0].field_1[arg1][storage_map_u[arg0].field_1[arg1] - 0x01] = storage_map_u[arg0].field_1[arg1][storage_map_u[arg0].field_1[arg1] - 0x01];
                storage_map_u[arg0].field_1[arg1].field_1[storage_map_u[arg0].field_1[arg1][storage_map_u[arg0].field_1[arg1] - 0x01]] = storage_map_u[arg0].field_1[arg1].field_1[storage_map_u[arg0].field_1[arg1][storage_map_u[arg0].field_1[arg1] - 0x01]];
                if (storage_map_u[arg0].field_1[arg1].field_1[storage_map_u[arg0].field_1[arg1][storage_map_u[arg0].field_1[arg1] - 0x01]]) {
                    storage_map_u[arg0].field_1[arg1].field_1[storage_map_u[arg0].field_1[arg1][storage_map_u[arg0].field_1[arg1] - 0x01]][storage_map_u[arg0].field_1[arg1].field_1[storage_map_u[arg0].field_1[arg1][storage_map_u[arg0].field_1[arg1] - 0x01]] - 0x01] = 0;
                    storage_map_u[arg0].field_1[arg1].field_1[storage_map_u[arg0].field_1[arg1][storage_map_u[arg0].field_1[arg1] - 0x01]] -= 0x01;
                    storage_map_u[arg0].field_1[arg1].field_1[storage_map_u[arg0].field_1[arg1][storage_map_u[arg0].field_1[arg1] - 0x01]].field_1[arg1] = 0;
                }
            }
        }
    }
    
    /// @custom:selector    0xd602b9fd
    /// @custom:signature   Unresolved_d602b9fd() public
    function Unresolved_d602b9fd() public {
        require(storage_map_a[0][msg.sender].field_0, CustomError_e2517d3f());
        unresolved_cf6eefb7 = unresolved_cf6eefb7 & 0xffffffffffff0000000000000000000000000000000000000000000000000000;
        if (uint48(unresolved_cf6eefb7 / 0x010000000000000000000000000000000000000000)) {
            emit Event_8886ebfc();
        }
    }
    
    /// @custom:selector    0xded35fb6
    /// @custom:signature   Unresolved_ded35fb6(address arg0) public view returns (bool)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_ded35fb6(address arg0) public view returns (bool) {
        require(true);
        return storage_map_j[arg0];
    }
    
    /// @custom:selector    0xe82f5d95
    /// @custom:signature   Unresolved_e82f5d95(uint256 arg0) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_e82f5d95(uint256 arg0) public {
        require(arg0 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg0] <= 0xffffffffffffffff);
        require(storage_map_a[0][msg.sender].field_0, CustomError_e2517d3f());
        require(store_b - 0x02, CustomError_3ee5aeb5());
        store_b = 0x02;
        uint256 var_c = var_c + (0x20 + 0x20 * msg.data[0x04 + arg0]);
        uint256 var_e = msg.data[0x04 + arg0 + 0x20:0x04 + arg0 + 0x20 + 0x20 * msg.data[0x04 + arg0]];
        if (0 >= var_g) {
            store_b = 0x01;
        } else {
            if (0 < var_g) {
                require(address(var_e), CustomError_d92e233d());
                require(storage_map_i[address(var_e)], CustomError_f928763c());
                if (0 < store_d) {
                    require(storage_map_k[store_d[0].field_0].field_1[address(var_e)], CustomError_01b4346e());
                    require(storage_map_k[store_d[0].field_0].field_1[address(var_e)], CustomError_01b4346e());
                    require(storage_map_n[address(var_e)].field_1[store_d[0].field_0], CustomError_01b4346e());
                    require(storage_map_n[address(var_e)].field_1[store_d[0].field_0], CustomError_01b4346e());
                    address var_h = address(var_e);
                    uint256 var_c = var_c + 0x64;
                    (bool success, bytes memory ret0) = address(store_d[0].field_0).Unresolved_095ea7b3(var_h); // call
                    if (!success) {
                        (bool success, bytes memory ret0) = address(store_d[0].field_0).Unresolved_095ea7b3(address(var_e)); // call
                        require(success);
                        require(!ret0.length, CustomError_5274afe7());
                        require(store_d[0].field_0.field_0.field_0.code.length, CustomError_5274afe7());
                        (bool success, bytes memory ret0) = address(store_d[0].field_0).Unresolved_095ea7b3(var_h); // call
                        require(success);
                        require(!ret0.length, CustomError_5274afe7());
                        require(store_d[0].field_0.field_0.field_0.code.length, CustomError_5274afe7());
                    }
                    revert CustomError_1f2a2005();
                }
            }
        }
    }
    
    /// @custom:selector    0xeb3664b4
    /// @custom:signature   Unresolved_eb3664b4(uint256 arg0, address arg1) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_eb3664b4(uint256 arg0, address arg1) public {
        require(arg0 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg0] <= 0xffffffffffffffff);
        require(storage_map_a[var_d][msg.sender].field_0, CustomError_e2517d3f());
        if (0 < msg.data[0x04 + arg0] && 0 < msg.data[0x04 + arg0]) {
            require(0x04 + arg0 + 0x20 + 0x20 - (0x04 + arg0 + 0x20) >= 0x20);
            require(msg.data[0x04 + arg0 + 0x20] == address(msg.data[0x04 + arg0 + 0x20]));
            require(storage_map_w[address(msg.data[0x04 + arg0 + 0x20])], CustomError_821cf3bd());
            if (storage_map_w[address(msg.data[0x04 + arg0 + 0x20])] - 0x01 <= storage_map_w[address(msg.data[0x04 + arg0 + 0x20])] && (store_x - 0x01 <= store_x && (store_x - 0x01 < store_x && storage_map_w[address(msg.data[0x04 + arg0 + 0x20])] - 0x01 < store_x))) {
                store_x[storage_map_w[address(msg.data[0x04 + arg0 + 0x20])] - 0x01] = store_x[store_x - 0x01];
                storage_map_w[store_x[store_x - 0x01]] = storage_map_w[store_x[store_x - 0x01]];
                if (store_x) {
                    store_x[store_x - 0x01] = 0;
                    store_x -= 0x01;
                    storage_map_w[address(msg.data[0x04 + arg0 + 0x20])] = 0;
                    revert CustomError_821cf3bd();
                }
            }
        }
    }
    
    /// @custom:selector    0xf9d39d83
    /// @custom:signature   Unresolved_f9d39d83(address arg0) public pure
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_f9d39d83(address arg0) public pure {
        require(true);
    }
    
    /// @custom:selector    0xb8ca8dd8
    /// @custom:signature   withdrawNative(uint256 arg0, address arg1) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    function withdrawNative(uint256 arg0, address arg1) public {
        require(true);
        require(storage_map_a[0xff3317e1e0e8c784290b957ee9b65ea8fe96420c4819db463283b95ecbe4a3fe][msg.sender].field_0, CustomError_e2517d3f());
        require(store_b - 0x02, CustomError_3ee5aeb5());
        store_b = 0x02;
        require(storage_map_w[arg1], CustomError_821cf3bd());
        require(arg1, CustomError_d92e233d());
        require(unresolved_eb6d3a11, CustomError_d92e233d());
        if (0 - arg0) {
            store_f = 0x010000000000000000000000000000000000000000 | 0xffffffffffffffffffffff00ffffffffffffffffffffffffffffffffffffffff & store_f;
            require(unresolved_eb6d3a11.code.length);
            (bool success, bytes memory ret0) = address(unresolved_eb6d3a11).Unresolved_2e1a7d4d(arg0); // call
            require(success);
            store_f = 0xffffffffffffffffffffff00ffffffffffffffffffffffffffffffffffffffff & store_f;
            payable(address(arg1)).transfer(arg0);
            require(success, CustomError_f4b3b1bc());
            emit NativeWithdrawn(arg1, arg0, arg0);
            store_b = 0x01;
        } else {
            (bool success, bytes memory ret0) = address(unresolved_eb6d3a11).Unresolved_70a08231(address(this)); // staticcall
            require(success);
            uint256 var_e = var_e + (ret0.length + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
            require(var_e + ret0.length - var_e >= 0x20);
            if (0 - var_f) {
                store_f = 0x010000000000000000000000000000000000000000 | 0xffffffffffffffffffffff00ffffffffffffffffffffffffffffffffffffffff & store_f;
                require(unresolved_eb6d3a11.code.length);
                (bool success, bytes memory ret0) = address(unresolved_eb6d3a11).Unresolved_2e1a7d4d(var_f); // call
                require(success);
                store_f = 0xffffffffffffffffffffff00ffffffffffffffffffffffffffffffffffffffff & store_f;
                payable(address(arg1)).transfer(var_f);
            } else {
                store_b = 0x01;
            }
        }
    }
}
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
    uint256 public constant BALANCER_ROLE = 24939983150691798638219593558452423101951469059122337428981693508139530746663;
    uint256 public constant proxiableUUID = e07c8dba;
    uint256 public constant RELAY_CHAIN_ID = 22776;
    uint256 public constant unresolved_a217fddf = 0;
    bytes public constant unresolved_ad3cb1cc = 0xBytes([53, 46, 48, 46, 48]);
    uint256 public constant unresolved_ec87621c = 16337697238260307591802946810329725456473311843999814028699926413262675188488;
    uint256 public constant unresolved_f72c0d8b = 11128870393610018889017711989320518241583568488910388209170242875642230723299;
    
    address public butterBridge; // storage slot: 0x02
    bytes32 store_n; // storage slot: 0x02
    address public wToken; // storage slot: 0x05
    address store_k; // storage slot: 0x05
    bytes public getNativeReserveAndWToken; // storage slot: 0x06
    bytes32[] store_c; // storage slot: 0xaf4036c0dc8eaf8061347e892a1022085fa30ce5348beaede70bc6ea9bbebb4c
    address public routerSigner; // storage slot: 0xb213c14bf9725e1f33b2d44dba3b10d436ba762288ea078038e7d53ad001a702
    bytes32 store_o; // storage slot: 0xb213c14bf9725e1f33b2d44dba3b10d436ba762288ea078038e7d53ad001a702
    bytes32 store_y; // storage slot: 0xf0c57e16840df040f15088dc2f81fe391c3923bec73e23a9662efc9c229c6a00
    uint64 store_x; // storage slot: 0xf0c57e16840df040f15088dc2f81fe391c3923bec73e23a9662efc9c229c6a00
    address store_i; // storage slot: var_a
    address store_t; // storage slot: var_a + 0x02
    bytes32 store_u; // storage slot: keccak256(memory[var_e + 0x20:var_e + 0x20 + var_f]) & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00
    bytes32 store_w; // storage slot: var_e
    bytes32[] store_e; // storage slot: keccak256(memory[var_e + 0x20:var_e + 0x20 + var_h]) & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00
    bytes32[] store_l; // storage slot: keccak256(memory[var_c + 0x20:var_c + 0x20 + var_d]) & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00
    
    mapping(uint256 => mapping(address => bytes32)) storage_map_a; // storage slot: 0x00
    mapping(uint256 => bytes32) storage_map_v; // storage slot: 0x01
    mapping(uint256 => bytes) storage_map_f; // storage slot: 0x03
    mapping(address => bytes32) storage_map_q; // storage slot: 0x04
    mapping(address => mapping(uint256 => mapping(uint256 => bytes32))) storage_map_g; // storage slot: 0x07
    mapping(address => uint256) public forwardCallCap; // storage slot: 0xb213c14bf9725e1f33b2d44dba3b10d436ba762288ea078038e7d53ad001a701
    mapping(bytes32 => uint8) storage_map_r; // storage slot: 0xb213c14bf9725e1f33b2d44dba3b10d436ba762288ea078038e7d53ad001a703
    mapping(bytes32 => bytes32) storage_map_s; // storage slot: var_a + 0x03
    mapping(uint256 => bytes32) storage_map_p; // storage slot: var_a
    
    error FORWARDER_CONFIG_NOT_SET();
    event Event_2f878811();
    event Event_bc7cd75a();
    event Event_f6391f5c();
    event Set(address);
    event SetChainBalancer(uint256, bytes);
    event SetForwardCallCap(address, uint256);
    event SetNativeReserveAndWToken(uint256, address);
    event SetRelayerExecutor(bytes);
    event SetRouterSigner(address);
    event SetSwapRouter(address, bool);
    event TransferTokenIn(address, uint256, address);
    event UpdateToWalletWhitelist(address, bool);
    
    /// @custom:selector    0xc4b06ece
    /// @custom:signature   bridgeRelayChain(address arg0, uint256 arg1) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function bridgeRelayChain(address arg0, uint256 arg1) public {
        require(true);
        address var_a = var_d;
        require(storage_map_a[var_a][msg.sender].field_0, CustomError_e2517d3f());
        (bool success, bytes memory ret0) = address(wToken).Unresolved_70a08231(address(this)); // staticcall
        require(success);
        uint256 var_e = var_e + (ret0.length + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
        require(var_e + ret0.length - var_e >= 0x20);
        (bool success, bytes memory ret0) = address(arg0).Unresolved_70a08231(address(this)); // staticcall
        require(success);
        uint256 var_e = var_e + (ret0.length + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
        require(var_e + ret0.length - var_e >= 0x20);
        require(var_h < arg1, CustomError_0c018fb7());
        require(arg0, CustomError_0c018fb7());
        if ((store_c & 0x01) - (store_c >> 0x01 < 0x20) && (store_c & 0x01) - (store_c >> 0x01 < 0x20)) {
            require(0 - var_h, CustomError_9ea0aff5());
            require(arg0, CustomError_0c018fb7());
            (bool success, bytes memory ret0) = address(arg0).Unresolved_70a08231(address(this)); // staticcall
            require(success);
            uint256 var_e = var_e + (ret0.length + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
            require(var_e + ret0.length - var_e >= 0x20);
            require(var_h <= var_h, CustomError_0c018fb7());
            if (arg0) {
                uint256 var_e = var_e + 0x64;
                payable(address(arg0)).transfer(0);
                require(ret0.length == 0, CustomError_73e0ec37());
                if (!success) {
                    require(success, CustomError_73e0ec37());
                    if (0x577d804e3d8f9169edeead4693205001d80d504447aa45a67ca5a8a79057c77f <= 0x577d804e3d8f9169edeead4693205001d80d504447aa45a67ca5a8a79057c780 && (store_e & 0x01) - (store_e >> 0x01 < 0x20)) {
                        uint256 var_e = var_e + (0x20 + (0x1f + (store_e >> 0x01)) / 0x20 * 0x20);
                        if ((store_e & 0x01) - (store_e >> 0x01 < 0x20)) {
                            require(0 - var_h, CustomError_a8e9ef90());
                            uint256 var_e = var_e + 0xa0;
                        }
                    }
                } else {
                    require(!var_ag);
                }
            }
        }
    }
    
    /// @custom:selector    0x66e9bd9e
    /// @custom:signature   chainBalancers(uint256 arg0) public view returns (bytes memory)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function chainBalancers(uint256 arg0) public view returns (bytes memory) {
        if ((storage_map_f[arg0] & 0x01) - (storage_map_f[arg0] >> 0x01 < 0x20) && (storage_map_f[arg0] & 0x01) - (storage_map_f[arg0] >> 0x01 < 0x20)) {
            return abi.encodePacked(0x20, var_g);
        }
    }
    
    /// @custom:selector    0xf04d3944
    /// @custom:signature   forward(address arg0, uint256 arg1, uint256 arg2, bytes32 arg3) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    function forward(address arg0, uint256 arg1, uint256 arg2, bytes32 arg3) public {
        require(true);
        require(storage_map_a[var_d][msg.sender].field_0, CustomError_e2517d3f());
        if (!address(storage_map_g[arg0][arg2][0x01] / 0x0100)) {
            if (!address(storage_map_g[arg0][arg2][0x02] / 0x0100) && !address(storage_map_g[arg0][arg2][0x03] / 0x0100)) {
                require(address(storage_map_g[arg0][arg2][0x04] / 0x0100), CustomError_ff6de6fd());
            }
        } else {
            (bool success, bytes memory ret0) = address(wToken).Unresolved_70a08231(address(this)); // staticcall
            require(success);
            uint256 var_e = var_e + (ret0.length + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
            require(var_e + ret0.length - var_e >= 0x20);
            (bool success, bytes memory ret0) = address(arg0).Unresolved_70a08231(address(this)); // staticcall
            require(success);
            uint256 var_e = var_e + (ret0.length + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
            require(var_e + ret0.length - var_e >= 0x20);
            if (var_h >= arg1) {
                require(arg0, CustomError_0c018fb7());
            } else {
                require(arg0, CustomError_0c018fb7());
                if ((storage_map_f[arg2] & 0x01) - (storage_map_f[arg2] >> 0x01 < 0x20) && (storage_map_f[arg2] & 0x01) - (storage_map_f[arg2] >> 0x01 < 0x20)) {
                    require(0 - var_h, CustomError_9ea0aff5());
                    if (0x01 <= 0x06 && 0x01 <= 0x06) {
                        require(address(storage_map_g[arg0][arg2][0x01] / 0x0100), CustomError_ff6de6fd());
                        if (storage_map_g[arg0][arg2][0x01].field_0 <= 0x06) {
                            if (storage_map_g[arg0][arg2][0x01].field_0 - 0x01) {
                                if (storage_map_g[arg0][arg2][0x01].field_0 <= 0x06 && storage_map_g[arg0][arg2][0x01].field_0 <= 0x06) {
                                    if (storage_map_g[arg0][arg2][0x01].field_0 - 0x03) {
                                        if (storage_map_g[arg0][arg2][0x01].field_0 <= 0x06) {
                                            if (storage_map_g[arg0][arg2][0x01].field_0 - 0x04) {
                                                if (storage_map_g[arg0][arg2][0x01].field_0 <= 0x06) {
                                                    require(storage_map_g[arg0][arg2][0x01].field_0 - 0x05, CustomError_5963709b());
                                                    if (storage_map_g[arg0][arg2][0x01].field_0 <= 0x06) {
                                                        require(storage_map_g[arg0][arg2][0x01].field_0 - 0x06, CustomError_5963709b());
                                                    }
                                                }
                                            } else {
                                                require(0x14 == var_h, CustomError_5963709b());
                                            }
                                        }
                                    } else {
                                        require(storage_map_g[arg0][arg2][0x01].field_1 < 0x0f4240, CustomError_04a65233());
                                        if (0x0f4240 - storage_map_g[arg0][arg2][0x01].field_1 <= 0x0f4240) {
                                            (bool success, bytes memory ret0) = address(arg0).Unresolved_313ce567(var_l); // staticcall
                                            require(success);
                                            uint256 var_e = var_e + (ret0.length + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
                                            require(var_e + ret0.length - var_e >= 0x20);
                                            require(var_h == uint8(var_h));
                                        }
                                    }
                                }
                            } else {
                                require(storage_map_g[arg0][arg2][0x01].field_1 < 0x0f4240, CustomError_04a65233());
                                if (0x0f4240 - storage_map_g[arg0][arg2][0x01].field_1 <= 0x0f4240 && 0x0f4240 - storage_map_g[arg0][arg2][0x01].field_1 == (0x0f4240 - storage_map_g[arg0][arg2][0x01].field_1) * var_h / var_h | !var_h) {
                                    require(var_h == 0x14, CustomError_5963709b());
                                    uint256 var_e = 0x40 + var_e;
                                    uint256 var_e = 0x20 + var_e;
                                    uint256 var_e = 0x20 + var_e;
                                }
                            }
                        }
                    }
                }
            }
        }
    }
    
    /// @custom:selector    0xaaf10f42
    /// @custom:signature   getImplementation() public view returns (address)
    function getImplementation() public view returns (address) {
        return store_i;
    }
    
    /// @custom:selector    0xb96aeca8
    /// @custom:signature   relayerExecutor() public view returns (bytes memory)
    function relayerExecutor() public view returns (bytes memory) {
        if (0x577d804e3d8f9169edeead4693205001d80d504447aa45a67ca5a8a79057c77f <= 0x577d804e3d8f9169edeead4693205001d80d504447aa45a67ca5a8a79057c780 && (store_l & 0x01) - (store_l >> 0x01 < 0x20)) {
            uint256 var_c = var_c + (0x20 + (0x1f + (store_l >> 0x01)) / 0x20 * 0x20);
            if ((store_l & 0x01) - (store_l >> 0x01 < 0x20)) {
                require(0 - var_d, CustomError_a8e9ef90());
                return abi.encodePacked(0x20, var_d);
            }
        }
    }
    
    /// @custom:selector    0x79e0cf2a
    /// @custom:signature   reserveNativeFee() public view returns (uint256)
    function reserveNativeFee() public view returns (uint256) {
        return getNativeReserveAndWToken;
    }
    
    /// @custom:selector    0x2801617e
    /// @custom:signature   set(address arg0) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function set(address arg0) public {
        require(true);
        require(storage_map_a[msg.sender][msg.sender].field_0, CustomError_e2517d3f());
        require(0 - arg0.code.length, CustomError_11d7b006());
        store_n = arg0 | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_n;
        emit Set(arg0);
    }
    
    /// @custom:selector    0x7fb9e6a8
    /// @custom:signature   setForwardCallCap(address arg0, uint256 arg1) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function setForwardCallCap(address arg0, uint256 arg1) public {
        require(true);
        require(storage_map_a[msg.sender][msg.sender].field_0, CustomError_e2517d3f());
        forwardCallCap[arg0] = arg1;
        emit SetForwardCallCap(arg0, arg1);
    }
    
    /// @custom:selector    0x69c3a2e3
    /// @custom:signature   setNativeReserveAndWToken(uint256 arg0, address arg1) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    function setNativeReserveAndWToken(uint256 arg0, address arg1) public {
        require(true);
        address var_a = var_e;
        require(storage_map_a[var_a][msg.sender].field_0, CustomError_e2517d3f());
        if (arg0 >= 0xffffffffffffffffffffffff) {
            require(arg0 < 0xffffffffffffffffffffffff);
        } else {
            require(arg1);
        }
        getNativeReserveAndWToken = arg0;
        store_k = arg1 | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_k;
        emit SetNativeReserveAndWToken(arg0, arg1);
    }
    
    /// @custom:selector    0x945ae4ea
    /// @custom:signature   setRouterSigner(address arg0) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function setRouterSigner(address arg0) public {
        require(true);
        require(storage_map_a[msg.sender][msg.sender].field_0, CustomError_e2517d3f());
        store_o = arg0 | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_o;
        emit SetRouterSigner(arg0);
    }
    
    /// @custom:selector    0x6332c0fb
    /// @custom:signature   swapRouterWhitelist(address arg0) public view returns (bool)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function swapRouterWhitelist(address arg0) public view returns (bool) {
        require(true);
        address var_a = var_a;
        return storage_map_p[var_a].field_0;
    }
    
    /// @custom:selector    0x188ef15a
    /// @custom:signature   toWalletWhitelist(address arg0) public view returns (bool)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function toWalletWhitelist(address arg0) public view returns (bool) {
        require(true);
        return storage_map_q[arg0].field_0;
    }
    
    /// @custom:selector    0x98fd9cea
    /// @custom:signature   transferTokenIn(address arg0, uint256 arg1) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function transferTokenIn(address arg0, uint256 arg1) public payable {
        require(true);
        address var_a = var_s;
        require(storage_map_a[var_a][msg.sender].field_0, CustomError_e2517d3f());
        if (arg0) {
            payable(address(arg0)).transfer(0);
            if (ret0.length == 0) {
                if (!success) {
                    require(success, CustomError_daa068d9());
                    emit TransferTokenIn(arg0, arg1, msg.sender);
                } else {
                    require(!var_n);
                }
            } else {
                if (!success) {
                    require(success, CustomError_daa068d9());
                } else {
                    require(!var_q, CustomError_daa068d9());
                }
                emit TransferTokenIn(arg0, arg1, msg.sender);
            }
        } else {
            require(msg.value == arg1, CustomError_dc0054b2());
            emit TransferTokenIn(arg0, arg1, msg.sender);
        }
    }
    
    /// @custom:selector    0x01ffc9a7
    /// @custom:signature   Unresolved_01ffc9a7(uint32 arg0) public pure returns (bool)
    /// @param              arg0 ["uint32", "bytes4", "int32"]
    function Unresolved_01ffc9a7(uint32 arg0) public pure returns (bool) {
        require(arg0 == (arg0 & 0xffffffff00000000000000000000000000000000000000000000000000000000));
        if (0x5a05180f00000000000000000000000000000000000000000000000000000000 == (arg0 & 0xffffffff00000000000000000000000000000000000000000000000000000000)) {
            return 0x5a05180f00000000000000000000000000000000000000000000000000000000 == (arg0 & 0xffffffff00000000000000000000000000000000000000000000000000000000);
        } else {
            if (0x7965db0b00000000000000000000000000000000000000000000000000000000 == (arg0 & 0xffffffff00000000000000000000000000000000000000000000000000000000)) {
                return 0x7965db0b00000000000000000000000000000000000000000000000000000000 == (arg0 & 0xffffffff00000000000000000000000000000000000000000000000000000000);
            } else {
                return (arg0 & 0xffffffff00000000000000000000000000000000000000000000000000000000) == 0x01ffc9a700000000000000000000000000000000000000000000000000000000;
            }
        }
    }
    
    /// @custom:selector    0x069e0a32
    /// @custom:signature   Unresolved_069e0a32(uint256 arg0, uint256 arg1, address arg2, address arg3, uint256 arg4, uint256 arg5, uint256 arg6, uint256 arg7, uint256 arg8) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg3 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    /// @param              arg5 ["uint256", "bytes32", "int256"]
    /// @param              arg6 ["uint256", "bytes32", "int256"]
    /// @param              arg7 ["uint256", "bytes32", "int256"]
    /// @param              arg8 ["uint256", "bytes32", "int256"]
    function Unresolved_069e0a32(uint256 arg0, uint256 arg1, address arg2, address arg3, uint256 arg4, uint256 arg5, uint256 arg6, uint256 arg7, uint256 arg8) public {
        require(arg0 <= 0xffffffffffffffff);
        require(arg1 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg1] <= 0xffffffffffffffff);
        require(storage_map_a[var_ai][msg.sender].field_0, CustomError_e2517d3f());
        require(block.timestamp <= msg.data[0x0100 + (0x04 + arg0)], CustomError_e44d0abb());
        require(!storage_map_r[msg.data[0x04 + arg0 + 0xe0]].field_0, CustomError_7de25ae4());
        uint256 var_a = msg.data[0x04 + arg0 + 0xe0];
        storage_map_s[msg.data[0x04 + arg0 + 0xe0]] = 0x01 | 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00 & storage_map_s[msg.data[0x04 + arg0 + 0xe0]];
        require(0x04 + arg0 + 0x20 - (0x04 + arg0) >= 0x20);
        require(msg.data[0x04 + arg0] == address(msg.data[0x04 + arg0]));
        require(0x04 + arg0 + 0x60 - (0x04 + arg0 + 0x40) >= 0x20);
        require(msg.data[0x04 + arg0 + 0x40] == address(msg.data[0x04 + arg0 + 0x40]));
        require(0x04 + arg0 + 0x80 - (0x04 + arg0 + 0x60) >= 0x20);
        require(msg.data[0x04 + arg0 + 0x60] == address(msg.data[0x04 + arg0 + 0x60]));
        require(msg.data[0x04 + arg0 + 0x80] < msg.data.length - (0x04 + arg0) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe1);
        require(msg.data[0x04 + arg0 + msg.data[0x04 + arg0 + 0x80]] <= 0xffffffffffffffff);
        require(0x20 + (0x04 + arg0 + msg.data[0x04 + arg0 + 0x80]) <= msg.data.length - msg.data[0x04 + arg0 + msg.data[0x04 + arg0 + 0x80]]);
        uint256 var_d = msg.data[0x20 + (0x04 + arg0 + msg.data[0x04 + arg0 + 0x80]):0x20 + (0x04 + arg0 + msg.data[0x04 + arg0 + 0x80]) + msg.data[0x04 + arg0 + msg.data[0x04 + arg0 + 0x80]]];
        uint256 var_c = 0x0160 + var_c;
        uint256 var_c = 0xc0 + var_c;
        uint256 var_c = var_c + 0x20;
        require(!memory[0x20], CustomError_f35cbec2());
    }
    
    /// @custom:selector    0x15958db0
    /// @custom:signature   Unresolved_15958db0(address arg0, uint256 arg1, uint256 arg2) public view returns (bytes memory)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    function Unresolved_15958db0(address arg0, uint256 arg1, uint256 arg2) public view returns (bytes memory) {
        require(true);
        require(arg2 < 0x07);
        if (storage_map_g[arg0][arg1][arg2].field_0 < 0x07) {
            return abi.encodePacked(storage_map_g[arg0][arg1][arg2].field_0, address(storage_map_g[arg0][arg1][arg2] / 0x0100), storage_map_g[arg0][arg1][arg2].field_1, storage_map_g[arg0][arg1][arg2].field_2.field_0.field_0, uint32(storage_map_g[arg0][arg1][arg2].field_2 / 0x010000000000000000000000000000000000000000));
        }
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
                address var_l = address(var_n);
                if (!storage_map_a[var_l][address(var_n)].field_0) {
                    return 0;
                } else {
                    return 0x1626ba7e00000000000000000000000000000000000000000000000000000000;
                }
            } else {
                if (!storage_map_a[0][0].field_0) {
                    return 0;
                } else {
                    return 0x1626ba7e00000000000000000000000000000000000000000000000000000000;
                }
            }
        }
    }
    
    /// @custom:selector    0x1eb6dcbc
    /// @custom:signature   Unresolved_1eb6dcbc(uint256 arg0, address arg1) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_1eb6dcbc(uint256 arg0, address arg1) public {
        require(arg0 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg0] <= 0xffffffffffffffff);
        require(storage_map_a[var_l][msg.sender].field_0, CustomError_e2517d3f());
        require((0xffffffffffffffffffffffffffffffffffffffff000000000000000000000000 & (msg.data[0x04 + arg0 + 0x20] & 0xffffffffffffffffffffffffffffffffffffffff000000000000000000000000)) != 0, CustomError_30342f48());
        if (0x577d804e3d8f9169edeead4693205001d80d504447aa45a67ca5a8a79057c77f <= 0x577d804e3d8f9169edeead4693205001d80d504447aa45a67ca5a8a79057c780) {
            uint256 var_e = 0x20 + (0x20 + var_e);
            if (msg.data[0x04 + arg0] <= 0xffffffffffffffff && (store_u & 0x01) - (store_u >> 0x01 < 0x20)) {
                if (msg.data[0x04 + arg0] > 0x1f == 0x01) {
                    if ((msg.data[0x04 + arg0] & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < msg.data[0x04 + arg0]) {
                        store_u[0] = msg.data[0x04 + arg0 + 0x20] & ~(type(uint256).max >> (msg.data[0x04 + arg0] << 0x03 & 0xf8));
                    }
                    store_u = (msg.data[0x04 + arg0] << 0x01) + 0x01;
                } else {
                    if (!msg.data[0x04 + arg0]) {
                        store_u = msg.data[0x04 + arg0] << 0x01 | ~(type(uint256).max >> (msg.data[0x04 + arg0] << 0x03)) & 0;
                    } else {
                        store_u = msg.data[0x04 + arg0] << 0x01 | ~(type(uint256).max >> (msg.data[0x04 + arg0] << 0x03)) & msg.data[0x04 + arg0 + 0x20];
                    }
                }
                emit SetRelayerExecutor(0x20, msg.data[0x04 + arg0]);
            }
        }
    }
    
    /// @custom:selector    0x2171dcc9
    /// @custom:signature   Unresolved_2171dcc9(address arg0, uint256 arg1) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_2171dcc9(address arg0, uint256 arg1) public {
        require(true);
        require(storage_map_a[msg.sender][msg.sender].field_0, CustomError_e2517d3f());
        require(arg0, CustomError_538ba4f9());
        uint256 var_a = var_a;
        storage_map_p[var_a] = arg1 | 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00 & storage_map_p[var_a];
        emit SetSwapRouter(arg0, arg1);
    }
    
    /// @custom:selector    0x2344e655
    /// @custom:signature   Unresolved_2344e655(uint256 arg0, address arg1, uint256 arg2, uint256 arg3, uint256 arg4, uint256 arg5) public pure
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    /// @param              arg5 ["uint256", "bytes32", "int256"]
    function Unresolved_2344e655(uint256 arg0, address arg1, uint256 arg2, uint256 arg3, uint256 arg4, uint256 arg5) public pure {
        require(true);
        require(arg4 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg4] <= 0xffffffffffffffff);
        require(arg5 <= 0xffffffffffffffff);
    }
    
    /// @custom:selector    0x248a9ca3
    /// @custom:signature   Unresolved_248a9ca3(uint256 arg0) public view returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_248a9ca3(uint256 arg0) public view returns (uint256) {
        return storage_map_a[arg0].field_1;
    }
    
    /// @custom:selector    0x2f2ff15d
    /// @custom:signature   Unresolved_2f2ff15d(uint256 arg0, address arg1) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_2f2ff15d(uint256 arg0, address arg1) public {
        require(true);
        require(storage_map_a[storage_map_a[arg0].field_1][msg.sender].field_0, CustomError_e2517d3f());
        if (storage_map_a[arg0][arg1].field_0) {
            if (0 && !storage_map_v[arg0].field_1[arg1]) {
                storage_map_v[arg0].field_1[arg1] += 0x01;
                storage_map_v[arg0].field_1[arg1][storage_map_v[arg0].field_1[arg1]] = arg1;
                storage_map_v[arg0].field_1[arg1].field_1[arg1] = storage_map_v[arg0].field_1[arg1].field_1[arg1];
            }
        } else {
            storage_map_a[arg0][arg1] = 0x01 | 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00 & storage_map_a[arg0][arg1];
            emit Event_2f878811(arg0, arg1, var_d);
            if (0x01 && !storage_map_v[arg0].field_1[arg1]) {
                storage_map_v[arg0].field_1[arg1] += 0x01;
                storage_map_v[arg0].field_1[arg1][storage_map_v[arg0].field_1[arg1]] = arg1;
                storage_map_v[arg0].field_1[arg1].field_1[arg1] = storage_map_v[arg0].field_1[arg1].field_1[arg1];
            }
        }
    }
    
    /// @custom:selector    0x36568abe
    /// @custom:signature   Unresolved_36568abe(uint256 arg0, address arg1) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_36568abe(uint256 arg0, address arg1) public {
        require(true);
        require(msg.sender == arg1, CustomError_6697b232());
        if (storage_map_a[arg0][arg1].field_0) {
            storage_map_a[arg0][arg1] = 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00 & storage_map_a[arg0][arg1];
            emit Event_f6391f5c(arg0, arg1, msg.sender);
            if (0x01 && (storage_map_v[arg0].field_1[arg1] && (storage_map_v[arg0].field_1[arg1] - 0x01 <= storage_map_v[arg0].field_1[arg1] && (storage_map_v[arg0].field_1[arg1] - 0x01 <= storage_map_v[arg0].field_1[arg1] && (storage_map_v[arg0].field_1[arg1] - 0x01 < storage_map_v[arg0].field_1[arg1] && storage_map_v[arg0].field_1[arg1] - 0x01 < storage_map_v[arg0].field_1[arg1]))))) {
                storage_map_v[arg0].field_1[arg1][storage_map_v[arg0].field_1[arg1] - 0x01] = storage_map_v[arg0].field_1[arg1][storage_map_v[arg0].field_1[arg1] - 0x01];
                storage_map_v[arg0].field_1[arg1].field_1[storage_map_v[arg0].field_1[arg1][storage_map_v[arg0].field_1[arg1] - 0x01]] = storage_map_v[arg0].field_1[arg1].field_1[storage_map_v[arg0].field_1[arg1][storage_map_v[arg0].field_1[arg1] - 0x01]];
                if (storage_map_v[arg0].field_1[arg1].field_1[storage_map_v[arg0].field_1[arg1][storage_map_v[arg0].field_1[arg1] - 0x01]]) {
                    storage_map_v[arg0].field_1[arg1].field_1[storage_map_v[arg0].field_1[arg1][storage_map_v[arg0].field_1[arg1] - 0x01]][storage_map_v[arg0].field_1[arg1].field_1[storage_map_v[arg0].field_1[arg1][storage_map_v[arg0].field_1[arg1] - 0x01]] - 0x01] = 0;
                    storage_map_v[arg0].field_1[arg1].field_1[storage_map_v[arg0].field_1[arg1][storage_map_v[arg0].field_1[arg1] - 0x01]] -= 0x01;
                    storage_map_v[arg0].field_1[arg1].field_1[storage_map_v[arg0].field_1[arg1][storage_map_v[arg0].field_1[arg1] - 0x01]].field_1[arg1] = 0;
                }
            }
        }
    }
    
    /// @custom:selector    0x4f1ef286
    /// @custom:signature   Unresolved_4f1ef286(address arg0, uint256 arg1) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_4f1ef286(address arg0, uint256 arg1) public {
        require(true);
        require(arg1 <= 0xffffffffffffffff);
        if (msg.data[0x04 + arg1] <= 0xffffffffffffffff && !(var_a + (0x3f + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & msg.data[0x04 + arg1] + 0x1f) & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < var_a | var_a + (0x3f + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & msg.data[0x04 + arg1] + 0x1f) & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) > 0xffffffffffffffff)) {
            uint256 var_a = var_a + (0x3f + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & msg.data[0x04 + arg1] + 0x1f) & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
            require(0xcd509c9b7a3e5218499a92ff192d1a87d0bbd646 == address(this), CustomError_e07c8dba());
            require(0xcd509c9b7a3e5218499a92ff192d1a87d0bbd646 != address(this), CustomError_e07c8dba());
            require(storage_map_a[0x189ab7a9244df0848122154315af71fe140f3db0fe014031783b0946b8c9d2e3][msg.sender].field_0, "only upgrade role");
            (bool success, bytes memory ret0) = address(arg0).proxiableUUID(); // staticcall
            if (!success) {
                require(success, CustomError_4c9c8ce3());
                uint256 var_e = var_e;
                require(var_a == var_e, CustomError_aa1d49a4());
                require(0 - address(0x1113).code.length, CustomError_4c9c8ce3());
                store_w = 0x1113 | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_w;
                emit Event_bc7cd75a(0x1113);
                if (var_g) {
                    (bool success, bytes memory ret0) = address(0x1113).Unresolved_(memory[var_a:var_a + (var_g + var_a - var_a)]); // delegatecall
                    if (ret0.length == 0) {
                        if (success) {
                            if (var_h) {
                                require(var_h, CustomError_9996b315());
                            } else {
                                require(address(0x1113).code.length, CustomError_9996b315());
                            }
                        } else {
                            require(var_h, CustomError_d6bda275());
                        }
                    } else {
                        uint256 var_a = var_a + (ret0.length + 0x3f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
                        if (success) {
                            require(address(0x1113).code.length, CustomError_9996b315());
                        } else {
                            require(var_l, CustomError_d6bda275());
                        }
                    }
                }
            } else {
                uint256 var_a = var_a + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & ret0.length + 0x1f);
                require(var_a + ret0.length - var_a >= 0x20);
                uint256 var_e = var_e;
                require(var_l == var_e, CustomError_aa1d49a4());
                require(0 - arg0.code.length, CustomError_4c9c8ce3());
                store_w = arg0 | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_w;
                emit Event_bc7cd75a(arg0);
                if (var_l) {
                    (bool success, bytes memory ret0) = address(arg0).Unresolved_(memory[var_a:var_a + (var_l + var_a - var_a)]); // delegatecall
                    if (ret0.length == 0) {
                        if (success) {
                            if (var_h) {
                                require(var_h, CustomError_9996b315());
                            } else {
                                require(arg0.code.length, CustomError_9996b315());
                            }
                        } else {
                            require(var_h, CustomError_d6bda275());
                        }
                    } else {
                        uint256 var_a = var_a + (ret0.length + 0x3f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
                        if (success) {
                            require(arg0.code.length, CustomError_9996b315());
                        } else {
                            require(var_l, CustomError_d6bda275());
                        }
                    }
                }
                revert CustomError_4c9c8ce3();
            }
        }
    }
    
    /// @custom:selector    0x866ae691
    /// @custom:signature   Unresolved_866ae691(uint256 arg0, uint256 arg1) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_866ae691(uint256 arg0, uint256 arg1) public {
        require(arg1 <= 0xffffffffffffffff);
        if (msg.data[0x04 + arg1] <= 0xffffffffffffffff && !(var_a + (0x3f + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & msg.data[0x04 + arg1] + 0x1f) & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < var_a | var_a + (0x3f + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & msg.data[0x04 + arg1] + 0x1f) & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) > 0xffffffffffffffff)) {
            require(storage_map_a[msg.sender][msg.sender].field_0, CustomError_e2517d3f());
            if (var_g <= 0xffffffffffffffff && ((storage_map_f[arg0] & 0x01) - (storage_map_f[arg0] >> 0x01 < 0x20) && var_g > 0x1f == 0x01)) {
                storage_map_f[arg0][0] = ~(type(uint256).max >> (0xf8 & var_g << 0x03)) & var_h;
                storage_map_f[arg0] = (var_g << 0x01) + 0x01;
                emit SetChainBalancer(arg0, 0x40, var_g);
            }
        }
    }
    
    /// @custom:selector    0x8ea8cfb7
    /// @custom:signature   Unresolved_8ea8cfb7(address arg0, uint256 arg1) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_8ea8cfb7(address arg0, uint256 arg1) public {
        require(true);
        require(storage_map_a[msg.sender][msg.sender].field_0, CustomError_e2517d3f());
        storage_map_q[arg0] = arg1 | 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00 & storage_map_q[arg0];
        emit UpdateToWalletWhitelist(arg0, arg1);
    }
    
    /// @custom:selector    0x9010d07c
    /// @custom:signature   Unresolved_9010d07c(uint256 arg0, uint256 arg1) public view returns (address)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_9010d07c(uint256 arg0, uint256 arg1) public view returns (address) {
        if (arg1 < storage_map_v[arg0]) {
            return storage_map_v[arg0][arg1].field_0;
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
    
    /// @custom:selector    0x929413f0
    /// @custom:signature   Unresolved_929413f0(address arg0) public pure
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_929413f0(address arg0) public pure {
        require(true);
    }
    
    /// @custom:selector    0x984db22e
    /// @custom:signature   Unresolved_984db22e(address arg0, uint256 arg1, uint256 arg2) public view
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    function Unresolved_984db22e(address arg0, uint256 arg1, uint256 arg2) public view {
        require(true);
        require(msg.data.length - 0x04 + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc0 >= 0xa0);
        require(storage_map_a[msg.sender][msg.sender].field_0, CustomError_e2517d3f());
        require(0x20 >= 0x20);
        require(arg2 < 0x07);
    }
    
    /// @custom:selector    0xa3246ad3
    /// @custom:signature   Unresolved_a3246ad3(uint256 arg0) public view returns (bytes memory)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_a3246ad3(uint256 arg0) public view returns (bytes memory) {
        return abi.encodePacked(0x20, var_g);
    }
    
    /// @custom:selector    0xc4d66de8
    /// @custom:signature   Unresolved_c4d66de8(address arg0) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_c4d66de8(address arg0) public {
        require(true);
        if (store_x) {
            if (0x01 != store_x) {
                require(!store_x, CustomError_f92ee8a9());
                store_y = 0x01 | 0xffffffffffffffffffffffffffffffffffffffffffffffff0000000000000000 & store_y;
                revert CustomError_538ba4f9();
            } else {
                require(store_x, CustomError_f92ee8a9());
                require(!address(this).code.length, CustomError_f92ee8a9());
                store_y = 0x01 | 0xffffffffffffffffffffffffffffffffffffffffffffffff0000000000000000 & store_y;
                require(arg0, CustomError_538ba4f9());
                if (!storage_map_a[arg0][arg0].field_0) {
                    storage_map_a[arg0][arg0] = 0x01 | 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00 & storage_map_a[arg0][arg0];
                    emit Event_2f878811(arg0, arg0, msg.sender);
                }
            }
        }
    }
    
    /// @custom:selector    0xca15c873
    /// @custom:signature   Unresolved_ca15c873(uint256 arg0) public view returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_ca15c873(uint256 arg0) public view returns (uint256) {
        return storage_map_v[arg0];
    }
    
    /// @custom:selector    0xd547741f
    /// @custom:signature   Unresolved_d547741f(uint256 arg0, address arg1) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_d547741f(uint256 arg0, address arg1) public {
        require(true);
        require(storage_map_a[storage_map_a[arg0].field_1][msg.sender].field_0, CustomError_e2517d3f());
        if (storage_map_a[arg0][arg1].field_0) {
            storage_map_a[arg0][arg1] = 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00 & storage_map_a[arg0][arg1];
            emit Event_f6391f5c(arg0, arg1, msg.sender);
            if (0x01 && (storage_map_v[arg0].field_1[arg1] && (storage_map_v[arg0].field_1[arg1] - 0x01 <= storage_map_v[arg0].field_1[arg1] && (storage_map_v[arg0].field_1[arg1] - 0x01 <= storage_map_v[arg0].field_1[arg1] && (storage_map_v[arg0].field_1[arg1] - 0x01 < storage_map_v[arg0].field_1[arg1] && storage_map_v[arg0].field_1[arg1] - 0x01 < storage_map_v[arg0].field_1[arg1]))))) {
                storage_map_v[arg0].field_1[arg1][storage_map_v[arg0].field_1[arg1] - 0x01] = storage_map_v[arg0].field_1[arg1][storage_map_v[arg0].field_1[arg1] - 0x01];
                storage_map_v[arg0].field_1[arg1].field_1[storage_map_v[arg0].field_1[arg1][storage_map_v[arg0].field_1[arg1] - 0x01]] = storage_map_v[arg0].field_1[arg1].field_1[storage_map_v[arg0].field_1[arg1][storage_map_v[arg0].field_1[arg1] - 0x01]];
                if (storage_map_v[arg0].field_1[arg1].field_1[storage_map_v[arg0].field_1[arg1][storage_map_v[arg0].field_1[arg1] - 0x01]]) {
                    storage_map_v[arg0].field_1[arg1].field_1[storage_map_v[arg0].field_1[arg1][storage_map_v[arg0].field_1[arg1] - 0x01]][storage_map_v[arg0].field_1[arg1].field_1[storage_map_v[arg0].field_1[arg1][storage_map_v[arg0].field_1[arg1] - 0x01]] - 0x01] = 0;
                    storage_map_v[arg0].field_1[arg1].field_1[storage_map_v[arg0].field_1[arg1][storage_map_v[arg0].field_1[arg1] - 0x01]] -= 0x01;
                    storage_map_v[arg0].field_1[arg1].field_1[storage_map_v[arg0].field_1[arg1][storage_map_v[arg0].field_1[arg1] - 0x01]].field_1[arg1] = 0;
                }
            }
        }
    }
    
    /// @custom:selector    0xd9caed12
    /// @custom:signature   Unresolved_d9caed12(address arg0) public pure
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_d9caed12(address arg0) public pure {
        require(true);
    }
    
    /// @custom:selector    0xf4e0d968
    /// @custom:signature   Unresolved_f4e0d968(address arg0, uint256 arg1, uint256 arg2, uint256 arg3) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    function Unresolved_f4e0d968(address arg0, uint256 arg1, uint256 arg2, uint256 arg3) public {
        require(true);
        require(arg3 < 0x07);
        address var_a = var_d;
        require(storage_map_a[var_a][msg.sender].field_0, CustomError_e2517d3f());
        (bool success, bytes memory ret0) = address(store_k).Unresolved_70a08231(address(this)); // staticcall
        require(success);
        uint256 var_e = var_e + (ret0.length + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
        require(var_e + ret0.length - var_e >= 0x20);
        (bool success, bytes memory ret0) = address(arg0).Unresolved_70a08231(address(this)); // staticcall
        require(success);
        uint256 var_e = var_e + (ret0.length + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
        require(var_e + ret0.length - var_e >= 0x20);
        if (var_h >= arg1) {
            require(arg0, CustomError_0c018fb7());
        } else {
            require(arg0, CustomError_0c018fb7());
            if ((storage_map_f[arg2] & 0x01) - (storage_map_f[arg2] >> 0x01 < 0x20) && (storage_map_f[arg2] & 0x01) - (storage_map_f[arg2] >> 0x01 < 0x20)) {
                require(0 - var_h, CustomError_9ea0aff5());
                if (arg3 <= 0x06 && arg3 <= 0x06) {
                    require(address(storage_map_g[arg0][arg2][arg3] / 0x0100), CustomError_ff6de6fd());
                    if (storage_map_g[arg0][arg2][arg3].field_0 <= 0x06) {
                        if (storage_map_g[arg0][arg2][arg3].field_0 - 0x01) {
                            if (storage_map_g[arg0][arg2][arg3].field_0 <= 0x06 && storage_map_g[arg0][arg2][arg3].field_0 <= 0x06) {
                                if (storage_map_g[arg0][arg2][arg3].field_0 - 0x03) {
                                    if (storage_map_g[arg0][arg2][arg3].field_0 <= 0x06) {
                                        if (storage_map_g[arg0][arg2][arg3].field_0 - 0x04) {
                                            if (storage_map_g[arg0][arg2][arg3].field_0 <= 0x06) {
                                                require(storage_map_g[arg0][arg2][arg3].field_0 - 0x05, CustomError_5963709b());
                                                if (storage_map_g[arg0][arg2][arg3].field_0 <= 0x06) {
                                                    require(storage_map_g[arg0][arg2][arg3].field_0 - 0x06, CustomError_5963709b());
                                                }
                                            }
                                        } else {
                                            require(0x14 == var_h, CustomError_5963709b());
                                        }
                                    }
                                } else {
                                    require(storage_map_g[arg0][arg2][arg3].field_1 < 0x0f4240, CustomError_04a65233());
                                    if (0x0f4240 - storage_map_g[arg0][arg2][arg3].field_1 <= 0x0f4240) {
                                        (bool success, bytes memory ret0) = address(arg0).Unresolved_313ce567(var_l); // staticcall
                                        require(success);
                                        uint256 var_e = var_e + (ret0.length + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
                                        require(var_e + ret0.length - var_e >= 0x20);
                                        require(var_h == uint8(var_h));
                                    }
                                }
                            }
                        } else {
                            require(storage_map_g[arg0][arg2][arg3].field_1 < 0x0f4240, CustomError_04a65233());
                            if (0x0f4240 - storage_map_g[arg0][arg2][arg3].field_1 <= 0x0f4240 && 0x0f4240 - storage_map_g[arg0][arg2][arg3].field_1 == (0x0f4240 - storage_map_g[arg0][arg2][arg3].field_1) * var_h / var_h | !var_h) {
                                require(var_h == 0x14, CustomError_5963709b());
                                uint256 var_e = 0x40 + var_e;
                                uint256 var_e = 0x20 + var_e;
                                uint256 var_e = 0x20 + var_e;
                            }
                        }
                    }
                }
            }
        }
    }
}
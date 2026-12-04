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
    uint256 public constant MINIMUM_LIQUIDITY = 1000;
    uint256 public constant PERMIT_TYPEHASH = 49955707469362902507454157297736832118868343942642399513960811609542965143241;
    string public constant unresolved_06fdde03 = "Toonswap LPs";
    uint256 public constant unresolved_313ce567 = 18;
    string public constant unresolved_95d89b41 = "Toon-LP";
    
    bytes32 store_h; // storage slot: 0x00
    bytes32 store_m; // storage slot: 0x03
    address public unresolved_c45a0155; // storage slot: 0x05
    address public unresolved_0dfe1681; // storage slot: 0x06
    bytes32 store_n; // storage slot: 0x06
    address public token1; // storage slot: 0x07
    bytes32 store_o; // storage slot: 0x07
    uint112 store_e; // storage slot: 0x08
    uint112 store_f; // storage slot: 0x08
    bytes32 store_i; // storage slot: 0x09
    bytes32 store_j; // storage slot: 0x0a
    bytes32 store_g; // storage slot: 0x0b
    uint256 store_a; // storage slot: 0x0c
    
    mapping(address => uint256) public unresolved_70a08231; // storage slot: 0x01
    mapping(address => mapping(address => uint256)) public unresolved_dd62ed3e; // storage slot: 0x02
    mapping(address => uint256) public unresolved_7ecebe00; // storage slot: 0x04
    
    event Event_40c931af();
    event Event_8c5be1e5();
    event Event_dc012a8e();
    event Sync(uint112, uint112);
    event Transfer(address, address, uint256);
    
    /// @custom:selector    0x89afcb44
    /// @custom:signature   burn(address arg0) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function burn(address arg0) public payable {
        require(0x01 == store_a, "Toonswap: LOCKED");
        store_a = 0;
        require(unresolved_0dfe1681.code.length);
        (bool success, bytes memory ret0) = address(unresolved_0dfe1681).Unresolved_70a08231(address(this)); // staticcall
        require(success);
        require(ret0.length >= 0x20);
        require(token1.code.length);
        (bool success, bytes memory ret0) = address(token1).Unresolved_70a08231(address(this)); // staticcall
        require(success);
        require(ret0.length >= 0x20);
        require(unresolved_c45a0155.code.length);
        (bool success, bytes memory ret0) = address(unresolved_c45a0155).feeTo(); // staticcall
        require(success);
        require(ret0.length >= 0x20);
        if (address(var_f) && store_e) {
            require(uint112(store_f / 0x010000000000000000000000000000) * store_e / store_e == uint112(store_f / 0x010000000000000000000000000000), "SafeMath: multiplication overflow");
            if (uint112(store_f / 0x010000000000000000000000000000) * store_e / 0x02 + 0x01 < uint112(store_f / 0x010000000000000000000000000000) * store_e && (uint112(store_f / 0x010000000000000000000000000000) * store_e / 0x02 + 0x01 && store_g > 0x03 && (store_g / 0x02 + 0x01 < store_g && (store_g / 0x02 + 0x01 && (store_g / (store_g / 0x02 + 0x01) + (store_g / 0x02 + 0x01)) / 0x02 >= store_g / 0x02 + 0x01)))) {
                uint256 var_e = 0x40 + var_e;
                if (store_g / 0x02 + 0x01 <= uint112(store_f / 0x010000000000000000000000000000) * store_e / 0x02 + 0x01) {
                    if (store_h) {
                        require((uint112(store_f / 0x010000000000000000000000000000) * store_e / 0x02 + 0x01 - (store_g / 0x02 + 0x01)) * store_h / store_h == uint112(store_f / 0x010000000000000000000000000000) * store_e / 0x02 + 0x01 - (store_g / 0x02 + 0x01), "SafeMath: multiplication overflow");
                        if (uint112(store_f / 0x010000000000000000000000000000) * store_e / 0x02 + 0x01) {
                            require(!(uint112(store_f / 0x010000000000000000000000000000) * store_e / 0x02 + 0x01), "SafeMath: multiplication overflow");
                        } else {
                            require(store_g / 0x02 + 0x01 >= 0, "SafeMath: addition overflow");
                            require(!(store_g / 0x02 + 0x01), "SafeMath: addition overflow");
                        }
                    }
                } else {
                    require(0 < var_f, "\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0");
                }
            }
        }
    }
    
    /// @custom:selector    0x7464fc3d
    /// @custom:signature   kLast() public view returns (uint256)
    function kLast() public view returns (uint256) {
        return store_g;
    }
    
    /// @custom:selector    0x5909c0d5
    /// @custom:signature   price0CumulativeLast() public view returns (uint256)
    function price0CumulativeLast() public view returns (uint256) {
        return store_i;
    }
    
    /// @custom:selector    0x5a3d5493
    /// @custom:signature   price1CumulativeLast() public view returns (uint256)
    function price1CumulativeLast() public view returns (uint256) {
        return store_j;
    }
    
    /// @custom:selector    0xbc25cf77
    /// @custom:signature   skim(address arg0) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function skim(address arg0) public payable {
        require(0x01 == store_a, "Toonswap: LOCKED");
        store_a = 0;
        require(unresolved_0dfe1681.code.length);
        (bool success, bytes memory ret0) = address(unresolved_0dfe1681).Unresolved_70a08231(address(this)); // staticcall
        require(success);
        require(ret0.length >= 0x20);
        if (store_e <= var_e) {
            uint256 var_c = 0x40 + var_c;
            (bool success, bytes memory ret0) = address(unresolved_0dfe1681).Unresolved_00000000{ value: 0 }(var_n); // call
            if (ret0.length == 0) {
                if (!success) {
                    require(success, "Toonswap: TRANSFER_FAILED");
                    require(token1.code.length);
                } else {
                    if (var_q) {
                        require(var_q >= 0x20);
                    }
                }
            } else {
                uint256 var_c = var_c + (ret0.length + 0x3f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
                require(!success, "Toonswap: TRANSFER_FAILED");
                require(success, "Toonswap: TRANSFER_FAILED");
                require(token1.code.length);
            }
        } else {
            require(0 < var_e, "\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0");
        }
    }
    
    /// @custom:selector    0xfff6cae9
    /// @custom:signature   sync() public payable
    function sync() public payable {
        require(0x01 == store_a, "Toonswap: LOCKED");
        store_a = 0;
        require(unresolved_0dfe1681.code.length);
        (bool success, bytes memory ret0) = address(unresolved_0dfe1681).Unresolved_70a08231(address(this)); // staticcall
        require(success);
        require(ret0.length >= 0x20);
        require(token1.code.length);
        (bool success, bytes memory ret0) = address(token1).Unresolved_70a08231(address(this)); // staticcall
        require(success);
        require(ret0.length >= 0x20);
        require(var_d <= 0xffffffffffffffffffffffffffff, "Toonswap: OVERFLOW");
        if (!uint32(uint32(block.timestamp) - uint32(store_f / 0x0100000000000000000000000000000000000000000000000000000000))) {
            if (!uint32(uint32(block.timestamp) - uint32(store_f / 0x0100000000000000000000000000000000000000000000000000000000))) {
                if (!uint32(uint32(block.timestamp) - uint32(store_f / 0x0100000000000000000000000000000000000000000000000000000000))) {
                    store_f = uint32(block.timestamp) * 0x0100000000000000000000000000000000000000000000000000000000 | uint224(0x010000000000000000000000000000 * uint112(var_d) | 0xffffffff0000000000000000000000000000ffffffffffffffffffffffffffff & (uint112(var_d) | 0xffffffffffffffffffffffffffffffffffff0000000000000000000000000000 & store_f));
                    emit Sync(uint112(uint32(block.timestamp) * 0x0100000000000000000000000000000000000000000000000000000000 | uint224(0x010000000000000000000000000000 * uint112(var_d) | 0xffffffff0000000000000000000000000000ffffffffffffffffffffffffffff & (uint112(var_d) | 0xffffffffffffffffffffffffffffffffffff0000000000000000000000000000 & store_f))), uint112((uint32(block.timestamp) * 0x0100000000000000000000000000000000000000000000000000000000 | uint224(0x010000000000000000000000000000 * uint112(var_d) | 0xffffffff0000000000000000000000000000ffffffffffffffffffffffffffff & (uint112(var_d) | 0xffffffffffffffffffffffffffffffffffff0000000000000000000000000000 & store_f))) / 0x010000000000000000000000000000));
                    store_a = 0x01;
                }
            } else {
                store_f = uint32(block.timestamp) * 0x0100000000000000000000000000000000000000000000000000000000 | uint224(0x010000000000000000000000000000 * uint112(var_d) | 0xffffffff0000000000000000000000000000ffffffffffffffffffffffffffff & (uint112(var_d) | 0xffffffffffffffffffffffffffffffffffff0000000000000000000000000000 & store_f));
                emit Sync(uint112(uint32(block.timestamp) * 0x0100000000000000000000000000000000000000000000000000000000 | uint224(0x010000000000000000000000000000 * uint112(var_d) | 0xffffffff0000000000000000000000000000ffffffffffffffffffffffffffff & (uint112(var_d) | 0xffffffffffffffffffffffffffffffffffff0000000000000000000000000000 & store_f))), uint112((uint32(block.timestamp) * 0x0100000000000000000000000000000000000000000000000000000000 | uint224(0x010000000000000000000000000000 * uint112(var_d) | 0xffffffff0000000000000000000000000000ffffffffffffffffffffffffffff & (uint112(var_d) | 0xffffffffffffffffffffffffffffffffffff0000000000000000000000000000 & store_f))) / 0x010000000000000000000000000000));
                store_a = 0x01;
            }
        }
    }
    
    /// @custom:selector    0x022c0d9f
    /// @custom:signature   Unresolved_022c0d9f(uint256 arg0, uint256 arg1, address arg2, uint256 arg3) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    function Unresolved_022c0d9f(uint256 arg0, uint256 arg1, address arg2, uint256 arg3) public payable {
        require(arg3 <= 0x0100000000);
        require(0x04 + arg3 + 0x20 <= 0x04 + (msg.data.length - 0x04));
        require(!(msg.data[0x04 + arg3] > 0x0100000000 | 0x20 + (0x04 + arg3) + msg.data[0x04 + arg3] > 0x04 + (msg.data.length - 0x04)));
        require(0x01 == store_a, "Toonswap: LOCKED");
        store_a = 0;
        require(arg0, "Toonswap: INSUFFICIENT_OUTPUT_AMOUNT");
        require(arg1 < uint112(store_f / 0x010000000000000000000000000000), "Toonswap: INSUFFICIENT_LIQUIDITY");
        require(arg2 != token1, "Toonswap: INVALID_TO");
        uint256 var_a = 0x40 + var_a;
        uint256 var_a = var_a + 0x64;
        (bool success, bytes memory ret0) = address(unresolved_0dfe1681).Unresolved_00000000{ value: 0 }(var_k); // call
        require(success, "Toonswap: TRANSFER_FAILED");
        require(arg2.code.length);
        (bool success, bytes memory ret0) = address(arg2).Unresolved_51c754cb{ value: 0 }(msg.sender); // call
        require(success);
        require(unresolved_0dfe1681.code.length);
        (bool success, bytes memory ret0) = address(unresolved_0dfe1681).Unresolved_70a08231(address(this)); // staticcall
        require(success);
        require(ret0.length >= 0x20);
        require(token1.code.length);
        (bool success, bytes memory ret0) = address(token1).Unresolved_70a08231(address(this)); // staticcall
        require(success);
        require(ret0.length >= 0x20);
        if (var_j > uint112(store_f / 0x010000000000000000000000000000) - arg1) {
            require(0 > 0, "Toonswap: INSUFFICIENT_INPUT_AMOUNT");
            require(0 > 0, "Toonswap: INSUFFICIENT_INPUT_AMOUNT");
            require(unresolved_c45a0155.code.length);
            (bool success, bytes memory ret0) = address(unresolved_c45a0155).dibs(); // staticcall
            require(success);
            require(ret0.length >= 0x20);
            require(unresolved_c45a0155.code.length);
            (bool success, bytes memory ret0) = address(unresolved_c45a0155).REFERRAL_FEE(); // staticcall
            require(success);
            require(ret0.length >= 0x20);
        } else {
            require(0 > 0, "Toonswap: INSUFFICIENT_INPUT_AMOUNT");
            require(unresolved_c45a0155.code.length);
            (bool success, bytes memory ret0) = address(unresolved_c45a0155).dibs(); // staticcall
            require(success);
            require(ret0.length >= 0x20);
            require(unresolved_c45a0155.code.length);
            (bool success, bytes memory ret0) = address(unresolved_c45a0155).REFERRAL_FEE(); // staticcall
            require(success);
            require(ret0.length >= 0x20);
            uint256 var_a = 0x40 + var_a;
            (bool success, bytes memory ret0) = address(unresolved_0dfe1681).Unresolved_00000000{ value: 0 }(var_v); // call
            require(success, "Toonswap: TRANSFER_FAILED");
            emit Event_dc012a8e(msg.sender, var_j * 0 / 0x2710);
            require(unresolved_c45a0155.code.length);
            (bool success, bytes memory ret0) = address(unresolved_c45a0155).Unresolved_61d027b3(var_v); // staticcall
            require(success);
            require(ret0.length >= 0x20);
            require(unresolved_c45a0155.code.length);
            (bool success, bytes memory ret0) = address(unresolved_c45a0155).TREASURY_FEE(); // staticcall
            require(success);
            require(ret0.length >= 0x20);
            uint256 var_a = 0x40 + var_a;
            (bool success, bytes memory ret0) = address(unresolved_0dfe1681).Unresolved_00000000{ value: 0 }(var_ac); // call
            if (ret0.length == 0) {
                if (!success) {
                    require(success, "Toonswap: TRANSFER_FAILED");
                    emit Event_40c931af(msg.sender, var_j * 0 / 0x2710);
                    if (0) {
                        require(unresolved_c45a0155.code.length);
                        (bool success, bytes memory ret0) = address(unresolved_c45a0155).dibs(); // staticcall
                        require(success);
                        require(ret0.length >= 0x20);
                        require(unresolved_c45a0155.code.length);
                        (bool success, bytes memory ret0) = address(unresolved_c45a0155).REFERRAL_FEE(); // staticcall
                        require(success);
                        require(ret0.length >= 0x20);
                    }
                } else {
                    if (var_af) {
                        require(var_af >= 0x20);
                    }
                }
            } else {
                uint256 var_a = var_a + (ret0.length + 0x3f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
                revert("Toonswap: TRANSFER_FAILED");
            }
        }
    }
    
    /// @custom:selector    0x0902f1ac
    /// @custom:signature   Unresolved_0902f1ac() public view returns (bytes memory)
    function Unresolved_0902f1ac() public view returns (bytes memory) {
        return abi.encodePacked(store_f, uint112(store_f / 0x010000000000000000000000000000), uint32(store_f / 0x0100000000000000000000000000000000000000000000000000000000));
    }
    
    /// @custom:selector    0x095ea7b3
    /// @custom:signature   Unresolved_095ea7b3(address arg0, uint256 arg1) public payable returns (bool)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_095ea7b3(address arg0, uint256 arg1) public payable returns (bool) {
        unresolved_dd62ed3e[msg.sender][arg0] = arg1;
        emit Event_8c5be1e5(msg.sender, arg0, arg1);
        return true;
    }
    
    /// @custom:selector    0x18160ddd
    /// @custom:signature   Unresolved_18160ddd() public view returns (uint256)
    function Unresolved_18160ddd() public view returns (uint256) {
        return store_h;
    }
    
    /// @custom:selector    0x23b872dd
    /// @custom:signature   Unresolved_23b872dd(address arg0, address arg1, uint256 arg2) public payable returns (bool)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    function Unresolved_23b872dd(address arg0, address arg1, uint256 arg2) public payable returns (bool) {
        uint256 var_c = 0x40 + var_c;
        if (arg2 <= unresolved_70a08231[arg0]) {
            unresolved_70a08231[arg0] -= arg2;
            require(arg2 + unresolved_70a08231[arg1] >= unresolved_70a08231[arg1], "SafeMath: addition overflow");
            unresolved_70a08231[arg1] += arg2;
            emit Transfer(arg0, arg1, arg2);
            return true;
        } else {
            require(0 < var_j, "\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0");
        }
    }
    
    /// @custom:selector    0x3644e515
    /// @custom:signature   Unresolved_3644e515() public view returns (uint256)
    function Unresolved_3644e515() public view returns (uint256) {
        return store_m;
    }
    
    /// @custom:selector    0x485cc955
    /// @custom:signature   Unresolved_485cc955(address arg0, address arg1) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_485cc955(address arg0, address arg1) public payable {
        require(msg.sender == unresolved_c45a0155, "Toonswap: FORBIDDEN");
        store_n = 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_n | arg0;
        store_o = store_o & 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 | arg1;
    }
    
    /// @custom:selector    0x6a627842
    /// @custom:signature   Unresolved_6a627842(address arg0) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_6a627842(address arg0) public payable {
        require(0x01 == store_a, "Toonswap: LOCKED");
        store_a = 0;
        require(unresolved_0dfe1681.code.length);
        (bool success, bytes memory ret0) = address(unresolved_0dfe1681).Unresolved_70a08231(address(this)); // staticcall
        require(success);
        require(ret0.length >= 0x20);
        require(token1.code.length);
        (bool success, bytes memory ret0) = address(token1).Unresolved_70a08231(address(this)); // staticcall
        require(success);
        require(ret0.length >= 0x20);
        if (store_f <= var_e) {
            if (uint112(store_f / 0x010000000000000000000000000000) <= var_e) {
                require(unresolved_c45a0155.code.length);
                (bool success, bytes memory ret0) = address(unresolved_c45a0155).feeTo(); // staticcall
                require(success);
                require(ret0.length >= 0x20);
                if (address(var_e) && store_f) {
                    require(uint112(store_f / 0x010000000000000000000000000000) * store_f / store_f == uint112(store_f / 0x010000000000000000000000000000), "SafeMath: multiplication overflow");
                    if (uint112(store_f / 0x010000000000000000000000000000) * store_f / 0x02 + 0x01 < uint112(store_f / 0x010000000000000000000000000000) * store_f && (uint112(store_f / 0x010000000000000000000000000000) * store_f / 0x02 + 0x01 && store_g > 0x03 && (store_g / 0x02 + 0x01 < store_g && (store_g / 0x02 + 0x01 && (store_g / (store_g / 0x02 + 0x01) + (store_g / 0x02 + 0x01)) / 0x02 >= store_g / 0x02 + 0x01)))) {
                        uint256 var_c = 0x40 + var_c;
                        if (store_g / 0x02 + 0x01 <= uint112(store_f / 0x010000000000000000000000000000) * store_f / 0x02 + 0x01) {
                            if (store_h) {
                                require((uint112(store_f / 0x010000000000000000000000000000) * store_f / 0x02 + 0x01 - (store_g / 0x02 + 0x01)) * store_h / store_h == uint112(store_f / 0x010000000000000000000000000000) * store_f / 0x02 + 0x01 - (store_g / 0x02 + 0x01), "SafeMath: multiplication overflow");
                                if (uint112(store_f / 0x010000000000000000000000000000) * store_f / 0x02 + 0x01) {
                                    require(!(uint112(store_f / 0x010000000000000000000000000000) * store_f / 0x02 + 0x01), "SafeMath: multiplication overflow");
                                } else {
                                    require(store_g / 0x02 + 0x01 >= 0, "SafeMath: addition overflow");
                                    if (store_g / 0x02 + 0x01) {
                                        require(!((uint112(store_f / 0x010000000000000000000000000000) * store_f / 0x02 + 0x01 - (store_g / 0x02 + 0x01)) * store_h / (store_g / 0x02 + 0x01)), "SafeMath: addition overflow");
                                    }
                                }
                            }
                        } else {
                            require(0 < var_e, "\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0");
                        }
                    }
                }
            } else {
                require(0 < var_e, "\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0");
            }
        } else {
            require(0 < var_e, "\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0");
        }
    }
    
    /// @custom:selector    0xa9059cbb
    /// @custom:signature   Unresolved_a9059cbb(address arg0, uint256 arg1) public payable returns (bool)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_a9059cbb(address arg0, uint256 arg1) public payable returns (bool) {
        uint256 var_c = 0x40 + var_c;
        if (arg1 <= unresolved_70a08231[msg.sender]) {
            unresolved_70a08231[msg.sender] -= arg1;
            require(arg1 + unresolved_70a08231[arg0] >= unresolved_70a08231[arg0], "SafeMath: addition overflow");
            unresolved_70a08231[arg0] += arg1;
            emit Transfer(msg.sender, arg0, arg1);
            return true;
        } else {
            require(0 < var_j, "\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0");
        }
    }
    
    /// @custom:selector    0xd505accf
    /// @custom:signature   Unresolved_d505accf(address arg0, address arg1, uint256 arg2, uint256 arg3, bool arg4, uint256 arg5, uint256 arg6) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["bool", "uint8", "bytes1", "int8"]
    /// @param              arg5 ["uint256", "bytes32", "int256"]
    /// @param              arg6 ["uint256", "bytes32", "int256"]
    function Unresolved_d505accf(address arg0, address arg1, uint256 arg2, uint256 arg3, bool arg4, uint256 arg5, uint256 arg6) public payable {
        require(arg3 >= block.timestamp, "Toonswap: EXPIRED");
        unresolved_7ecebe00[arg0] += 0x01;
        uint256 var_j = var_j + 0xe0;
        uint256 var_j = var_j + 0x0162;
        require(memory[0x20]);
        if (!address(var_v)) {
            require(address(var_v), "Toonswap: INVALID_SIGNATURE");
        } else {
            require(address(var_v) == arg0, "Toonswap: INVALID_SIGNATURE");
        }
        unresolved_dd62ed3e[arg0][arg1] = arg2;
        emit Event_8c5be1e5(arg0, arg1, arg2);
    }
}
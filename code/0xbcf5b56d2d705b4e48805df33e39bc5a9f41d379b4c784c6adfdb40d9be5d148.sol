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
    uint256 public constant EIP712DOMAIN_TYPEHASH = 63076024560530113402979550242307453568063438748328787417531900361828837441551;
    uint256 public constant unresolved_3644e515 = 92485340496014564332387756907011266465106637835702426896033429225450015378128;
    
    address store_h; // storage slot: 0x00
    bytes32 store_g; // storage slot: 0x00
    uint8 store_d; // storage slot: 0x00
    address public safe; // storage slot: 0x01
    bytes32 store_i; // storage slot: 0x01
    bytes store_c; // storage slot: 0x02
    bytes store_f; // storage slot: 0x04
    
    mapping(address => bytes32) storage_map_a; // storage slot: 0x03
    mapping(address => bytes32) storage_map_j; // storage slot: 0x05
    mapping(uint256 => bytes32) storage_map_e; // storage slot: 0x06
    
    error CustomError_00000000();
    event AddOperators(address[]);
    event AddSigners(address[]);
    event Event_215a5a2e();
    event Event_5db9ee0a();
    event Event_62e78cea();
    event Event_8be0079c();
    event RemoveOperators(address[]);
    event RemoveSigners(address[]);
    event RescueERC20(address, address);
    event RescueETH(address, uint256);
    
    /// @custom:selector    0xe2d53d7c
    /// @custom:signature   isValidOperator(address arg0) public view returns (bool)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function isValidOperator(address arg0) public view returns (bool) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x20);
        require(!(arg0 - arg0));
        var_c = storage_map_a[arg0];
        return var_c;
    }
    
    /// @custom:selector    0xccec3716
    /// @custom:signature   rescueERC20(address arg0) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function rescueERC20(address arg0) public payable {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x20);
        require(!(arg0 - arg0));
        require(storage_map_a[msg.sender], CustomError_d0769d8e());
        (bool success, bytes memory ret0) = address(arg0).Unresolved_70a08231(address(this)); // staticcall
        require(success);
        if (!success && !(var_h + 0x80 > 0xffffffffffffffff | var_h + 0x80 < var_h)) {
            (bool success, bytes memory ret0) = address(arg0).Unresolved_a9059cbb(safe); // call
            require(success);
            if (ret0.length) {
                require(0x01 == 0x4e487b7100000000000000000000000000000000000000000000000000000000, CustomError_5274afe7());
            } else {
                require(arg0.code.length, CustomError_5274afe7());
            }
            emit RescueERC20(arg0, safe);
        }
    }
    
    /// @custom:selector    0x05eecc16
    /// @custom:signature   Unresolved_05eecc16() public view returns (uint256)
    function Unresolved_05eecc16() public view returns (uint256) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0);
        return store_c;
    }
    
    /// @custom:selector    0x0db39b93
    /// @custom:signature   Unresolved_0db39b93(uint256 arg0, bool arg1, uint256 arg2, uint256 arg3, uint256 arg4) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["bool", "uint8", "bytes1", "int8"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    function Unresolved_0db39b93(uint256 arg0, bool arg1, uint256 arg2, uint256 arg3, uint256 arg4) public payable {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0xa0);
        require(arg0 <= 0xffffffffffffffff);
        require(arg0 + 0x23 < msg.data.length);
        require(msg.data[0x04 + arg0] <= 0xffffffffffffffff);
        require(arg0 + (msg.data[0x04 + arg0] << 0x05) + 0x24 <= msg.data.length);
        require(arg3 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg3] <= 0xffffffffffffffff);
        require(arg4 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg4] <= 0xffffffffffffffff);
        require(!store_d, CustomError_d93c0665());
        bytes32 var_a = arg1 >> 0x08;
        storage_map_e[var_a] = storage_map_e[var_a] ^ 0x01 << uint8(arg1);
        require((storage_map_e[arg1 >> 0x08] ^ 0x01 << uint8(arg1)) & 0x01 << uint8(arg1), CustomError_756688fe());
    }
    
    /// @custom:selector    0x1c29c1d2
    /// @custom:signature   Unresolved_1c29c1d2(uint256 arg0, address arg1) public pure
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_1c29c1d2(uint256 arg0, address arg1) public pure {
        require(msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc >= 0x20);
        require(arg0 <= 0xffffffffffffffff);
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + (msg.data.length - arg0) >= 0xc0);
        if (!(var_a + 0xc0 > 0xffffffffffffffff | var_a + 0xc0 < var_a)) {
            require(msg.data[arg0 + 0x24] - address(msg.data[arg0 + 0x24]));
        }
    }
    
    /// @custom:selector    0x20800a00
    /// @custom:signature   Unresolved_20800a00() public payable
    function Unresolved_20800a00() public payable {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0);
        require(storage_map_a[msg.sender], CustomError_d0769d8e());
        payable(address(safe)).transfer(address(this).balance);
        require(success, CustomError_6d963f88());
        emit RescueETH(safe, address(this).balance);
    }
    
    /// @custom:selector    0x252b7204
    /// @custom:signature   Unresolved_252b7204(uint256 arg0, uint256 arg1) public view returns (bytes memory)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_252b7204(uint256 arg0, uint256 arg1) public view returns (bytes memory) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x40);
        require(arg1 <= store_c, CustomError_4e23d035());
        if (arg1 - arg0 <= arg1 && (arg1 - arg0 <= 0xffffffffffffffff && (!(var_c + (0x20 + (arg1 - arg0 << 0x05) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) > 0xffffffffffffffff | var_c + (0x20 + (arg1 - arg0 << 0x05) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < var_c) && (arg1 - arg0 <= 0xffffffffffffffff && 0 >= arg1 - arg0)))) {
            return abi.encodePacked(0x20, var_h);
        }
    }
    
    /// @custom:selector    0x30f3d236
    /// @custom:signature   Unresolved_30f3d236() public view returns (bytes memory)
    function Unresolved_30f3d236() public view returns (bytes memory) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0);
        if (store_f <= 0xffffffffffffffff && (!(var_c + (0x20 + (store_f << 0x05) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) > 0xffffffffffffffff | var_c + (0x20 + (store_f << 0x05) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < var_c) && (store_f <= 0xffffffffffffffff && 0 >= store_f))) {
            return abi.encodePacked(0x20, var_h);
        }
        revert CustomError_4e23d035();
    }
    
    /// @custom:selector    0x3f4ba83a
    /// @custom:signature   Unresolved_3f4ba83a() public payable
    function Unresolved_3f4ba83a() public payable {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0);
        require(storage_map_a[msg.sender], CustomError_d0769d8e());
        require(store_d, CustomError_8dfc202b());
        store_g = 0xffffffffffffffffffffff00ffffffffffffffffffffffffffffffffffffffff & store_g;
        emit Event_5db9ee0a(msg.sender);
    }
    
    /// @custom:selector    0x5c975abb
    /// @custom:signature   Unresolved_5c975abb() public view returns (bool)
    function Unresolved_5c975abb() public view returns (bool) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0);
        return store_d;
    }
    
    /// @custom:selector    0x5d00bb12
    /// @custom:signature   Unresolved_5d00bb12(bool arg0) public view returns (bool)
    /// @param              arg0 ["bool", "uint8", "bytes1", "int8"]
    function Unresolved_5d00bb12(bool arg0) public view returns (bool) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x20);
        bytes32 var_c = storage_map_e[arg0 >> 0x08] & 0x01 << uint8(arg0);
        return var_c;
    }
    
    /// @custom:selector    0x5db0cb94
    /// @custom:signature   Unresolved_5db0cb94(address arg0) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_5db0cb94(address arg0) public payable {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x20);
        require(!(arg0 - arg0));
        require(!(msg.sender - store_h), CustomError_118cdaa7());
        require(arg0, CustomError_d92e233d());
        require(arg0 != safe, CustomError_367558c3());
        store_i = var_c | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_i;
        emit Event_215a5a2e(arg0);
    }
    
    /// @custom:selector    0x715018a6
    /// @custom:signature   Unresolved_715018a6() public payable
    function Unresolved_715018a6() public payable {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0);
        require(!(msg.sender - store_h), CustomError_118cdaa7());
        store_g = store_g & 0xffffffffffffffffffffffff0000000000000000000000000000000000000000;
        emit Event_8be0079c(store_h, 0);
    }
    
    /// @custom:selector    0x8456cb59
    /// @custom:signature   Unresolved_8456cb59() public payable
    function Unresolved_8456cb59() public payable {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0);
        require(storage_map_a[msg.sender], CustomError_d0769d8e());
        require(!store_d, CustomError_d93c0665());
        store_g = 0x010000000000000000000000000000000000000000 | 0xffffffffffffffffffffff00ffffffffffffffffffffffffffffffffffffffff & store_g;
        emit Event_62e78cea(msg.sender);
    }
    
    /// @custom:selector    0x882ee6b3
    /// @custom:signature   Unresolved_882ee6b3() public view returns (uint256)
    function Unresolved_882ee6b3() public view returns (uint256) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0);
        return store_f;
    }
    
    /// @custom:selector    0x8d361e43
    /// @custom:signature   Unresolved_8d361e43(uint256 arg0, address arg1) public view
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_8d361e43(uint256 arg0, address arg1) public view {
        require(msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc >= 0x20);
        require(arg0 <= 0xffffffffffffffff);
        require(arg0 + 0x23 < msg.data.length);
        if (msg.data[0x04 + arg0] <= 0xffffffffffffffff && !(var_c + (0x20 + (msg.data[0x04 + arg0] << 0x05) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) > 0xffffffffffffffff | var_c + (0x20 + (msg.data[0x04 + arg0] << 0x05) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < var_c)) {
            require(arg0 + (msg.data[0x04 + arg0] << 0x05) + 0x24 <= msg.data.length);
            if (0x24 + arg0 < arg0 + (msg.data[0x04 + arg0] << 0x05) + 0x24) {
                require(msg.data[0x24 + arg0] - address(msg.data[0x24 + arg0]));
            } else {
                require(!(msg.sender - store_h), CustomError_118cdaa7());
                require(var_e, CustomError_521299a9());
                if (0 >= var_e) {
                    emit RemoveSigners(0x20, var_e);
                }
            }
        }
    }
    
    /// @custom:selector    0x8da5cb5b
    /// @custom:signature   Unresolved_8da5cb5b() public view returns (address)
    function Unresolved_8da5cb5b() public view returns (address) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0);
        return store_h;
    }
    
    /// @custom:selector    0xa07aea1c
    /// @custom:signature   Unresolved_a07aea1c(uint256 arg0, address arg1) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_a07aea1c(uint256 arg0, address arg1) public payable {
        require(msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc >= 0x20);
        require(arg0 <= 0xffffffffffffffff);
        require(arg0 + 0x23 < msg.data.length);
        if (msg.data[0x04 + arg0] <= 0xffffffffffffffff && !(var_c + (0x20 + (msg.data[0x04 + arg0] << 0x05) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) > 0xffffffffffffffff | var_c + (0x20 + (msg.data[0x04 + arg0] << 0x05) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < var_c)) {
            require(arg0 + (msg.data[0x04 + arg0] << 0x05) + 0x24 <= msg.data.length);
            if (0x24 + arg0 < arg0 + (msg.data[0x04 + arg0] << 0x05) + 0x24) {
                require(msg.data[0x24 + arg0] - address(msg.data[0x24 + arg0]));
            } else {
                require(!(msg.sender - store_h), CustomError_118cdaa7());
                require(var_e, CustomError_521299a9());
                if (0 >= var_e) {
                    emit AddOperators(0x20, var_e);
                } else {
                    if (0 < var_e) {
                        require(address(var_h), CustomError_d92e233d());
                        if (0 < var_e && (0 != !storage_map_a[address(var_h)] && store_c < 0x010000000000000000)) {
                            store_c += 0x01;
                            if (store_c < store_c) {
                                store_c[store_c] = 0 & store_c[store_c] | address(var_h);
                                storage_map_a[address(var_h)] = store_c;
                            }
                        }
                    }
                }
            }
        }
    }
    
    /// @custom:selector    0xa9610a18
    /// @custom:signature   Unresolved_a9610a18(uint256 arg0, address arg1) public pure
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_a9610a18(uint256 arg0, address arg1) public pure {
        require(msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc >= 0x20);
        require(arg0 <= 0xffffffffffffffff);
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + (msg.data.length - arg0) >= 0xc0);
        if (!(var_a + 0xc0 > 0xffffffffffffffff | var_a + 0xc0 < var_a)) {
            require(msg.data[arg0 + 0x24] - address(msg.data[arg0 + 0x24]));
        }
    }
    
    /// @custom:selector    0xb0bade9a
    /// @custom:signature   Unresolved_b0bade9a() public view returns (bytes memory)
    function Unresolved_b0bade9a() public view returns (bytes memory) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0);
        if (store_c <= 0xffffffffffffffff && (!(var_c + (0x20 + (store_c << 0x05) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) > 0xffffffffffffffff | var_c + (0x20 + (store_c << 0x05) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < var_c) && (store_c <= 0xffffffffffffffff && 0 >= store_c))) {
            return abi.encodePacked(0x20, var_h);
        }
        revert CustomError_4e23d035();
    }
    
    /// @custom:selector    0xca95be17
    /// @custom:signature   Unresolved_ca95be17(uint256 arg0, uint256 arg1) public view returns (bytes memory)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_ca95be17(uint256 arg0, uint256 arg1) public view returns (bytes memory) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x40);
        require(arg1 <= store_f, CustomError_4e23d035());
        if (arg1 - arg0 <= arg1 && (arg1 - arg0 <= 0xffffffffffffffff && (!(var_c + (0x20 + (arg1 - arg0 << 0x05) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) > 0xffffffffffffffff | var_c + (0x20 + (arg1 - arg0 << 0x05) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < var_c) && (arg1 - arg0 <= 0xffffffffffffffff && 0 >= arg1 - arg0)))) {
            return abi.encodePacked(0x20, var_h);
        }
    }
    
    /// @custom:selector    0xd365a377
    /// @custom:signature   Unresolved_d365a377(uint256 arg0, address arg1) public view
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_d365a377(uint256 arg0, address arg1) public view {
        require(msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc >= 0x20);
        require(arg0 <= 0xffffffffffffffff);
        require(arg0 + 0x23 < msg.data.length);
        if (msg.data[0x04 + arg0] <= 0xffffffffffffffff && !(var_c + (0x20 + (msg.data[0x04 + arg0] << 0x05) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) > 0xffffffffffffffff | var_c + (0x20 + (msg.data[0x04 + arg0] << 0x05) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < var_c)) {
            require(arg0 + (msg.data[0x04 + arg0] << 0x05) + 0x24 <= msg.data.length);
            if (0x24 + arg0 < arg0 + (msg.data[0x04 + arg0] << 0x05) + 0x24) {
                require(msg.data[0x24 + arg0] - address(msg.data[0x24 + arg0]));
            } else {
                require(!(msg.sender - store_h), CustomError_118cdaa7());
                require(var_e, CustomError_521299a9());
                if (0 >= var_e) {
                    emit RemoveOperators(0x20, var_e);
                }
            }
        }
    }
    
    /// @custom:selector    0xd5f50582
    /// @custom:signature   Unresolved_d5f50582(address arg0) public view returns (bool)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_d5f50582(address arg0) public view returns (bool) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x20);
        require(!(arg0 - arg0));
        var_c = storage_map_j[arg0];
        return var_c;
    }
    
    /// @custom:selector    0xe8906a2d
    /// @custom:signature   Unresolved_e8906a2d(uint256 arg0, address arg1) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_e8906a2d(uint256 arg0, address arg1) public payable {
        require(msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc >= 0x20);
        require(arg0 <= 0xffffffffffffffff);
        require(arg0 + 0x23 < msg.data.length);
        if (msg.data[0x04 + arg0] <= 0xffffffffffffffff && !(var_c + (0x20 + (msg.data[0x04 + arg0] << 0x05) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) > 0xffffffffffffffff | var_c + (0x20 + (msg.data[0x04 + arg0] << 0x05) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < var_c)) {
            require(arg0 + (msg.data[0x04 + arg0] << 0x05) + 0x24 <= msg.data.length);
            if (0x24 + arg0 < arg0 + (msg.data[0x04 + arg0] << 0x05) + 0x24) {
                require(msg.data[0x24 + arg0] - address(msg.data[0x24 + arg0]));
            } else {
                require(!(msg.sender - store_h), CustomError_118cdaa7());
                require(var_e, CustomError_521299a9());
                if (0 >= var_e) {
                    emit AddSigners(0x20, var_e);
                } else {
                    if (0 < var_e) {
                        require(address(var_h), CustomError_d92e233d());
                        if (0 < var_e && (0 != !storage_map_j[address(var_h)] && store_f < 0x010000000000000000)) {
                            store_f += 0x01;
                            if (store_f < store_f) {
                                store_f[store_f] = 0 & store_f[store_f] | address(var_h);
                                storage_map_j[address(var_h)] = store_f;
                            }
                        }
                    }
                }
            }
        }
    }
    
    /// @custom:selector    0xf2fde38b
    /// @custom:signature   Unresolved_f2fde38b(address arg0) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_f2fde38b(address arg0) public payable {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x20);
        require(!(arg0 - arg0));
        require(!(msg.sender - store_h), CustomError_118cdaa7());
        require(arg0, CustomError_1e4fbdf7());
        store_g = arg0 | store_g & 0xffffffffffffffffffffffff0000000000000000000000000000000000000000;
        emit Event_8be0079c(store_h, arg0);
    }
}
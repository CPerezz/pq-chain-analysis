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
    uint256 public constant unresolved_022d63fb = 432000;
    uint256 public constant unresolved_a217fddf = 0;
    
    address store_g; // storage slot: 0x01
    bytes public unresolved_cf6eefb7; // storage slot: 0x01
    uint208 store_e; // storage slot: 0x01
    address store_b; // storage slot: 0x02
    address store_c; // storage slot: 0x02
    address public unresolved_238ac933; // storage slot: 0x03
    bytes32 store_j; // storage slot: 0x03
    bytes32 store_i; // storage slot: 0x05
    uint8 store_h; // storage slot: 0x05
    
    mapping(uint256 => mapping(address => bytes32)) storage_map_a; // storage slot: 0x00
    mapping(uint256 => uint8) storage_map_k; // storage slot: 0x06
    
    error CustomError_00000000();
    event Event_2b1fa2ed();
    event Event_2f878811();
    event Event_3377dc44();
    event Event_497657d8();
    event Event_5db9ee0a();
    event Event_62e78cea();
    event Event_8886ebfc();
    event Event_f1038c18();
    event Event_f6391f5c();
    event SetSigner(address);
    event Withdraw(address, uint256);
    
    /// @custom:selector    0x01ffc9a7
    /// @custom:signature   Unresolved_01ffc9a7(uint32 arg0) public pure returns (bool)
    /// @param              arg0 ["uint32", "bytes4", "int32"]
    function Unresolved_01ffc9a7(uint32 arg0) public pure returns (bool) {
        require(arg0 == (arg0 & 0xffffffff00000000000000000000000000000000000000000000000000000000));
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
    
    /// @custom:selector    0x0aa6220b
    /// @custom:signature   Unresolved_0aa6220b() public
    function Unresolved_0aa6220b() public {
        if (storage_map_a[0][msg.sender].field_0) {
            if (uint48(store_b / 0x010000000000000000000000000000000000000000000000000000)) {
                if (uint48(store_b / 0x010000000000000000000000000000000000000000000000000000) >= block.timestamp) {
                    emit Event_2b1fa2ed();
                } else {
                    unresolved_cf6eefb7 = 0x010000000000000000000000000000000000000000000000000000 * uint48(store_b / 0x010000000000000000000000000000000000000000) | store_e;
                }
            }
            store_b = store_c;
        } else {
            if (true | !0x02 && (0x02 <= 0x2a && (0x2a <= 0xffffffffffffffff && (0 < var_e && (0x01 < var_e && (true | !0x02 && 0x01 <= 0x29)))))) {
                require(0x29 > 0x01, "Strings: hex length insufficient");
            }
        }
    }
    
    /// @custom:selector    0x0c751e0b
    /// @custom:signature   Unresolved_0c751e0b(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3) public pure
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    function Unresolved_0c751e0b(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3) public pure {
        require(arg0 <= 0xffffffffffffffff);
        require(arg1 <= 0xffffffffffffffff);
        require(arg2 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg2] <= 0xffffffffffffffff);
        require(arg3 <= 0xffffffffffffffff);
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
        require(arg0, "AccessControl: can't directly grant default admin role");
        if (storage_map_a[storage_map_a[arg0].field_1][msg.sender].field_0) {
            require(arg0, "AccessControl: default admin already granted");
            if (!storage_map_a[arg0][arg1].field_0) {
                storage_map_a[arg0][arg1] = 0x01 | 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00 & storage_map_a[arg0][arg1];
                emit Event_2f878811(arg0, arg1, msg.sender);
            }
        } else {
            if (true | !0x02 && (0x02 <= 0x2a && (0x2a <= 0xffffffffffffffff && (0 < var_i && (0x01 < var_i && (true | !0x02 && 0x01 <= 0x29)))))) {
                require(0x29 > 0x01, "Strings: hex length insufficient");
            }
        }
    }
    
    /// @custom:selector    0x31f59122
    /// @custom:signature   Unresolved_31f59122(uint256 arg0, uint256 arg1) public pure
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_31f59122(uint256 arg0, uint256 arg1) public pure {
        require(arg0 <= 0xffffffffffffffff);
        if (msg.data[0x04 + arg0] <= 0xffffffffffffffff && !(var_a + (0x3f + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & msg.data[0x04 + arg0] + 0x1f) & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < var_a | var_a + (0x3f + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & msg.data[0x04 + arg0] + 0x1f) & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) > 0xffffffffffffffff)) {
            require(arg1 <= 0xffffffffffffffff);
        }
    }
    
    /// @custom:selector    0x36568abe
    /// @custom:signature   Unresolved_36568abe(uint256 arg0, address arg1) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_36568abe(uint256 arg0, address arg1) public {
        require(true);
        require(arg0, "AccessControl: only can renounce in two delayed steps");
        require(msg.sender == arg1, "AccessControl: can only renounce roles for self");
        if (storage_map_a[arg0][arg1].field_0) {
            storage_map_a[arg0][arg1] = 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00 & storage_map_a[arg0][arg1];
            emit Event_f6391f5c(arg0, arg1, msg.sender);
        }
    }
    
    /// @custom:selector    0x39a5a763
    /// @custom:signature   Unresolved_39a5a763(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3) public pure
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    function Unresolved_39a5a763(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3) public pure {
        require(arg0 <= 0xffffffffffffffff);
        require(arg1 <= 0xffffffffffffffff);
        require(arg2 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg2] <= 0xffffffffffffffff);
        require(arg3 <= 0xffffffffffffffff);
    }
    
    /// @custom:selector    0x3f4ba83a
    /// @custom:signature   Unresolved_3f4ba83a() public
    function Unresolved_3f4ba83a() public {
        require(storage_map_a[0][msg.sender].field_0, "Only admin");
        require(store_h, "Pausable: not paused");
        store_i = 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00 & store_i;
        emit Event_5db9ee0a(msg.sender);
    }
    
    /// @custom:selector    0x44004cc1
    /// @custom:signature   Unresolved_44004cc1(address arg0) public pure
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_44004cc1(address arg0) public pure {
        require(true);
    }
    
    /// @custom:selector    0x5c975abb
    /// @custom:signature   Unresolved_5c975abb() public view returns (bool)
    function Unresolved_5c975abb() public view returns (bool) {
        return store_h;
    }
    
    /// @custom:selector    0x634e93da
    /// @custom:signature   Unresolved_634e93da(address arg0) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_634e93da(address arg0) public {
        require(true);
        if (storage_map_a[0][msg.sender].field_0) {
            if (uint48(store_b / 0x010000000000000000000000000000000000000000000000000000)) {
                require(uint48(store_b / 0x010000000000000000000000000000000000000000000000000000) >= block.timestamp, "SafeCast: value doesn't fit in 48 bits");
                require(block.timestamp <= 0xffffffffffff, "SafeCast: value doesn't fit in 48 bits");
                if (uint48(unresolved_cf6eefb7 / 0x010000000000000000000000000000000000000000000000000000) + uint48(block.timestamp) <= 0xffffffffffff) {
                    unresolved_cf6eefb7 = arg0 | unresolved_cf6eefb7 & 0xffffffffffff0000000000000000000000000000000000000000000000000000 | 0x010000000000000000000000000000000000000000 * uint48(uint48(unresolved_cf6eefb7 / 0x010000000000000000000000000000000000000000000000000000) + uint48(block.timestamp));
                    if (uint48(unresolved_cf6eefb7 / 0x010000000000000000000000000000000000000000)) {
                        emit Event_8886ebfc();
                    }
                    emit Event_3377dc44(arg0, uint48(uint48(unresolved_cf6eefb7 / 0x010000000000000000000000000000000000000000000000000000) + uint48(block.timestamp)));
                }
            }
        } else {
            if (true | !0x02 && (0x02 <= 0x2a && (0x2a <= 0xffffffffffffffff && (0 < var_j && (0x01 < var_j && (true | !0x02 && 0x01 <= 0x29)))))) {
                require(0x29 > 0x01, "Strings: hex length insufficient");
            }
        }
    }
    
    /// @custom:selector    0x649a5ec7
    /// @custom:signature   Unresolved_649a5ec7(uint48 arg0) public
    /// @param              arg0 ["uint48", "bytes6", "int48"]
    function Unresolved_649a5ec7(uint48 arg0) public {
        require(true);
        if (storage_map_a[0][msg.sender].field_0) {
            if (uint48(store_b / 0x010000000000000000000000000000000000000000000000000000)) {
                if (arg0 > uint48(unresolved_cf6eefb7 / 0x010000000000000000000000000000000000000000000000000000)) {
                    require(arg0 >= 0x069780, "SafeCast: value doesn't fit in 48 bits");
                    require(block.timestamp <= 0xffffffffffff, "SafeCast: value doesn't fit in 48 bits");
                    if (0x069780 + uint48(block.timestamp) <= 0xffffffffffff) {
                        if (uint48(store_b / 0x010000000000000000000000000000000000000000000000000000)) {
                            if (uint48(store_b / 0x010000000000000000000000000000000000000000000000000000) >= block.timestamp) {
                                emit Event_2b1fa2ed();
                            } else {
                                unresolved_cf6eefb7 = 0x010000000000000000000000000000000000000000000000000000 * uint48(store_b / 0x010000000000000000000000000000000000000000) | store_e;
                            }
                        }
                        store_b = uint48(0x069780 + uint48(block.timestamp)) * 0x010000000000000000000000000000000000000000000000000000 | (uint208(arg0 * 0x010000000000000000000000000000000000000000) | store_c);
                        emit Event_f1038c18(arg0, uint48(0x069780 + uint48(block.timestamp)));
                    }
                } else {
                    require(uint48(unresolved_cf6eefb7 / 0x010000000000000000000000000000000000000000000000000000) - arg0 > 0xffffffffffff, "SafeCast: value doesn't fit in 48 bits");
                }
            }
        } else {
            if (true | !0x02 && (0x02 <= 0x2a && (0x2a <= 0xffffffffffffffff && (0 < var_k && (0x01 < var_k && (true | !0x02 && 0x01 <= 0x29)))))) {
                require(0x29 > 0x01, "Strings: hex length insufficient");
            }
        }
    }
    
    /// @custom:selector    0x6c19e783
    /// @custom:signature   Unresolved_6c19e783(address arg0) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_6c19e783(address arg0) public {
        require(true);
        require(storage_map_a[0][msg.sender].field_0, "Only admin");
        require(arg0, CustomError_815e1d64());
        store_j = arg0 | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_j;
        emit SetSigner(arg0);
    }
    
    /// @custom:selector    0x8456cb59
    /// @custom:signature   Unresolved_8456cb59() public
    function Unresolved_8456cb59() public {
        require(storage_map_a[0][msg.sender].field_0, "Only admin");
        require(!store_h, "Pausable: paused");
        store_i = 0x01 | 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00 & store_i;
        emit Event_62e78cea(msg.sender);
    }
    
    /// @custom:selector    0x84ef8ffc
    /// @custom:signature   Unresolved_84ef8ffc() public view returns (address)
    function Unresolved_84ef8ffc() public view returns (address) {
        return store_c;
    }
    
    /// @custom:selector    0x8da5cb5b
    /// @custom:signature   Unresolved_8da5cb5b() public view returns (address)
    function Unresolved_8da5cb5b() public view returns (address) {
        return store_c;
    }
    
    /// @custom:selector    0x91d14854
    /// @custom:signature   Unresolved_91d14854(uint256 arg0, address arg1) public view returns (bool)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_91d14854(uint256 arg0, address arg1) public view returns (bool) {
        require(true);
        return storage_map_a[arg0][arg1].field_0;
    }
    
    /// @custom:selector    0xa1eda53c
    /// @custom:signature   Unresolved_a1eda53c() public view returns (bytes memory)
    function Unresolved_a1eda53c() public view returns (bytes memory) {
        if (uint48(store_b / 0x010000000000000000000000000000000000000000000000000000) >= block.timestamp) {
            return abi.encodePacked(uint48(store_b / 0x010000000000000000000000000000000000000000), uint48(store_b / 0x010000000000000000000000000000000000000000000000000000));
        } else {
            return abi.encodePacked(0, 0);
        }
    }
    
    /// @custom:selector    0xadeb617e
    /// @custom:signature   Unresolved_adeb617e(address arg0) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_adeb617e(address arg0) public {
        require(true);
        require(storage_map_a[0][msg.sender].field_0, "Only admin");
        require(arg0, CustomError_fd51a197());
        store_i = arg0 * 0x0100 | 0xffffffffffffffffffffff0000000000000000000000000000000000000000ff & store_i;
        emit Event_497657d8(arg0);
    }
    
    /// @custom:selector    0xcc8463c8
    /// @custom:signature   Unresolved_cc8463c8() public view returns (uint48)
    function Unresolved_cc8463c8() public view returns (uint48) {
        if (!uint48(store_b / 0x010000000000000000000000000000000000000000000000000000)) {
            if (uint48(store_b / 0x010000000000000000000000000000000000000000000000000000)) {
                return uint48(store_b / 0x010000000000000000000000000000000000000000);
            } else {
                return uint48(unresolved_cf6eefb7 / 0x010000000000000000000000000000000000000000000000000000);
            }
        } else {
            if (uint48(store_b / 0x010000000000000000000000000000000000000000000000000000) < block.timestamp) {
                return uint48(store_b / 0x010000000000000000000000000000000000000000);
            } else {
                return uint48(unresolved_cf6eefb7 / 0x010000000000000000000000000000000000000000000000000000);
            }
        }
    }
    
    /// @custom:selector    0xcefc1429
    /// @custom:signature   Unresolved_cefc1429() public
    function Unresolved_cefc1429() public {
        require(store_g == msg.sender, "AccessControl: pending admin must accept");
        require(uint48(unresolved_cf6eefb7 / 0x010000000000000000000000000000000000000000), "AccessControl: transfer delay not passed");
        require(uint48(unresolved_cf6eefb7 / 0x010000000000000000000000000000000000000000) < block.timestamp, "AccessControl: transfer delay not passed");
        storage_map_a[0][store_b] = 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00 & storage_map_a[0][store_b];
        emit Event_f6391f5c(0, store_b, msg.sender);
        revert("AccessControl: default admin already granted");
    }
    
    /// @custom:selector    0xd547741f
    /// @custom:signature   Unresolved_d547741f(uint256 arg0, address arg1) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_d547741f(uint256 arg0, address arg1) public {
        require(true);
        require(arg0, "AccessControl: can't directly revoke default admin role");
        if (storage_map_a[storage_map_a[arg0].field_1][msg.sender].field_0) {
            if (storage_map_a[arg0][arg1].field_0) {
                storage_map_a[arg0][arg1] = 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00 & storage_map_a[arg0][arg1];
                emit Event_f6391f5c(arg0, arg1, msg.sender);
            }
        } else {
            if (true | !0x02 && (0x02 <= 0x2a && (0x2a <= 0xffffffffffffffff && (0 < var_e && (0x01 < var_e && (true | !0x02 && 0x01 <= 0x29)))))) {
                require(0x29 > 0x01, "Strings: hex length insufficient");
            }
        }
    }
    
    /// @custom:selector    0xd602b9fd
    /// @custom:signature   Unresolved_d602b9fd() public
    function Unresolved_d602b9fd() public {
        if (storage_map_a[0][msg.sender].field_0) {
            unresolved_cf6eefb7 = unresolved_cf6eefb7 & 0xffffffffffff0000000000000000000000000000000000000000000000000000;
            if (uint48(unresolved_cf6eefb7 / 0x010000000000000000000000000000000000000000)) {
                emit Event_8886ebfc();
            }
        } else {
            if (true | !0x02 && (0x02 <= 0x2a && (0x2a <= 0xffffffffffffffff && (0 < var_e && (0x01 < var_e && (true | !0x02 && 0x01 <= 0x29)))))) {
                require(0x29 > 0x01, "Strings: hex length insufficient");
            }
        }
    }
    
    /// @custom:selector    0xf3fef3a3
    /// @custom:signature   Unresolved_f3fef3a3(address arg0, uint256 arg1) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_f3fef3a3(address arg0, uint256 arg1) public {
        require(true);
        require(storage_map_a[0][msg.sender].field_0, "Only admin");
        require(arg0, CustomError_9c8d2cd2());
        payable(address(arg0)).transfer(arg1);
        require(success, CustomError_27fcd9d1());
        emit Withdraw(arg0, arg1);
    }
    
    /// @custom:selector    0x11113ee4
    /// @custom:signature   usedTxIds(bytes32 arg0) public view returns (bool)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function usedTxIds(bytes32 arg0) public view returns (bool) {
        return storage_map_k[arg0].field_0;
    }
    
    /// @custom:selector    0xa0756610
    /// @custom:signature   utb() public view returns (address)
    function utb() public view returns (address) {
        return address(store_i / 0x0100);
    }
}
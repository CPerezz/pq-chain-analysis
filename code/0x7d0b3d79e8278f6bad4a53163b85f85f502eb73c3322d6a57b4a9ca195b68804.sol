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
    address public unresolved_8da5cb5b; // storage slot: 0x00
    bytes32 store_p; // storage slot: 0x00
    bytes32 store_j; // storage slot: 0x02
    uint8 store_g; // storage slot: 0x02
    string public unresolved_06fdde03; // storage slot: 0x03
    bytes32 store_o; // storage slot: 0x04
    bytes32 store_i; // storage slot: 0x05
    bytes32 store_n; // storage slot: 0x06
    uint256 public bankroll; // storage slot: 0x09
    uint256 public unresolved_736a3b64; // storage slot: 0x0a
    uint256 public unresolved_f3309707; // storage slot: 0x0b
    address store_b; // storage slot: 0x0c
    bytes32 store_k; // storage slot: 0x0a + keccak256(memory[var_a:var_a + (0x20 + (var_i + var_a) - var_a)])
    bytes32 store_m; // storage slot: 0x03 + keccak256(memory[var_a:var_a + (0x20 + (var_i + var_a) - var_a)])
    uint8 store_l; // storage slot: 0x0a + keccak256(memory[var_a:var_a + (0x20 + (var_i + var_a) - var_a)])
    
    mapping(address => bytes32) storage_map_f; // storage slot: 0x01
    
    event Event_6985a022();
    event Event_7805862f();
    
    /// @custom:selector    0x560b65f7
    /// @custom:signature   adminWithdrawAmount(uint256 arg0) public returns (bool)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function adminWithdrawAmount(uint256 arg0) public returns (bool) {
        require(msg.sender == unresolved_8da5cb5b);
        require(store_b.code.length);
        (bool success, bytes memory ret0) = address(store_b).Unresolved_a9059cbb{ value: 0 }(unresolved_8da5cb5b); // call
        require(success);
        return true;
    }
    
    /// @custom:selector    0xea6579dc
    /// @custom:signature   getMatchAmount(uint256 arg0) public view
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function getMatchAmount(uint256 arg0) public view {
        if (bankroll) {
            require(bankroll * unresolved_f3309707 / bankroll == unresolved_f3309707);
            require(0x64 > 0);
        }
    }
    
    /// @custom:selector    0x02bb744c
    /// @custom:signature   Unresolved_02bb744c(uint256 arg0) public returns (bool)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_02bb744c(uint256 arg0) public returns (bool) {
        require(msg.sender == unresolved_8da5cb5b);
        unresolved_736a3b64 = arg0;
        return true;
    }
    
    /// @custom:selector    0x06aec506
    /// @custom:signature   Unresolved_06aec506(address arg0, uint256 arg1, uint256 arg2, uint256 arg3, uint256 arg4, uint256 arg5, uint256 arg6, uint256 arg7) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    /// @param              arg5 ["uint256", "bytes32", "int256"]
    /// @param              arg6 ["uint256", "bytes32", "int256"]
    /// @param              arg7 ["uint256", "bytes32", "int256"]
    function Unresolved_06aec506(address arg0, uint256 arg1, uint256 arg2, uint256 arg3, uint256 arg4, uint256 arg5, uint256 arg6, uint256 arg7) public {
        uint256 var_c = msg.data[0x20 + (0x04 + arg7):0x20 + (0x04 + arg7) + msg.data[0x04 + arg7]];
        uint256 var_a = var_a + 0x0180;
        require(storage_map_f[msg.sender].field_0 == 0x01);
        require(!store_g);
        uint256 var_a = 0x20 + (0x20 + (0x20 + (0x20 + (0x01 + (0x20 + (var_w + (0x04 + (0x20 + var_a))))))));
        if (uint8(var_ae) >= 0x1b && var_w < 0x20) {
            uint256 var_a = 0x20 + var_a;
            address var_ao = ecrecover(keccak256(memory[var_a:var_a + (var_w + var_a - var_a)]), uint8(var_ae), var_al, var_an);
            require(memory[(memory[0x40] - 0x20)]);
            if (arg0 != address(var_ao)) {
                require(arg0 == address(var_ao));
                require(store_b.code.length);
                (bool success, bytes memory ret0) = address(store_b).Unresolved_23b872dd{ value: 0 }(arg0, address(this), arg2, var_as); // call
                require(success);
                if (bankroll) {
                    require(bankroll * unresolved_f3309707 / bankroll == unresolved_f3309707);
                    require(0x64 > 0);
                }
            }
        }
    }
    
    /// @custom:selector    0x1659bbeb
    /// @custom:signature   Unresolved_1659bbeb(uint256 arg0) public returns (bool)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_1659bbeb(uint256 arg0) public returns (bool) {
        require(msg.sender == unresolved_8da5cb5b);
        require(store_b.code.length);
        (bool success, bytes memory ret0) = address(store_b).Unresolved_23b872dd{ value: 0 }(unresolved_8da5cb5b); // call
        require(success);
        require(bankroll + arg0 >= bankroll);
        bankroll += arg0;
        return true;
    }
    
    /// @custom:selector    0x19045a25
    /// @custom:signature   Unresolved_19045a25(uint256 arg0, uint256 arg1) public returns (address)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_19045a25(uint256 arg0, uint256 arg1) public returns (address) {
        uint256 var_a = var_a + (0x20 + (0x1f + msg.data[0x04 + arg1]) / 0x20 * 0x20);
        uint256 var_c = msg.data[0x20 + (0x04 + arg1):0x20 + (0x04 + arg1) + msg.data[0x04 + arg1]];
        if (var_d == 0x41) {
            if (uint8(var_e) >= 0x1b) {
                if (uint8(var_e) == 0x1b) {
                    if (var_d < 0x20) {
                        uint256 var_a = 0x20 + var_a;
                        address var_p = ecrecover(keccak256(memory[var_a:var_a + (var_d + var_a - var_a)]), uint8(var_e), var_m, var_o);
                        require(memory[(memory[0x40] - 0x20)]);
                        return address(var_p);
                    }
                } else {
                    return 0;
                }
            } else {
                return 0;
            }
        } else {
            return 0;
        }
    }
    
    /// @custom:selector    0x313ce567
    /// @custom:signature   Unresolved_313ce567() public view returns (uint256)
    function Unresolved_313ce567() public view returns (uint256) {
        return store_i;
    }
    
    /// @custom:selector    0x3f4ba83a
    /// @custom:signature   Unresolved_3f4ba83a() public
    function Unresolved_3f4ba83a() public {
        require(msg.sender == unresolved_8da5cb5b);
        require(store_g);
        store_j = 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00 & store_j;
        emit Event_7805862f();
    }
    
    /// @custom:selector    0x460c79c1
    /// @custom:signature   Unresolved_460c79c1(uint256 arg0, uint256 arg1) public view
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_460c79c1(uint256 arg0, uint256 arg1) public view {
        uint256 var_c = msg.data[0x20 + (0x04 + arg0):0x20 + (0x04 + arg0) + msg.data[0x04 + arg0]];
        require(storage_map_f[msg.sender].field_0 == 0x01);
        require(!store_g);
        if (!uint8(store_k / 0x0100)) {
            require(uint8(store_k / 0x0100));
        } else {
            require(!store_l);
            require(store_m <= arg1);
            if (arg1 - store_m) {
                require((arg1 - store_m) * store_n / (arg1 - store_m) == store_n);
                require(store_m > 0);
            }
        }
    }
    
    /// @custom:selector    0x4e0d6e18
    /// @custom:signature   Unresolved_4e0d6e18(address arg0, uint256 arg1, uint256 arg2, uint256 arg3, uint256 arg4, uint256 arg5, uint256 arg6, uint256 arg7) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    /// @param              arg5 ["uint256", "bytes32", "int256"]
    /// @param              arg6 ["uint256", "bytes32", "int256"]
    /// @param              arg7 ["uint256", "bytes32", "int256"]
    function Unresolved_4e0d6e18(address arg0, uint256 arg1, uint256 arg2, uint256 arg3, uint256 arg4, uint256 arg5, uint256 arg6, uint256 arg7) public {
        uint256 var_c = msg.data[0x20 + (0x04 + arg7):0x20 + (0x04 + arg7) + msg.data[0x04 + arg7]];
        uint256 var_a = var_a + 0x0180;
        require(storage_map_f[msg.sender].field_0 == 0x01);
        require(!store_g);
        uint256 var_a = 0x20 + (0x20 + (0x20 + (0x20 + (0x01 + (0x20 + (var_w + (0x04 + (0x20 + var_a))))))));
        if (uint8(var_ae) >= 0x1b && var_w < 0x20) {
            uint256 var_a = 0x20 + var_a;
            address var_ao = ecrecover(keccak256(memory[var_a:var_a + (var_w + var_a - var_a)]), uint8(var_ae), var_al, var_an);
            require(memory[(memory[0x40] - 0x20)]);
            if (arg0 != address(var_ao)) {
                require(arg0 == address(var_ao));
                require(store_b.code.length);
                (bool success, bytes memory ret0) = address(store_b).Unresolved_23b872dd{ value: 0 }(arg0, address(this), arg2, var_as); // call
                require(success);
                if (bankroll) {
                    require(bankroll * unresolved_f3309707 / bankroll == unresolved_f3309707);
                    require(0x64 > 0);
                }
            }
        }
    }
    
    /// @custom:selector    0x54fd4d50
    /// @custom:signature   Unresolved_54fd4d50() public view returns (uint256)
    function Unresolved_54fd4d50() public view returns (uint256) {
        return store_o;
    }
    
    /// @custom:selector    0x5c975abb
    /// @custom:signature   Unresolved_5c975abb() public view returns (bool)
    function Unresolved_5c975abb() public view returns (bool) {
        return store_g;
    }
    
    /// @custom:selector    0x71061b0e
    /// @custom:signature   Unresolved_71061b0e(uint256 arg0) public returns (bool)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_71061b0e(uint256 arg0) public returns (bool) {
        require(msg.sender == unresolved_8da5cb5b);
        unresolved_f3309707 = arg0;
        return true;
    }
    
    /// @custom:selector    0x8456cb59
    /// @custom:signature   Unresolved_8456cb59() public
    function Unresolved_8456cb59() public {
        require(msg.sender == unresolved_8da5cb5b);
        require(!store_g);
        store_j = 0x01 | 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00 & store_j;
        emit Event_6985a022();
    }
    
    /// @custom:selector    0xabf163b5
    /// @custom:signature   Unresolved_abf163b5(address arg0) public view returns (bool)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_abf163b5(address arg0) public view returns (bool) {
        return storage_map_f[arg0].field_0;
    }
    
    /// @custom:selector    0xb05345e4
    /// @custom:signature   Unresolved_b05345e4(uint256 arg0, uint256 arg1, uint256 arg2) public pure returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    function Unresolved_b05345e4(uint256 arg0, uint256 arg1, uint256 arg2) public pure returns (uint256) {
        require(arg2 <= arg1);
        require(0x0a ** (arg1 - arg2) > 0);
        if (0x0a ** (arg1 - arg2)) {
            return arg0 / 0x0a ** (arg1 - arg2);
        }
    }
    
    /// @custom:selector    0xba7b33ad
    /// @custom:signature   Unresolved_ba7b33ad(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3, uint256 arg4, uint256 arg5) public pure returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    /// @param              arg5 ["uint256", "bytes32", "int256"]
    function Unresolved_ba7b33ad(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3, uint256 arg4, uint256 arg5) public pure returns (uint256) {
        uint256 var_a = var_a + (0x20 + (0x1f + msg.data[0x04 + arg0]) / 0x20 * 0x20);
        uint256 var_c = msg.data[0x20 + (0x04 + arg0):0x20 + (0x04 + arg0) + msg.data[0x04 + arg0]];
        uint256 var_a = 0x20 + (0x20 + (0x20 + (0x20 + (0x01 + (0x20 + (var_h + (0x04 + (0x20 + var_a))))))));
        return keccak256(memory[var_a:var_a + (var_h + var_a - var_a)]);
    }
    
    /// @custom:selector    0xd0038c71
    /// @custom:signature   Unresolved_d0038c71(uint256 arg0, uint256 arg1) public view
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_d0038c71(uint256 arg0, uint256 arg1) public view {
        uint256 var_c = msg.data[0x20 + (0x04 + arg0):0x20 + (0x04 + arg0) + msg.data[0x04 + arg0]];
        require(storage_map_f[msg.sender].field_0 == 0x01);
        require(!store_g);
        require(!uint8(store_k / 0x0100));
        require(arg1 <= store_m);
        if (store_m - arg1) {
            require((store_m - arg1) * store_n / (store_m - arg1) == store_n);
            require(store_m > 0);
        }
    }
    
    /// @custom:selector    0xd1c554ea
    /// @custom:signature   Unresolved_d1c554ea(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3, uint256 arg4, uint256 arg5) public pure returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    /// @param              arg5 ["uint256", "bytes32", "int256"]
    function Unresolved_d1c554ea(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3, uint256 arg4, uint256 arg5) public pure returns (uint256) {
        uint256 var_a = var_a + (0x20 + (0x1f + msg.data[0x04 + arg0]) / 0x20 * 0x20);
        uint256 var_c = msg.data[0x20 + (0x04 + arg0):0x20 + (0x04 + arg0) + msg.data[0x04 + arg0]];
        uint256 var_a = 0x20 + (0x20 + (0x20 + (0x20 + (0x01 + (0x20 + (var_h + (0x04 + (0x20 + var_a))))))));
        return keccak256(memory[var_a:var_a + (var_h + var_a - var_a)]);
    }
    
    /// @custom:selector    0xd1f8ad91
    /// @custom:signature   Unresolved_d1f8ad91(address arg0, uint256 arg1) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_d1f8ad91(address arg0, uint256 arg1) public {
        require(msg.sender == unresolved_8da5cb5b);
        require(arg0 != 0);
        storage_map_f[arg0] = arg1 | 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00 & storage_map_f[arg0];
    }
    
    /// @custom:selector    0xf2fde38b
    /// @custom:signature   Unresolved_f2fde38b(address arg0) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_f2fde38b(address arg0) public {
        require(msg.sender == unresolved_8da5cb5b);
        require(arg0 != 0);
        store_p = arg0 | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_p;
    }
    
    /// @custom:selector    0xfbfb122c
    /// @custom:signature   Unresolved_fbfb122c(uint256 arg0) public returns (bool)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_fbfb122c(uint256 arg0) public returns (bool) {
        require(msg.sender == unresolved_8da5cb5b);
        require(store_b.code.length);
        (bool success, bytes memory ret0) = address(store_b).Unresolved_a9059cbb{ value: 0 }(unresolved_8da5cb5b); // call
        require(success);
        require(arg0 <= bankroll);
        bankroll -= arg0;
        return true;
    }
}
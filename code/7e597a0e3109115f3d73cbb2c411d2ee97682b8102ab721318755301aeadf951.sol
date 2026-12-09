// heimdall 0.9.2 (decompile), runtime code of 0xe9be165abb896f09d9569e1769a4f92242a1bd26, read at block 26,590,000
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
    
    uint256 public unresolved_18160ddd; // storage slot: 0x02
    bytes32 store_m; // storage slot: 0x05
    bytes32 store_n; // storage slot: 0x06
    address public unresolved_fbfa77cf; // storage slot: 0x08
    bytes32 store_f; // storage slot: 0x08
    uint256 public seriesId; // storage slot: 0x09
    uint256 public unresolved_4216f806; // storage slot: 0x0a
    uint256 store_i; // storage slot: 0x0b
    bytes32 store_e; // storage slot: 0x0d
    uint8 store_d; // storage slot: 0x0d
    bytes32 store_j; // storage slot: 0x0175b7a638427703f0dbe7bb9bbf987a2551717b34e79f33b5b1008d1fa01db9
    
    mapping(address => uint256) public unresolved_70a08231; // storage slot: 0x00
    mapping(address => mapping(address => uint256)) public unresolved_dd62ed3e; // storage slot: 0x01
    mapping(address => uint256) public unresolved_7ecebe00; // storage slot: 0x07
    
    error CustomError_00000000();
    event Event_8c5be1e5();
    event Transfer(address, address, uint256);
    
    /// @custom:selector    0x79cc6790
    /// @custom:signature   burnFrom(address arg0, uint256 arg1) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function burnFrom(address arg0, uint256 arg1) public payable {
        require(msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc >= 0x40);
        require(!(arg0 - arg0));
        require(!(msg.sender - unresolved_fbfa77cf), CustomError_8d1af8bd());
        require(arg0, CustomError_96c6fd1e());
        require(unresolved_70a08231[arg0] >= arg1, CustomError_e450d38c());
        unresolved_70a08231[arg0] -= arg1;
        unresolved_18160ddd -= arg1;
        emit Transfer(arg0, 0, arg1);
    }
    
    /// @custom:selector    0x7a1ac61e
    /// @custom:signature   initialize(address arg0, uint256 arg1, uint256 arg2) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    function initialize(address arg0, uint256 arg1, uint256 arg2) public payable {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x60);
        require(!(arg0 - arg0));
        require(!store_d, CustomError_0dc149f0());
        require(arg0, CustomError_d92e233d());
        require(!(msg.sender - arg0), CustomError_b45be642());
        (bool success, bytes memory ret0) = address(arg0).base(); // staticcall
        require(success);
        if (!success) {
            (bool success, bytes memory ret0) = address(0).Unresolved_95d89b41(var_b); // staticcall
            require(success);
            (bool success, bytes memory ret0) = address(arg0).quote(); // staticcall
            require(success);
            if (success) {
                if (!(var_c + 0x20 > 0xffffffffffffffff | var_c + 0x20 < var_c)) {
                    uint256 var_c = var_c + 0x20;
                    require(var_c + 0x20 - var_c >= 0x20);
                    require(var_f - address(var_f));
                }
            } else {
                (bool success, bytes memory ret0) = address(0).Unresolved_95d89b41(var_b); // staticcall
                require(success);
                if (success) {
                    if (!(var_c + (ret0.length + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) > 0xffffffffffffffff | var_c + (ret0.length + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < var_c)) {
                        uint256 var_c = var_c + (ret0.length + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
                        require(var_c + ret0.length - var_c >= 0x20);
                        require(var_f <= 0xffffffffffffffff);
                        require(var_c + var_f + 0x1f < var_c + ret0.length);
                        if (var_g <= 0xffffffffffffffff && !(var_c + (0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + var_g) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) > 0xffffffffffffffff | var_c + (0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + var_g) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < var_c)) {
                            uint256 var_c = var_c + (0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + var_g) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
                            require(var_c + var_f + var_g + 0x20 <= var_c + ret0.length);
                        }
                    }
                } else {
                    if (0x4e487b7100000000000000000000000000000000000000000000000000000000 && 0x4e487b7100000000000000000000000000000000000000000000000000000000) {
                        if (0x4e487b7100000000000000000000000000000000000000000000000000000000 > 0x10) {
                            require(0, CustomError_bcecb64a());
                            store_e = 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00 & store_e | 0x01;
                            store_f = store_f & 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 | arg0;
                            seriesId = arg1;
                            unresolved_4216f806 = arg2;
                            if (0x4e487b7100000000000000000000000000000000000000000000000000000000 <= 0xffffffffffffffff && (store_i >> 0x01 < 0x20 != (store_i & 0x01) && 0x01 == (0x0b > 0x1f))) {
                                store_j = ~(type(uint256).max >> (0x0b << 0x03 & 0xf8)) & var_j;
                                store_i = (0x0b << 0x01) + 0x01;
                            }
                        } else {
                            require(0 < 0x4e487b7100000000000000000000000000000000000000000000000000000000, CustomError_bcecb64a());
                        }
                    }
                }
            }
        }
    }
    
    /// @custom:selector    0x06fdde03
    /// @custom:signature   Unresolved_06fdde03() public view
    function Unresolved_06fdde03() public view {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0);
        if (!(unresolved_4216f806 / 0x0de0b6b3a7640000) && (0 <= 0xffffffffffffffff && !(var_c + 0x20 > 0xffffffffffffffff | var_c + 0x20 < var_c))) {
            uint256 var_c = var_c + 0x20;
        }
    }
    
    /// @custom:selector    0x095ea7b3
    /// @custom:signature   Unresolved_095ea7b3(address arg0, uint256 arg1) public payable returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_095ea7b3(address arg0, uint256 arg1) public payable returns (uint256) {
        require(msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc >= 0x40);
        require(!(arg0 - arg0));
        require(msg.sender, CustomError_e602df05());
        require(arg0, CustomError_94280d62());
        unresolved_dd62ed3e[msg.sender][arg0] = arg1;
        emit Event_8c5be1e5(msg.sender, arg0, arg1);
        return 0x01;
    }
    
    /// @custom:selector    0x23b872dd
    /// @custom:signature   Unresolved_23b872dd(address arg0, address arg1, uint256 arg2) public payable returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    function Unresolved_23b872dd(address arg0, address arg1, uint256 arg2) public payable returns (uint256) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x60);
        require(!(arg0 - arg0));
        require(!(arg1 - arg1));
        if (unresolved_dd62ed3e[arg0][msg.sender] < type(uint256).max) {
            require(unresolved_dd62ed3e[arg0][msg.sender] >= arg2, CustomError_fb8f41b2());
            require(arg0, CustomError_e602df05());
            require(msg.sender, CustomError_94280d62());
            unresolved_dd62ed3e[arg0][msg.sender] -= arg2;
            revert CustomError_96c6fd1e();
        } else {
            require(arg0, CustomError_96c6fd1e());
            require(arg1, CustomError_ec442f05());
            require(unresolved_70a08231[arg0] >= arg2, CustomError_e450d38c());
            unresolved_70a08231[arg0] -= arg2;
            unresolved_70a08231[arg1] += arg2;
            emit Transfer(arg0, arg1, arg2);
            return 0x01;
        }
    }
    
    /// @custom:selector    0x3644e515
    /// @custom:signature   Unresolved_3644e515() public view returns (uint256)
    function Unresolved_3644e515() public view returns (uint256) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0);
        if (0xe9be165abb896f09d9569e1769a4f92242a1bd26 == address(this)) {
            if (block.chainid != 0x01) {
                if (!(var_g + 0xc0 > 0xffffffffffffffff | var_g + 0xc0 < var_g)) {
                    uint256 var_g = var_g + 0xc0;
                    return keccak256(memory[var_g + 0x20:var_g + 0x20 + var_k]);
                }
            } else {
                return 0x0b5ac003561eed8fee8471c50b5de9375fb14af97768cc75a404ed38bf6207bc;
            }
        } else {
            return 0x0b5ac003561eed8fee8471c50b5de9375fb14af97768cc75a404ed38bf6207bc;
        }
    }
    
    /// @custom:selector    0x40c10f19
    /// @custom:signature   Unresolved_40c10f19(address arg0, uint256 arg1) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_40c10f19(address arg0, uint256 arg1) public payable {
        require(msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc >= 0x40);
        require(!(arg0 - arg0));
        require(!(msg.sender - unresolved_fbfa77cf), CustomError_8d1af8bd());
        require(arg0, CustomError_ec442f05());
        if (unresolved_18160ddd <= unresolved_18160ddd + arg1) {
            unresolved_18160ddd += arg1;
            unresolved_70a08231[arg0] += arg1;
            emit Transfer(0, arg0, arg1);
        }
    }
    
    /// @custom:selector    0x84b0196e
    /// @custom:signature   Unresolved_84b0196e() public view
    function Unresolved_84b0196e() public view {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0);
        require(0x576865656c5661756c745368617265000000000000000000000000000000000f == 0xff, CustomError_b3512b0c());
        if (store_m >> 0x01 < 0x20 != (store_m & 0x01) && !(var_d + (0x20 + var_d - var_d + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) > 0xffffffffffffffff | var_d + (0x20 + var_d - var_d + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < var_d)) {
            uint256 var_d = var_d + (0x20 + var_d - var_d + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
            if (0x3100000000000000000000000000000000000000000000000000000000000001 == 0xff) {
                if (store_n >> 0x01 < 0x20 != (store_n & 0x01) && (0x01 == (store_n & 0x01) && !(var_d + (0x20 + var_d - var_d + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) > 0xffffffffffffffff | var_d + (0x20 + var_d - var_d + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < var_d))) {
                    uint256 var_d = var_d + (0x20 + var_d - var_d + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
                }
            } else {
                require(0x01 <= 0x1f, CustomError_b3512b0c());
            }
        }
    }
    
    /// @custom:selector    0x95d89b41
    /// @custom:signature   Unresolved_95d89b41() public view
    function Unresolved_95d89b41() public view {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0);
        if (!(unresolved_4216f806 / 0x0de0b6b3a7640000) && (0 <= 0xffffffffffffffff && !(var_c + 0x20 > 0xffffffffffffffff | var_c + 0x20 < var_c))) {
            uint256 var_c = var_c + 0x20;
        }
    }
    
    /// @custom:selector    0xa9059cbb
    /// @custom:signature   Unresolved_a9059cbb(address arg0, uint256 arg1) public payable returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_a9059cbb(address arg0, uint256 arg1) public payable returns (uint256) {
        require(msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc >= 0x40);
        require(!(arg0 - arg0));
        require(msg.sender, CustomError_96c6fd1e());
        require(arg0, CustomError_ec442f05());
        require(unresolved_70a08231[msg.sender] >= arg1, CustomError_e450d38c());
        unresolved_70a08231[msg.sender] -= arg1;
        unresolved_70a08231[arg0] += arg1;
        emit Transfer(msg.sender, arg0, arg1);
        return 0x01;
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
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0xe0);
        require(!(arg0 - arg0));
        require(!(arg1 - arg1));
        require(!(arg4 - uint8(arg4)));
        require(block.timestamp <= arg3, CustomError_62791302());
        unresolved_7ecebe00[var_f] += 0x01;
        if (!(var_k + 0xe0 > 0xffffffffffffffff | var_k + 0xe0 < var_k)) {
            uint256 var_k = var_k + 0xe0;
            if (0xe9be165abb896f09d9569e1769a4f92242a1bd26 == address(this) && (block.chainid != 0x01 && !(var_k + 0xc0 > 0xffffffffffffffff | var_k + 0xc0 < var_k))) {
                uint256 var_k = var_k + 0xc0;
                if (arg6 > 0x7fffffffffffffffffffffffffffffff5d576e7357a4501ddfe92f46681b20a0) {
                    require(0x03 >= 0x04, CustomError_d78bce0c());
                } else {
                    var_s = keccak256(memory[var_k:var_k + 0x42]);
                    require(memory[0x20]);
                }
            }
        }
    }
}
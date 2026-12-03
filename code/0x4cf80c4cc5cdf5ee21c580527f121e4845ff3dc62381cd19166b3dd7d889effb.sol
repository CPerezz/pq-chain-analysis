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
    uint256 public constant unresolved_313ce567 = 8;
    
    bytes public unresolved_e8a3d485; // storage slot: 0x00
    address public unresolved_8da5cb5b; // storage slot: 0x01
    bytes32 store_h; // storage slot: 0x01
    uint256 public unresolved_18160ddd; // storage slot: 0x04
    string public unresolved_06fdde03; // storage slot: 0x05
    string public unresolved_95d89b41; // storage slot: 0x06
    address public primarySaleRecipient; // storage slot: 0x08
    bytes32 store_f; // storage slot: 0x08
    uint256 store_j; // storage slot: 0x1d281c488dae143b6ea4122e80c65059929950b9c32f17fc57be22089d9c3b00
    
    mapping(address => uint256) public unresolved_70a08231; // storage slot: 0x02
    mapping(address => mapping(address => uint256)) storage_map_c; // storage slot: 0x03
    mapping(address => bytes32) storage_map_i; // storage slot: 0x07
    mapping(uint256 => uint8) storage_map_m; // storage slot: 0x09
    
    error ContractMetadataUnauthorized();
    event ContractURIUpdated(string, string);
    event Event_8c5be1e5();
    event OwnerUpdated(address, address);
    event PrimarySaleRecipientUpdated(address);
    event Transfer(address, address, uint256);
    
    /// @custom:selector    0x79cc6790
    /// @custom:signature   burnFrom(address arg0, uint256 arg1) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function burnFrom(address arg0, uint256 arg1) public {
        require(true);
        require(msg.sender == unresolved_8da5cb5b, "Not authorized to burn.");
        require(unresolved_70a08231[arg0] >= arg1, "not enough balance");
        if (storage_map_c[arg0][msg.sender] - arg1 <= storage_map_c[arg0][msg.sender]) {
            require(arg0, "ERC20: approve from the zero address");
            require(msg.sender, "ERC20: approve to the zero address");
            storage_map_c[arg0][msg.sender] = 0;
            emit Event_8c5be1e5(arg0, msg.sender, 0);
            require(arg0, "ERC20: approve from the zero address");
            require(msg.sender, "ERC20: approve to the zero address");
            storage_map_c[arg0][msg.sender] -= arg1;
            emit Event_8c5be1e5(arg0, msg.sender, storage_map_c[arg0][msg.sender] - arg1);
            require(arg0, "ERC20: burn from the zero address");
            require(unresolved_70a08231[arg0] >= arg1, "ERC20: burn amount exceeds balance");
            unresolved_70a08231[arg0] -= arg1;
            if (unresolved_18160ddd - arg1 <= unresolved_18160ddd) {
                unresolved_18160ddd -= arg1;
                emit Transfer(arg0, 0, arg1);
            }
        }
    }
    
    /// @custom:selector    0x449a52f8
    /// @custom:signature   mintTo(address arg0, uint256 arg1) public view
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function mintTo(address arg0, uint256 arg1) public view {
        require(true);
        require(msg.sender == unresolved_8da5cb5b, "Not authorized to mint.");
        require(0 - arg1, "Minting zero tokens.");
        require(arg0, "ERC20: mint to the zero address");
    }
    
    /// @custom:selector    0x6f4f2837
    /// @custom:signature   setPrimarySaleRecipient(address arg0) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function setPrimarySaleRecipient(address arg0) public {
        require(true);
        require(msg.sender == unresolved_8da5cb5b, CustomError_7260843c());
        require(arg0, CustomError_3df2b0dc());
        store_f = arg0 | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_f;
        emit PrimarySaleRecipientUpdated(arg0);
    }
    
    /// @custom:selector    0x095ea7b3
    /// @custom:signature   Unresolved_095ea7b3(address arg0, uint256 arg1) public returns (bool)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_095ea7b3(address arg0, uint256 arg1) public returns (bool) {
        require(true);
        require(msg.sender, "ERC20: approve from the zero address");
        require(arg0, "ERC20: approve to the zero address");
        storage_map_c[msg.sender][arg0] = arg1;
        emit Event_8c5be1e5(msg.sender, arg0, arg1);
        return true;
    }
    
    /// @custom:selector    0x13af4035
    /// @custom:signature   Unresolved_13af4035(address arg0) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_13af4035(address arg0) public {
        require(true);
        require(msg.sender == unresolved_8da5cb5b, CustomError_2d997396());
        store_h = arg0 | store_h & 0xffffffffffffffffffffffff0000000000000000000000000000000000000000;
        emit OwnerUpdated(unresolved_8da5cb5b, arg0);
    }
    
    /// @custom:selector    0x23b872dd
    /// @custom:signature   Unresolved_23b872dd(address arg0) public pure
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_23b872dd(address arg0) public pure {
        require(true);
    }
    
    /// @custom:selector    0x3644e515
    /// @custom:signature   Unresolved_3644e515() public view returns (uint256)
    function Unresolved_3644e515() public view returns (uint256) {
        if (0xb395c7f6e936e3d6ae96ab31e3f69ad37328ceb3 != address(this)) {
            return 0x15f39fef21baf08061601d6a17b10ab6f95fef2b1401109e8968707caa7c6de4;
        } else {
            if (block.chainid != 0x01) {
                if ((unresolved_06fdde03 & 0x01) - (unresolved_06fdde03 >> 0x01 < 0x20)) {
                    uint256 var_b = var_b + (0x20 + (0x1f + (unresolved_06fdde03 >> 0x01)) / 0x20 * 0x20);
                    if ((unresolved_06fdde03 & 0x01) - (unresolved_06fdde03 >> 0x01 < 0x20)) {
                        uint256 var_b = 0xc0 + var_b;
                        return keccak256(memory[0x20 + var_b:0x20 + var_b + var_e]);
                    }
                }
            } else {
                return 0x15f39fef21baf08061601d6a17b10ab6f95fef2b1401109e8968707caa7c6de4;
            }
        }
    }
    
    /// @custom:selector    0x39509351
    /// @custom:signature   Unresolved_39509351(address arg0, uint256 arg1) public returns (bool)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_39509351(address arg0, uint256 arg1) public returns (bool) {
        require(true);
        if (storage_map_c[msg.sender][arg0] <= arg1 + storage_map_c[msg.sender][arg0]) {
            require(msg.sender, "ERC20: approve from the zero address");
            require(arg0, "ERC20: approve to the zero address");
            storage_map_c[msg.sender][arg0] += arg1;
            emit Event_8c5be1e5(msg.sender, arg0, arg1 + storage_map_c[msg.sender][arg0]);
            return true;
        }
    }
    
    /// @custom:selector    0x42966c68
    /// @custom:signature   Unresolved_42966c68(uint256 arg0) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_42966c68(uint256 arg0) public {
        require(arg0 <= unresolved_70a08231[msg.sender], "not enough balance");
        require(msg.sender, "ERC20: burn from the zero address");
        require(unresolved_70a08231[msg.sender] >= arg0, "ERC20: burn amount exceeds balance");
        unresolved_70a08231[msg.sender] -= arg0;
        if (unresolved_18160ddd - arg0 <= unresolved_18160ddd) {
            unresolved_18160ddd -= arg0;
            emit Transfer(msg.sender, 0, arg0);
        }
    }
    
    /// @custom:selector    0x7ecebe00
    /// @custom:signature   Unresolved_7ecebe00(address arg0) public view returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_7ecebe00(address arg0) public view returns (uint256) {
        require(true);
        return storage_map_i[arg0];
    }
    
    /// @custom:selector    0x8f0fefbb
    /// @custom:signature   Unresolved_8f0fefbb(uint256 arg0, address arg1, uint256 arg2, uint256 arg3, address arg4, address arg5, address arg6, uint256 arg7, uint256 arg8) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg5 ["address", "uint128", "bytes16", "int128"]
    /// @param              arg6 ["address", "uint128", "bytes16", "int128"]
    /// @param              arg7 ["uint256", "bytes32", "int256"]
    /// @param              arg8 ["uint256", "bytes32", "int256"]
    function Unresolved_8f0fefbb(uint256 arg0, address arg1, uint256 arg2, uint256 arg3, address arg4, address arg5, address arg6, uint256 arg7, uint256 arg8) public payable {
        require(arg8 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg8] <= 0xffffffffffffffff);
        require(store_j - 0x02, "ReentrancyGuard: reentrant call");
        store_j = 0x02;
        require(arg2, "Minting zero tokens.");
        uint256 var_a = var_a + (0x20 + (0x1f + msg.data[0x04 + arg8]) / 0x20 * 0x20);
        require(0x20 >= 0x20);
        require(arg0 == address(arg0));
        require(0x20 >= 0x20);
        require(true);
        require(0x20 >= 0x20);
        require(true);
        require(0x20 >= 0x20);
        require(arg5 == uint128(arg5));
        require(0x20 >= 0x20);
        require(arg6 == uint128(arg6));
        uint256 var_a = 0x0140 + var_a;
        if (0xb395c7f6e936e3d6ae96ab31e3f69ad37328ceb3 == address(this)) {
            uint256 var_a = var_a + 0xc0;
            uint256 var_a = var_a + 0x20;
            require(memory[0x20]);
            if (0 <= 0x04 && 0 <= 0x04) {
                if (0 <= 0x04) {
                    require(0 > 0x04, "Invalid request");
                    revert("ECDSA: invalid signature length");
                }
                revert("ECDSA: invalid signature");
            }
        }
    }
    
    /// @custom:selector    0x938e3d7b
    /// @custom:signature   Unresolved_938e3d7b(uint256 arg0) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_938e3d7b(uint256 arg0) public {
        require(arg0 <= 0xffffffffffffffff);
        if (msg.data[0x04 + arg0] <= 0xffffffffffffffff && !(var_a + (0x3f + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & msg.data[0x04 + arg0] + 0x1f) & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < var_a | var_a + (0x3f + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & msg.data[0x04 + arg0] + 0x1f) & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) > 0xffffffffffffffff)) {
            require(msg.sender == unresolved_8da5cb5b, CustomError_9f7f0925());
            if ((unresolved_e8a3d485 & 0x01) - (unresolved_e8a3d485 >> 0x01 < 0x20)) {
                uint256 var_a = var_a + (0x20 + (0x1f + (unresolved_e8a3d485 >> 0x01)) / 0x20 * 0x20);
                if ((unresolved_e8a3d485 & 0x01) - (unresolved_e8a3d485 >> 0x01 < 0x20) && (var_g <= 0xffffffffffffffff && ((unresolved_e8a3d485 & 0x01) - (unresolved_e8a3d485 >> 0x01 < 0x20) && var_g > 0x1f == 0x01))) {
                    unresolved_e8a3d485[0] = ~(type(uint256).max >> (0xf8 & var_g << 0x03)) & var_h;
                    unresolved_e8a3d485 = (var_g << 0x01) + 0x01;
                    emit ContractURIUpdated(0x40, 0x20 + ((0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + var_g) + (var_a + 0x40)) - var_a, var_g, var_g);
                }
            }
        }
    }
    
    /// @custom:selector    0xa457c2d7
    /// @custom:signature   Unresolved_a457c2d7(address arg0, uint256 arg1) public returns (bool)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_a457c2d7(address arg0, uint256 arg1) public returns (bool) {
        require(true);
        require(storage_map_c[msg.sender][arg0] >= arg1, "ERC20: decreased allowance below zero");
        require(msg.sender, "ERC20: approve from the zero address");
        require(arg0, "ERC20: approve to the zero address");
        storage_map_c[msg.sender][arg0] -= arg1;
        emit Event_8c5be1e5(msg.sender, arg0, storage_map_c[msg.sender][arg0] - arg1);
        return true;
    }
    
    /// @custom:selector    0xa9059cbb
    /// @custom:signature   Unresolved_a9059cbb(address arg0, uint256 arg1) public returns (bool)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_a9059cbb(address arg0, uint256 arg1) public returns (bool) {
        require(true);
        require(msg.sender, "ERC20: transfer from the zero address");
        require(arg0, "ERC20: transfer to the zero address");
        require(unresolved_70a08231[msg.sender] >= arg1, "ERC20: transfer amount exceeds balance");
        unresolved_70a08231[msg.sender] -= arg1;
        if (unresolved_70a08231[arg0] <= arg1 + unresolved_70a08231[arg0]) {
            unresolved_70a08231[arg0] += arg1;
            emit Transfer(msg.sender, arg0, arg1);
            return true;
        }
    }
    
    /// @custom:selector    0xac9650d8
    /// @custom:signature   Unresolved_ac9650d8(uint256 arg0, uint256 arg1) public returns (bytes memory)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_ac9650d8(uint256 arg0, uint256 arg1) public returns (bytes memory) {
        require(arg0 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg0] <= 0xffffffffffffffff);
        if (msg.data[0x04 + arg0] <= 0xffffffffffffffff) {
            uint256 var_b = var_b + (0x20 + 0x20 * msg.data[0x04 + arg0]);
            if (0 >= msg.data[0x04 + arg0]) {
                return abi.encodePacked(0x20, var_e);
            } else {
                if (!0) {
                    if (0 < msg.data[0x04 + arg0]) {
                        require(msg.data[0x20 + (0x04 + arg0)] < msg.data.length - (0x20 + (0x04 + arg0)) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe1);
                        require(msg.data[0x20 + (0x04 + arg0) + msg.data[0x20 + (0x04 + arg0)]] <= 0xffffffffffffffff);
                        require(0x20 + (0x20 + (0x04 + arg0) + msg.data[0x20 + (0x04 + arg0)]) <= msg.data.length - msg.data[0x20 + (0x04 + arg0) + msg.data[0x20 + (0x04 + arg0)]]);
                    }
                } else {
                    if (0 < msg.data[0x04 + arg0]) {
                        require(msg.data[0x20 + (0x04 + arg0)] < msg.data.length - (0x20 + (0x04 + arg0)) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe1);
                        require(msg.data[0x20 + (0x04 + arg0) + msg.data[0x20 + (0x04 + arg0)]] <= 0xffffffffffffffff);
                        require(0x20 + (0x20 + (0x04 + arg0) + msg.data[0x20 + (0x04 + arg0)]) <= msg.data.length - msg.data[0x20 + (0x04 + arg0) + msg.data[0x20 + (0x04 + arg0)]]);
                        uint256 var_b = 0x60 + var_b;
                        (bool success, bytes memory ret0) = address(address(this)).Unresolved_(memory[var_b:var_b + (var_e + var_b - var_b)]); // delegatecall
                        if (ret0.length == 0) {
                            if (!success) {
                                require(var_k, "\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0");
                            } else {
                                require(0 - var_k, "Address: call to non-contract");
                            }
                        } else {
                            require(!success, "Address: call to non-contract");
                        }
                    }
                }
            }
        }
    }
    
    /// @custom:selector    0xc1b606e2
    /// @custom:signature   Unresolved_c1b606e2(uint256 arg0, address arg1, uint256 arg2, uint256 arg3, address arg4, address arg5, address arg6, uint256 arg7, uint256 arg8) public returns (bool)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg5 ["address", "uint128", "bytes16", "int128"]
    /// @param              arg6 ["address", "uint128", "bytes16", "int128"]
    /// @param              arg7 ["uint256", "bytes32", "int256"]
    /// @param              arg8 ["uint256", "bytes32", "int256"]
    function Unresolved_c1b606e2(uint256 arg0, address arg1, uint256 arg2, uint256 arg3, address arg4, address arg5, address arg6, uint256 arg7, uint256 arg8) public returns (bool) {
        require(arg8 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg8] <= 0xffffffffffffffff);
        uint256 var_a = var_a + (0x20 + (0x1f + msg.data[0x04 + arg8]) / 0x20 * 0x20);
        require(0x20 >= 0x20);
        require(arg0 == address(arg0));
        require(0x20 >= 0x20);
        require(true);
        require(0x20 >= 0x20);
        require(true);
        require(0x20 >= 0x20);
        require(arg5 == uint128(arg5));
        require(0x20 >= 0x20);
        require(arg6 == uint128(arg6));
        uint256 var_a = 0x0140 + var_a;
        if (0xb395c7f6e936e3d6ae96ab31e3f69ad37328ceb3 == address(this)) {
            uint256 var_a = var_a + 0xc0;
            uint256 var_a = var_a + 0x20;
            require(memory[0x20]);
            if (0 <= 0x04 && (0 <= 0x04 && (0 <= 0x04 && 0 <= 0x04))) {
                if (storage_map_m[arg7].field_0) {
                    return abi.encodePacked(!storage_map_m[arg7].field_0, address(var_ah));
                } else {
                    return abi.encodePacked(address(var_ah) == unresolved_8da5cb5b, address(var_ah));
                }
            }
        }
    }
    
    /// @custom:selector    0xd505accf
    /// @custom:signature   Unresolved_d505accf(address arg0) public pure
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_d505accf(address arg0) public pure {
        require(true);
    }
    
    /// @custom:selector    0xdd62ed3e
    /// @custom:signature   Unresolved_dd62ed3e(address arg0) public pure
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_dd62ed3e(address arg0) public pure {
        require(true);
    }
}
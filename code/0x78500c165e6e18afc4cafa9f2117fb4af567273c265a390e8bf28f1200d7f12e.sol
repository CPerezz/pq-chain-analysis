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
    address store_a; // storage slot: 0x00
    bytes32 store_e; // storage slot: 0x00
    address public pendingAdmin; // storage slot: 0x01
    bytes32 store_f; // storage slot: 0x01
    bytes32 tstore_a; // storage slot: unknown
    
    mapping(address => bytes32) storage_map_b; // storage slot: 0x02
    mapping(address => bytes32) storage_map_d; // storage slot: 0x03
    
    error CustomError_00000000();
    
    /// @custom:selector    0xe7e31e7a
    /// @custom:signature   addSpender(address arg0) public payable returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function addSpender(address arg0) public payable returns (uint256) {
        require(msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc >= 0x20);
        require(!(arg0 - arg0));
        require(!(msg.sender - store_a), CustomError_7bfa4b9f());
        require(arg0, CustomError_d92e233d());
        require(!storage_map_b[arg0].field_0, CustomError_3291576b());
        storage_map_b[arg0] = storage_map_b[arg0] & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00 | 0x01;
        return ;
    }
    
    /// @custom:selector    0x1f9119b0
    /// @custom:signature   adminWithdraw(address arg0, address arg1, uint256 arg2) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    function adminWithdraw(address arg0, address arg1, uint256 arg2) public payable {
        require(msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc >= 0x60);
        require(!(arg0 - arg0));
        require(!(arg1 - arg1));
        require(!(msg.sender - store_a), CustomError_7bfa4b9f());
        require(!uint8(tstore_a), CustomError_ab143c06());
        tstore_a = tstore_a & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00 | 0x01;
        require(arg1, CustomError_d92e233d());
        require(arg2, CustomError_1f2a2005());
        (bool success, bytes memory ret0) = address(arg0).Unresolved_a9059cbb(arg1); // call
        require(success);
        if (ret0.length) {
            require(var_f, CustomError_90b8ec18());
        }
        tstore_a = tstore_a & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00;
    }
    
    /// @custom:selector    0x9273a69a
    /// @custom:signature   adminWithdrawETH(address arg0, uint256 arg1) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function adminWithdrawETH(address arg0, uint256 arg1) public payable {
        require(msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc >= 0x40);
        require(!(arg0 - arg0));
        require(!(msg.sender - store_a), CustomError_7bfa4b9f());
        require(!uint8(tstore_a), CustomError_ab143c06());
        tstore_a = tstore_a & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00 | 0x01;
        require(arg0, CustomError_d92e233d());
        require(arg1, CustomError_1f2a2005());
        payable(address(arg0)).transfer(arg1);
        if (!ret0.length) {
            require(success, CustomError_90b8ec18());
            tstore_a = tstore_a & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00;
        }
    }
    
    /// @custom:selector    0xda3e3397
    /// @custom:signature   approveToken(address arg0, address arg1, uint256 arg2) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    function approveToken(address arg0, address arg1, uint256 arg2) public payable {
        require(msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc >= 0x60);
        require(!(arg0 - arg0));
        require(!(arg1 - arg1));
        require(!(msg.sender - store_a), CustomError_7bfa4b9f());
        require(!uint8(tstore_a), CustomError_ab143c06());
        tstore_a = tstore_a & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00 | 0x01;
        require(arg1, CustomError_d92e233d());
        (bool success, bytes memory ret0) = address(arg0).Unresolved_095ea7b3(arg1); // call
        require(success);
        if (ret0.length) {
            require(var_f, CustomError_3e3f8f73());
        }
        tstore_a = tstore_a & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00;
    }
    
    /// @custom:selector    0x9a206ece
    /// @custom:signature   isSpender(address arg0) public view returns (bool)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function isSpender(address arg0) public view returns (bool) {
        require(msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc >= 0x20);
        require(!(arg0 - arg0));
        var_c = storage_map_b[arg0].field_0;
        return var_c;
    }
    
    /// @custom:selector    0x0e316ab7
    /// @custom:signature   removeSigner(address arg0) public payable returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function removeSigner(address arg0) public payable returns (uint256) {
        require(msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc >= 0x20);
        require(!(arg0 - arg0));
        require(!(msg.sender - store_a), CustomError_7bfa4b9f());
        require(storage_map_d[arg0].field_0, CustomError_da0357f7());
        storage_map_d[arg0] = storage_map_d[arg0] & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00;
        return ;
    }
    
    /// @custom:selector    0x8ce5877c
    /// @custom:signature   removeSpender(address arg0) public payable returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function removeSpender(address arg0) public payable returns (uint256) {
        require(msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc >= 0x20);
        require(!(arg0 - arg0));
        require(!(msg.sender - store_a), CustomError_7bfa4b9f());
        require(storage_map_b[arg0].field_0, CustomError_f0480c56());
        storage_map_b[arg0] = storage_map_b[arg0] & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00;
        return ;
    }
    
    /// @custom:selector    0x078d3b79
    /// @custom:signature   transferOut(address arg0, address arg1, uint256 arg2) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    function transferOut(address arg0, address arg1, uint256 arg2) public payable {
        require(msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc >= 0x60);
        require(!(arg0 - arg0));
        require(!(arg1 - arg1));
        require(storage_map_b[msg.sender].field_0, CustomError_e79dd391());
        require(!uint8(tstore_a), CustomError_ab143c06());
        tstore_a = tstore_a & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00 | 0x01;
        require(arg1, CustomError_d92e233d());
        require(arg2, CustomError_1f2a2005());
        (bool success, bytes memory ret0) = address(arg0).Unresolved_a9059cbb(arg1); // call
        require(success);
        if (ret0.length) {
            require(var_g, CustomError_90b8ec18());
        }
        tstore_a = tstore_a & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00;
    }
    
    /// @custom:selector    0x1626ba7e
    /// @custom:signature   Unresolved_1626ba7e(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3) public payable returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    function Unresolved_1626ba7e(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3) public payable returns (uint256) {
        require(msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc >= 0x40);
        require(arg1 <= 0xffffffffffffffff);
        require(arg1 + 0x23 < msg.data.length);
        require(msg.data[0x04 + arg1] <= 0xffffffffffffffff);
        require(arg1 + msg.data[0x04 + arg1] + 0x24 <= msg.data.length);
        if (msg.data[0x04 + arg1] - 0x41) {
            return 0xffffffff00000000000000000000000000000000000000000000000000000000;
        } else {
            require(0x20 <= msg.data[0x04 + arg1]);
            require(0x40 <= msg.data[0x04 + arg1]);
            if (0x40 < msg.data[0x04 + arg1]) {
                if (msg.data[arg1 + 0x24 + 0x20] > 0x7fffffffffffffffffffffffffffffff5d576e7357a4501ddfe92f46681b20a0) {
                    return 0xffffffff00000000000000000000000000000000000000000000000000000000;
                } else {
                    if (msg.data[0x40 + (arg1 + 0x24)] >> 0xf8 != 0x1b) {
                        return 0xffffffff00000000000000000000000000000000000000000000000000000000;
                    } else {
                        bytes32 var_d = msg.data[0x40 + (arg1 + 0x24)] >> 0xf8;
                        uint256 var_e = msg.data[arg1 + 0x24];
                        uint256 var_f = msg.data[arg1 + 0x24 + 0x20];
                        require(memory[0x20]);
                        address var_b = address(var_b);
                        if (!storage_map_d[address(var_b)].field_0) {
                            return 0xffffffff00000000000000000000000000000000000000000000000000000000;
                        } else {
                            return 0x1626ba7e00000000000000000000000000000000000000000000000000000000;
                        }
                    }
                }
            }
        }
    }
    
    /// @custom:selector    0x47e7ef24
    /// @custom:signature   Unresolved_47e7ef24(address arg0, uint256 arg1) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_47e7ef24(address arg0, uint256 arg1) public payable {
        require(msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc >= 0x40);
        require(!(arg0 - arg0));
        require(!uint8(tstore_a), CustomError_ab143c06());
        tstore_a = tstore_a & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00 | 0x01;
        require(arg1, CustomError_1f2a2005());
        (bool success, bytes memory ret0) = address(arg0).Unresolved_23b872dd(msg.sender); // call
        require(success);
        if (ret0.length) {
            require(var_g, CustomError_7939f424());
        }
        tstore_a = tstore_a & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00;
    }
    
    /// @custom:selector    0x70a08231
    /// @custom:signature   Unresolved_70a08231(address arg0) public payable returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_70a08231(address arg0) public payable returns (uint256) {
        require(msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc >= 0x20);
        require(!(arg0 - arg0));
        (bool success, bytes memory ret0) = address(arg0).Unresolved_70a08231(address(this)); // staticcall
        require(success);
        if (success) {
            if (!(var_c + 0x20 > 0xffffffffffffffff | var_c + 0x20 < var_c)) {
                uint256 var_c = var_c + 0x20;
                require(var_c + 0x20 - var_c >= 0x20);
                return var_g;
            }
        } else {
            return 0;
        }
    }
    
    /// @custom:selector    0x79ba5097
    /// @custom:signature   Unresolved_79ba5097() public payable returns (uint256)
    function Unresolved_79ba5097() public payable returns (uint256) {
        require(msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc >= 0);
        require(!(msg.sender - pendingAdmin), CustomError_058d9a1b());
        store_e = store_e & 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 | msg.sender;
        store_f = store_f & 0xffffffffffffffffffffffff0000000000000000000000000000000000000000;
        return ;
    }
    
    /// @custom:selector    0x7df73e27
    /// @custom:signature   Unresolved_7df73e27(address arg0) public view returns (bool)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_7df73e27(address arg0) public view returns (bool) {
        require(msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc >= 0x20);
        require(!(arg0 - arg0));
        var_c = storage_map_d[arg0].field_0;
        return var_c;
    }
    
    /// @custom:selector    0xeb12d61e
    /// @custom:signature   Unresolved_eb12d61e(address arg0) public payable returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_eb12d61e(address arg0) public payable returns (uint256) {
        require(msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc >= 0x20);
        require(!(arg0 - arg0));
        require(!(msg.sender - store_a), CustomError_7bfa4b9f());
        require(arg0, CustomError_d92e233d());
        require(!storage_map_d[arg0].field_0, CustomError_77206706());
        storage_map_d[arg0] = storage_map_d[arg0] & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00 | 0x01;
        return ;
    }
    
    /// @custom:selector    0xf2fde38b
    /// @custom:signature   Unresolved_f2fde38b(address arg0) public payable returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_f2fde38b(address arg0) public payable returns (uint256) {
        require(msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc >= 0x20);
        require(!(arg0 - arg0));
        require(!(msg.sender - store_a), CustomError_7bfa4b9f());
        require(arg0, CustomError_d92e233d());
        store_f = store_f & 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 | arg0;
        return ;
    }
}
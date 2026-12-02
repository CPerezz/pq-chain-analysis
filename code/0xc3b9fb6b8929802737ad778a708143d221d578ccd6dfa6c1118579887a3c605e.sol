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
    bytes32 store_d; // storage slot: 0x05
    
    mapping(address => uint8) storage_map_a; // storage slot: 0x00
    mapping(address => bytes32) storage_map_b; // storage slot: 0x04
    mapping(uint256 => bytes32) storage_map_c; // storage slot: 0x06
    
    error CustomError_00000000();
    
    /// @custom:selector    0x421b2d8b
    /// @custom:signature   addUser(address arg0) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function addUser(address arg0) public payable {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x20);
        require(!(arg0 - arg0));
        require(!(storage_map_a[msg.sender].field_0 - 0x01), "NOT_OWNER");
        storage_map_b[arg0] = 0x01 | 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00 & storage_map_b[arg0];
    }
    
    /// @custom:selector    0xe0e3671c
    /// @custom:signature   checkOwner(address arg0) public view returns (bool)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function checkOwner(address arg0) public view returns (bool) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x20);
        require(!(arg0 - arg0));
        var_c = storage_map_a[arg0].field_0;
        return var_c;
    }
    
    /// @custom:selector    0x1e9d48cf
    /// @custom:signature   checkUser(address arg0) public view returns (bool)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function checkUser(address arg0) public view returns (bool) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x20);
        require(!(arg0 - arg0));
        var_c = storage_map_b[arg0].field_0;
        return var_c;
    }
    
    /// @custom:selector    0x02ce8af3
    /// @custom:signature   readSlot(uint256 arg0) public view returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function readSlot(uint256 arg0) public view returns (uint256) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x20);
        var_c = storage_map_c[arg0];
        return var_c;
    }
    
    /// @custom:selector    0xbcdb446b
    /// @custom:signature   recoverEth() public payable
    function recoverEth() public payable {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0);
        require(!(storage_map_a[msg.sender].field_0 - 0x01), "NOT_OWNER");
        payable(address(msg.sender)).transfer(address(this).balance);
        require(success);
    }
    
    /// @custom:selector    0xb29a8140
    /// @custom:signature   recoverToken(address arg0, uint256 arg1) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function recoverToken(address arg0, uint256 arg1) public payable {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x40);
        require(!(arg0 - arg0));
        require(!(storage_map_a[msg.sender].field_0 - 0x01), "NOT_OWNER");
        if (!arg1) {
            (bool success, bytes memory ret0) = address(arg0).Unresolved_70a08231(address(this)); // staticcall
            require(success);
            if (!(var_g + 0x20 > 0xffffffffffffffff | var_g + 0x20 < var_g)) {
                uint256 var_g = var_g + 0x20;
                require(var_g + 0x20 - var_g < 0x20);
            }
        } else {
            if (!(var_g + 0x80 > 0xffffffffffffffff | var_g + 0x80 < var_g)) {
                (bool success, bytes memory ret0) = address(arg0).Unresolved_a9059cbb(msg.sender); // call
                require(success);
                if (ret0.length) {
                    require(0x01 == 0x4e487b7100000000000000000000000000000000000000000000000000000000, CustomError_5274afe7());
                } else {
                    require(arg0.code.length, CustomError_5274afe7());
                }
            }
        }
    }
    
    /// @custom:selector    0x98575188
    /// @custom:signature   removeUser(address arg0) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function removeUser(address arg0) public payable {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x20);
        require(!(arg0 - arg0));
        require(!(storage_map_a[msg.sender].field_0 - 0x01), "NOT_OWNER");
        storage_map_b[arg0] = 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00 & storage_map_b[arg0];
    }
    
    /// @custom:selector    0x173825d9
    /// @custom:signature   Unresolved_173825d9(address arg0) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_173825d9(address arg0) public payable {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x20);
        require(!(arg0 - arg0));
        require(!(storage_map_a[msg.sender].field_0 - 0x01), "NOT_OWNER");
        storage_map_a[arg0] = 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00 & storage_map_a[arg0];
    }
    
    /// @custom:selector    0x5cd3f3a1
    /// @custom:signature   Unresolved_5cd3f3a1(uint256 arg0, bool arg1) public pure
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["bool", "uint8", "bytes1", "int8"]
    function Unresolved_5cd3f3a1(uint256 arg0, bool arg1) public pure {
        require(msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc >= 0x20);
        require(arg0 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg0] <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg0] >= 0x01, "INVALID_DATA_LENGTH");
    }
    
    /// @custom:selector    0x60332e71
    /// @custom:signature   Unresolved_60332e71(uint256 arg0, uint256 arg1) public payable returns (bytes memory)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_60332e71(uint256 arg0, uint256 arg1) public payable returns (bytes memory) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x20);
        require(arg0 <= 0xffffffffffffffff);
        require(arg0 + 0x23 < msg.data.length);
        require(msg.data[0x04 + arg0] <= 0xffffffffffffffff);
        require(arg0 + (msg.data[0x04 + arg0] << 0x05) + 0x24 <= msg.data.length);
        require(!(storage_map_a[msg.sender].field_0 - 0x01), "NOT_OWNER");
        if (msg.data[0x04 + arg0] <= 0xffffffffffffffff && !(var_h + (0x20 + (msg.data[0x04 + arg0] << 0x05) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) > 0xffffffffffffffff | var_h + (0x20 + (msg.data[0x04 + arg0] << 0x05) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < var_h)) {
            uint256 var_h = var_h + (0x20 + (0x08c379a000000000000000000000000000000000000000000000000000000000 << 0x05) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
            if (msg.data[0x04 + arg0] <= 0xffffffffffffffff) {
                if (0 < msg.data[0x04 + arg0]) {
                    if (0 < msg.data[0x04 + arg0]) {
                        require(msg.data[arg0 + 0x24] < msg.data.length - (arg0 + 0x24) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe1);
                        require(msg.data[arg0 + 0x24 + msg.data[arg0 + 0x24]] <= 0xffffffffffffffff);
                        require(0x20 + (arg0 + 0x24 + msg.data[arg0 + 0x24]) <= msg.data.length - msg.data[arg0 + 0x24 + msg.data[arg0 + 0x24]]);
                        uint256 var_i = msg.data[0x20 + (arg0 + 0x24 + msg.data[arg0 + 0x24]):0x20 + (arg0 + 0x24 + msg.data[arg0 + 0x24]) + msg.data[arg0 + 0x24 + msg.data[arg0 + 0x24]]];
                        (bool success, bytes memory ret0) = address(address(this)).Unresolved_(memory[var_h:var_h + (var_h + msg.data[arg0 + 0x24 + msg.data[arg0 + 0x24]] - var_h)]); // delegatecall
                        if (!success) {
                            require(var_k >= 0x44, "DELEGATECALL_FAILED");
                            require(0x60 + var_m + 0x24 - 0x84 >= 0x20);
                            require(0x20 <= 0xffffffffffffffff);
                            require(0x84 + 0x20 + 0x1f < 0x60 + var_m + 0x24);
                            if (var_n <= 0xffffffffffffffff && !(var_h + (0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + var_n) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) > 0xffffffffffffffff | var_h + (0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + var_n) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < var_h)) {
                                require(0x20 + (0x84 + 0x20) + var_n > 0x60 + var_m + 0x24, "");
                            }
                        }
                    }
                } else {
                    return abi.encodePacked(0x20, var_i);
                }
            }
        }
    }
    
    /// @custom:selector    0x7065cb48
    /// @custom:signature   Unresolved_7065cb48(address arg0) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_7065cb48(address arg0) public payable {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x20);
        require(!(arg0 - arg0));
        require(!(storage_map_a[msg.sender].field_0 - 0x01), "NOT_OWNER");
        storage_map_a[arg0] = 0x01 | 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00 & storage_map_a[arg0];
    }
    
    /// @custom:selector    0x8caeda0f
    /// @custom:signature   Unresolved_8caeda0f(uint256 arg0, bool arg1) public view
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["bool", "uint8", "bytes1", "int8"]
    function Unresolved_8caeda0f(uint256 arg0, bool arg1) public view {
        require(msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc >= 0x20);
        require(arg0 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg0] <= 0xffffffffffffffff);
        require(!(storage_map_a[msg.sender].field_0 - 0x01), "NOT_OWNER");
        require(msg.data[0x04 + arg0] >= 0x01, "INVALID_DATA_LENGTH");
    }
    
    /// @custom:selector    0xbc73ddf0
    /// @custom:signature   Unresolved_bc73ddf0(uint256 arg0, uint256 arg1, uint256 arg2) public view returns (bytes memory)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    function Unresolved_bc73ddf0(uint256 arg0, uint256 arg1, uint256 arg2) public view returns (bytes memory) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x20);
        require(arg0 <= 0xffffffffffffffff);
        require(msg.data.length - arg0 + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc >= 0x20);
        require(!(storage_map_a[msg.sender].field_0 - 0x01), "NOT_OWNER");
        if (!(var_g + 0x60 > 0xffffffffffffffff | var_g + 0x60 < var_g)) {
            uint256 var_g = var_g + 0x60;
            if (!(var_g + 0x20 > 0xffffffffffffffff | var_g + 0x20 < var_g)) {
                uint256 var_g = var_g + 0x20;
                require(msg.data[0x04 + arg0] < msg.data.length - (0x04 + arg0) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe1);
                require(msg.data[0x04 + arg0 + msg.data[0x04 + arg0]] <= 0xffffffffffffffff);
                require(0x20 + (0x04 + arg0 + msg.data[0x04 + arg0]) <= msg.data.length - (msg.data[0x04 + arg0 + msg.data[0x04 + arg0]] << 0x05));
                if (msg.data[0x04 + arg0 + msg.data[0x04 + arg0]] <= 0xffffffffffffffff && !(var_g + (0x20 + (msg.data[0x04 + arg0 + msg.data[0x04 + arg0]] << 0x05) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) > 0xffffffffffffffff | var_g + (0x20 + (msg.data[0x04 + arg0 + msg.data[0x04 + arg0]] << 0x05) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < var_g)) {
                    uint256 var_g = var_g + (0x20 + (var_k << 0x05) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
                    if (0x20 + (0x04 + arg0 + msg.data[0x04 + arg0]) < 0x20 + (0x04 + arg0 + msg.data[0x04 + arg0]) + (msg.data[0x04 + arg0 + msg.data[0x04 + arg0]] << 0x05)) {
                        require(msg.data[0x20 + (0x04 + arg0 + msg.data[0x04 + arg0])] <= 0xffffffffffffffff);
                        if (!(var_g + 0x40 > 0xffffffffffffffff | var_g + 0x40 < var_g)) {
                            require(!(uint8(msg.data[0x20 + (0x04 + arg0 + msg.data[0x04 + arg0]) + msg.data[0x20 + (0x04 + arg0 + msg.data[0x04 + arg0])]]) - msg.data[0x20 + (0x04 + arg0 + msg.data[0x04 + arg0]) + msg.data[0x20 + (0x04 + arg0 + msg.data[0x04 + arg0])]]));
                            require(msg.data[0x20 + (0x04 + arg0 + msg.data[0x04 + arg0]) + msg.data[0x20 + (0x04 + arg0 + msg.data[0x04 + arg0])] + 0x20] <= 0xffffffffffffffff);
                        }
                    } else {
                        return abi.encodePacked(0x20, var_m);
                    }
                }
            }
        }
    }
    
    /// @custom:selector    0xc586df85
    /// @custom:signature   Unresolved_c586df85(address arg0, uint256 arg1) public payable returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_c586df85(address arg0, uint256 arg1) public payable returns (uint256) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x40);
        require(!(arg0 - arg0));
        require(!(storage_map_b[msg.sender].field_0 - 0x01), "NOT_USER");
        if (!arg1) {
            (bool success, bytes memory ret0) = address(arg0).Unresolved_70a08231(address(this)); // staticcall
            require(success);
        } else {
            if (!(var_h + 0x80 > 0xffffffffffffffff | var_h + 0x80 < var_h)) {
                (bool success, bytes memory ret0) = address(arg0).Unresolved_a9059cbb(msg.sender); // call
                require(success);
                if (ret0.length) {
                    require(0x01 == 0x4e487b7100000000000000000000000000000000000000000000000000000000, CustomError_5274afe7());
                } else {
                    require(arg0.code.length, CustomError_5274afe7());
                }
                return arg1;
            }
        }
    }
    
    /// @custom:selector    0xc68068dc
    /// @custom:signature   Unresolved_c68068dc(address arg0) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_c68068dc(address arg0) public payable {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x20);
        require(!(arg0 - arg0));
        require(!(storage_map_a[msg.sender].field_0 - 0x01), "NOT_OWNER");
        store_d = arg0 | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_d;
    }
    
    /// @custom:selector    0xe994e355
    /// @custom:signature   Unresolved_e994e355(uint256 arg0, uint256 arg1, uint256 arg2) public pure
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    function Unresolved_e994e355(uint256 arg0, uint256 arg1, uint256 arg2) public pure {
        require(msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc >= 0x60);
        require(arg0 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg0] <= 0xffffffffffffffff);
        require(arg2 <= 0xffffffffffffffff);
        if (msg.data[0x04 + arg2] <= 0xffffffffffffffff && !(var_c + (0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + msg.data[0x04 + arg2]) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) > 0xffffffffffffffff | var_c + (0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + msg.data[0x04 + arg2]) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < var_c)) {
            require(0x04 + arg2 + 0x20 + msg.data[0x04 + arg2] > msg.data.length);
        }
    }
}
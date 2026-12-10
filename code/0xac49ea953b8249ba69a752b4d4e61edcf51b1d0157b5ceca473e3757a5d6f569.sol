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
    bytes32 store_d; // storage slot: 0x9d6eb245454a9fa33ec00b414353b0e958f0c45dfd71226431c42be4a1c8cb03
    address store_b; // storage slot: var_a
    bytes32 store_e; // storage slot: var_a
    
    mapping(address => bytes32) storage_map_c; // storage slot: 0x9d6eb245454a9fa33ec00b414353b0e958f0c45dfd71226431c42be4a1c8cb01
    mapping(address => bytes32) storage_map_a; // storage slot: 0x9d6eb245454a9fa33ec00b414353b0e958f0c45dfd71226431c42be4a1c8cb02
    
    error CustomError_00000000();
    
    /// @custom:selector    0x2622082e
    /// @custom:signature   allowedV3Factories(address arg0) public view returns (bool)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function allowedV3Factories(address arg0) public view returns (bool) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x20);
        require(!(arg0 - arg0));
        var_c = storage_map_a[arg0].field_0;
        return var_c;
    }
    
    /// @custom:selector    0xe63ea408
    /// @custom:signature   emergencyWithdraw(address arg0, address arg1, uint256 arg2) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    function emergencyWithdraw(address arg0, address arg1, uint256 arg2) public payable {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x60);
        require(!(arg0 - arg0));
        require(!(arg1 - arg1));
        require(!(msg.sender - store_b), CustomError_30cd7471());
        require(arg1, CustomError_d92e233d());
        (bool success, bytes memory ret0) = address(arg0).Unresolved_a9059cbb(arg1); // call
        require(success);
        if (success) {
            if (!(var_e + 0x20 > 0xffffffffffffffff | var_e + 0x20 < var_e)) {
                uint256 var_e = var_e + 0x20;
                require(var_e + 0x20 - var_e >= 0x20);
                require(!(var_g - var_g));
                require(var_g, CustomError_750b219c());
            }
        } else {
            require(0, CustomError_750b219c());
        }
    }
    
    /// @custom:selector    0x9ac2a011
    /// @custom:signature   executors(address arg0) public view returns (bool)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function executors(address arg0) public view returns (bool) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x20);
        require(!(arg0 - arg0));
        var_c = storage_map_c[arg0].field_0;
        return var_c;
    }
    
    /// @custom:selector    0x77a24f36
    /// @custom:signature   initialize(address arg0, address arg1, address[] arg2) public pure
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    function initialize(address arg0, address arg1, address[] arg2) public pure {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x60);
        require(!(arg0 - arg0));
        require(!(arg1 - arg1));
        require(arg2 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg2] <= 0xffffffffffffffff);
        require((msg.data[0x04 + arg2] << 0x05) + (0x04 + arg2) + 0x20 > msg.data.length, CustomError_d53c310b());
    }
    
    /// @custom:selector    0x75dbc382
    /// @custom:signature   initNonce() public view returns (uint256)
    function initNonce() public view returns (uint256) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0);
        return store_d;
    }
    
    /// @custom:selector    0x02ba7395
    /// @custom:signature   sweepEth(address arg0, uint256 arg1) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function sweepEth(address arg0, uint256 arg1) public payable {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x40);
        require(!(arg0 - arg0));
        require(!(msg.sender - store_b), CustomError_30cd7471());
        require(arg0, CustomError_d92e233d());
        if (address(this).balance > arg1 && address(this).balance - arg1 <= address(this).balance) {
            payable(address(arg0)).transfer(address(this).balance - arg1);
            if (!ret0.length) {
                require(success, CustomError_d04e9eaf());
            }
        }
    }
    
    /// @custom:selector    0x1e1bff3f
    /// @custom:signature   Unresolved_1e1bff3f(address arg0, uint256 arg1) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_1e1bff3f(address arg0, uint256 arg1) public payable {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x40);
        require(!(arg0 - arg0));
        require(!(arg1 - arg1));
        require(!(msg.sender - store_b), CustomError_30cd7471());
        storage_map_c[arg0] = uint8(arg1) | storage_map_c[arg0] & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00;
    }
    
    /// @custom:selector    0x225b012e
    /// @custom:signature   Unresolved_225b012e(address arg0, uint256 arg1) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_225b012e(address arg0, uint256 arg1) public payable {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x40);
        require(!(arg0 - arg0));
        require(!(arg1 - arg1));
        require(!(msg.sender - store_b), CustomError_30cd7471());
        require(arg0, CustomError_821e6f());
        storage_map_a[arg0] = uint8(arg1) | storage_map_a[arg0] & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00;
    }
    
    /// @custom:selector    0x22ce2591
    /// @custom:signature   Unresolved_22ce2591(uint256 arg0, uint256 arg1) public view
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_22ce2591(uint256 arg0, uint256 arg1) public view {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x40);
        require(arg0 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg0] <= 0xffffffffffffffff);
        require((msg.data[0x04 + arg0] << 0x05) + (0x04 + arg0) + 0x20 <= msg.data.length);
        require(!(arg1 - arg1));
        require(!(msg.sender - store_b), CustomError_30cd7471());
        if (0 < msg.data[0x04 + arg0]) {
            require(address(msg.data[0x04 + arg0 + 0x20]) - msg.data[0x04 + arg0 + 0x20], CustomError_821e6f());
        }
    }
    
    /// @custom:selector    0x23a69e75
    /// @custom:signature   Unresolved_23a69e75(uint256 arg0, uint256 arg1, uint256 arg2, address arg3, address arg4, address arg5, uint24 arg6) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg4 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg5 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg6 ["uint24", "bytes3", "int24"]
    function Unresolved_23a69e75(uint256 arg0, uint256 arg1, uint256 arg2, address arg3, address arg4, address arg5, uint24 arg6) public payable {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x60);
        require(arg2 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg2] <= 0xffffffffffffffff);
        require(arg0 > 0, CustomError_a5b36868());
        require(0x04 + arg2 + 0x20 + msg.data[0x04 + arg2] - (0x04 + arg2 + 0x20) >= 0xc0);
        require(!(address(msg.data[0x04 + arg2 + 0x20]) - msg.data[0x04 + arg2 + 0x20]));
        require(!(address(msg.data[0x04 + arg2 + 0x20 + 0x20]) - msg.data[0x04 + arg2 + 0x20 + 0x20]));
        require(!(address(msg.data[0x04 + arg2 + 0x20 + 0x40]) - msg.data[0x04 + arg2 + 0x20 + 0x40]));
        require(!(address(msg.data[0x04 + arg2 + 0x20 + 0x60]) - msg.data[0x04 + arg2 + 0x20 + 0x60]));
        require(!(address(msg.data[0x04 + arg2 + 0x20 + 0x80]) - msg.data[0x04 + arg2 + 0x20 + 0x80]));
        require(!(uint24(msg.data[0x04 + arg2 + 0x20 + 0xa0]) - msg.data[0x04 + arg2 + 0x20 + 0xa0]));
        require(!(msg.sender - address(msg.data[0x04 + arg2 + 0x20])), CustomError_615e7623());
        require(storage_map_a[address(msg.data[0x04 + arg2 + 0x20 + 0x40])].field_0, CustomError_c458c331());
        require(address(msg.data[0x04 + arg2 + 0x20 + 0x20]) == address(msg.data[0x04 + arg2 + 0x20 + 0x80]), CustomError_5d9631c8());
        address var_d = address(msg.data[0x04 + arg2 + 0x20 + 0x60]);
        (bool success, bytes memory ret0) = address(address(msg.data[0x04 + arg2 + 0x20 + 0x40])).Unresolved_1698ee82(var_d); // staticcall
        require(success);
        if (success) {
            if (!(var_g + 0x20 > 0xffffffffffffffff | var_g + 0x20 < var_g)) {
                uint256 var_g = var_g + 0x20;
                require(var_g + 0x20 - var_g < 0x20);
            }
        } else {
            require(!(0 - address(msg.data[0x04 + arg2 + 0x20])), CustomError_de04ddd4());
            address var_e = address(msg.data[0x04 + arg2 + 0x20]);
            uint256 var_c = var_g + 0x64 - var_g + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0;
            if (!(var_g + (var_g + 0x64 - var_g + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) > 0xffffffffffffffff | var_g + (var_g + 0x64 - var_g + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < var_g)) {
                (bool success, bytes memory ret0) = address(address(msg.data[0x04 + arg2 + 0x20 + 0x20])).Unresolved_a9059cbb(var_e); // call
                if (!ret0.length) {
                    if (success) {
                        if (!var_j) {
                            require(0x60 + var_j + 0x20 - 0x80 >= 0x20);
                            require(var_c - var_c);
                        }
                    } else {
                        require(success, CustomError_3479b610());
                    }
                }
            }
        }
    }
    
    /// @custom:selector    0x31737c05
    /// @custom:signature   Unresolved_31737c05(address arg0, uint256 arg1, uint256 arg2, uint256 arg3, address arg4, uint256 arg5, uint256 arg6) public payable returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg5 ["uint256", "bytes32", "int256"]
    /// @param              arg8 ["uint256", "bytes32", "int256"]
    function Unresolved_31737c05(address arg0, uint256 arg1, uint256 arg2, uint256 arg3, address arg4, uint256 arg5, uint256 arg6) public payable returns (uint256) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x80);
        require(!(arg0 - arg0));
        require(arg3 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg3] <= 0xffffffffffffffff);
        require((msg.data[0x04 + arg3] << 0x05) + (0x04 + arg3) + 0x20 <= msg.data.length);
        require(storage_map_c[msg.sender].field_0, CustomError_c32d1d76());
        require(storage_map_c[msg.sender].field_0, CustomError_c32d1d76());
        if (0 < msg.data[0x04 + arg3]) {
            if (0 < msg.data[0x04 + arg3]) {
                require(msg.data[0x04 + arg3 + 0x20] < msg.data.length - (0x04 + arg3 + 0x20) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff01);
                require(msg.data[0x04 + arg3 + 0x20 + msg.data[0x04 + arg3 + 0x20] + 0xe0] < msg.data.length - (0x04 + arg3 + 0x20 + msg.data[0x04 + arg3 + 0x20]) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe1);
                require(msg.data[0x04 + arg3 + 0x20 + msg.data[0x04 + arg3 + 0x20] + msg.data[0x04 + arg3 + 0x20 + msg.data[0x04 + arg3 + 0x20] + 0xe0]] <= 0xffffffffffffffff);
                require(0x20 + (0x04 + arg3 + 0x20 + msg.data[0x04 + arg3 + 0x20] + msg.data[0x04 + arg3 + 0x20 + msg.data[0x04 + arg3 + 0x20] + 0xe0]) <= msg.data.length - msg.data[0x04 + arg3 + 0x20 + msg.data[0x04 + arg3 + 0x20] + msg.data[0x04 + arg3 + 0x20 + msg.data[0x04 + arg3 + 0x20] + 0xe0]]);
                require(!(uint8(msg.data[0x04 + arg3 + 0x20 + msg.data[0x04 + arg3 + 0x20]]) - msg.data[0x04 + arg3 + 0x20 + msg.data[0x04 + arg3 + 0x20]]));
                require(!(address(msg.data[0x04 + arg3 + 0x20 + msg.data[0x04 + arg3 + 0x20] + 0x20]) - msg.data[0x04 + arg3 + 0x20 + msg.data[0x04 + arg3 + 0x20] + 0x20]));
                require(!(address(msg.data[0x04 + arg3 + 0x20 + msg.data[0x04 + arg3 + 0x20] + 0x40]) - msg.data[0x04 + arg3 + 0x20 + msg.data[0x04 + arg3 + 0x20] + 0x40]));
                require(!(address(msg.data[0x04 + arg3 + 0x20 + msg.data[0x04 + arg3 + 0x20] + 0x60]) - msg.data[0x04 + arg3 + 0x20 + msg.data[0x04 + arg3 + 0x20] + 0x60]));
                require(!(msg.data[0x04 + arg3 + 0x20 + msg.data[0x04 + arg3 + 0x20] + 0x80] - msg.data[0x04 + arg3 + 0x20 + msg.data[0x04 + arg3 + 0x20] + 0x80]));
                if (!(var_d + 0xe0 > 0xffffffffffffffff | var_d + 0xe0 < var_d)) {
                    uint256 var_d = var_d + 0xe0;
                    if (!(var_d + 0x60 > 0xffffffffffffffff | var_d + 0x60 < var_d)) {
                        uint256 var_d = var_d + 0x60;
                        require(0x20 + (0x04 + arg3 + 0x20 + msg.data[0x04 + arg3 + 0x20] + msg.data[0x04 + arg3 + 0x20 + msg.data[0x04 + arg3 + 0x20] + 0xe0]) + msg.data[0x04 + arg3 + 0x20 + msg.data[0x04 + arg3 + 0x20] + msg.data[0x04 + arg3 + 0x20 + msg.data[0x04 + arg3 + 0x20] + 0xe0]] - (0x20 + (0x04 + arg3 + 0x20 + msg.data[0x04 + arg3 + 0x20] + msg.data[0x04 + arg3 + 0x20 + msg.data[0x04 + arg3 + 0x20] + 0xe0])) >= 0x60);
                        require(!(address(msg.data[0x20 + (0x04 + arg3 + 0x20 + msg.data[0x04 + arg3 + 0x20] + msg.data[0x04 + arg3 + 0x20 + msg.data[0x04 + arg3 + 0x20] + 0xe0])]) - msg.data[0x20 + (0x04 + arg3 + 0x20 + msg.data[0x04 + arg3 + 0x20] + msg.data[0x04 + arg3 + 0x20 + msg.data[0x04 + arg3 + 0x20] + 0xe0])]));
                        require(!(uint8(msg.data[0x20 + (0x04 + arg3 + 0x20 + msg.data[0x04 + arg3 + 0x20] + msg.data[0x04 + arg3 + 0x20 + msg.data[0x04 + arg3 + 0x20] + 0xe0]) + 0x20]) - msg.data[0x20 + (0x04 + arg3 + 0x20 + msg.data[0x04 + arg3 + 0x20] + msg.data[0x04 + arg3 + 0x20 + msg.data[0x04 + arg3 + 0x20] + 0xe0]) + 0x20]));
                        require(msg.data[0x20 + (0x04 + arg3 + 0x20 + msg.data[0x04 + arg3 + 0x20] + msg.data[0x04 + arg3 + 0x20 + msg.data[0x04 + arg3 + 0x20] + 0xe0]) + 0x40] <= 0xffffffffffffffff);
                        require(0x20 + (0x04 + arg3 + 0x20 + msg.data[0x04 + arg3 + 0x20] + msg.data[0x04 + arg3 + 0x20 + msg.data[0x04 + arg3 + 0x20] + 0xe0]) + msg.data[0x20 + (0x04 + arg3 + 0x20 + msg.data[0x04 + arg3 + 0x20] + msg.data[0x04 + arg3 + 0x20 + msg.data[0x04 + arg3 + 0x20] + 0xe0]) + 0x40] + 0x1f < 0x20 + (0x04 + arg3 + 0x20 + msg.data[0x04 + arg3 + 0x20] + msg.data[0x04 + arg3 + 0x20 + msg.data[0x04 + arg3 + 0x20] + 0xe0]) + msg.data[0x04 + arg3 + 0x20 + msg.data[0x04 + arg3 + 0x20] + msg.data[0x04 + arg3 + 0x20 + msg.data[0x04 + arg3 + 0x20] + 0xe0]]);
                    }
                }
            }
        } else {
            if (arg0) {
                (bool success, bytes memory ret0) = address(arg0).Unresolved_70a08231(address(this), var_p); // staticcall
                require(success);
                if (success) {
                    if (!(var_d + 0x20 > 0xffffffffffffffff | var_d + 0x20 < var_d)) {
                        uint256 var_d = var_d + 0x20;
                        require(var_d + 0x20 - var_d >= 0x20);
                    }
                } else {
                    if (arg1 <= arg1 + arg2) {
                        require(arg1 + arg2 <= 0, CustomError_3f96ac40());
                        return 0;
                    }
                }
            } else {
                return 0;
            }
        }
    }
    
    /// @custom:selector    0x73060bbb
    /// @custom:signature   Unresolved_73060bbb(address arg0, uint256 arg1, uint16 arg2, uint256 arg3, address arg4, uint256 arg5, uint256 arg6) public returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint16", "bytes2", "int16"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg5 ["uint256", "bytes32", "int256"]
    /// @param              arg8 ["uint256", "bytes32", "int256"]
    function Unresolved_73060bbb(address arg0, uint256 arg1, uint16 arg2, uint256 arg3, address arg4, uint256 arg5, uint256 arg6) public returns (uint256) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x80);
        require(!(arg0 - arg0));
        require(!(arg2 - arg2));
        require(arg3 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg3] <= 0xffffffffffffffff);
        require((msg.data[0x04 + arg3] << 0x05) + (0x04 + arg3) + 0x20 <= msg.data.length);
        require(storage_map_c[msg.sender].field_0, CustomError_c32d1d76());
        require(storage_map_c[msg.sender].field_0, CustomError_c32d1d76());
        require(msg.data[0x04 + arg3], CustomError_807a7fb5());
        if (msg.data[0x04 + arg3] + type(uint256).max <= msg.data[0x04 + arg3] && msg.data[0x04 + arg3] + type(uint256).max < msg.data[0x04 + arg3]) {
            require(msg.data[0x04 + arg3 + 0x20 + (msg.data[0x04 + arg3] + type(uint256).max << 0x05)] < msg.data.length - (0x04 + arg3 + 0x20) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff01);
            require(!(address(msg.data[0x04 + arg3 + 0x20 + msg.data[0x04 + arg3 + 0x20 + (msg.data[0x04 + arg3] + type(uint256).max << 0x05)] + 0x60]) - msg.data[0x04 + arg3 + 0x20 + msg.data[0x04 + arg3 + 0x20 + (msg.data[0x04 + arg3] + type(uint256).max << 0x05)] + 0x60]));
            (bool success, bytes memory ret0) = address(address(msg.data[0x04 + arg3 + 0x20 + msg.data[0x04 + arg3 + 0x20 + (msg.data[0x04 + arg3] + type(uint256).max << 0x05)] + 0x60])).Unresolved_70a08231(address(this)); // staticcall
            require(success);
            if (success) {
                if (!(var_f + 0x20 > 0xffffffffffffffff | var_f + 0x20 < var_f)) {
                    uint256 var_f = var_f + 0x20;
                    require(var_f + 0x20 - var_f >= 0x20);
                    if (0 < msg.data[0x04 + arg3]) {
                        if (0 < msg.data[0x04 + arg3]) {
                            require(msg.data[0x04 + arg3 + 0x20] < msg.data.length - (0x04 + arg3 + 0x20) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff01);
                            require(msg.data[0x04 + arg3 + 0x20 + msg.data[0x04 + arg3 + 0x20] + 0xe0] < msg.data.length - (0x04 + arg3 + 0x20 + msg.data[0x04 + arg3 + 0x20]) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe1);
                            require(msg.data[0x04 + arg3 + 0x20 + msg.data[0x04 + arg3 + 0x20] + msg.data[0x04 + arg3 + 0x20 + msg.data[0x04 + arg3 + 0x20] + 0xe0]] <= 0xffffffffffffffff);
                            require(0x20 + (0x04 + arg3 + 0x20 + msg.data[0x04 + arg3 + 0x20] + msg.data[0x04 + arg3 + 0x20 + msg.data[0x04 + arg3 + 0x20] + 0xe0]) > msg.data.length - msg.data[0x04 + arg3 + 0x20 + msg.data[0x04 + arg3 + 0x20] + msg.data[0x04 + arg3 + 0x20 + msg.data[0x04 + arg3 + 0x20] + 0xe0]]);
                        }
                    } else {
                        if (msg.value) {
                            if (!msg.value) {
                                return 0;
                            } else {
                                require(address(msg.data[0x04 + arg3 + 0x20 + msg.data[0x04 + arg3 + 0x20 + (msg.data[0x04 + arg3] + type(uint256).max << 0x05)] + 0x60]), CustomError_807a7fb5());
                                (bool success, bytes memory ret0) = address(address(msg.data[0x04 + arg3 + 0x20 + msg.data[0x04 + arg3 + 0x20 + (msg.data[0x04 + arg3] + type(uint256).max << 0x05)] + 0x60])).Unresolved_70a08231(address(this)); // staticcall
                                require(success);
                                if (!success) {
                                    require(0 >= var_i, CustomError_807a7fb5());
                                }
                            }
                        } else {
                            return 0;
                        }
                    }
                }
            } else {
                if (0 < msg.data[0x04 + arg3]) {
                    if (0 < msg.data[0x04 + arg3]) {
                        require(msg.data[0x04 + arg3 + 0x20] < msg.data.length - (0x04 + arg3 + 0x20) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff01);
                        require(msg.data[0x04 + arg3 + 0x20 + msg.data[0x04 + arg3 + 0x20] + 0xe0] < msg.data.length - (0x04 + arg3 + 0x20 + msg.data[0x04 + arg3 + 0x20]) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe1);
                        require(msg.data[0x04 + arg3 + 0x20 + msg.data[0x04 + arg3 + 0x20] + msg.data[0x04 + arg3 + 0x20 + msg.data[0x04 + arg3 + 0x20] + 0xe0]] <= 0xffffffffffffffff);
                        require(0x20 + (0x04 + arg3 + 0x20 + msg.data[0x04 + arg3 + 0x20] + msg.data[0x04 + arg3 + 0x20 + msg.data[0x04 + arg3 + 0x20] + 0xe0]) <= msg.data.length - msg.data[0x04 + arg3 + 0x20 + msg.data[0x04 + arg3 + 0x20] + msg.data[0x04 + arg3 + 0x20 + msg.data[0x04 + arg3 + 0x20] + 0xe0]]);
                        require(!(uint8(msg.data[0x04 + arg3 + 0x20 + msg.data[0x04 + arg3 + 0x20]]) - msg.data[0x04 + arg3 + 0x20 + msg.data[0x04 + arg3 + 0x20]]));
                        require(!(address(msg.data[0x04 + arg3 + 0x20 + msg.data[0x04 + arg3 + 0x20] + 0x20]) - msg.data[0x04 + arg3 + 0x20 + msg.data[0x04 + arg3 + 0x20] + 0x20]));
                        require(!(address(msg.data[0x04 + arg3 + 0x20 + msg.data[0x04 + arg3 + 0x20] + 0x40]) - msg.data[0x04 + arg3 + 0x20 + msg.data[0x04 + arg3 + 0x20] + 0x40]));
                        require(!(address(msg.data[0x04 + arg3 + 0x20 + msg.data[0x04 + arg3 + 0x20] + 0x60]) - msg.data[0x04 + arg3 + 0x20 + msg.data[0x04 + arg3 + 0x20] + 0x60]));
                        require(!(msg.data[0x04 + arg3 + 0x20 + msg.data[0x04 + arg3 + 0x20] + 0x80] - msg.data[0x04 + arg3 + 0x20 + msg.data[0x04 + arg3 + 0x20] + 0x80]));
                        if (!(var_f + 0xe0 > 0xffffffffffffffff | var_f + 0xe0 < var_f)) {
                            uint256 var_f = var_f + 0xe0;
                            if (!(var_f + 0x60 > 0xffffffffffffffff | var_f + 0x60 < var_f)) {
                                uint256 var_f = var_f + 0x60;
                                require(0x20 + (0x04 + arg3 + 0x20 + msg.data[0x04 + arg3 + 0x20] + msg.data[0x04 + arg3 + 0x20 + msg.data[0x04 + arg3 + 0x20] + 0xe0]) + msg.data[0x04 + arg3 + 0x20 + msg.data[0x04 + arg3 + 0x20] + msg.data[0x04 + arg3 + 0x20 + msg.data[0x04 + arg3 + 0x20] + 0xe0]] - (0x20 + (0x04 + arg3 + 0x20 + msg.data[0x04 + arg3 + 0x20] + msg.data[0x04 + arg3 + 0x20 + msg.data[0x04 + arg3 + 0x20] + 0xe0])) >= 0x60);
                                require(!(address(msg.data[0x20 + (0x04 + arg3 + 0x20 + msg.data[0x04 + arg3 + 0x20] + msg.data[0x04 + arg3 + 0x20 + msg.data[0x04 + arg3 + 0x20] + 0xe0])]) - msg.data[0x20 + (0x04 + arg3 + 0x20 + msg.data[0x04 + arg3 + 0x20] + msg.data[0x04 + arg3 + 0x20 + msg.data[0x04 + arg3 + 0x20] + 0xe0])]));
                                require(!(uint8(msg.data[0x20 + (0x04 + arg3 + 0x20 + msg.data[0x04 + arg3 + 0x20] + msg.data[0x04 + arg3 + 0x20 + msg.data[0x04 + arg3 + 0x20] + 0xe0]) + 0x20]) - msg.data[0x20 + (0x04 + arg3 + 0x20 + msg.data[0x04 + arg3 + 0x20] + msg.data[0x04 + arg3 + 0x20 + msg.data[0x04 + arg3 + 0x20] + 0xe0]) + 0x20]));
                                require(msg.data[0x20 + (0x04 + arg3 + 0x20 + msg.data[0x04 + arg3 + 0x20] + msg.data[0x04 + arg3 + 0x20 + msg.data[0x04 + arg3 + 0x20] + 0xe0]) + 0x40] <= 0xffffffffffffffff);
                                require(0x20 + (0x04 + arg3 + 0x20 + msg.data[0x04 + arg3 + 0x20] + msg.data[0x04 + arg3 + 0x20 + msg.data[0x04 + arg3 + 0x20] + 0xe0]) + msg.data[0x20 + (0x04 + arg3 + 0x20 + msg.data[0x04 + arg3 + 0x20] + msg.data[0x04 + arg3 + 0x20 + msg.data[0x04 + arg3 + 0x20] + 0xe0]) + 0x40] + 0x1f < 0x20 + (0x04 + arg3 + 0x20 + msg.data[0x04 + arg3 + 0x20] + msg.data[0x04 + arg3 + 0x20 + msg.data[0x04 + arg3 + 0x20] + 0xe0]) + msg.data[0x04 + arg3 + 0x20 + msg.data[0x04 + arg3 + 0x20] + msg.data[0x04 + arg3 + 0x20 + msg.data[0x04 + arg3 + 0x20] + 0xe0]]);
                            }
                        }
                    }
                } else {
                    if (msg.value) {
                        if (!msg.value) {
                            return 0;
                        } else {
                            require(address(msg.data[0x04 + arg3 + 0x20 + msg.data[0x04 + arg3 + 0x20 + (msg.data[0x04 + arg3] + type(uint256).max << 0x05)] + 0x60]), CustomError_807a7fb5());
                            (bool success, bytes memory ret0) = address(address(msg.data[0x04 + arg3 + 0x20 + msg.data[0x04 + arg3 + 0x20 + (msg.data[0x04 + arg3] + type(uint256).max << 0x05)] + 0x60])).Unresolved_70a08231(address(this), address(this)); // staticcall
                            require(success);
                            if (success) {
                                if (!(var_f + 0x20 > 0xffffffffffffffff | var_f + 0x20 < var_f)) {
                                    uint256 var_f = var_f + 0x20;
                                    require(var_f + 0x20 - var_f < 0x20);
                                }
                            } else {
                                require(0 >= 0, CustomError_807a7fb5());
                                if (0 <= 0) {
                                    require(0 < arg1, CustomError_807a7fb5());
                                    require(0 >= arg1, CustomError_807a7fb5());
                                    require(block.coinbase, CustomError_492b980e());
                                    payable(address(block.coinbase)).transfer(msg.value);
                                    require(success, CustomError_807a7fb5());
                                    return 0;
                                }
                            }
                        }
                    } else {
                        return 0;
                    }
                }
            }
        }
    }
    
    /// @custom:selector    0x8da5cb5b
    /// @custom:signature   Unresolved_8da5cb5b() public view returns (address)
    function Unresolved_8da5cb5b() public view returns (address) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0);
        return store_b;
    }
    
    /// @custom:selector    0x99eee9d0
    /// @custom:signature   Unresolved_99eee9d0(uint256 arg0, uint256 arg1, uint256 arg2, address arg3, address arg4, uint24 arg5) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg4 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg5 ["uint24", "bytes3", "int24"]
    function Unresolved_99eee9d0(uint256 arg0, uint256 arg1, uint256 arg2, address arg3, address arg4, uint24 arg5) public payable {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x60);
        require(arg2 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg2] <= 0xffffffffffffffff);
        require(0x04 + arg2 + 0x20 + msg.data[0x04 + arg2] - (0x04 + arg2 + 0x20) >= 0xa0);
        require(!(address(msg.data[0x04 + arg2 + 0x20]) - msg.data[0x04 + arg2 + 0x20]));
        require(!(address(msg.data[0x04 + arg2 + 0x20 + 0x20]) - msg.data[0x04 + arg2 + 0x20 + 0x20]));
        require(!(address(msg.data[0x04 + arg2 + 0x20 + 0x40]) - msg.data[0x04 + arg2 + 0x20 + 0x40]));
        require(!(address(msg.data[0x04 + arg2 + 0x20 + 0x60]) - msg.data[0x04 + arg2 + 0x20 + 0x60]));
        require(!(uint24(msg.data[0x04 + arg2 + 0x20 + 0x80]) - msg.data[0x04 + arg2 + 0x20 + 0x80]));
        require(!(msg.sender - address(msg.data[0x04 + arg2 + 0x20])), CustomError_0d948705());
        require(storage_map_a[address(msg.data[0x04 + arg2 + 0x20 + 0x20])].field_0, CustomError_af19c277());
        address var_d = address(msg.data[0x04 + arg2 + 0x20 + 0x40]);
        (bool success, bytes memory ret0) = address(address(msg.data[0x04 + arg2 + 0x20 + 0x20])).Unresolved_1698ee82(var_d); // staticcall
        require(success);
        if (!success) {
            require(!(0 - address(msg.data[0x04 + arg2 + 0x20])), CustomError_139a5abc());
            address var_e = address(msg.data[0x04 + arg2 + 0x20]);
            uint256 var_c = var_h + 0x64 - var_h + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0;
            if (!(var_h + (var_h + 0x64 - var_h + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) > 0xffffffffffffffff | var_h + (var_h + 0x64 - var_h + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < var_h)) {
                (bool success, bytes memory ret0) = address(address(msg.data[0x04 + arg2 + 0x20 + 0x40])).Unresolved_a9059cbb(var_e); // call
                if (!ret0.length) {
                    if (success) {
                        if (!var_j) {
                            require(0x60 + var_j + 0x20 - 0x80 >= 0x20);
                            require(var_c - var_c);
                        }
                    } else {
                        require(success, CustomError_b0966a67());
                    }
                }
            }
        }
    }
    
    /// @custom:selector    0xd3487997
    /// @custom:signature   Unresolved_d3487997(uint256 arg0, uint256 arg1, uint256 arg2, address arg3, address arg4, uint24 arg5) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg4 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg5 ["uint24", "bytes3", "int24"]
    function Unresolved_d3487997(uint256 arg0, uint256 arg1, uint256 arg2, address arg3, address arg4, uint24 arg5) public payable {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x60);
        require(arg2 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg2] <= 0xffffffffffffffff);
        require(0x04 + arg2 + 0x20 + msg.data[0x04 + arg2] - (0x04 + arg2 + 0x20) >= 0xa0);
        require(!(address(msg.data[0x04 + arg2 + 0x20]) - msg.data[0x04 + arg2 + 0x20]));
        require(!(address(msg.data[0x04 + arg2 + 0x20 + 0x20]) - msg.data[0x04 + arg2 + 0x20 + 0x20]));
        require(!(address(msg.data[0x04 + arg2 + 0x20 + 0x40]) - msg.data[0x04 + arg2 + 0x20 + 0x40]));
        require(!(address(msg.data[0x04 + arg2 + 0x20 + 0x60]) - msg.data[0x04 + arg2 + 0x20 + 0x60]));
        require(!(uint24(msg.data[0x04 + arg2 + 0x20 + 0x80]) - msg.data[0x04 + arg2 + 0x20 + 0x80]));
        require(!(msg.sender - address(msg.data[0x04 + arg2 + 0x20])), CustomError_0d948705());
        require(storage_map_a[address(msg.data[0x04 + arg2 + 0x20 + 0x20])].field_0, CustomError_af19c277());
        address var_d = address(msg.data[0x04 + arg2 + 0x20 + 0x40]);
        (bool success, bytes memory ret0) = address(address(msg.data[0x04 + arg2 + 0x20 + 0x20])).Unresolved_1698ee82(var_d); // staticcall
        require(success);
        if (!success) {
            require(!(0 - address(msg.data[0x04 + arg2 + 0x20])), CustomError_139a5abc());
            address var_e = address(msg.data[0x04 + arg2 + 0x20]);
            uint256 var_c = var_h + 0x64 - var_h + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0;
            if (!(var_h + (var_h + 0x64 - var_h + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) > 0xffffffffffffffff | var_h + (var_h + 0x64 - var_h + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < var_h)) {
                (bool success, bytes memory ret0) = address(address(msg.data[0x04 + arg2 + 0x20 + 0x40])).Unresolved_a9059cbb(var_e); // call
                if (!ret0.length) {
                    if (success) {
                        if (!var_j) {
                            require(0x60 + var_j + 0x20 - 0x80 >= 0x20);
                            require(var_c - var_c);
                        }
                    } else {
                        require(success, CustomError_b0966a67());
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
        require(!(msg.sender - store_b), CustomError_30cd7471());
        require(arg0, CustomError_d92e233d());
        store_e = store_e & 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 | arg0;
    }
    
    /// @custom:selector    0xfa461e33
    /// @custom:signature   Unresolved_fa461e33(uint256 arg0, uint256 arg1, uint256 arg2, address arg3, address arg4, address arg5, uint24 arg6) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg4 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg5 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg6 ["uint24", "bytes3", "int24"]
    function Unresolved_fa461e33(uint256 arg0, uint256 arg1, uint256 arg2, address arg3, address arg4, address arg5, uint24 arg6) public payable {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x60);
        require(arg2 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg2] <= 0xffffffffffffffff);
        require(arg0 > 0, CustomError_a5b36868());
        require(0x04 + arg2 + 0x20 + msg.data[0x04 + arg2] - (0x04 + arg2 + 0x20) >= 0xc0);
        require(!(address(msg.data[0x04 + arg2 + 0x20]) - msg.data[0x04 + arg2 + 0x20]));
        require(!(address(msg.data[0x04 + arg2 + 0x20 + 0x20]) - msg.data[0x04 + arg2 + 0x20 + 0x20]));
        require(!(address(msg.data[0x04 + arg2 + 0x20 + 0x40]) - msg.data[0x04 + arg2 + 0x20 + 0x40]));
        require(!(address(msg.data[0x04 + arg2 + 0x20 + 0x60]) - msg.data[0x04 + arg2 + 0x20 + 0x60]));
        require(!(address(msg.data[0x04 + arg2 + 0x20 + 0x80]) - msg.data[0x04 + arg2 + 0x20 + 0x80]));
        require(!(uint24(msg.data[0x04 + arg2 + 0x20 + 0xa0]) - msg.data[0x04 + arg2 + 0x20 + 0xa0]));
        require(!(msg.sender - address(msg.data[0x04 + arg2 + 0x20])), CustomError_615e7623());
        require(storage_map_a[address(msg.data[0x04 + arg2 + 0x20 + 0x40])].field_0, CustomError_c458c331());
        require(address(msg.data[0x04 + arg2 + 0x20 + 0x20]) == address(msg.data[0x04 + arg2 + 0x20 + 0x80]), CustomError_5d9631c8());
        address var_d = address(msg.data[0x04 + arg2 + 0x20 + 0x60]);
        (bool success, bytes memory ret0) = address(address(msg.data[0x04 + arg2 + 0x20 + 0x40])).Unresolved_1698ee82(var_d); // staticcall
        require(success);
        if (success) {
            if (!(var_g + 0x20 > 0xffffffffffffffff | var_g + 0x20 < var_g)) {
                uint256 var_g = var_g + 0x20;
                require(var_g + 0x20 - var_g < 0x20);
            }
        } else {
            require(!(0 - address(msg.data[0x04 + arg2 + 0x20])), CustomError_de04ddd4());
            address var_e = address(msg.data[0x04 + arg2 + 0x20]);
            uint256 var_c = var_g + 0x64 - var_g + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0;
            if (!(var_g + (var_g + 0x64 - var_g + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) > 0xffffffffffffffff | var_g + (var_g + 0x64 - var_g + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < var_g)) {
                (bool success, bytes memory ret0) = address(address(msg.data[0x04 + arg2 + 0x20 + 0x20])).Unresolved_a9059cbb(var_e); // call
                if (!ret0.length) {
                    if (success) {
                        if (!var_j) {
                            require(0x60 + var_j + 0x20 - 0x80 >= 0x20);
                            require(var_c - var_c);
                        }
                    } else {
                        require(success, CustomError_3479b610());
                    }
                }
            }
        }
    }
}
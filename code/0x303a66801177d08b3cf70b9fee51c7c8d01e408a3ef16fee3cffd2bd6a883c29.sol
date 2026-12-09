// heimdall 0.9.2; decompiled from the runtime code of 0x4dcf44722b2072a3eb36b9e6e0f6fe19e8d574a7, read at block 26590000.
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
    uint256 public constant proxiableUUID = e07c8dba;
    uint256 public constant entryPoint = 383729706848401342124629491441490834404733931529;
    bytes public constant UPGRADE_INTERFACE_VERSION = 0xBytes([53, 46, 48, 46, 48]);
    
    bytes32 store_b;
    uint256 store_a;
    
    event Upgraded(address);
    error CustomError_00000000();
    event PolicyUpdated(address, address);
    
    /// @custom:selector    0x1626ba7e
    /// @custom:signature   Unresolved_1626ba7e(uint256 arg0, uint256 arg1) public payable returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_1626ba7e(uint256 arg0, uint256 arg1) public payable returns (uint256) {
        require(msg.value);
        require((msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc) < 0x40);
        require(arg1 > 0xffffffffffffffff);
        require(!(arg1 + 0x23) < msg.data.length);
        require(arg1 > 0xffffffffffffffff);
        require(((arg1 + (arg1)) + 0x24) > msg.data.length);
        require(arg1 < 0x20);
        require(0x20 > (arg1));
        require(uint0((msg.data[0x24 + arg1] >> 0xd0) & (msg.data[0x24 + arg1] >> 0xa0)));
        require(!uint48(msg.data[0x24 + arg1] >> 0xa0));
        require(!0x01 < 0x02);
        require((block.number ^ ((block.timestamp ^ block.number) * !0x01)) > (uint48(msg.data[0x24 + arg1] >> 0xd0)));
        require((block.number ^ ((block.timestamp ^ block.number) * !0x01)) > (uint48(msg.data[0x24 + arg1] >> 0xd0)));
        require(!(block.number ^ ((block.timestamp ^ block.number) * !0x01)) > (uint48(msg.data[0x24 + arg1] >> 0xd0)));
        return 0xffffffff00000000000000000000000000000000000000000000000000000000;
        require(!address(store_a));
        address var_d = address(this);
        (bool success, bytes memory ret0) = address(store_a).Unresolved_4f6fea29(var_d); // staticcall
        if (0) {
            if (0xffffffffffffffffffffffffffffffffffffffff == 0) {
                return 0xffffffff00000000000000000000000000000000000000000000000000000000;
                require(0);
                uint256 var_l = var_l + 0x80;
                require(0xffffffffffffffffffffffffffffffffffffffff == 0);
                require(((var_l + 0x80) > 0xffffffffffffffff) | ((var_l + 0x80) < var_l));
                require(!bytes1(store_a));
                require(((store_a >> 0x01) < 0x20) == (bytes1(store_a)));
                require(!bytes1(store_a));
                require(0x01 == (bytes1(store_a)));
                var_l = var_l + (uint248((((var_l + 0) + 0x20) - var_l) + 0x1f));
                require(0 < (store_a >> 0x01));
                require(((var_l + (uint248((((var_l + 0) + 0x20) - var_l) + 0x1f))) > 0xffffffffffffffff) | ((var_l + (uint248((((var_l + 0) + 0x20) - var_l) + 0x1f))) < var_l));
                require(!bytes1(store_a));
                require(((store_a >> 0x01) < 0x20) == (bytes1(store_a)));
                require(!bytes1(store_a));
                require(0x01 == (bytes1(store_a)));
                require(0 < (store_a >> 0x01));
                require(((var_l + (uint248((((var_l + 0) + 0x20) - var_l) + 0x1f))) > 0xffffffffffffffff) | ((var_l + (uint248((((var_l + 0) + 0x20) - var_l) + 0x1f))) < var_l));
                return 0xffffffff00000000000000000000000000000000000000000000000000000000;
                require(((var_l + (uint248((0 - var_l) + 0x1f))) > 0xffffffffffffffff) | ((var_l + (uint248((0 - var_l) + 0x1f))) < var_l));
            }
            return 0xffffffff00000000000000000000000000000000000000000000000000000000;
            require(!0);
        }
        require(!(uint48(msg.data[0x24 + arg1] >> 0xa0)) < (block.number ^ ((block.timestamp ^ block.number) * !0x01)));
        require(uint48(msg.data[0x24 + arg1] >> 0xa0) < (block.number ^ ((block.timestamp ^ block.number) * !0x01)));
        return 0xffffffff00000000000000000000000000000000000000000000000000000000;
        require(!0x01 < 0x02);
        return 0xffffffff00000000000000000000000000000000000000000000000000000000;
    }
    
    /// @custom:selector    0x4f1ef286
    /// @custom:signature   Unresolved_4f1ef286(address arg0, uint256 arg1) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_4f1ef286(address arg0, uint256 arg1) public payable {
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x40);
        require(arg0 - (address(arg0)));
        require(arg1 > 0xffffffffffffffff);
        require(!((arg1 + 0x23) < msg.data.length), CustomError_e07c8dba());
        require(arg1 > 0xffffffffffffffff, CustomError_e07c8dba());
        require(((var_c + (uint248((0x20 + (0x1f + (arg1))) + 0x1f))) > 0xffffffffffffffff) | ((var_c + (uint248((0x20 + (0x1f + (arg1))) + 0x1f))) < var_c), CustomError_e07c8dba());
        uint256 var_c = var_c + (uint248((0x20 + (0x1f + (arg1))) + 0x1f));
        uint256 var_d = (arg1);
        require((arg1 + 0x24) + var_d > msg.data.length, CustomError_e07c8dba());
        require(!(0x4dcf44722b2072a3eb36b9e6e0f6fe19e8d574a7 == address(this)), CustomError_e07c8dba());
        require(0x4dcf44722b2072a3eb36b9e6e0f6fe19e8d574a7 == address(this), CustomError_e07c8dba());
        require(!(msg.sender == address(this)), CustomError_4c9c8ce3());
        require(!(0x433709009b8330fda32311df1c2afa402ed8d009 == msg.sender), CustomError_4c9c8ce3());
        (bool success, bytes memory ret0) = address(arg0).proxiableUUID(); // staticcall
        var_a = var_a;
        require(0 - var_a, CustomError_4c9c8ce3());
        require(!address(arg0).code.length, CustomError_4c9c8ce3());
        store_a = (address(arg0)) | (uint96(store_a));
        emit Upgraded(address(arg0));
        require(!var_c.length, CustomError_d6bda275());
        (bool success, bytes memory ret0) = address(arg0).Unresolved_(var_g); // delegatecall
        require(!ret0.length, CustomError_d6bda275());
        var_c = (var_c + ret0.length) + 0x20;
        if (ret0.length) {
        }
        require(msg.value, CustomError_b398979f());
        require(0x20 > ret0.length);
        require(((var_c + 0x20) > 0xffffffffffffffff) | ((var_c + 0x20) < var_c));
        var_c = var_c + 0x20;
        require(((var_c + 0x20) - var_c) < 0x20);
        require(!(msg.sender == address(this)), CustomError_7cf8632b());
        require(!(address(store_a) == 0x4dcf44722b2072a3eb36b9e6e0f6fe19e8d574a7), CustomError_e07c8dba());
    }
    
    /// @custom:selector    0xd087d288
    /// @custom:signature   getNonce() public payable returns (uint256)
    function getNonce() public payable returns (uint256) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        address var_b = address(this);
        (bool success, bytes memory ret0) = address(0x433709009b8330fda32311df1c2afa402ed8d009).Unresolved_35567e1a(var_b); // staticcall
        return 0;
        require(0x20 > ret0.length);
        require(((var_d + 0x20) > 0xffffffffffffffff) | ((var_d + 0x20) < var_d));
        uint256 var_d = var_d + 0x20;
        require(((var_d + 0x20) - var_d) < 0x20);
        return var_d.length;
    }
    
    /// @custom:selector    0x3e1b0812
    /// @custom:signature   getNonce(uint192 arg0) public payable returns (uint256)
    /// @param              arg0 ["uint192", "bytes24", "int192"]
    function getNonce(uint192 arg0) public payable returns (uint256) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20);
        require(arg0 - (uint192(arg0)));
        address var_b = address(this);
        (bool success, bytes memory ret0) = address(0x433709009b8330fda32311df1c2afa402ed8d009).Unresolved_35567e1a(var_b); // staticcall
        return 0;
        require(0x20 > ret0.length);
        require(((var_d + 0x20) > 0xffffffffffffffff) | ((var_d + 0x20) < var_d));
        uint256 var_d = var_d + 0x20;
        require(((var_d + 0x20) - var_d) < 0x20);
        return var_d.length;
    }
    
    /// @custom:selector    0x41d30b7f
    /// @custom:signature   initializePolicy(address arg0) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function initializePolicy(address arg0) public payable {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20);
        require(arg0 - (address(arg0)));
        require(!(bytes1(store_a >> 0x40)), CustomError_f92ee8a9());
        require(bytes1(store_a >> 0x40), CustomError_f92ee8a9());
        store_a = 0x010000000000000002 | (uint184(store_a));
        require(!(msg.sender == address(this)), CustomError_4e34e983());
        require(!(0x433709009b8330fda32311df1c2afa402ed8d009 == msg.sender), CustomError_4e34e983());
        require(address(store_a), CustomError_4e34e983());
        require(((var_b + 0x40) > 0xffffffffffffffff) | ((var_b + 0x40) < var_b), CustomError_d7e6bcf8());
        uint256 var_b = var_b + 0x40;
        require(((var_b + 0x40) > 0xffffffffffffffff) | ((var_b + 0x40) < var_b), CustomError_d7e6bcf8());
        var_b = var_b + 0x40;
        require(!(bytes1(store_a >> 0x40)), CustomError_d7e6bcf8());
        require(!(bytes1(store_a >> 0x40)), CustomError_d7e6bcf8());
        if (var_b.length > 0xffffffffffffffff) {
            require(var_b.length > 0xffffffffffffffff, CustomError_7cf8632b());
            require(!(bytes1(store_a)), CustomError_7cf8632b());
            require(((store_a >> 0x01) < 0x20) == (bytes1(store_a)), CustomError_7cf8632b());
            require((store_a >> 0x01) > 0x1f, CustomError_7cf8632b());
            require(var_b.length < 0x20, CustomError_7cf8632b());
            require((0x42ad5d3e1f2e6e70edcf6d991b8a3023d3fca8047a131592f9edb9fd9b89d57d + ((var_b.length + 0x1f) >> 0x05)) < (((0x1f + (store_a >> 0x01)) >> 0x05) + 0x42ad5d3e1f2e6e70edcf6d991b8a3023d3fca8047a131592f9edb9fd9b89d57d), CustomError_7cf8632b());
            require(0x01 == (var_b.length > 0x1f), CustomError_7cf8632b());
            require(0 < (uint248(var_b.length)), CustomError_7cf8632b());
            store_a = (var_b.length << 0x01) + 0x01;
            require(uint248(var_b.length) < var_b.length, CustomError_7cf8632b());
            require(var_b.length > 0xffffffffffffffff, CustomError_7cf8632b());
        }
        require(!(msg.sender == address(this)), CustomError_7cf8632b());
    }
    
    /// @custom:selector    0x7d4163d3
    /// @custom:signature   setPolicy(address arg0) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function setPolicy(address arg0) public payable {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20);
        require(arg0 - (address(arg0)));
        require(!(msg.sender == address(this)), CustomError_447d2d0b());
        require(!(0x433709009b8330fda32311df1c2afa402ed8d009 == msg.sender), CustomError_447d2d0b());
        require(!(address(arg0)), CustomError_447d2d0b());
        require(address(arg0) == address(this), CustomError_447d2d0b());
        var_b = 0x01ffc9a700000000000000000000000000000000000000000000000000000000;
        (bool success, bytes memory ret0) = address(arg0).{ gas: 0x7530 }Unresolved_01ffc9a7(var_b); // staticcall
        require(0, CustomError_447d2d0b());
        var_b = 0x4f6fea2900000000000000000000000000000000000000000000000000000000;
        (bool success, bytes memory ret0) = address(arg0).{ gas: 0x7530 }Unresolved_01ffc9a7(var_b); // staticcall
        var_a = var_a;
        store_a = (address(arg0)) | (uint96(store_a));
        emit PolicyUpdated(address(store_a), address(arg0));
        require(!((ret0.length > 0x1f) & (var_a)), CustomError_447d2d0b());
        store_a = (address(arg0)) | (uint96(store_a));
        emit PolicyUpdated(address(store_a), address(arg0));
        var_a = 0x01ffc9a700000000000000000000000000000000000000000000000000000000;
        var_b = 0xffffffff00000000000000000000000000000000000000000000000000000000;
        (bool success, bytes memory ret0) = address(arg0).{ gas: 0x7530 }Unresolved_01ffc9a7(var_b); // staticcall
        if (!(ret0.length > 0x1f) & (var_a)) {
        }
        require(!(msg.sender == address(this)), CustomError_7cf8632b());
    }
    
    /// @custom:selector    0xf9782b5d
    /// @custom:signature   Unresolved_f9782b5d(uint256 arg0, address arg1, uint248 arg2, uint248 arg3, uint256 arg4) public view
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg2 ["uint248", "bytes31", "int248"]
    /// @param              arg3 ["uint248", "bytes31", "int248"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    function Unresolved_f9782b5d(uint256 arg0, address arg1, uint248 arg2, uint248 arg3, uint256 arg4) public view {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0xa0);
        require(arg1 - (address(arg1)));
        require(arg2 - (uint48(arg2)));
        require(arg3 - (uint48(arg3)));
        require(!arg4 < 0x02);
        require(!(uint48(arg2) > 0x7fffffffffff), CustomError_57697ed1());
        require(uint48(arg2) > 0x7fffffffffff, CustomError_57697ed1());
        require(uint48(arg3), CustomError_24b321e4());
        require(!(uint48(arg3) > (uint48(arg2))), CustomError_24b321e4());
        require(0 == !arg4, CustomError_24b321e4());
        require(0x01 == arg4, CustomError_24b321e4());
        require(((var_f + 0x80) > 0xffffffffffffffff) | ((var_f + 0x80) < var_f), CustomError_24b321e4());
        uint256 var_f = var_f + 0x80;
        require(!(bytes1(store_a)), CustomError_24b321e4());
        require(((store_a >> 0x01) < 0x20) == (bytes1(store_a)), CustomError_24b321e4());
        require(!(bytes1(store_a)), CustomError_24b321e4());
        require(0x01 == (bytes1(store_a)), CustomError_24b321e4());
        require(0 < (store_a >> 0x01), CustomError_24b321e4());
        require(((var_f + (uint248((((var_f + 0) + 0x20) - var_f) + 0x1f))) > 0xffffffffffffffff) | ((var_f + (uint248((((var_f + 0) + 0x20) - var_f) + 0x1f))) < var_f), CustomError_24b321e4());
        var_f = var_f + (uint248((((var_f + 0) + 0x20) - var_f) + 0x1f));
        require(!(bytes1(store_a)), CustomError_24b321e4());
        require(((store_a >> 0x01) < 0x20) == (bytes1(store_a)), CustomError_24b321e4());
        require(!(bytes1(store_a)), CustomError_24b321e4());
        require(0x01 == (bytes1(store_a)), CustomError_24b321e4());
        require(0 < (store_a >> 0x01), CustomError_24b321e4());
        require(((var_f + (uint248((((var_f + 0) + 0x20) - var_f) + 0x1f))) > 0xffffffffffffffff) | ((var_f + (uint248((((var_f + 0) + 0x20) - var_f) + 0x1f))) < var_f), CustomError_24b321e4());
        require(((var_f + (uint248((0 - var_f) + 0x1f))) > 0xffffffffffffffff) | ((var_f + (uint248((0 - var_f) + 0x1f))) < var_f), CustomError_24b321e4());
        require(!(0x7fffffffffff > (uint48(arg2))), CustomError_24b321e4());
    }
    
    /// @custom:selector    0xe9ae5c53
    /// @custom:signature   Unresolved_e9ae5c53(bool arg0, uint256 arg1, uint256 arg2, uint256 arg3, uint256 arg4) public payable
    /// @param              arg0 ["bool", "uint8", "bytes1", "int8"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    function Unresolved_e9ae5c53(bool arg0, uint256 arg1, uint256 arg2, uint256 arg3, uint256 arg4) public payable {
        require((msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc) < 0x40);
        require(arg1 > 0xffffffffffffffff);
        require(!(arg1 + 0x23) < msg.data.length);
        require(arg1 > 0xffffffffffffffff);
        require(((arg1 + (arg1)) + 0x24) > msg.data.length, CustomError_7f181275());
        require(!(0x433709009b8330fda32311df1c2afa402ed8d009 == msg.sender), CustomError_7f181275());
        require(!(0x433709009b8330fda32311df1c2afa402ed8d009 == msg.sender), CustomError_7f181275());
        require(0x0100000000000000000000000000000000000000000000000000000000000000 == (bytes1(arg0)), CustomError_7f181275());
        require(!(bytes1(arg0 << 0x08)), CustomError_7f181275());
        require(!(!bytes1(arg0 << 0x08)), CustomError_7f181275());
        require((msg.data[0x24 + arg1] >> 0x40) | (msg.data[(0x24 + arg1) + (msg.data[0x24 + arg1])] >> 0x40), CustomError_ba597e7e());
        require((0x24 + arg1) + (msg.data[0x24 + arg1]) + (msg.data[(0x24 + arg1) + (msg.data[0x24 + arg1])] << 0x05) > ((0x24 + arg1) + (arg1) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) | (msg.data[0x24 + arg1] >> 0x40), CustomError_eb0bcc5d());
        require(msg.data[(0x24 + arg1) + (msg.data[0x24 + arg1])], CustomError_eb0bcc5d());
        require((msg.data[((0x24 + arg1) + (msg.data[0x24 + arg1]) + ((0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff + (msg.data[(0x24 + arg1) + (msg.data[0x24 + arg1])])) << 0x05)) + 0x20] | (msg.data[((0x24 + arg1) + (msg.data[0x24 + arg1]) + (msg.data[((0x24 + arg1) + (msg.data[0x24 + arg1]) + ((0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff + (msg.data[(0x24 + arg1) + (msg.data[0x24 + arg1])])) << 0x05)) + 0x20])) + 0x60]) | (msg.data[((0x24 + arg1) + (msg.data[0x24 + arg1]) + (msg.data[((0x24 + arg1) + (msg.data[0x24 + arg1]) + ((0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff + (msg.data[(0x24 + arg1) + (msg.data[0x24 + arg1])])) << 0x05)) + 0x20]) + (msg.data[((0x24 + arg1) + (msg.data[0x24 + arg1]) + (msg.data[((0x24 + arg1) + (msg.data[0x24 + arg1]) + ((0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff + (msg.data[(0x24 + arg1) + (msg.data[0x24 + arg1])])) << 0x05)) + 0x20])) + 0x60])) + 0x20]) >> 0x40) | (((0x24 + arg1) + (msg.data[0x24 + arg1]) + (msg.data[((0x24 + arg1) + (msg.data[0x24 + arg1]) + ((0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff + (msg.data[(0x24 + arg1) + (msg.data[0x24 + arg1])])) << 0x05)) + 0x20]) + 0x60) > ((0x24 + arg1) + (arg1) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) | (((0x24 + arg1) + (msg.data[0x24 + arg1]) + (msg.data[((0x24 + arg1) + (msg.data[0x24 + arg1]) + ((0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff + (msg.data[(0x24 + arg1) + (msg.data[0x24 + arg1])])) << 0x05)) + 0x20]) + (msg.data[((0x24 + arg1) + (msg.data[0x24 + arg1]) + (msg.data[((0x24 + arg1) + (msg.data[0x24 + arg1]) + ((0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff + (msg.data[(0x24 + arg1) + (msg.data[0x24 + arg1])])) << 0x05)) + 0x20])) + 0x60]) + (msg.data[((0x24 + arg1) + (msg.data[0x24 + arg1]) + (msg.data[((0x24 + arg1) + (msg.data[0x24 + arg1]) + ((0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff + (msg.data[(0x24 + arg1) + (msg.data[0x24 + arg1])])) << 0x05)) + 0x20]) + (msg.data[((0x24 + arg1) + (msg.data[0x24 + arg1]) + (msg.data[((0x24 + arg1) + (msg.data[0x24 + arg1]) + ((0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff + (msg.data[(0x24 + arg1) + (msg.data[0x24 + arg1])])) << 0x05)) + 0x20])) + 0x60])) + 0x20]) + 0x20) > ((0x24 + arg1) + (arg1) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0))), CustomError_eb0bcc5d());
        require(0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff + (msg.data[(0x24 + arg1) + (msg.data[0x24 + arg1])]), CustomError_eb0bcc5d());
        require(arg1 < 0x20, CustomError_eb0bcc5d());
        require(0x20 > (arg1), CustomError_eb0bcc5d());
        require(msg.data[0x24 + arg1] > (arg1 + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0), CustomError_eb0bcc5d());
        require(msg.data[0x24 + arg1] > (msg.data[0x24 + arg1] + 0x20));
        require(arg1 < (msg.data[0x24 + arg1] + 0x20), CustomError_eb0bcc5d());
        require(!(msg.data[(0x24 + arg1) + (msg.data[0x24 + arg1])] > 0xffffffffffffffff), CustomError_eb0bcc5d());
        require(msg.data[(0x24 + arg1) + (msg.data[0x24 + arg1])] > 0xffffffffffffffff, CustomError_eb0bcc5d());
        require(msg.data[(0x24 + arg1) + (msg.data[0x24 + arg1])] > 0xffffffffffffffff);
        require(((var_c + (uint248((0x20 + (msg.data[(0x24 + arg1) + (msg.data[0x24 + arg1])] << 0x05)) + 0x1f))) > 0xffffffffffffffff) | ((var_c + (uint248((0x20 + (msg.data[(0x24 + arg1) + (msg.data[0x24 + arg1])] << 0x05)) + 0x1f))) < var_c));
        uint256 var_c = var_c + (uint248((0x20 + (msg.data[(0x24 + arg1) + (msg.data[0x24 + arg1])] << 0x05)) + 0x1f));
        require(msg.data[(0x24 + arg1) + (msg.data[0x24 + arg1])] > 0xffffffffffffffff);
        require(0 < ((0x20 + (msg.data[(0x24 + arg1) + (msg.data[0x24 + arg1])] << 0x05)) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0));
        require(0 < (msg.data[(0x24 + arg1) + (msg.data[0x24 + arg1])]));
        require(!0 < (msg.data[(0x24 + arg1) + (msg.data[0x24 + arg1])]));
        require(!(msg.data[(0x20 + ((0x24 + arg1) + (msg.data[0x24 + arg1]))) + 0]) < ((msg.data.length - (0x20 + ((0x24 + arg1) + (msg.data[0x24 + arg1])))) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffa1));
        require(msg.data[(0x20 + ((0x24 + arg1) + (msg.data[0x24 + arg1]))) + (msg.data[(0x20 + ((0x24 + arg1) + (msg.data[0x24 + arg1]))) + 0])] - (address(msg.data[(0x20 + ((0x24 + arg1) + (msg.data[0x24 + arg1]))) + (msg.data[(0x20 + ((0x24 + arg1) + (msg.data[0x24 + arg1]))) + 0])])));
        require(!0 < (msg.data[(0x24 + arg1) + (msg.data[0x24 + arg1])]));
        require(!(msg.data[(0x20 + ((0x24 + arg1) + (msg.data[0x24 + arg1]))) + 0]) < ((msg.data.length - (0x20 + ((0x24 + arg1) + (msg.data[0x24 + arg1])))) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffa1));
        require(!0 < (msg.data[(0x24 + arg1) + (msg.data[0x24 + arg1])]));
        require(!(msg.data[(0x20 + ((0x24 + arg1) + (msg.data[0x24 + arg1]))) + 0]) < ((msg.data.length - (0x20 + ((0x24 + arg1) + (msg.data[0x24 + arg1])))) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffa1));
        require(!(msg.data[((0x20 + ((0x24 + arg1) + (msg.data[0x24 + arg1]))) + (msg.data[(0x20 + ((0x24 + arg1) + (msg.data[0x24 + arg1]))) + 0])) + 0x40]) < ((msg.data.length - ((0x20 + ((0x24 + arg1) + (msg.data[0x24 + arg1]))) + (msg.data[(0x20 + ((0x24 + arg1) + (msg.data[0x24 + arg1]))) + 0]))) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe1));
        require(msg.data[((0x20 + ((0x24 + arg1) + (msg.data[0x24 + arg1]))) + (msg.data[(0x20 + ((0x24 + arg1) + (msg.data[0x24 + arg1]))) + 0])) + (msg.data[((0x20 + ((0x24 + arg1) + (msg.data[0x24 + arg1]))) + (msg.data[(0x20 + ((0x24 + arg1) + (msg.data[0x24 + arg1]))) + 0])) + 0x40])] > 0xffffffffffffffff);
        require((0x20 + ((0x20 + ((0x24 + arg1) + (msg.data[0x24 + arg1]))) + (msg.data[(0x20 + ((0x24 + arg1) + (msg.data[0x24 + arg1]))) + 0]) + (msg.data[((0x20 + ((0x24 + arg1) + (msg.data[0x24 + arg1]))) + (msg.data[(0x20 + ((0x24 + arg1) + (msg.data[0x24 + arg1]))) + 0])) + 0x40]))) > (msg.data.length - (msg.data[((0x20 + ((0x24 + arg1) + (msg.data[0x24 + arg1]))) + (msg.data[(0x20 + ((0x24 + arg1) + (msg.data[0x24 + arg1]))) + 0])) + (msg.data[((0x20 + ((0x24 + arg1) + (msg.data[0x24 + arg1]))) + (msg.data[(0x20 + ((0x24 + arg1) + (msg.data[0x24 + arg1]))) + 0])) + 0x40])])));
        require(0 == (!address(msg.data[(0x20 + ((0x24 + arg1) + (msg.data[0x24 + arg1]))) + (msg.data[(0x20 + ((0x24 + arg1) + (msg.data[0x24 + arg1]))) + 0])])));
        (bool success, bytes memory ret0) = address(msg.data[(0x20 + ((0x24 + arg1) + (msg.data[0x24 + arg1]))) + (msg.data[(0x20 + ((0x24 + arg1) + (msg.data[0x24 + arg1]))) + 0])]).transfer(msg.data[((0x20 + ((0x24 + arg1) + (msg.data[0x24 + arg1]))) + (msg.data[(0x20 + ((0x24 + arg1) + (msg.data[0x24 + arg1]))) + 0])) + 0x20]);
        require(!ret0.length);
        require(!var_g);
        require(ret0.length > 0xffffffffffffffff, CustomError_d6bda275());
        require(((var_c + (uint248((0x20 + (0x1f + ret0.length)) + 0x1f))) > 0xffffffffffffffff) | ((var_c + (uint248((0x20 + (0x1f + ret0.length)) + 0x1f))) < var_c), CustomError_d6bda275());
        var_c = var_c + (uint248((0x20 + (0x1f + ret0.length)) + 0x1f));
        require(!var_c.length, CustomError_d6bda275());
        (bool success, bytes memory ret0) = address(this).transfer(msg.data[((0x20 + ((0x24 + arg1) + (msg.data[0x24 + arg1]))) + (msg.data[(0x20 + ((0x24 + arg1) + (msg.data[0x24 + arg1]))) + 0])) + 0x20]);
        require(!ret0.length);
        require(ret0.length > 0xffffffffffffffff);
        require(((var_c + (uint248((0x20 + (0x1f + ret0.length)) + 0x1f))) > 0xffffffffffffffff) | ((var_c + (uint248((0x20 + (0x1f + ret0.length)) + 0x1f))) < var_c));
        require(0x0100000000000000000000000000000000000000000000000000000000000000 == (bytes1(arg0)), CustomError_7f181275());
        require(!(0x0100000000000000000000000000000000000000000000000000000000000000 == (bytes1(arg0))), CustomError_7f181275());
        require(!(msg.sender == address(this)), CustomError_7cf8632b());
    }
    
    /// @custom:selector    0xc4d66de8
    /// @custom:signature   initialize(address arg0) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function initialize(address arg0) public payable {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20);
        require(arg0 - (address(arg0)));
        if (!uint64(store_a)) {
            require(!(uint64(store_a)), CustomError_d7e6bcf8());
            require(0x01 == (uint64(store_a)), CustomError_d7e6bcf8());
            require(!(!uint64(store_a)), CustomError_d7e6bcf8());
            store_a = (uint192(store_a)) | 0x01;
            require(address(this).code.length, CustomError_d7e6bcf8());
            require(!(bytes1(store_a >> 0x40)), CustomError_d7e6bcf8());
            require(!(bytes1(store_a >> 0x40)), CustomError_d7e6bcf8());
            uint256 var_c = var_c + 0x40;
            require(((var_c + 0x40) > 0xffffffffffffffff) | ((var_c + 0x40) < var_c), CustomError_d7e6bcf8());
            var_c = var_c + 0x40;
            require(((var_c + 0x40) > 0xffffffffffffffff) | ((var_c + 0x40) < var_c), CustomError_d7e6bcf8());
            require(!(bytes1(store_a >> 0x40)), CustomError_d7e6bcf8());
            require(!(bytes1(store_a >> 0x40)), CustomError_d7e6bcf8());
            require(var_c.length > 0xffffffffffffffff, CustomError_d7e6bcf8());
            require(!(bytes1(store_a)), CustomError_d7e6bcf8());
            require(((store_a >> 0x01) < 0x20) == (bytes1(store_a)), CustomError_d7e6bcf8());
            require((store_a >> 0x01) > 0x1f, CustomError_d7e6bcf8());
            require(var_c.length < 0x20, CustomError_d7e6bcf8());
            require((0x42ad5d3e1f2e6e70edcf6d991b8a3023d3fca8047a131592f9edb9fd9b89d57d + ((var_c.length + 0x1f) >> 0x05)) < (((0x1f + (store_a >> 0x01)) >> 0x05) + 0x42ad5d3e1f2e6e70edcf6d991b8a3023d3fca8047a131592f9edb9fd9b89d57d), CustomError_d7e6bcf8());
            require(0x01 == (var_c.length > 0x1f), CustomError_d7e6bcf8());
            require(0 < (uint248(var_c.length)), CustomError_d7e6bcf8());
            store_a = (var_c.length << 0x01) + 0x01;
            require(uint248(var_c.length) < var_c.length, CustomError_d7e6bcf8());
            require(var_c.length > 0xffffffffffffffff, CustomError_d7e6bcf8());
        }
        require(!(!uint64(store_a)), CustomError_f92ee8a9());
    }
    
    /// @custom:selector    0xce1e4626
    /// @custom:signature   getPolicy() public view returns (address)
    function getPolicy() public view returns (address) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        return address(store_a);
    }
    
    /// @custom:selector    0xd03c7914
    /// @custom:signature   Unresolved_d03c7914(bool arg0) public pure returns (bool)
    /// @param              arg0 ["bool", "uint8", "bytes1", "int8"]
    function Unresolved_d03c7914(bool arg0) public pure returns (bool) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20);
        require(0x0100000000000000000000000000000000000000000000000000000000000000 == (bytes1(arg0)));
        require(!bytes1(arg0 << 0x08));
        return !(bytes1(arg0 << 0x08));
        return !(uint32(arg0 << 0x30));
        require(0x0100000000000000000000000000000000000000000000000000000000000000 == (bytes1(arg0)));
        return !(uint32(arg0 << 0x30));
        return !(!0x0100000000000000000000000000000000000000000000000000000000000000 == (bytes1(arg0)));
    }
    
    /// @custom:selector    0x19822f7c
    /// @custom:signature   Unresolved_19822f7c(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3, uint256 arg4) public payable returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg8 ["uint256", "bytes32", "int256"]
    function Unresolved_19822f7c(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3, uint256 arg4) public payable returns (uint256) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x60);
        require(arg0 > 0xffffffffffffffff);
        require(((msg.data.length - arg0) + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc) < 0x0120);
        require(msg.sender - 0x433709009b8330fda32311df1c2afa402ed8d009);
        require(arg0 + (msg.data[arg0 + 0x0104]) > 0xffffffffffffffff);
        require(!address(store_a));
        require(arg0 + (arg0 + 0x60) > 0xffffffffffffffff);
        address var_c = address(this);
        (bool success, bytes memory ret0) = address(store_a).Unresolved_4f6fea29(var_c); // staticcall
        if (0 == 0xffffffffffffffffffffffffffffffffffffffff) {
            require(0 == 0xffffffffffffffffffffffffffffffffffffffff);
            require(arg2);
            uint256 var_i = var_i + 0x20;
            (bool success, bytes memory ret0) = address(msg.sender).transfer(arg2);
            return 0x01;
            return 0x01;
            require(((var_i + 0x20) > 0xffffffffffffffff) | ((var_i + 0x20) < var_i));
            require(!0);
            require(address(0).code.length);
            require(arg0 + (msg.data[arg0 + 0x0104]) - 0x41);
            require(((0x20 + (arg0 + (msg.data[arg0 + 0x0104]))) + 0x20) > 0x7fffffffffffffffffffffffffffffff5d576e7357a4501ddfe92f46681b20a0);
            require(!0x03 < 0x04);
            require(!0x03);
            require(!0 == 0);
            return 0;
            require(arg2);
        }
        address var_a = ecrecover(arg1, bytes1((0x20 + (arg0 + (msg.data[arg0 + 0x0104]))) + 0x40), (0x20 + (arg0 + (msg.data[arg0 + 0x0104]))), ((0x20 + (arg0 + (msg.data[arg0 + 0x0104]))) + 0x20));
        require(!var_m);
        if (!address(var_a)) {
        }
        if (0x20 > ret0.length) {
        }
        if (!store_b) {
            require(!bytes1(store_b));
            require(((store_b >> 0x01) < 0x20) == (bytes1(store_b)));
            require(!bytes1(store_b));
            require(0x01 == (bytes1(store_b)));
        }
    }
    
    /// @custom:selector    0x01ffc9a7
    /// @custom:signature   supportsInterface(bytes4 arg0) public pure returns (bool)
    /// @param              arg0 ["uint32", "bytes4", "int32"]
    function supportsInterface(bytes4 arg0) public pure returns (bool) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20);
        require(arg0 - (uint32(arg0)));
        require(!(uint32(arg0)) == 0x19822f7c00000000000000000000000000000000000000000000000000000000);
        require(!(uint32(arg0)) == 0x19822f7c00000000000000000000000000000000000000000000000000000000);
        require(!(uint32(arg0)) == 0x19822f7c00000000000000000000000000000000000000000000000000000000);
        require(!(uint32(arg0)) == 0x19822f7c00000000000000000000000000000000000000000000000000000000);
        return !(!(uint32(arg0)) == 0x19822f7c00000000000000000000000000000000000000000000000000000000);
        return !(!0x01ffc9a700000000000000000000000000000000000000000000000000000000 == (uint32(arg0)));
    }
    
    /// @custom:selector    0x84b0196e
    /// @custom:signature   eip712Domain() public view returns (uint256)
    function eip712Domain() public view returns (uint256) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        if (!store_a) {
            if (((store_a >> 0x01) < 0x20) == (store_a)) {
                if (!store_a) {
                    if (0x01 == (store_a)) {
                        if (0 < (store_a >> 0x01)) {
                            if (((var_d + (uint248((((var_d + 0) + 0x20) - var_d) + 0x1f))) > 0xffffffffffffffff) | ((var_d + (uint248((((var_d + 0) + 0x20) - var_d) + 0x1f))) < var_d)) {
                                uint248 var_d = var_d + (uint248((((var_d + 0) + 0x20) - var_d) + 0x1f));
                                if (!store_a) {
                                    if (((store_a >> 0x01) < 0x20) == (store_a)) {
                                        if (!store_a) {
                                            if (0x01 == (store_a)) {
                                                if (0 < (store_a >> 0x01)) {
                                                    if (((var_d + (uint248((((var_d + 0) + 0x20) - var_d) + 0x1f))) > 0xffffffffffffffff) | ((var_d + (uint248((((var_d + 0) + 0x20) - var_d) + 0x1f))) < var_d)) {
                                                        var_d = var_d + (uint248((((var_d + 0) + 0x20) - var_d) + 0x1f));
                                                        if (((var_d + 0x20) > 0xffffffffffffffff) | ((var_d + 0x20) < var_d)) {
                                                            var_d = var_d + 0x20;
                                                            return abi.encodePacked(0x0f00000000000000000000000000000000000000000000000000000000000000, 0xe0, (uint248(0x1f + var_d.length) + (var_d + 0xe0) + 0x20) - var_d, block.chainid, address(this), 0, (uint248(0x1f + var_d.length) + (uint248(0x1f + var_d.length) + (var_d + 0xe0) + 0x20) + 0x20) - var_d, var_d.length, var_d.length, var_d.length);
                                                        }
                                                    }
                                                }
                                            }
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
    }
}
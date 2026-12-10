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
/// @custom:address   0x54a9eae5803b24172d17d0bd7ad13fdab3d9d923
/// @custom:block     26590000
/// @custom:github    You can find the open-source decompiler here:
///                       https://heimdall.rs

contract DecompiledContract {
    uint256 public constant weth = 1097077688018008265106216665536940668749033598146;
    uint256 public constant outputSettler = 668711143912616309467782958857219315023698985064;
    uint256 public constant owner = 49405202789422579870974643834638203244540318037;
    uint256 public constant escrow = 5619868690147845978271592936748320837100118590;
    
    error NotOwner();
    
    /// @custom:selector    0x1626ba7e
    /// @custom:signature   Unresolved_1626ba7e(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3) public payable returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    function Unresolved_1626ba7e(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3) public payable returns (uint256) {
        require(msg.value);
        require((msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc) < 0x40);
        require(arg1 > 0xffffffffffffffff);
        require(arg1 > 0xffffffffffffffff);
        require(arg1 - 0x41);
        require(0x20 > (arg1));
        require(0x40 > (arg1));
        require(!0x40 < (arg1));
        address var_e = ecrecover(arg0, ((arg1 + 0x20) + 0x40) >> 0xf8, (arg1 + 0x20), ((arg1 + 0x20) + 0x20));
        require(!var_f);
        require(address(var_e));
        require(!0x08a767e9f353461d98447dc06471836f72fbd155 == (address(var_e)));
        return 0x1626ba7e00000000000000000000000000000000000000000000000000000000;
        return 0xffffffff00000000000000000000000000000000000000000000000000000000;
        return 0xffffffff00000000000000000000000000000000000000000000000000000000;
    }
    
    /// @custom:selector    0xda46098c
    /// @custom:signature   setAllowance(address arg0, address arg1, uint256 arg2) public payable returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    function setAllowance(address arg0, address arg1, uint256 arg2) public payable returns (uint256) {
        require(msg.value);
        require((msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc) < 0x60);
        require(arg0 - (address(arg0)));
        require(arg1 - (address(arg1)));
        require(msg.sender - 0x08a767e9f353461d98447dc06471836f72fbd155, CustomError_fecb69b4());
        address var_b = address(arg1);
        var_d = 0x44;
        require(((var_e + 0x80) > 0xffffffffffffffff) | ((var_e + 0x80) < var_e), CustomError_fecb69b4());
        uint256 var_e = var_e + 0x80;
        (bool success, bytes memory ret0) = address(arg0).Unresolved_095ea7b3(var_b); // call
        require(!ret0.length, CustomError_fecb69b4());
        require(arg2);
        return ;
        require(var_h);
        require(((0x60 + var_h) - 0x60) < 0x20);
        require(var_d - var_d);
        require(ret0.length > 0xffffffffffffffff, CustomError_fecb69b4());
        require(((var_e + (uint248((0x20 + (0x1f + ret0.length)) + 0x1f))) > 0xffffffffffffffff) | ((var_e + (uint248((0x20 + (0x1f + ret0.length)) + 0x1f))) < var_e), CustomError_fecb69b4());
        var_e = var_e + (uint248((0x20 + (0x1f + ret0.length)) + 0x1f));
        require(var_e.length, CustomError_fecb69b4());
        require(!var_e.length, CustomError_fecb69b4());
        require(var_e.length, CustomError_fecb69b4());
    }
    
    /// @custom:selector    0x62c06767
    /// @custom:signature   sweep(address arg0, address arg1, uint256 arg2) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    function sweep(address arg0, address arg1, uint256 arg2) public payable {
        require(msg.value);
        require((msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc) < 0x60);
        require(arg0 - (address(arg0)));
        require(arg1 - (address(arg1)));
        require(msg.sender - 0x08a767e9f353461d98447dc06471836f72fbd155, CustomError_fecb69b4());
        require(address(arg0), CustomError_fecb69b4());
        address var_b = address(arg1);
        uint256 var_d = ((var_e + 0x64) - var_e) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0;
        require(((var_e + (uint248(((var_e + 0x64) - var_e) + 0x1f))) > 0xffffffffffffffff) | ((var_e + (uint248(((var_e + 0x64) - var_e) + 0x1f))) < var_e), CustomError_fecb69b4());
        uint248 var_e = var_e + (uint248(((var_e + 0x64) - var_e) + 0x1f));
        (bool success, bytes memory ret0) = address(arg0).Unresolved_a9059cbb(var_b); // call
        require(!ret0.length, CustomError_fecb69b4());
        require(var_h);
        require(((0x60 + var_h) - 0x60) < 0x20);
        require(var_d - var_d);
        require(ret0.length > 0xffffffffffffffff, CustomError_fecb69b4());
        require(((var_e + (uint248((0x20 + (0x1f + ret0.length)) + 0x1f))) > 0xffffffffffffffff) | ((var_e + (uint248((0x20 + (0x1f + ret0.length)) + 0x1f))) < var_e), CustomError_fecb69b4());
        var_e = var_e + (uint248((0x20 + (0x1f + ret0.length)) + 0x1f));
        require(var_e.length, CustomError_fecb69b4());
        require(!var_e.length, CustomError_fecb69b4());
        require(var_e.length, CustomError_fecb69b4());
    }
    
    /// @custom:selector    0x73e57c27
    /// @custom:signature   Unresolved_73e57c27(uint256 arg0, uint256 arg1, uint32 arg2, uint256 arg3, uint256 arg4, uint256 arg5, uint256 arg6, uint256 arg7, uint256 arg8) public view
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint32", "bytes4", "int32"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    /// @param              arg5 ["uint256", "bytes32", "int256"]
    /// @param              arg6 ["uint256", "bytes32", "int256"]
    /// @param              arg7 ["uint256", "bytes32", "int256"]
    /// @param              arg8 ["uint256", "bytes32", "int256"]
    function Unresolved_73e57c27(uint256 arg0, uint256 arg1, uint32 arg2, uint256 arg3, uint256 arg4, uint256 arg5, uint256 arg6, uint256 arg7, uint256 arg8) public view {
        require(msg.value);
        require((msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc) < 0x40);
        require(arg0 > 0xffffffffffffffff);
        require(!(arg0 + 0x23) < msg.data.length);
        require(arg0 > 0xffffffffffffffff);
        require(((arg0 + (arg0 << 0x06)) + 0x24) > msg.data.length);
        require(arg1 > 0xffffffffffffffff);
        require(arg1 > 0xffffffffffffffff);
        require(msg.sender - 0xfc00edbe7c003b006f870068c548940000223e);
        require(!bytes1(transient[0]));
        require(((0x04 + arg1) + 0x20) + (arg1) - ((0x04 + arg1) + 0x20) < 0xc0);
        require(((arg1 + 0x20) + 0x20) - (uint32((arg1 + 0x20) + 0x20)));
        require(((arg1 + 0x20) + 0x40) > 0xffffffffffffffff);
        require(!(((0x04 + arg1) + 0x20) + ((arg1 + 0x20) + 0x40) + 0x1f) < (((0x04 + arg1) + 0x20) + (arg1)));
        require((arg1 + 0x20) + ((arg1 + 0x20) + 0x40) > 0xffffffffffffffff);
        require(((var_c + (uint248((((arg1 + 0x20) + ((arg1 + 0x20) + 0x40) << 0x05) + 0x20) + 0x1f))) > 0xffffffffffffffff) | ((var_c + (uint248((((arg1 + 0x20) + ((arg1 + 0x20) + 0x40) << 0x05) + 0x20) + 0x1f))) < var_c));
        uint256 var_c = var_c + (uint248((((arg1 + 0x20) + ((arg1 + 0x20) + 0x40) << 0x05) + 0x20) + 0x1f));
        require((((0x04 + arg1) + 0x20) + ((arg1 + 0x20) + 0x40) + ((arg1 + 0x20) + ((arg1 + 0x20) + 0x40) << 0x05) + 0x20) > (((0x04 + arg1) + 0x20) + (arg1)));
        require((((0x04 + arg1) + 0x20) + ((arg1 + 0x20) + 0x40) + 0x20) < (((0x04 + arg1) + 0x20) + ((arg1 + 0x20) + 0x40) + ((arg1 + 0x20) + ((arg1 + 0x20) + 0x40) << 0x05) + 0x20));
        require(((arg1 + 0x20) + ((arg1 + 0x20) + 0x40) + 0x20) > 0xffffffffffffffff);
        require((((0x04 + arg1) + 0x20) + (arg1) - (((0x04 + arg1) + 0x20) + ((arg1 + 0x20) + 0x40) + ((arg1 + 0x20) + ((arg1 + 0x20) + 0x40) + 0x20)) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < 0x0100);
        require(((var_c + 0x0100) > 0xffffffffffffffff) | ((var_c + 0x0100) < var_c));
        require(((arg1 + 0x20) + ((arg1 + 0x20) + 0x40) + ((arg1 + 0x20) + ((arg1 + 0x20) + 0x40) + 0x20) + 0xe0) > 0xffffffffffffffff);
        require(!((((0x04 + arg1) + 0x20) + ((arg1 + 0x20) + 0x40) + ((arg1 + 0x20) + ((arg1 + 0x20) + 0x40) + 0x20) + ((arg1 + 0x20) + ((arg1 + 0x20) + 0x40) + ((arg1 + 0x20) + ((arg1 + 0x20) + 0x40) + 0x20) + 0xe0) + 0x20) + 0x1f) < (((0x04 + arg1) + 0x20) + (arg1)));
        require(((arg1 + 0x20) + ((arg1 + 0x20) + 0x40) + ((arg1 + 0x20) + ((arg1 + 0x20) + 0x40) + 0x20) + ((arg1 + 0x20) + ((arg1 + 0x20) + 0x40) + ((arg1 + 0x20) + ((arg1 + 0x20) + 0x40) + 0x20) + 0xe0) + 0x20) > 0xffffffffffffffff);
        require(((arg1 + 0x20) + 0x60) - (address((arg1 + 0x20) + 0x60)));
        require(((arg1 + 0x20) + 0x80) > 0xffffffffffffffff);
    }
    
    /// @custom:selector    0xe146ad8d
    /// @custom:signature   Unresolved_e146ad8d(uint256 arg0, address arg1, uint256 arg2, uint256 arg3, uint256 arg4) public view
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg6 ["uint256", "bytes32", "int256"]
    /// @param              arg7 ["uint256", "bytes32", "int256"]
    function Unresolved_e146ad8d(uint256 arg0, address arg1, uint256 arg2, uint256 arg3, uint256 arg4) public view {
        require(msg.value);
        require((msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc) < 0x80);
        require(arg0 > 0xffffffffffffffff);
        require(((msg.data.length - arg0) + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc) < 0x0100);
        require(arg1 - (address(arg1)));
        require(arg2 > 0xffffffffffffffff);
        require(arg2 > 0xffffffffffffffff);
        require(msg.sender - 0x08a767e9f353461d98447dc06471836f72fbd155);
        require(!(msg.data[arg0 + 0xc4]) < ((msg.data.length - arg0) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffdd));
        require((arg0 + (msg.data[arg0 + 0xc4]))  > 0xffffffffffffffff);
        require(((arg0 + (msg.data[arg0 + 0xc4])) + 0x24) > (msg.data.length - ((arg0 + (msg.data[arg0 + 0xc4]))  << 0x06)));
        require(0x01 == ((arg0 + (msg.data[arg0 + 0xc4])) ));
        require(arg0 + (msg.data[arg0 + 0xe4]) > 0xffffffffffffffff);
        if (!(arg0 + (msg.data[arg0 + 0xe4])) == 0x01) {
            require(!(arg0 + (msg.data[arg0 + 0xe4]) == 0x01), CustomError_a3c0e0d1());
            uint256 var_c = var_c + 0x40;
            require(((var_c + 0x40) > 0xffffffffffffffff) | ((var_c + 0x40) < var_c), CustomError_a3c0e0d1());
            require(0 < 0x20, CustomError_a3c0e0d1());
            var_c = var_c + 0x40;
            require(((var_c + 0x40) > 0xffffffffffffffff) | ((var_c + 0x40) < var_c), CustomError_a3c0e0d1());
            require(!var_c.length, CustomError_a3c0e0d1());
            var_c = var_c + 0x40;
            require(((var_c + 0x40) > 0xffffffffffffffff) | ((var_c + 0x40) < var_c), CustomError_a3c0e0d1());
        }
    }
}
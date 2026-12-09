// heimdall 0.9.2 (decompile), runtime code of 0x5d1d6fa733bfba0ec7b143de0d7e8a4afa9f9ba9, read at block 26,590,000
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
    uint256 public constant impl = 531592589657054295193081323426289642114476121001;
    uint56 public constant iteration = 0;
    uint256 public constant unresolved_179d91cf = 0;
    uint256 public constant unresolved_e620f66f = 115339776388732929035197660848497720713218148788040405586178452820382218977280;
    
    bytes store_a; // storage slot: 0x01
    bytes32 tstore_a; // storage slot: unknown
    bytes32 tstore_b; // storage slot: unknown
    
    mapping(uint8 => uint56) storage_map_b; // storage slot: 0x00
    
    error OnlySelfCallable();
    event Event_37a0fa84();
    
    /// @custom:selector    0x771602f7
    /// @custom:signature   add(uint256 arg0, uint256 arg1) public pure returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function add(uint256 arg0, uint256 arg1) public pure returns (uint256) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x40);
        if (arg0 <= arg0 + arg1) {
            return arg0 + arg1;
        }
    }
    
    /// @custom:selector    0xa391c15b
    /// @custom:signature   div(uint256 arg0, uint256 arg1) public pure returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function div(uint256 arg0, uint256 arg1) public pure returns (uint256) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x40);
        if (arg1) {
            return arg0 / arg1;
        }
    }
    
    /// @custom:selector    0x32148d73
    /// @custom:signature   eq(uint256 arg0, uint256 arg1) public pure returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function eq(uint256 arg0, uint256 arg1) public pure returns (uint256) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x40);
        return arg0 == arg1;
    }
    
    /// @custom:selector    0x4e6630b0
    /// @custom:signature   ethBalance() public view returns (uint256)
    function ethBalance() public view returns (uint256) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0);
        return msg.sender.balance;
    }
    
    /// @custom:selector    0xd8f3790f
    /// @custom:signature   ethBalance(address arg0) public view returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function ethBalance(address arg0) public view returns (uint256) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x20);
        require(!(arg0 - arg0));
        return arg0.balance;
    }
    
    /// @custom:selector    0x420d7901
    /// @custom:signature   geq(uint256 arg0, uint256 arg1) public pure returns (bool)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function geq(uint256 arg0, uint256 arg1) public pure returns (bool) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x40);
        return arg0 >= arg1;
    }
    
    /// @custom:selector    0x21e5749b
    /// @custom:signature   gt(uint256 arg0, uint256 arg1) public pure returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function gt(uint256 arg0, uint256 arg1) public pure returns (uint256) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x40);
        return arg0 > arg1;
    }
    
    /// @custom:selector    0xe3a0dfe5
    /// @custom:signature   leq(uint256 arg0, uint256 arg1) public pure returns (bool)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function leq(uint256 arg0, uint256 arg1) public pure returns (bool) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x40);
        return arg0 <= arg1;
    }
    
    /// @custom:selector    0x118fc88c
    /// @custom:signature   lt(uint256 arg0, uint256 arg1) public pure returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function lt(uint256 arg0, uint256 arg1) public pure returns (uint256) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x40);
        return arg0 < arg1;
    }
    
    /// @custom:selector    0xf43f523a
    /// @custom:signature   mod(uint256 arg0, uint256 arg1) public pure returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function mod(uint256 arg0, uint256 arg1) public pure returns (uint256) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x40);
        if (arg1) {
            return arg0 % arg1;
        }
    }
    
    /// @custom:selector    0xc8a4ac9c
    /// @custom:signature   mul(uint256 arg0, uint256 arg1) public pure returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function mul(uint256 arg0, uint256 arg1) public pure returns (uint256) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x40);
        if (arg0 * arg1 / arg0 == arg1 | !arg0) {
            return arg0 * arg1;
        }
    }
    
    /// @custom:selector    0x7c6ed9ef
    /// @custom:signature   neq(uint256 arg0, uint256 arg1) public pure returns (bool)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function neq(uint256 arg0, uint256 arg1) public pure returns (bool) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x40);
        return arg0 != arg1;
    }
    
    /// @custom:selector    0x3cf00077
    /// @custom:signature   signedAdd(int256 arg0, int256 arg1) public pure returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function signedAdd(int256 arg0, int256 arg1) public pure returns (uint256) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x40);
        if (!(arg0 >= 0 & arg0 + arg1 < arg1 | arg0 < 0 & arg0 + arg1 >= arg1)) {
            return arg0 + arg1;
        }
    }
    
    /// @custom:selector    0xf1e7f1f6
    /// @custom:signature   signedSub(int256 arg0, int256 arg1) public pure returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function signedSub(int256 arg0, int256 arg1) public pure returns (uint256) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x40);
        if (!(arg0 - arg1 < arg0 & 0 > arg1 | arg0 - arg1 > arg0 & 0 <= arg1)) {
            return arg0 - arg1;
        }
    }
    
    /// @custom:selector    0xb67d77c5
    /// @custom:signature   sub(uint256 arg0, uint256 arg1) public pure returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function sub(uint256 arg0, uint256 arg1) public pure returns (uint256) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x40);
        if (arg0 - arg1 <= arg0) {
            return arg0 - arg1;
        }
    }
    
    /// @custom:selector    0x048236d7
    /// @custom:signature   Unresolved_048236d7(uint256 arg0, uint256 arg1) public pure returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_048236d7(uint256 arg0, uint256 arg1) public pure returns (uint256) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x40);
        if (!(arg1 == 0x8000000000000000000000000000000000000000000000000000000000000000 & arg0 < 0) && !arg0 | arg0 * arg1 / arg0 == arg1) {
            return arg0 * arg1;
        }
    }
    
    /// @custom:selector    0x077fcfea
    /// @custom:signature   Unresolved_077fcfea(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3, uint256 arg4, uint256 arg5, uint56 arg6, uint256 arg7, uint256 arg8, uint256 arg9) public pure
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    /// @param              arg5 ["uint256", "bytes32", "int256"]
    /// @param              arg6 ["uint56", "bytes7", "int56"]
    /// @param              arg7 ["uint256", "bytes32", "int256"]
    /// @param              arg8 ["uint256", "bytes32", "int256"]
    /// @param              arg9 ["uint256", "bytes32", "int256"]
    function Unresolved_077fcfea(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3, uint256 arg4, uint256 arg5, uint56 arg6, uint256 arg7, uint256 arg8, uint256 arg9) public pure {
        require(msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc >= 0xc0);
        require(arg0 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg0] <= 0xffffffffffffffff);
        require(arg1 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg1] <= 0xffffffffffffffff);
        require((msg.data[0x04 + arg1] << 0x05) + (0x04 + arg1) + 0x20 <= msg.data.length);
        require(arg3 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg3] <= 0xffffffffffffffff);
        require(!(arg4 - arg4));
        require(arg5 <= 0xffffffffffffffff);
        require(!(msg.data[0x04 + arg5 + 0x80] - msg.data[0x04 + arg5 + 0x80]));
        require(!(uint32(msg.data[0x04 + arg5 + 0xa0]) - msg.data[0x04 + arg5 + 0xa0]));
        require(!(uint56(msg.data[0x04 + arg5 + 0xc0]) - msg.data[0x04 + arg5 + 0xc0]));
        require(msg.data[0x04 + arg5 + 0xe0] < msg.data.length - (0x04 + arg5) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe1);
        require(msg.data[msg.data[0x04 + arg5 + 0xe0] + (0x04 + arg5)] <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg5 + 0xe0] + (0x04 + arg5) + 0x20 <= msg.data.length - (msg.data[msg.data[0x04 + arg5 + 0xe0] + (0x04 + arg5)] << 0x05));
        uint256 var_j = msg.data[msg.data[0x04 + arg5 + 0xe0] + (0x04 + arg5)];
        require(msg.data[msg.data[0x04 + arg5 + 0xe0] + (0x04 + arg5)] <= 0x07ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff);
        if (!(var_k + (var_k + 0x20 + 0x20 + 0x0140 + (msg.data[msg.data[0x04 + arg5 + 0xe0] + (0x04 + arg5)] << 0x05) + 0x20 - var_k + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) > 0xffffffffffffffff | var_k + (var_k + 0x20 + 0x20 + 0x0140 + (msg.data[msg.data[0x04 + arg5 + 0xe0] + (0x04 + arg5)] << 0x05) + 0x20 - var_k + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < var_k)) {
            uint256 var_k = var_k + (var_k + 0x20 + 0x20 + 0x0140 + (var_j << 0x05) + 0x20 - var_k + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
            if (!(var_k + 0xc0 > 0xffffffffffffffff | var_k + 0xc0 < var_k)) {
                uint256 var_k = var_k + 0xc0;
                if (msg.data[0x04 + arg0] <= 0xffffffffffffffff && !(var_k + (0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + msg.data[0x04 + arg0]) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) > 0xffffffffffffffff | var_k + (0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + msg.data[0x04 + arg0]) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < var_k)) {
                    uint256 var_k = var_k + (0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + var_r) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
                    uint256 var_r = msg.data[0x04 + arg0];
                }
            }
        }
    }
    
    /// @custom:selector    0x1059228c
    /// @custom:signature   Unresolved_1059228c(address arg0, uint256 arg1) public pure
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_1059228c(address arg0, uint256 arg1) public pure {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x40);
        require(!(arg0 - arg0));
    }
    
    /// @custom:selector    0x11f061ce
    /// @custom:signature   Unresolved_11f061ce() public view returns (bytes memory)
    function Unresolved_11f061ce() public view returns (bytes memory) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0);
        return abi.encodePacked(store_a, store_a >> 0x80);
    }
    
    /// @custom:selector    0x13ce2807
    /// @custom:signature   Unresolved_13ce2807(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3, uint256 arg4, uint256 arg5, uint56 arg6, uint256 arg7, uint256 arg8, uint256 arg9) public pure
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    /// @param              arg5 ["uint256", "bytes32", "int256"]
    /// @param              arg6 ["uint56", "bytes7", "int56"]
    /// @param              arg7 ["uint256", "bytes32", "int256"]
    /// @param              arg8 ["uint256", "bytes32", "int256"]
    /// @param              arg9 ["uint256", "bytes32", "int256"]
    function Unresolved_13ce2807(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3, uint256 arg4, uint256 arg5, uint56 arg6, uint256 arg7, uint256 arg8, uint256 arg9) public pure {
        require(msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc >= 0xc0);
        require(arg0 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg0] <= 0xffffffffffffffff);
        require(arg1 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg1] <= 0xffffffffffffffff);
        require((msg.data[0x04 + arg1] << 0x05) + (0x04 + arg1) + 0x20 <= msg.data.length);
        require(arg3 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg3] <= 0xffffffffffffffff);
        require(!(arg4 - arg4));
        require(arg5 <= 0xffffffffffffffff);
        require(!(msg.data[0x04 + arg5 + 0x80] - msg.data[0x04 + arg5 + 0x80]));
        require(!(uint32(msg.data[0x04 + arg5 + 0xa0]) - msg.data[0x04 + arg5 + 0xa0]));
        require(!(uint56(msg.data[0x04 + arg5 + 0xc0]) - msg.data[0x04 + arg5 + 0xc0]));
        require(msg.data[0x04 + arg5 + 0xe0] < msg.data.length - (0x04 + arg5) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe1);
        require(msg.data[msg.data[0x04 + arg5 + 0xe0] + (0x04 + arg5)] <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg5 + 0xe0] + (0x04 + arg5) + 0x20 <= msg.data.length - (msg.data[msg.data[0x04 + arg5 + 0xe0] + (0x04 + arg5)] << 0x05));
        uint256 var_j = msg.data[msg.data[0x04 + arg5 + 0xe0] + (0x04 + arg5)];
        require(msg.data[msg.data[0x04 + arg5 + 0xe0] + (0x04 + arg5)] <= 0x07ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff);
        if (!(var_k + (var_k + 0x20 + 0x20 + 0x0140 + (msg.data[msg.data[0x04 + arg5 + 0xe0] + (0x04 + arg5)] << 0x05) + 0x20 - var_k + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) > 0xffffffffffffffff | var_k + (var_k + 0x20 + 0x20 + 0x0140 + (msg.data[msg.data[0x04 + arg5 + 0xe0] + (0x04 + arg5)] << 0x05) + 0x20 - var_k + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < var_k)) {
            uint256 var_k = var_k + (var_k + 0x20 + 0x20 + 0x0140 + (var_j << 0x05) + 0x20 - var_k + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
        }
    }
    
    /// @custom:selector    0x3a022aa7
    /// @custom:signature   Unresolved_3a022aa7(uint256 arg0) public pure
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_3a022aa7(uint256 arg0) public pure {
        require(msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc >= 0x20);
        require(arg0 <= 0xffffffffffffffff);
        if (!(var_a + 0x40 > 0xffffffffffffffff | var_a + 0x40 < var_a)) {
            require(msg.data[0x04 + arg0] < msg.data.length - (0x04 + arg0) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff21);
            require(msg.data[0x04 + arg0 + msg.data[0x04 + arg0]] >= msg.data.length - (0x04 + arg0 + msg.data[0x04 + arg0]) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc1);
        }
    }
    
    /// @custom:selector    0x4a874811
    /// @custom:signature   Unresolved_4a874811(uint256 arg0, uint256 arg1) public pure returns (bool)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_4a874811(uint256 arg0, uint256 arg1) public pure returns (bool) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x40);
        return arg0 <= arg1;
    }
    
    /// @custom:selector    0x4c090ec5
    /// @custom:signature   Unresolved_4c090ec5(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3, uint256 arg4, uint256 arg5) public view returns (bytes memory)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    /// @param              arg5 ["uint256", "bytes32", "int256"]
    function Unresolved_4c090ec5(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3, uint256 arg4, uint256 arg5) public view returns (bytes memory) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x60);
        require(arg0 <= 0xffffffffffffffff);
        require(msg.data.length - arg0 + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc >= 0xc0);
        if (!(var_a + 0xc0 > 0xffffffffffffffff | var_a + 0xc0 < var_a)) {
            uint256 var_a = var_a + 0xc0;
            require(!(msg.data[arg0 + 0x64] - msg.data[arg0 + 0x64]));
            require(!(msg.data[arg0 + 0x84] - msg.data[arg0 + 0x84]));
            require(msg.data[arg0 + 0xa4] <= 0xffffffffffffffff);
            require(arg0 + msg.data[arg0 + 0xa4] + 0x04 + 0x1f < msg.data.length);
            if (msg.data[arg0 + msg.data[arg0 + 0xa4] + 0x04] <= 0xffffffffffffffff && !(var_a + (0x20 + (msg.data[arg0 + msg.data[arg0 + 0xa4] + 0x04] << 0x05) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) > 0xffffffffffffffff | var_a + (0x20 + (msg.data[arg0 + msg.data[arg0 + 0xa4] + 0x04] << 0x05) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < var_a)) {
                uint256 var_a = var_a + (0x20 + (var_i << 0x05) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
                require(arg0 + msg.data[arg0 + 0xa4] + 0x04 + (msg.data[arg0 + msg.data[arg0 + 0xa4] + 0x04] << 0x05) + 0x20 <= msg.data.length);
                if (arg0 + msg.data[arg0 + 0xa4] + 0x04 + 0x20 < arg0 + msg.data[arg0 + 0xa4] + 0x04 + (msg.data[arg0 + msg.data[arg0 + 0xa4] + 0x04] << 0x05) + 0x20) {
                    require(msg.data[arg0 + msg.data[arg0 + 0xa4] + 0x04 + 0x20] <= 0xffffffffffffffff);
                    require(arg0 + msg.data[arg0 + 0xa4] + 0x04 + msg.data[arg0 + msg.data[arg0 + 0xa4] + 0x04 + 0x20] + 0x20 + 0x1f < msg.data.length);
                } else {
                    require(arg1 <= 0xffffffffffffffff);
                    require(msg.data[0x04 + arg1] <= 0xffffffffffffffff);
                    require(arg2 <= 0xffffffffffffffff);
                    require(msg.data[0x04 + arg2] <= 0xffffffffffffffff);
                    require(!uint8(tstore_a >> 0x38), CustomError_e4811265());
                    require(!(msg.sender - address(this)), CustomError_ee359fb0());
                    tstore_a = 0xffffffffffffffffffffffffffffffffffffffffffffffff00ffffffffffffff & tstore_a | 0x0100000000000000;
                    require(var_k, CustomError_065204e2());
                    if (msg.data[0x04 + arg2 + 0x20] >> 0xf8 <= 0xffffffffffffffff && (!(var_a + (0x20 + (msg.data[0x04 + arg2 + 0x20] >> 0xf8 << 0x05) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) > 0xffffffffffffffff | var_a + (0x20 + (msg.data[0x04 + arg2 + 0x20] >> 0xf8 << 0x05) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < var_a) && msg.data[0x04 + arg2 + 0x20] >> 0xf8 <= 0xffffffffffffffff)) {
                        require(var_m <= msg.data[0x04 + arg2 + 0x20 + 0x01] >> 0xf8, CustomError_065204e2());
                        tstore_a = 0xffffffffffffffffffffffffffffffffffffffffffffffff00ffffffffffffff & tstore_a;
                        return abi.encodePacked(var_o, 0x40, var_s);
                    }
                }
            }
        }
    }
    
    /// @custom:selector    0x4c6a6c76
    /// @custom:signature   Unresolved_4c6a6c76(address arg0, uint256 arg1) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_4c6a6c76(address arg0, uint256 arg1) public payable {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x40);
        require(!(arg0 - arg0));
        require(arg1 <= 0xffffffffffffffff);
        if (msg.data[0x04 + arg1] <= 0xffffffffffffffff && !(var_c + (0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + msg.data[0x04 + arg1]) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) > 0xffffffffffffffff | var_c + (0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + msg.data[0x04 + arg1]) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < var_c)) {
            uint256 var_d = msg.data[0x04 + arg1];
            require(!(address(this) - 0x5d1d6fa733bfba0ec7b143de0d7e8a4afa9f9ba9), CustomError_03017067());
            payable(address(arg0)).transfer(0);
            require(success);
        }
    }
    
    /// @custom:selector    0x4f6e0848
    /// @custom:signature   Unresolved_4f6e0848(bool arg0, address arg1, uint256 arg2) public pure
    /// @param              arg0 ["bool", "uint8", "bytes1", "int8"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    function Unresolved_4f6e0848(bool arg0, address arg1, uint256 arg2) public pure {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x60);
        require(!(arg0 - (arg0 & 0xff00000000000000000000000000000000000000000000000000000000000000)));
        require(!(arg1 - arg1));
    }
    
    /// @custom:selector    0x5726ea8c
    /// @custom:signature   Unresolved_5726ea8c(bool arg0) public view returns (bool)
    /// @param              arg0 ["bool", "uint8", "bytes1", "int8"]
    function Unresolved_5726ea8c(bool arg0) public view returns (bool) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x20);
        require(!(uint8(arg0) - arg0));
        uint8 var_a = uint8(arg0);
        var_c = storage_map_b[var_a].field_0;
        var_d = storage_map_b[var_a].field_56;
        var_e = storage_map_b[var_a].field_64;
        return abi.encodePacked(var_c, var_d, var_e);
    }
    
    /// @custom:selector    0x5a62ae92
    /// @custom:signature   Unresolved_5a62ae92(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3, uint256 arg4, uint32 arg5, uint56 arg6, uint256 arg7, uint256 arg8, uint256 arg9) public pure
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    /// @param              arg5 ["uint32", "bytes4", "int32"]
    /// @param              arg6 ["uint56", "bytes7", "int56"]
    /// @param              arg7 ["uint256", "bytes32", "int256"]
    /// @param              arg8 ["uint256", "bytes32", "int256"]
    /// @param              arg9 ["uint256", "bytes32", "int256"]
    function Unresolved_5a62ae92(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3, uint256 arg4, uint32 arg5, uint56 arg6, uint256 arg7, uint256 arg8, uint256 arg9) public pure {
        require(msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc >= 0x20);
        require(arg0 <= 0xffffffffffffffff);
        require(!(msg.data[0x04 + arg0 + 0x80] - msg.data[0x04 + arg0 + 0x80]));
        require(!(uint32(msg.data[0x04 + arg0 + 0xa0]) - msg.data[0x04 + arg0 + 0xa0]));
        require(!(uint56(msg.data[0x04 + arg0 + 0xc0]) - msg.data[0x04 + arg0 + 0xc0]));
        require(msg.data[0x04 + arg0 + 0xe0] < msg.data.length - (0x04 + arg0) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe1);
        require(msg.data[msg.data[0x04 + arg0 + 0xe0] + (0x04 + arg0)] <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg0 + 0xe0] + (0x04 + arg0) + 0x20 <= msg.data.length - (msg.data[msg.data[0x04 + arg0 + 0xe0] + (0x04 + arg0)] << 0x05));
        uint256 var_j = msg.data[msg.data[0x04 + arg0 + 0xe0] + (0x04 + arg0)];
        require(msg.data[msg.data[0x04 + arg0 + 0xe0] + (0x04 + arg0)] <= 0x07ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff);
        if (!(var_k + (var_k + 0x20 + 0x20 + 0x0140 + (msg.data[msg.data[0x04 + arg0 + 0xe0] + (0x04 + arg0)] << 0x05) + 0x20 - var_k + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) > 0xffffffffffffffff | var_k + (var_k + 0x20 + 0x20 + 0x0140 + (msg.data[msg.data[0x04 + arg0 + 0xe0] + (0x04 + arg0)] << 0x05) + 0x20 - var_k + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < var_k)) {
            uint256 var_k = var_k + (var_k + 0x20 + 0x20 + 0x0140 + (var_j << 0x05) + 0x20 - var_k + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
        }
    }
    
    /// @custom:selector    0x673ff885
    /// @custom:signature   Unresolved_673ff885(uint256 arg0, uint256 arg1) public pure returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_673ff885(uint256 arg0, uint256 arg1) public pure returns (uint256) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x40);
        if (arg1 && !(arg1 == type(uint256).max & arg0 == 0x8000000000000000000000000000000000000000000000000000000000000000)) {
            return arg0 / arg1;
        }
    }
    
    /// @custom:selector    0x72f2207a
    /// @custom:signature   Unresolved_72f2207a(uint256 arg0, uint256 arg1, uint256 arg2) public pure returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    function Unresolved_72f2207a(uint256 arg0, uint256 arg1, uint256 arg2) public pure returns (uint256) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x60);
        require(arg2 <= 0xffffffffffffffff);
        if (msg.data[0x04 + arg2] <= 0xffffffffffffffff && !(var_c + (0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + msg.data[0x04 + arg2]) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) > 0xffffffffffffffff | var_c + (0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + msg.data[0x04 + arg2]) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < var_c)) {
            uint256 var_c = var_c + (0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + var_d) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
            uint256 var_d = msg.data[0x04 + arg2];
            uint256 var_e = msg.data[0x04 + arg2 + 0x20:0x04 + arg2 + 0x20 + var_d];
            if (!var_g) {
                return arg1;
            } else {
                require(var_c + var_g + 0x20 - (var_c + 0x20) >= 0x20);
                require(var_e <= 0xffffffffffffffff);
                require(var_c + 0x20 + var_e + 0x1f < var_c + var_g + 0x20);
            }
        }
    }
    
    /// @custom:selector    0x848d04ab
    /// @custom:signature   Unresolved_848d04ab(uint256 arg0, uint256 arg1) public pure returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_848d04ab(uint256 arg0, uint256 arg1) public pure returns (uint256) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x40);
        if (arg1) {
            return arg0 % arg1;
        }
    }
    
    /// @custom:selector    0x8aec8c06
    /// @custom:signature   Unresolved_8aec8c06(uint256 arg0, uint256 arg1) public pure
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg7 ["uint256", "bytes32", "int256"]
    function Unresolved_8aec8c06(uint256 arg0, uint256 arg1) public pure {
        require(msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc >= 0x20);
        require(arg0 <= 0xffffffffffffffff);
        if (!(var_a + 0x40 > 0xffffffffffffffff | var_a + 0x40 < var_a)) {
            require(msg.data[0x04 + arg0] < msg.data.length - (0x04 + arg0) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff21);
            require(msg.data[0x04 + arg0 + msg.data[0x04 + arg0]] < msg.data.length - (0x04 + arg0 + msg.data[0x04 + arg0]) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc1);
            require(msg.data[0x04 + arg0 + msg.data[0x04 + arg0] + msg.data[0x04 + arg0 + msg.data[0x04 + arg0]]] < msg.data.length - (0x04 + arg0 + msg.data[0x04 + arg0] + msg.data[0x04 + arg0 + msg.data[0x04 + arg0]]) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc1);
            require(msg.data[0x04 + arg0 + msg.data[0x04 + arg0] + msg.data[0x04 + arg0 + msg.data[0x04 + arg0]] + msg.data[0x04 + arg0 + msg.data[0x04 + arg0] + msg.data[0x04 + arg0 + msg.data[0x04 + arg0]]]] < msg.data.length - (0x04 + arg0 + msg.data[0x04 + arg0] + msg.data[0x04 + arg0 + msg.data[0x04 + arg0]] + msg.data[0x04 + arg0 + msg.data[0x04 + arg0] + msg.data[0x04 + arg0 + msg.data[0x04 + arg0]]]) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffa1);
            require(msg.data[0x04 + arg0 + msg.data[0x04 + arg0] + msg.data[0x04 + arg0 + msg.data[0x04 + arg0]] + msg.data[0x04 + arg0 + msg.data[0x04 + arg0] + msg.data[0x04 + arg0 + msg.data[0x04 + arg0]]] + msg.data[0x04 + arg0 + msg.data[0x04 + arg0] + msg.data[0x04 + arg0 + msg.data[0x04 + arg0]] + msg.data[0x04 + arg0 + msg.data[0x04 + arg0] + msg.data[0x04 + arg0 + msg.data[0x04 + arg0]]]]] < msg.data.length - (0x04 + arg0 + msg.data[0x04 + arg0] + msg.data[0x04 + arg0 + msg.data[0x04 + arg0]] + msg.data[0x04 + arg0 + msg.data[0x04 + arg0] + msg.data[0x04 + arg0 + msg.data[0x04 + arg0]]] + msg.data[0x04 + arg0 + msg.data[0x04 + arg0] + msg.data[0x04 + arg0 + msg.data[0x04 + arg0]] + msg.data[0x04 + arg0 + msg.data[0x04 + arg0] + msg.data[0x04 + arg0 + msg.data[0x04 + arg0]]]]) + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffec1);
            require(msg.data[0x04 + arg0 + msg.data[0x04 + arg0] + msg.data[0x04 + arg0 + msg.data[0x04 + arg0]] + msg.data[0x04 + arg0 + msg.data[0x04 + arg0] + msg.data[0x04 + arg0 + msg.data[0x04 + arg0]]] + msg.data[0x04 + arg0 + msg.data[0x04 + arg0] + msg.data[0x04 + arg0 + msg.data[0x04 + arg0]] + msg.data[0x04 + arg0 + msg.data[0x04 + arg0] + msg.data[0x04 + arg0 + msg.data[0x04 + arg0]]]] + msg.data[0x04 + arg0 + msg.data[0x04 + arg0] + msg.data[0x04 + arg0 + msg.data[0x04 + arg0]] + msg.data[0x04 + arg0 + msg.data[0x04 + arg0] + msg.data[0x04 + arg0 + msg.data[0x04 + arg0]]] + msg.data[0x04 + arg0 + msg.data[0x04 + arg0] + msg.data[0x04 + arg0 + msg.data[0x04 + arg0]] + msg.data[0x04 + arg0 + msg.data[0x04 + arg0] + msg.data[0x04 + arg0 + msg.data[0x04 + arg0]]]]] + 0xe0] >= msg.data.length - (0x04 + arg0 + msg.data[0x04 + arg0] + msg.data[0x04 + arg0 + msg.data[0x04 + arg0]] + msg.data[0x04 + arg0 + msg.data[0x04 + arg0] + msg.data[0x04 + arg0 + msg.data[0x04 + arg0]]] + msg.data[0x04 + arg0 + msg.data[0x04 + arg0] + msg.data[0x04 + arg0 + msg.data[0x04 + arg0]] + msg.data[0x04 + arg0 + msg.data[0x04 + arg0] + msg.data[0x04 + arg0 + msg.data[0x04 + arg0]]]] + msg.data[0x04 + arg0 + msg.data[0x04 + arg0] + msg.data[0x04 + arg0 + msg.data[0x04 + arg0]] + msg.data[0x04 + arg0 + msg.data[0x04 + arg0] + msg.data[0x04 + arg0 + msg.data[0x04 + arg0]]] + msg.data[0x04 + arg0 + msg.data[0x04 + arg0] + msg.data[0x04 + arg0 + msg.data[0x04 + arg0]] + msg.data[0x04 + arg0 + msg.data[0x04 + arg0] + msg.data[0x04 + arg0 + msg.data[0x04 + arg0]]]]]) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe1);
        }
    }
    
    /// @custom:selector    0x933137af
    /// @custom:signature   Unresolved_933137af(address arg0, uint256 arg1, uint256 arg2) public pure
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    function Unresolved_933137af(address arg0, uint256 arg1, uint256 arg2) public pure {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x40);
        require(!(arg0 - arg0));
        require(arg1 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg1] <= 0xffffffffffffffff);
        require(0x04 + arg1 + 0x20 + msg.data[0x04 + arg1] - (0x04 + arg1 + 0x20) >= 0x20);
        require(msg.data[0x04 + arg1 + 0x20] <= 0xffffffffffffffff);
        require(0x04 + arg1 + 0x20 + msg.data[0x04 + arg1] - (0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20]) >= 0x40);
        if (!(var_a + 0x40 > 0xffffffffffffffff | var_a + 0x40 < var_a)) {
            uint256 var_a = var_a + 0x40;
            require(msg.data[0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20]] <= 0xffffffffffffffff);
            require(0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20] + msg.data[0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20]] + 0x1f < 0x04 + arg1 + 0x20 + msg.data[0x04 + arg1]);
            if (msg.data[0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20] + msg.data[0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20]]] <= 0xffffffffffffffff && !(var_a + (0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + msg.data[0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20] + msg.data[0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20]]]) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) > 0xffffffffffffffff | var_a + (0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + msg.data[0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20] + msg.data[0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20]]]) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < var_a)) {
                uint256 var_a = var_a + (0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + var_d) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
                uint256 var_d = msg.data[0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20] + msg.data[0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20]]];
                require(0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20] + msg.data[0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20]] + 0x20 + msg.data[0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20] + msg.data[0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20]]] <= 0x04 + arg1 + 0x20 + msg.data[0x04 + arg1]);
                require(msg.data[0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20] + 0x20] > 0xffffffffffffffff);
            }
        }
    }
    
    /// @custom:selector    0x9eeb103e
    /// @custom:signature   Unresolved_9eeb103e(uint256 arg0, uint256 arg1) public payable returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_9eeb103e(uint256 arg0, uint256 arg1) public payable returns (uint256) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x40);
        require(arg0 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg0] <= 0xffffffffffffffff);
        if (!(var_a + (var_a + msg.data[0x04 + arg0] - var_a + 0x20 + 0x36 + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) > 0xffffffffffffffff | var_a + (var_a + msg.data[0x04 + arg0] - var_a + 0x20 + 0x36 + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < var_a)) {
            bytes var_g = sha256();
            require(memory[0x20]);
            return var_g;
        }
    }
    
    /// @custom:selector    0x9fd2b2e7
    /// @custom:signature   Unresolved_9fd2b2e7(uint256 arg0, uint256 arg1) public pure returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_9fd2b2e7(uint256 arg0, uint256 arg1) public pure returns (uint256) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x40);
        return arg0 > arg1;
    }
    
    /// @custom:selector    0xa6a9c9de
    /// @custom:signature   Unresolved_a6a9c9de(uint256 arg0, uint256 arg1, bool arg2, uint256 arg3, uint256 arg4, uint32 arg5, uint56 arg6, uint256 arg7) public view
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["bool", "uint8", "bytes1", "int8"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    /// @param              arg5 ["uint32", "bytes4", "int32"]
    /// @param              arg6 ["uint56", "bytes7", "int56"]
    /// @param              arg7 ["uint256", "bytes32", "int256"]
    function Unresolved_a6a9c9de(uint256 arg0, uint256 arg1, bool arg2, uint256 arg3, uint256 arg4, uint32 arg5, uint56 arg6, uint256 arg7) public view {
        require(msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc >= 0x20);
        require(arg0 <= 0xffffffffffffffff);
        if (!(var_a + 0x40 > 0xffffffffffffffff | var_a + 0x40 < var_a)) {
            uint256 var_a = var_a + 0x40;
            require(msg.data[0x04 + arg0] < msg.data.length - (0x04 + arg0) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff81);
            require(msg.data[0x04 + arg0 + msg.data[0x04 + arg0]] < msg.data.length - (0x04 + arg0 + msg.data[0x04 + arg0]) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc1);
            require(msg.data[0x04 + arg0 + msg.data[0x04 + arg0] + msg.data[0x04 + arg0 + msg.data[0x04 + arg0]]] < msg.data.length - (0x04 + arg0 + msg.data[0x04 + arg0] + msg.data[0x04 + arg0 + msg.data[0x04 + arg0]]) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc1);
            require(msg.data[0x04 + arg0 + msg.data[0x04 + arg0] + msg.data[0x04 + arg0 + msg.data[0x04 + arg0]] + msg.data[0x04 + arg0 + msg.data[0x04 + arg0] + msg.data[0x04 + arg0 + msg.data[0x04 + arg0]]]] < msg.data.length - (0x04 + arg0 + msg.data[0x04 + arg0] + msg.data[0x04 + arg0 + msg.data[0x04 + arg0]] + msg.data[0x04 + arg0 + msg.data[0x04 + arg0] + msg.data[0x04 + arg0 + msg.data[0x04 + arg0]]]) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffa1);
            require(msg.data[0x04 + arg0 + msg.data[0x04 + arg0] + msg.data[0x04 + arg0 + msg.data[0x04 + arg0]] + msg.data[0x04 + arg0 + msg.data[0x04 + arg0] + msg.data[0x04 + arg0 + msg.data[0x04 + arg0]]] + msg.data[0x04 + arg0 + msg.data[0x04 + arg0] + msg.data[0x04 + arg0 + msg.data[0x04 + arg0]] + msg.data[0x04 + arg0 + msg.data[0x04 + arg0] + msg.data[0x04 + arg0 + msg.data[0x04 + arg0]]]]] < msg.data.length - (0x04 + arg0 + msg.data[0x04 + arg0] + msg.data[0x04 + arg0 + msg.data[0x04 + arg0]] + msg.data[0x04 + arg0 + msg.data[0x04 + arg0] + msg.data[0x04 + arg0 + msg.data[0x04 + arg0]]] + msg.data[0x04 + arg0 + msg.data[0x04 + arg0] + msg.data[0x04 + arg0 + msg.data[0x04 + arg0]] + msg.data[0x04 + arg0 + msg.data[0x04 + arg0] + msg.data[0x04 + arg0 + msg.data[0x04 + arg0]]]]) + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffec1);
            require(msg.data[0x04 + arg0] < msg.data.length - (0x04 + arg0) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff81);
            require(msg.data[0x04 + arg0 + msg.data[0x04 + arg0] + 0x60] < msg.data.length - (0x04 + arg0 + msg.data[0x04 + arg0]) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff61);
            require(!(uint8(msg.data[0x04 + arg0 + msg.data[0x04 + arg0] + 0x40]) - msg.data[0x04 + arg0 + msg.data[0x04 + arg0] + 0x40]));
            if (!(var_a + 0x60 > 0xffffffffffffffff | var_a + 0x60 < var_a)) {
                require(!(msg.data[0x04 + arg0 + msg.data[0x04 + arg0] + msg.data[0x04 + arg0 + msg.data[0x04 + arg0]] + msg.data[0x04 + arg0 + msg.data[0x04 + arg0] + msg.data[0x04 + arg0 + msg.data[0x04 + arg0]]] + msg.data[0x04 + arg0 + msg.data[0x04 + arg0] + msg.data[0x04 + arg0 + msg.data[0x04 + arg0]] + msg.data[0x04 + arg0 + msg.data[0x04 + arg0] + msg.data[0x04 + arg0 + msg.data[0x04 + arg0]]]] + msg.data[0x04 + arg0 + msg.data[0x04 + arg0] + msg.data[0x04 + arg0 + msg.data[0x04 + arg0]] + msg.data[0x04 + arg0 + msg.data[0x04 + arg0] + msg.data[0x04 + arg0 + msg.data[0x04 + arg0]]] + msg.data[0x04 + arg0 + msg.data[0x04 + arg0] + msg.data[0x04 + arg0 + msg.data[0x04 + arg0]] + msg.data[0x04 + arg0 + msg.data[0x04 + arg0] + msg.data[0x04 + arg0 + msg.data[0x04 + arg0]]]]] + 0x80] - msg.data[0x04 + arg0 + msg.data[0x04 + arg0] + msg.data[0x04 + arg0 + msg.data[0x04 + arg0]] + msg.data[0x04 + arg0 + msg.data[0x04 + arg0] + msg.data[0x04 + arg0 + msg.data[0x04 + arg0]]] + msg.data[0x04 + arg0 + msg.data[0x04 + arg0] + msg.data[0x04 + arg0 + msg.data[0x04 + arg0]] + msg.data[0x04 + arg0 + msg.data[0x04 + arg0] + msg.data[0x04 + arg0 + msg.data[0x04 + arg0]]]] + msg.data[0x04 + arg0 + msg.data[0x04 + arg0] + msg.data[0x04 + arg0 + msg.data[0x04 + arg0]] + msg.data[0x04 + arg0 + msg.data[0x04 + arg0] + msg.data[0x04 + arg0 + msg.data[0x04 + arg0]]] + msg.data[0x04 + arg0 + msg.data[0x04 + arg0] + msg.data[0x04 + arg0 + msg.data[0x04 + arg0]] + msg.data[0x04 + arg0 + msg.data[0x04 + arg0] + msg.data[0x04 + arg0 + msg.data[0x04 + arg0]]]]] + 0x80]));
                require(!(uint32(msg.data[0x04 + arg0 + msg.data[0x04 + arg0] + msg.data[0x04 + arg0 + msg.data[0x04 + arg0]] + msg.data[0x04 + arg0 + msg.data[0x04 + arg0] + msg.data[0x04 + arg0 + msg.data[0x04 + arg0]]] + msg.data[0x04 + arg0 + msg.data[0x04 + arg0] + msg.data[0x04 + arg0 + msg.data[0x04 + arg0]] + msg.data[0x04 + arg0 + msg.data[0x04 + arg0] + msg.data[0x04 + arg0 + msg.data[0x04 + arg0]]]] + msg.data[0x04 + arg0 + msg.data[0x04 + arg0] + msg.data[0x04 + arg0 + msg.data[0x04 + arg0]] + msg.data[0x04 + arg0 + msg.data[0x04 + arg0] + msg.data[0x04 + arg0 + msg.data[0x04 + arg0]]] + msg.data[0x04 + arg0 + msg.data[0x04 + arg0] + msg.data[0x04 + arg0 + msg.data[0x04 + arg0]] + msg.data[0x04 + arg0 + msg.data[0x04 + arg0] + msg.data[0x04 + arg0 + msg.data[0x04 + arg0]]]]] + 0xa0]) - msg.data[0x04 + arg0 + msg.data[0x04 + arg0] + msg.data[0x04 + arg0 + msg.data[0x04 + arg0]] + msg.data[0x04 + arg0 + msg.data[0x04 + arg0] + msg.data[0x04 + arg0 + msg.data[0x04 + arg0]]] + msg.data[0x04 + arg0 + msg.data[0x04 + arg0] + msg.data[0x04 + arg0 + msg.data[0x04 + arg0]] + msg.data[0x04 + arg0 + msg.data[0x04 + arg0] + msg.data[0x04 + arg0 + msg.data[0x04 + arg0]]]] + msg.data[0x04 + arg0 + msg.data[0x04 + arg0] + msg.data[0x04 + arg0 + msg.data[0x04 + arg0]] + msg.data[0x04 + arg0 + msg.data[0x04 + arg0] + msg.data[0x04 + arg0 + msg.data[0x04 + arg0]]] + msg.data[0x04 + arg0 + msg.data[0x04 + arg0] + msg.data[0x04 + arg0 + msg.data[0x04 + arg0]] + msg.data[0x04 + arg0 + msg.data[0x04 + arg0] + msg.data[0x04 + arg0 + msg.data[0x04 + arg0]]]]] + 0xa0]));
                require(!(uint56(msg.data[0x04 + arg0 + msg.data[0x04 + arg0] + msg.data[0x04 + arg0 + msg.data[0x04 + arg0]] + msg.data[0x04 + arg0 + msg.data[0x04 + arg0] + msg.data[0x04 + arg0 + msg.data[0x04 + arg0]]] + msg.data[0x04 + arg0 + msg.data[0x04 + arg0] + msg.data[0x04 + arg0 + msg.data[0x04 + arg0]] + msg.data[0x04 + arg0 + msg.data[0x04 + arg0] + msg.data[0x04 + arg0 + msg.data[0x04 + arg0]]]] + msg.data[0x04 + arg0 + msg.data[0x04 + arg0] + msg.data[0x04 + arg0 + msg.data[0x04 + arg0]] + msg.data[0x04 + arg0 + msg.data[0x04 + arg0] + msg.data[0x04 + arg0 + msg.data[0x04 + arg0]]] + msg.data[0x04 + arg0 + msg.data[0x04 + arg0] + msg.data[0x04 + arg0 + msg.data[0x04 + arg0]] + msg.data[0x04 + arg0 + msg.data[0x04 + arg0] + msg.data[0x04 + arg0 + msg.data[0x04 + arg0]]]]] + 0xc0]) - msg.data[0x04 + arg0 + msg.data[0x04 + arg0] + msg.data[0x04 + arg0 + msg.data[0x04 + arg0]] + msg.data[0x04 + arg0 + msg.data[0x04 + arg0] + msg.data[0x04 + arg0 + msg.data[0x04 + arg0]]] + msg.data[0x04 + arg0 + msg.data[0x04 + arg0] + msg.data[0x04 + arg0 + msg.data[0x04 + arg0]] + msg.data[0x04 + arg0 + msg.data[0x04 + arg0] + msg.data[0x04 + arg0 + msg.data[0x04 + arg0]]]] + msg.data[0x04 + arg0 + msg.data[0x04 + arg0] + msg.data[0x04 + arg0 + msg.data[0x04 + arg0]] + msg.data[0x04 + arg0 + msg.data[0x04 + arg0] + msg.data[0x04 + arg0 + msg.data[0x04 + arg0]]] + msg.data[0x04 + arg0 + msg.data[0x04 + arg0] + msg.data[0x04 + arg0 + msg.data[0x04 + arg0]] + msg.data[0x04 + arg0 + msg.data[0x04 + arg0] + msg.data[0x04 + arg0 + msg.data[0x04 + arg0]]]]] + 0xc0]));
                require(msg.data[0x04 + arg0 + msg.data[0x04 + arg0] + msg.data[0x04 + arg0 + msg.data[0x04 + arg0]] + msg.data[0x04 + arg0 + msg.data[0x04 + arg0] + msg.data[0x04 + arg0 + msg.data[0x04 + arg0]]] + msg.data[0x04 + arg0 + msg.data[0x04 + arg0] + msg.data[0x04 + arg0 + msg.data[0x04 + arg0]] + msg.data[0x04 + arg0 + msg.data[0x04 + arg0] + msg.data[0x04 + arg0 + msg.data[0x04 + arg0]]]] + msg.data[0x04 + arg0 + msg.data[0x04 + arg0] + msg.data[0x04 + arg0 + msg.data[0x04 + arg0]] + msg.data[0x04 + arg0 + msg.data[0x04 + arg0] + msg.data[0x04 + arg0 + msg.data[0x04 + arg0]]] + msg.data[0x04 + arg0 + msg.data[0x04 + arg0] + msg.data[0x04 + arg0 + msg.data[0x04 + arg0]] + msg.data[0x04 + arg0 + msg.data[0x04 + arg0] + msg.data[0x04 + arg0 + msg.data[0x04 + arg0]]]]] + 0xe0] >= msg.data.length - (0x04 + arg0 + msg.data[0x04 + arg0] + msg.data[0x04 + arg0 + msg.data[0x04 + arg0]] + msg.data[0x04 + arg0 + msg.data[0x04 + arg0] + msg.data[0x04 + arg0 + msg.data[0x04 + arg0]]] + msg.data[0x04 + arg0 + msg.data[0x04 + arg0] + msg.data[0x04 + arg0 + msg.data[0x04 + arg0]] + msg.data[0x04 + arg0 + msg.data[0x04 + arg0] + msg.data[0x04 + arg0 + msg.data[0x04 + arg0]]]] + msg.data[0x04 + arg0 + msg.data[0x04 + arg0] + msg.data[0x04 + arg0 + msg.data[0x04 + arg0]] + msg.data[0x04 + arg0 + msg.data[0x04 + arg0] + msg.data[0x04 + arg0 + msg.data[0x04 + arg0]]] + msg.data[0x04 + arg0 + msg.data[0x04 + arg0] + msg.data[0x04 + arg0 + msg.data[0x04 + arg0]] + msg.data[0x04 + arg0 + msg.data[0x04 + arg0] + msg.data[0x04 + arg0 + msg.data[0x04 + arg0]]]]]) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe1);
            }
        }
    }
    
    /// @custom:selector    0xb1af60cc
    /// @custom:signature   Unresolved_b1af60cc(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3, uint256 arg4, uint32 arg5, uint56 arg6, uint256 arg7, uint256 arg8, uint256 arg9) public payable returns (address)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    /// @param              arg5 ["uint32", "bytes4", "int32"]
    /// @param              arg6 ["uint56", "bytes7", "int56"]
    /// @param              arg7 ["uint256", "bytes32", "int256"]
    /// @param              arg8 ["uint256", "bytes32", "int256"]
    /// @param              arg9 ["uint256", "bytes32", "int256"]
    function Unresolved_b1af60cc(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3, uint256 arg4, uint32 arg5, uint56 arg6, uint256 arg7, uint256 arg8, uint256 arg9) public payable returns (address) {
        require(msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc >= 0x20);
        require(arg0 <= 0xffffffffffffffff);
        uint256 var_d = msg.data[0x04 + arg0 + 0x40];
        require(!(msg.data[0x04 + arg0 + 0x80] - msg.data[0x04 + arg0 + 0x80]));
        require(!(uint32(msg.data[0x04 + arg0 + 0xa0]) - msg.data[0x04 + arg0 + 0xa0]));
        require(!(uint56(msg.data[0x04 + arg0 + 0xc0]) - msg.data[0x04 + arg0 + 0xc0]));
        require(msg.data[0x04 + arg0 + 0xe0] < msg.data.length - (0x04 + arg0) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe1);
        require(msg.data[msg.data[0x04 + arg0 + 0xe0] + (0x04 + arg0)] <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg0 + 0xe0] + (0x04 + arg0) + 0x20 <= msg.data.length - (msg.data[msg.data[0x04 + arg0 + 0xe0] + (0x04 + arg0)] << 0x05));
        uint256 var_j = msg.data[msg.data[0x04 + arg0 + 0xe0] + (0x04 + arg0)];
        require(msg.data[msg.data[0x04 + arg0 + 0xe0] + (0x04 + arg0)] <= 0x07ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff);
        if (!(var_k + (var_k + 0x20 + 0x20 + 0x0140 + (msg.data[msg.data[0x04 + arg0 + 0xe0] + (0x04 + arg0)] << 0x05) + 0x20 - var_k + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) > 0xffffffffffffffff | var_k + (var_k + 0x20 + 0x20 + 0x0140 + (msg.data[msg.data[0x04 + arg0 + 0xe0] + (0x04 + arg0)] << 0x05) + 0x20 - var_k + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < var_k)) {
            uint256 var_k = var_k + (var_k + 0x20 + 0x20 + 0x0140 + (var_j << 0x05) + 0x20 - var_k + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
            if (!(var_k + 0x015c > 0xffffffffffffffff | var_k + 0x015c < var_k)) {
                uint256 var_r = this.code[0x528e:0x528e + 0x015c];
                assembly { addr := create2(0, var_k, 0x20 + (var_k + 0x015c) - var_k, keccak256(memory[var_k + 0x20:var_k + 0x20 + var_r])) }
                require(245);
                emit Event_37a0fa84(var_d, keccak256(memory[var_k + 0x20:var_k + 0x20 + var_r]), var_t);
                address var_t = address(245);
                return var_t;
            }
        }
    }
    
    /// @custom:selector    0xc4a3ddfc
    /// @custom:signature   Unresolved_c4a3ddfc(uint256 arg0, address arg1, uint256 arg2, uint256 arg3) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    function Unresolved_c4a3ddfc(uint256 arg0, address arg1, uint256 arg2, uint256 arg3) public payable {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x60);
        require(arg0 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg0] <= 0xffffffffffffffff);
        require(!(arg1 - arg1));
        require(arg2 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg2] <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg0] == 0x41, CustomError_694aac1e());
        if (msg.data[0x04 + arg2] <= 0xffffffffffffffff && !(var_c + (0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + msg.data[0x04 + arg2]) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) > 0xffffffffffffffff | var_c + (0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + msg.data[0x04 + arg2]) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < var_c)) {
            uint256 var_c = var_c + (0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + var_d) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
            uint256 var_d = msg.data[0x04 + arg2];
            require(msg.data[0x20 + (0x04 + arg0 + 0x20)] <= 0x7fffffffffffffffffffffffffffffff5d576e7357a4501ddfe92f46681b20a0, CustomError_c6422842());
            require(uint8(msg.data[0x40 + (0x04 + arg0 + 0x20)]) == 0x1b, CustomError_05c5037e());
            var_f = keccak256(memory[0x20 + var_c:0x20 + var_c + var_g]);
            uint8 var_h = uint8(msg.data[0x40 + (0x04 + arg0 + 0x20)]);
            uint256 var_i = msg.data[0x04 + arg0 + 0x20];
            uint256 var_j = msg.data[0x20 + (0x04 + arg0 + 0x20)];
            address var_a = ecrecover(var_f, var_h, var_i, var_j);
            require(memory[0x20]);
            if (!address(var_a)) {
                revert CustomError_33c1f0c9();
            } else {
                revert CustomError_aec6bc65();
            }
        }
    }
    
    /// @custom:selector    0xced12c9f
    /// @custom:signature   Unresolved_ced12c9f(uint256 arg0, uint256 arg1) public pure returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_ced12c9f(uint256 arg0, uint256 arg1) public pure returns (uint256) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x40);
        return arg0 < arg1;
    }
    
    /// @custom:selector    0xd4c18577
    /// @custom:signature   Unresolved_d4c18577(uint256 arg0) public pure returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_d4c18577(uint256 arg0) public pure returns (uint256) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x20);
        require(arg0 <= 0xffffffffffffffff);
        if (msg.data[0x04 + arg0] <= 0xffffffffffffffff && !(var_c + (0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + msg.data[0x04 + arg0]) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) > 0xffffffffffffffff | var_c + (0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + msg.data[0x04 + arg0]) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < var_c)) {
            uint256 var_c = var_c + (0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + var_d) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
            uint256 var_d = msg.data[0x04 + arg0];
            var_f = keccak256(memory[var_c + 0x20:var_c + 0x20 + var_g]);
            return var_f;
        }
    }
    
    /// @custom:selector    0xe6761362
    /// @custom:signature   Unresolved_e6761362(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3, uint256 arg4, uint32 arg5, uint56 arg6, uint256 arg7, uint256 arg8, uint256 arg9) public view
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    /// @param              arg5 ["uint32", "bytes4", "int32"]
    /// @param              arg6 ["uint56", "bytes7", "int56"]
    /// @param              arg7 ["uint256", "bytes32", "int256"]
    /// @param              arg8 ["uint256", "bytes32", "int256"]
    /// @param              arg9 ["uint256", "bytes32", "int256"]
    function Unresolved_e6761362(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3, uint256 arg4, uint32 arg5, uint56 arg6, uint256 arg7, uint256 arg8, uint256 arg9) public view {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x60);
        require(arg0 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg0] <= 0xffffffffffffffff);
        require((msg.data[0x04 + arg0] << 0x05) + (0x04 + arg0) + 0x20 <= msg.data.length);
        require(!(arg1 - arg1));
        require(arg2 <= 0xffffffffffffffff);
        require(msg.sender == msg.data[0x04 + arg2 + 0x40], CustomError_b081fa43());
        require(arg1, CustomError_3ff97409());
        require(!(msg.data[0x04 + arg2 + 0x80] - msg.data[0x04 + arg2 + 0x80]));
        require(!(uint32(msg.data[0x04 + arg2 + 0xa0]) - msg.data[0x04 + arg2 + 0xa0]));
        require(!(uint56(msg.data[0x04 + arg2 + 0xc0]) - msg.data[0x04 + arg2 + 0xc0]));
        require(msg.data[0x04 + arg2 + 0xe0] < msg.data.length - (0x04 + arg2) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe1);
        require(msg.data[msg.data[0x04 + arg2 + 0xe0] + (0x04 + arg2)] <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg2 + 0xe0] + (0x04 + arg2) + 0x20 <= msg.data.length - (msg.data[msg.data[0x04 + arg2 + 0xe0] + (0x04 + arg2)] << 0x05));
        uint256 var_k = msg.data[msg.data[0x04 + arg2 + 0xe0] + (0x04 + arg2)];
        require(msg.data[msg.data[0x04 + arg2 + 0xe0] + (0x04 + arg2)] <= 0x07ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff);
        if (!(var_l + (var_l + 0x20 + 0x20 + 0x0140 + (msg.data[msg.data[0x04 + arg2 + 0xe0] + (0x04 + arg2)] << 0x05) + 0x20 - var_l + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) > 0xffffffffffffffff | var_l + (var_l + 0x20 + 0x20 + 0x0140 + (msg.data[msg.data[0x04 + arg2 + 0xe0] + (0x04 + arg2)] << 0x05) + 0x20 - var_l + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < var_l)) {
            uint256 var_l = var_l + (var_l + 0x20 + 0x20 + 0x0140 + (var_k << 0x05) + 0x20 - var_l + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
        }
    }
    
    /// @custom:selector    0xfcf33c6e
    /// @custom:signature   Unresolved_fcf33c6e(uint256 arg0, uint256 arg1) public pure returns (bool)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_fcf33c6e(uint256 arg0, uint256 arg1) public pure returns (bool) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x40);
        return arg0 >= arg1;
    }
}
// heimdall 0.9.2 decompile of 0xc3647c83679ae638f26cadf5f22bac852e611375, runtime code read at block 26,588,000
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
    uint256 public constant FALLBACK_DELAY = 86400;
    uint256 public constant MAX_PER_CALL = 64;
    uint256 public constant token = 281715752926437169062015748101139331239403146572;
    uint256 public constant uni = 180374059643543449999388718682590567161426737540;
    uint256 public constant unresolved_fadad18d = 50000000000000000;
    uint256 public constant HISTORY = 21693734551179282564423033930679318143314229;
    uint256 public constant unresolved_6419e1cd = 10000000000000000;
    
    mapping(bytes32 => bytes32) storage_map_b;
    mapping(bytes32 => bytes32) storage_map_a;
    
    event Event_26632124();
    error SafeERC20FailedOperation(address);
    
    /// @custom:selector    0x7f5a7c7b
    /// @custom:signature   hook() public payable returns (address)
    function hook() public payable returns (address) {
        (bool success, bytes memory ret0) = address(0x3158923e41b6242c772d72efff863c508bb14d4c).hook(); // staticcall
        uint256 var_b = var_b + (uint248(ret0.length + 0x1f));
        require(!((var_b + ret0.length) - var_b) < 0x20);
        require(var_b.length == (address(var_b.length)));
        return address(var_b.length);
    }
    
    /// @custom:selector    0x4f17b2e9
    /// @custom:signature   Unresolved_4f17b2e9(uint64 arg0) public view returns (bool)
    /// @param              arg0 ["uint64", "bytes8", "int64"]
    function Unresolved_4f17b2e9(uint64 arg0) public view returns (bool) {
        require(arg0 == (uint64(arg0)));
        uint64 var_b = arg0;
        return !(!bytes1(storage_map_a[var_b]));
    }
    
    /// @custom:selector    0x7bb336ca
    /// @custom:signature   Unresolved_7bb336ca(uint64 arg0, uint256 arg1, uint256 arg2, address arg3) public payable returns (uint256)
    /// @param              arg0 ["uint64", "bytes8", "int64"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_7bb336ca(uint64 arg0, uint256 arg1, uint256 arg2, address arg3) public payable returns (uint256) {
        require(arg0 == (uint64(arg0)));
        require(!arg1 > 0xffffffffffffffff);
        require(!(arg1) > 0xffffffffffffffff);
        require(arg3 == (address(arg3)));
        uint64 var_a = uint64(arg0);
        require(0 - storage_map_b[var_a]);
        require(arg2 > 0x40);
        uint64 var_d = uint64(arg0);
        (bool success, bytes memory ret0) = address(0x3158923e41b6242c772d72efff863c508bb14d4c).Unresolved_72536470(var_d); // call
        uint256 var_g = var_g + (uint248(ret0.length + 0x1f));
        require(!(((var_g + ret0.length) - var_g) < 0x20), CustomError_6599c9aa());
        require(0 - var_g.length, CustomError_6599c9aa());
        var_a = uint64(arg0);
        require(0 - storage_map_b[var_a]);
        require((0x2386f26fc10000 == ((0x2386f26fc10000 * var_g.length) / var_g.length)) | !var_g.length);
        var_a = uint64(arg0);
        require(bytes1(storage_map_b[var_a]));
        (bool success, bytes memory ret0) = address(0x3158923e41b6242c772d72efff863c508bb14d4c).hook(); // staticcall
        var_g = var_g + (uint248(ret0.length + 0x1f));
        require(!((var_g + ret0.length) - var_g) < 0x20);
        require(var_g.length == (address(var_g.length)));
        var_a = uint64(arg0);
        uint64 var_f = uint64(arg0);
        (bool success, bytes memory ret0) = address(var_g.length).Unresolved_a06075ad(var_f); // staticcall
        var_g = var_g + (uint248(ret0.length + 0x1f));
        require(!((var_g + ret0.length) - var_g) < 0x20);
        require(var_g.length > storage_map_b[var_a]);
        require(!(0x2386f26fc10000 * var_g.length) > 0);
        require(address(arg3));
        address var_k = address(this);
        (bool success, bytes memory ret0) = address(0x1f9840a85d5af5bf1d1762f925bdaddc4201f984).Unresolved_70a08231(var_k); // staticcall
        var_g = var_g + (uint248(ret0.length + 0x1f));
        require(!((var_g + ret0.length) - var_g) < 0x20);
        require(!var_g.length < (0x2386f26fc10000 * var_g.length));
        (bool success, bytes memory ret0) = address(var_g.length).feeVault(); // staticcall
        var_g = var_g + (uint248(ret0.length + 0x1f));
        require(!((var_g + ret0.length) - var_g) < 0x20);
        require(var_g.length == (address(var_g.length)));
        (bool success, bytes memory ret0) = address(var_g.length).claimBounty(); // call
        address var_n = address(this);
        (bool success, bytes memory ret0) = address(0x1f9840a85d5af5bf1d1762f925bdaddc4201f984).Unresolved_70a08231(var_n); // staticcall
        require(!((0x2386f26fc10000 * var_g.length) > var_g.length), CustomError_5274afe7());
        require(!var_g.length, CustomError_5274afe7());
        emit Event_26632124(uint64(arg0), address(arg3), var_g.length, var_g.length, (bytes1(storage_map_b[var_a])));
        return var_g.length;
        require(!(storage_map_b[var_a] > (var_g.length + storage_map_b[var_a])), CustomError_5274afe7());
        var_a = uint64(arg0);
        storage_map_b[var_a] = var_g.length + storage_map_b[var_a];
        var_a = 0xa9059cbb00000000000000000000000000000000000000000000000000000000;
        address var_p = address(arg3);
        uint256 var_q = var_g.length;
        (bool success, bytes memory ret0) = address(0x1f9840a85d5af5bf1d1762f925bdaddc4201f984).transfer(var_p, var_q); // call
        require(success & (var_a == 0x01), CustomError_5274afe7());
        var_g = var_g;
        emit Event_26632124(uint64(arg0), address(arg3), var_g.length, var_g.length, (bytes1(storage_map_b[var_a])));
        return var_g.length;
        require(!bytes1(!success));
        var_g = var_g;
        require(success & ((!ret0.length) & (address(0x1f9840a85d5af5bf1d1762f925bdaddc4201f984).code.length > 0)), CustomError_5274afe7());
        emit Event_26632124(uint64(arg0), address(arg3), var_g.length, var_g.length, (bytes1(storage_map_b[var_a])));
        return var_g.length;
        var_k = address(this);
        (bool success, bytes memory ret0) = address(0x1f9840a85d5af5bf1d1762f925bdaddc4201f984).balanceOf(var_k); // staticcall
        require(!(var_g.length - storage_map_b[var_a]) > var_g.length);
        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        require(!(0x2386f26fc10000 * var_g.length) > (var_g.length - storage_map_b[var_a]));
        require(address(arg3));
        var_k = address(this);
        (bool success, bytes memory ret0) = address(0x1f9840a85d5af5bf1d1762f925bdaddc4201f984).balanceOf(var_k); // staticcall
        var_k = address(this);
        (bool success, bytes memory ret0) = address(0x1f9840a85d5af5bf1d1762f925bdaddc4201f984).balanceOf(var_k); // staticcall
        require(address(arg3));
        var_k = address(this);
        (bool success, bytes memory ret0) = address(0x1f9840a85d5af5bf1d1762f925bdaddc4201f984).balanceOf(var_k); // staticcall
        var_a = uint64(arg0);
        storage_map_b[var_a] = storage_map_b[var_a];
        require(!0);
        var_a = uint64(arg0);
        storage_map_b[var_a] = 0x01 | (uint248(storage_map_b[var_a]));
        require((0x2386f26fc10000 == ((0x2386f26fc10000 * var_g.length) / var_g.length)) | !var_g.length);
    }
    
    /// @custom:selector    0xce50a163
    /// @custom:signature   Unresolved_ce50a163(uint64 arg0, uint256 arg1, address arg2) public payable returns (uint256)
    /// @param              arg0 ["uint64", "bytes8", "int64"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_ce50a163(uint64 arg0, uint256 arg1, address arg2) public payable returns (uint256) {
        require(arg0 == (uint64(arg0)));
        require(arg2 == (address(arg2)));
        uint64 var_a = uint64(arg0);
        require(0 - storage_map_b[var_a]);
        require(arg1 > 0x40);
        uint64 var_d = uint64(arg0);
        (bool success, bytes memory ret0) = address(0x3158923e41b6242c772d72efff863c508bb14d4c).Unresolved_72536470(var_d); // call
        uint256 var_g = var_g + (uint248(ret0.length + 0x1f));
        require(!(((var_g + ret0.length) - var_g) < 0x20), CustomError_6599c9aa());
        require(0 - var_g.length, CustomError_6599c9aa());
        var_a = uint64(arg0);
        require(0 - storage_map_b[var_a]);
        require((0x2386f26fc10000 == ((0x2386f26fc10000 * var_g.length) / var_g.length)) | !var_g.length);
        var_a = uint64(arg0);
        require(bytes1(storage_map_b[var_a]));
        (bool success, bytes memory ret0) = address(0x3158923e41b6242c772d72efff863c508bb14d4c).hook(); // staticcall
        var_g = var_g + (uint248(ret0.length + 0x1f));
        require(!((var_g + ret0.length) - var_g) < 0x20);
        require(var_g.length == (address(var_g.length)));
        var_a = uint64(arg0);
        uint64 var_f = uint64(arg0);
        (bool success, bytes memory ret0) = address(var_g.length).Unresolved_a06075ad(var_f); // staticcall
        var_g = var_g + (uint248(ret0.length + 0x1f));
        require(!((var_g + ret0.length) - var_g) < 0x20);
        require(var_g.length > storage_map_b[var_a]);
        require(!(0x2386f26fc10000 * var_g.length) > 0);
        require(address(arg2));
        address var_k = address(this);
        (bool success, bytes memory ret0) = address(0x1f9840a85d5af5bf1d1762f925bdaddc4201f984).Unresolved_70a08231(var_k); // staticcall
        var_g = var_g + (uint248(ret0.length + 0x1f));
        require(!((var_g + ret0.length) - var_g) < 0x20);
        require(!var_g.length < (0x2386f26fc10000 * var_g.length));
        (bool success, bytes memory ret0) = address(var_g.length).feeVault(); // staticcall
        var_g = var_g + (uint248(ret0.length + 0x1f));
        require(!((var_g + ret0.length) - var_g) < 0x20);
        require(var_g.length == (address(var_g.length)));
        (bool success, bytes memory ret0) = address(var_g.length).claimBounty(); // call
        address var_n = address(this);
        (bool success, bytes memory ret0) = address(0x1f9840a85d5af5bf1d1762f925bdaddc4201f984).Unresolved_70a08231(var_n); // staticcall
        require(!((0x2386f26fc10000 * var_g.length) > var_g.length), CustomError_5274afe7());
        require(!var_g.length, CustomError_5274afe7());
        emit Event_26632124(uint64(arg0), address(arg2), var_g.length, var_g.length, (bytes1(storage_map_b[var_a])));
        return var_g.length;
        require(!(storage_map_b[var_a] > (var_g.length + storage_map_b[var_a])), CustomError_5274afe7());
        var_a = uint64(arg0);
        storage_map_b[var_a] = var_g.length + storage_map_b[var_a];
        var_a = 0xa9059cbb00000000000000000000000000000000000000000000000000000000;
        address var_p = address(arg2);
        uint256 var_q = var_g.length;
        (bool success, bytes memory ret0) = address(0x1f9840a85d5af5bf1d1762f925bdaddc4201f984).transfer(var_p, var_q); // call
        require(success & (var_a == 0x01), CustomError_5274afe7());
        var_g = var_g;
        emit Event_26632124(uint64(arg0), address(arg2), var_g.length, var_g.length, (bytes1(storage_map_b[var_a])));
        return var_g.length;
        require(!bytes1(!success));
        var_g = var_g;
        require(success & ((!ret0.length) & (address(0x1f9840a85d5af5bf1d1762f925bdaddc4201f984).code.length > 0)), CustomError_5274afe7());
        emit Event_26632124(uint64(arg0), address(arg2), var_g.length, var_g.length, (bytes1(storage_map_b[var_a])));
        return var_g.length;
        var_k = address(this);
        (bool success, bytes memory ret0) = address(0x1f9840a85d5af5bf1d1762f925bdaddc4201f984).balanceOf(var_k); // staticcall
        require(!(var_g.length - storage_map_b[var_a]) > var_g.length);
        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        require(!(0x2386f26fc10000 * var_g.length) > (var_g.length - storage_map_b[var_a]));
        require(address(arg2));
        var_k = address(this);
        (bool success, bytes memory ret0) = address(0x1f9840a85d5af5bf1d1762f925bdaddc4201f984).balanceOf(var_k); // staticcall
        var_k = address(this);
        (bool success, bytes memory ret0) = address(0x1f9840a85d5af5bf1d1762f925bdaddc4201f984).balanceOf(var_k); // staticcall
        require(address(arg2));
        var_k = address(this);
        (bool success, bytes memory ret0) = address(0x1f9840a85d5af5bf1d1762f925bdaddc4201f984).balanceOf(var_k); // staticcall
        var_a = uint64(arg0);
        storage_map_b[var_a] = storage_map_b[var_a];
        require(!0x01);
        var_a = uint64(arg0);
        storage_map_b[var_a] = 0x01 | (uint248(storage_map_b[var_a]));
        require((0x2386f26fc10000 == ((0x2386f26fc10000 * var_g.length) / var_g.length)) | !var_g.length);
    }
    
    /// @custom:selector    0x1edb4fbc
    /// @custom:signature   randomnessOf(uint64 arg0) public view returns (uint256)
    /// @param              arg0 ["uint64", "bytes8", "int64"]
    function randomnessOf(uint64 arg0) public view returns (uint256) {
        require(arg0 == (uint64(arg0)));
        uint64 var_b = arg0;
        return storage_map_a[var_b];
    }
    
    /// @custom:selector    0x4ad3da5c
    /// @custom:signature   paidOf(uint64 arg0) public view returns (uint256)
    /// @param              arg0 ["uint64", "bytes8", "int64"]
    function paidOf(uint64 arg0) public view returns (uint256) {
        require(arg0 == (uint64(arg0)));
        uint64 var_b = arg0;
        return storage_map_a[var_b];
    }
    
    /// @custom:selector    0x31f30691
    /// @custom:signature   Unresolved_31f30691(uint64 arg0) public view returns (bool)
    /// @param              arg0 ["uint64", "bytes8", "int64"]
    function Unresolved_31f30691(uint64 arg0) public view returns (bool) {
        require(arg0 == (uint64(arg0)));
        uint64 var_b = arg0;
        return !(!bytes1(storage_map_a[var_b]));
    }
}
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
/// @custom:address   0xca167aa042d9698592db0131358ba9147a20e02c
/// @custom:block     26590000
/// @custom:github    You can find the open-source decompiler here:
///                       https://heimdall.rs

contract DecompiledContract {
    uint256 public constant feeRecipient = 137132294969138833860304098139948990627745055264;
    uint256 public constant quoteSigner = 534668392064966351576400903199601297029581581351;
    uint256 public constant targetCodeHash = 61441570565397363507219468051279525073499501402737582225597220886836464688667;
    bytes public constant renounceOwnership = 08c379a00000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000e4f574e45525f5245515549524544000000000000000000000000000000000000;
    uint256 public constant unresolved_404ccdbe = 1429698197205489154224789666114148582494317177409;
    uint256 public constant target = 1429698197205489154224789666114148582494317177409;
    
    bytes32 store_j;
    mapping(bytes32 => bytes32) storage_map_h;
    address public owner;
    uint256 public epoch;
    bool public paused;
    address public pendingOwner;
    bytes32 store_i;
    bytes32 store_g;
    bytes32 store_f;
    mapping(bytes32 => bytes32) storage_map_d;
    
    error OwnableUnauthorizedAccount(address);
    event OwnershipTransferStarted(address, address);
    event OwnershipTransferred(address, address);
    
    /// @custom:selector    0x16c38b3c
    /// @custom:signature   Unresolved_16c38b3c(uint256 arg0) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_16c38b3c(uint256 arg0) public payable {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20);
        require(arg0 - arg0);
        require(msg.sender - (address(owner)), CustomError_118cdaa7());
        paused = (bytes1(arg0)) | (uint248(paused));
        require(epoch == 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff);
        epoch = 0x01 + epoch;
    }
    
    /// @custom:selector    0xad04dc3f
    /// @custom:signature   used(address arg0, uint256 arg1) public view returns (bool)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function used(address arg0, uint256 arg1) public view returns (bool) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x40);
        require(arg0 - (address(arg0)));
        var_a = arg1;
        return !(!bytes1(storage_map_d[var_a]));
    }
    
    /// @custom:selector    0xe79c4321
    /// @custom:signature   Unresolved_e79c4321(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3, uint256 arg4, uint256 arg5, uint256 arg6, uint256 arg7, uint256 arg8) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    /// @param              arg5 ["uint256", "bytes32", "int256"]
    /// @param              arg6 ["uint256", "bytes32", "int256"]
    /// @param              arg7 ["uint256", "bytes32", "int256"]
    /// @param              arg8 ["uint256", "bytes32", "int256"]
    function Unresolved_e79c4321(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3, uint256 arg4, uint256 arg5, uint256 arg6, uint256 arg7, uint256 arg8) public payable {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x0120);
        require(0xe0 > (0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length));
        require(arg7 > 0xffffffffffffffff);
        require(!(arg7 + 0x23) < msg.data.length);
        require(arg7 > 0xffffffffffffffff);
        require(((arg7 + (arg7 << 0x05)) + 0x24) > msg.data.length);
        require(arg8 > 0xffffffffffffffff);
        require(!(arg8 + 0x23) < msg.data.length);
        require(arg8 > 0xffffffffffffffff);
        require(((arg8 + (arg8)) + 0x24) > msg.data.length, CustomError_3ee5aeb5());
        require(store_f == 0x02, CustomError_3ee5aeb5());
        store_f = 0x02;
        require(!(bytes1(paused)), "DISABLED");
        require(!(!bytes1(paused)), "DISABLED");
        require(arg0 - (address(arg0)));
        require(msg.sender == (address(arg0)), "USER_AMOUNT");
        require(!(msg.sender == (address(arg0))), "USER_AMOUNT");
        require(!(arg5 < block.timestamp), "EXPIRY");
        require(block.timestamp > (block.timestamp + 0x0384), "EXPIRY");
        require(!(!arg5 > (block.timestamp + 0x0384)), "EXPIRY");
        require(arg6 == epoch, "NONCE");
        require(!(arg6 == epoch), "NONCE");
        require(!(arg3 == 0x03e8), "MINIMA");
        require(!(arg3 == 0x03e8), "MINIMA");
        require(arg7 == store_g, "MINIMA");
        require(!(arg7 == store_g), "MINIMA");
        require(arg0 - (address(arg0)));
        if (((var_o + 0x0120) > 0xffffffffffffffff) | ((var_o + 0x0120) < var_o)) {
            uint256 var_o = var_o + 0x0120;
            require(((var_o + 0x0120) > 0xffffffffffffffff) | ((var_o + 0x0120) < var_o));
            require(0xca167aa042d9698592db0131358ba9147a20e02c == address(this));
            require(!block.chainid == 0x01);
            var_o = var_o + 0xc0;
            require(((var_o + 0xc0) > 0xffffffffffffffff) | ((var_o + 0xc0) < var_o));
            require(arg8 > 0xffffffffffffffff);
            require(arg8 > 0xffffffffffffffff);
        }
        require(arg7 > 0x07ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff);
        require(!(!arg5 < block.timestamp), "EXPIRY");
        require(!arg1, "USER_AMOUNT");
        require(!(0x87d6b2527d9ca1f6f83408df057034c07f44b470b9ae1e39c57d0df4c3dd9e1b == address(0xfa6de2697d59e88ed7fc4dfe5a33dac43565ea41).codehash), "DISABLED");
    }
    
    /// @custom:selector    0x79ba5097
    /// @custom:signature   acceptOwnership() public payable
    function acceptOwnership() public payable {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        require(address(pendingOwner) - msg.sender, CustomError_118cdaa7());
        address var_b = msg.sender;
        pendingOwner = uint96(pendingOwner);
        owner = var_b | (uint96(owner));
        emit OwnershipTransferred(address(owner), msg.sender);
    }
    
    /// @custom:selector    0xcf35bdd0
    /// @custom:signature   assets(uint256 arg0) public view returns (address)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function assets(uint256 arg0) public view returns (address) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20);
        require(!arg0 < store_g);
        require(!arg0 < store_g);
        var_a = 0x05;
        return address(storage_map_h[var_a] >> 0);
    }
    
    /// @custom:selector    0x84b0196e
    /// @custom:signature   eip712Domain() public view
    function eip712Domain() public view {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        require(0x4f6e636861696e5265736375654261736b657400000000000000000000000013 == 0xff, CustomError_b3512b0c());
        require(!(bytes1(store_i)), CustomError_b3512b0c());
        require(bytes1(store_i) == ((store_i >> 0x01) < 0x20), CustomError_b3512b0c());
        require(!(bytes1(store_i)), CustomError_b3512b0c());
        require(0x01 == (bytes1(store_i)), CustomError_b3512b0c());
        require(0 < (store_i >> 0x01), CustomError_b3512b0c());
        require(((var_d + (uint248((((var_d + 0) + 0x20) - var_d) + 0x1f))) > 0xffffffffffffffff) | ((var_d + (uint248((((var_d + 0) + 0x20) - var_d) + 0x1f))) < var_d), CustomError_b3512b0c());
        uint248 var_d = var_d + (uint248((((var_d + 0) + 0x20) - var_d) + 0x1f));
        require(0x3100000000000000000000000000000000000000000000000000000000000001 == 0xff, CustomError_b3512b0c());
        require(!(bytes1(store_j)), CustomError_b3512b0c());
        require(bytes1(store_j) == ((store_j >> 0x01) < 0x20), CustomError_b3512b0c());
        require(!(bytes1(store_j)), CustomError_b3512b0c());
        require(0x01 == (bytes1(store_j)), CustomError_b3512b0c());
        require(0 < (store_j >> 0x01), CustomError_b3512b0c());
        require(((var_d + (uint248((((var_d + 0) + 0x20) - var_d) + 0x1f))) > 0xffffffffffffffff) | ((var_d + (uint248((((var_d + 0) + 0x20) - var_d) + 0x1f))) < var_d), CustomError_b3512b0c());
        var_d = var_d + (uint248((((var_d + 0) + 0x20) - var_d) + 0x1f));
        require(((var_d + 0x20) > 0xffffffffffffffff) | ((var_d + 0x20) < var_d), CustomError_b3512b0c());
        var_d = var_d + 0x20;
        require(0x01 > 0x1f, CustomError_b3512b0c());
        require(((var_d + 0x40) > 0xffffffffffffffff) | ((var_d + 0x40) < var_d), CustomError_b3512b0c());
        require(0x13 > 0x1f, CustomError_b3512b0c());
    }
    
    /// @custom:selector    0xf2fde38b
    /// @custom:signature   transferOwnership(address arg0) public payable returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function transferOwnership(address arg0) public payable returns (uint256) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20);
        require(arg0 - (address(arg0)));
        require(msg.sender - (address(owner)), CustomError_118cdaa7());
        pendingOwner = (address(arg0)) | (uint96(pendingOwner));
        emit OwnershipTransferStarted(address(owner), address(arg0));
        return ;
    }
}
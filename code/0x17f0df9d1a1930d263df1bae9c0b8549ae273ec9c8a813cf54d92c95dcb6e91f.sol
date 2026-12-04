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
    uint256 public constant unresolved_31f7d964 = 0;
    
    address store_b; // storage slot: 0x00
    bytes32 store_h; // storage slot: 0x00
    address public authorizedSigner; // storage slot: 0x01
    bytes32 store_c; // storage slot: 0x01
    uint8 store_f; // storage slot: 0x01
    bytes32 store_e; // storage slot: 0x03
    uint8 store_d; // storage slot: 0x03
    
    mapping(uint256 => uint8) storage_map_g; // storage slot: 0x02
    
    event AdminUpdated(address, address);
    event AuthorizedSignerUpdated(address, address);
    event NativeSwept(address, uint256);
    event PausedUpdated(bool);
    event TokenSwept(address, address, uint256);
    
    /// @custom:selector    0xd279b0ca
    /// @custom:signature   setAuthorizedSigner(address arg0) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function setAuthorizedSigner(address arg0) public payable {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x20);
        require(!(arg0 - arg0));
        require(msg.sender == store_b, "NOT_ADMIN");
        require(arg0, "ZERO_SIGNER");
        emit AuthorizedSignerUpdated(authorizedSigner, arg0);
        store_c = 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_c | arg0;
    }
    
    /// @custom:selector    0x9646f3ea
    /// @custom:signature   sweepNative(address arg0, uint256 arg1) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function sweepNative(address arg0, uint256 arg1) public payable {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x40);
        require(!(arg0 - arg0));
        require(msg.sender == store_b, "NOT_ADMIN");
        require(!store_d, "REENTRANT");
        store_e = 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00 & store_e | 0x01;
        require(arg0, "ZERO_TO");
        require(arg1, "ZERO_AMOUNT");
        payable(address(arg0)).transfer(arg1);
        if (!ret0.length) {
            require(success, "NATIVE_TRANSFER_FAILED");
            emit NativeSwept(arg0, arg1);
            store_e = 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00 & store_e;
        }
    }
    
    /// @custom:selector    0x64aff9ec
    /// @custom:signature   sweepToken(address arg0, address arg1, uint256 arg2) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    function sweepToken(address arg0, address arg1, uint256 arg2) public payable {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x60);
        require(!(arg0 - arg0));
        require(!(arg1 - arg1));
        require(msg.sender == store_b, "NOT_ADMIN");
        require(!store_d, "REENTRANT");
        store_e = 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00 & store_e | 0x01;
        require(arg0, "NATIVE_TOKEN");
        require(arg1, "ZERO_TO");
        require(arg2, "ZERO_AMOUNT");
        require(arg0.code.length, "TOKEN_NOT_CONTRACT");
        if (!(var_f + 0x80 > 0xffffffffffffffff | var_f + 0x80 < var_f)) {
            (bool success, bytes memory ret0) = address(arg0).Unresolved_a9059cbb(arg1); // call
            if (!ret0.length) {
                require(success, "TOKEN_TRANSFER_FAILED");
                if (var_m) {
                    require(0x60 + var_m - 0x60 >= 0x20);
                    require(!(0x44 - 0x44));
                    require(0x44, "TOKEN_TRANSFER_FALSE");
                }
                emit TokenSwept(arg0, arg1, arg2);
                store_e = 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00 & store_e;
            }
        }
    }
    
    /// @custom:selector    0x16c38b3c
    /// @custom:signature   Unresolved_16c38b3c(uint256 arg0) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_16c38b3c(uint256 arg0) public payable {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x20);
        require(!(arg0 - arg0));
        require(msg.sender == store_b, "NOT_ADMIN");
        store_c = 0xff0000000000000000000000000000000000000000 & arg0 << 0xa0 | 0xffffffffffffffffffffff00ffffffffffffffffffffffffffffffffffffffff & store_c;
        emit PausedUpdated(arg0);
    }
    
    /// @custom:selector    0x5703250b
    /// @custom:signature   Unresolved_5703250b(uint256 arg0, address arg1, uint256 arg2, uint256 arg3, uint256 arg4, uint256 arg5, uint256 arg6) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    /// @param              arg5 ["uint256", "bytes32", "int256"]
    /// @param              arg6 ["uint256", "bytes32", "int256"]
    function Unresolved_5703250b(uint256 arg0, address arg1, uint256 arg2, uint256 arg3, uint256 arg4, uint256 arg5, uint256 arg6) public payable {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0xe0);
        require(!(arg1 - arg1));
        require(arg2 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg2] <= 0xffffffffffffffff);
        require((msg.data[0x04 + arg2] << 0x05) + (0x04 + arg2) + 0x20 <= msg.data.length);
        require(arg3 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg3] <= 0xffffffffffffffff);
        require((msg.data[0x04 + arg3] << 0x05) + (0x04 + arg3) + 0x20 <= msg.data.length);
        require(arg6 <= 0xffffffffffffffff);
        require(arg6 + 0x23 < msg.data.length);
        require(msg.data[0x04 + arg6] <= 0xffffffffffffffff);
        require(arg6 + msg.data[0x04 + arg6] + 0x24 <= msg.data.length);
        require(!store_d, "REENTRANT");
        store_e = 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00 & store_e | 0x01;
        require(!store_f, "PAUSED");
        require(arg0, "ZERO_CLAIM_ID");
        require(arg1, "ZERO_BENEFICIARY");
        require(!(msg.sender - arg1), "SENDER_NOT_BENEFICIARY");
        require(block.timestamp <= arg5, "CLAIM_EXPIRED");
        require(!storage_map_g[arg0].field_0, "CLAIM_USED");
        require(!(msg.data[0x04 + arg2] - msg.data[0x04 + arg3]), "LENGTH_MISMATCH");
        require(msg.data[0x04 + arg2], "EMPTY_CLAIM");
        require(!(msg.value - arg4), "INVALID_NATIVE_FEE");
        if (0 < msg.data[0x04 + arg2]) {
            require(msg.data[0x04 + arg2 + 0x20] - address(msg.data[0x04 + arg2 + 0x20]));
        } else {
            if (!(var_g + (var_g + 0x20 - var_g + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) > 0xffffffffffffffff | var_g + (var_g + 0x20 - var_g + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < var_g)) {
                uint256 var_g = var_g + (var_g + 0x20 - var_g + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
                require(msg.data[0x04 + arg3] <= 0x07ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff);
            }
        }
    }
    
    /// @custom:selector    0x5c975abb
    /// @custom:signature   Unresolved_5c975abb() public view returns (bool)
    function Unresolved_5c975abb() public view returns (bool) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0);
        return store_f;
    }
    
    /// @custom:selector    0x704b6c02
    /// @custom:signature   Unresolved_704b6c02(address arg0) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_704b6c02(address arg0) public payable {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x20);
        require(!(arg0 - arg0));
        require(store_b == msg.sender, "NOT_ADMIN");
        require(arg0, "ZERO_ADMIN");
        emit AdminUpdated(store_b, arg0);
        store_h = 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_h | arg0;
    }
    
    /// @custom:selector    0xf698da25
    /// @custom:signature   Unresolved_f698da25() public view returns (uint256)
    function Unresolved_f698da25() public view returns (uint256) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0);
        if (!(var_g + 0xc0 > 0xffffffffffffffff | var_g + 0xc0 < var_g)) {
            uint256 var_g = var_g + 0xc0;
            var_j = keccak256(memory[var_g + 0x20:var_g + 0x20 + var_k]);
            return var_j;
        }
    }
    
    /// @custom:selector    0x65c6bbcb
    /// @custom:signature   usedClaims(bytes32 arg0) public view returns (bool)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function usedClaims(bytes32 arg0) public view returns (bool) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x20);
        var_c = storage_map_g[arg0].field_0;
        return var_c;
    }
}
// heimdall 0.9.2 decompile of 0xb391851b863fc1c90dae91696076896f81596f7d, runtime code at block 26,590,000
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
    bytes32 store_b;
    bytes32 store_a;
    
    event Event_accb1eec();
    error InsufficientBalance();
    
    /// @custom:selector    0xf088d547
    /// @custom:signature   buy(address arg0) public payable returns (uint64)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function buy(address arg0) public payable returns (uint64) {
        require(0xb391851b863fc1c90dae91696076896f81596f7d == address(this));
        require((msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc) < 0x20);
        require(arg0 - (address(arg0)));
        var_b = 0xef12baf30bcf0cc21812c5388aa868bb270b7e92a8e80dccf997b88c1aabb722;
        (bool success, bytes memory ret0) = address(0x0f5fcd35885bfe4c700042ce7cb39554).Unresolved_bd02d0f5(var_b); // staticcall
        require(!0);
        address var_b = address(arg0);
        (bool success, bytes memory ret0) = address(0x0f5fcd35885bfe4c700042ce7cb39554).Unresolved_db28465c(var_b); // staticcall
        require(!0);
        (bool success, bytes memory ret0) = address(arg0).decimals(); // staticcall
        require(0 > 0x4d);
        require(!(0 == 0x01) | !0);
        require((store_a >> 0xc0) < block.timestamp);
        require((store_a >> 0xc0) > ((store_a >> 0xc0) + 0x01e13380));
        store_a = (uint192(store_a)) | (uint64(((store_a >> 0xc0) + 0x01e13380) << 0xc0));
        var_b = address(this);
        (bool success, bytes memory ret0) = address(arg0).Unresolved_70a08231(var_b); // staticcall
        require(0 < 0, CustomError_f4d678b8());
        var_f = 0xf0e7f6998b362bd15cf819c7ebfcace8865feca0;
        var_a = 0x44;
        require(((var_h + 0x80) > 0xffffffffffffffff) | ((var_h + 0x80) < var_h));
        uint256 var_h = var_h + 0x80;
        (bool success, bytes memory ret0) = address(arg0).Unresolved_a9059cbb(var_f); // call
        require(!ret0.length);
        require(!var_i);
        require(!var_i, CustomError_5274afe7());
        require(!var_i, CustomError_5274afe7());
        require(var_i, CustomError_5274afe7());
        require(((0x60 + var_i) - 0x60) < 0x20, CustomError_5274afe7());
        require(var_a - var_a, CustomError_5274afe7());
        require(!var_a, CustomError_5274afe7());
        emit Event_accb1eec(address(arg0), 0, uint64((store_a >> 0xc0) + 0x01e13380));
        return uint64((store_a >> 0xc0) + 0x01e13380);
        require(!(address(arg0).code.length), CustomError_9996b315());
        require(ret0.length > 0xffffffffffffffff, CustomError_1425ea42());
        require(((var_h + (uint248((0x20 + (0x1f + ret0.length)) + 0x1f))) > 0xffffffffffffffff) | ((var_h + (uint248((0x20 + (0x1f + ret0.length)) + 0x1f))) < var_h), CustomError_1425ea42());
        var_h = var_h + (uint248((0x20 + (0x1f + ret0.length)) + 0x1f));
        require(!var_h.length, CustomError_1425ea42());
        require(!var_h.length, CustomError_9996b315());
        require(!(address(arg0).code.length), CustomError_9996b315());
        require(var_h.length, CustomError_5274afe7());
        require(var_h.length, CustomError_5274afe7());
        emit Event_accb1eec(address(arg0), 0, uint64((store_a >> 0xc0) + 0x01e13380));
        return uint64((store_a >> 0xc0) + 0x01e13380);
        if (0x20 > ret0.length) {
        }
        if (0x20 > ret0.length) {
        }
        require(0 == (address(arg0) == (address(store_a))), CustomError_c891add2());
        (bool success, bytes memory ret0) = address(0x0f5fcd35885bfe4c700042ce7cb39554).sequencerUptimeFeed(); // staticcall
        require(!0);
        (bool success, bytes memory ret0) = address(0).latestRoundData(); // staticcall
        require(!0, CustomError_032b3d00());
        require(!0, CustomError_032b3d00());
        require(0, CustomError_032b3d00());
        var_b = address(arg0);
        (bool success, bytes memory ret0) = address(0x0f5fcd35885bfe4c700042ce7cb39554).priceFeed(var_b); // staticcall
        require(((var_h + 0xc0) > 0xffffffffffffffff) | ((var_h + 0xc0) < var_h));
        var_h = var_h + 0xc0;
        uint256 var_a = 0;
        uint256 var_e = 0;
        require(var_a);
        uint256 var_p = address(var_e);
        (bool success, bytes memory ret0) = address(0x0f5fcd35885bfe4c700042ce7cb39554).priceFeed(var_p); // staticcall
        (bool success, bytes memory ret0) = address(arg0).decimals(); // staticcall
        if (0 > 0x4d) {
            if (!0x01) {
                require(0 > 0x4d, CustomError_227bc153());
                require(!0x01, CustomError_227bc153());
                require(!(!0 | (0x0de0b6b3a7640000 == 0)), CustomError_227bc153());
                require(0 == (0 < 0), CustomError_227bc153());
                require(!(0 > (0 - (0 < 0))), CustomError_227bc153());
                require(!0, CustomError_227bc153());
                require(0, CustomError_227bc153());
            }
            require(!(((0 | ((0 - (0 < 0)) - (0 > 0) * 0x01)) * 0x80) > (((0 | ((0 - (0 < 0)) - (0 > 0) * 0x01)) * 0x80) + 0x01)), CustomError_227bc153());
        }
        require(!0);
        require(!bytes1(var_i));
        require(bytes1(var_i) > 0x4d);
        var_c = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        require(address(var_c));
        require(!uint32(var_q));
        (bool success, bytes memory ret0) = address(var_c).latestRoundData(); // staticcall
        require(0 > 0, CustomError_3b36a5b9());
        require(0 > (0 + (uint32(var_q))), CustomError_3b36a5b9());
        require(block.timestamp > (0 + (uint32(var_q))), CustomError_3b36a5b9());
        require(0xa0 > ret0.length);
        require(((var_h + 0xa0) > 0xffffffffffffffff) | ((var_h + 0xa0) < var_h));
        var_h = var_h + 0xa0;
        require(((var_h + 0xa0) - var_h) < 0xa0);
        require(var_h.length - (uint80(var_h.length)));
        require(var_r - (uint80(var_r)));
        require(address(arg0));
        (bool success, bytes memory ret0) = address(arg0).decimals(); // staticcall
        if (0x20 > ret0.length) {
        }
        if (0x20 > ret0.length) {
        }
        if (0xc0 > ret0.length) {
        }
        (bool success, bytes memory ret0) = address(arg0).decimals(); // staticcall
        if (0x20 > ret0.length) {
        }
        if (0xc0 > ret0.length) {
        }
        require(0 > 0x0e10, CustomError_032b3d00());
        require(0, CustomError_032b3d00());
        require(!0, CustomError_032b3d00());
        if (0xa0 > ret0.length) {
        }
        if (0x20 > ret0.length) {
        }
        if (0x20 > ret0.length) {
        }
        var_b = address(arg0);
        (bool success, bytes memory ret0) = address(0x0f5fcd35885bfe4c700042ce7cb39554).assetCategory(var_b); // staticcall
        require(!0);
        (bool success, bytes memory ret0) = address(arg0).decimals(); // staticcall
        if (0x20 > ret0.length) {
        }
        require(0 == (address(arg0) == (address(store_a))), CustomError_c891add2());
        (bool success, bytes memory ret0) = address(0x0f5fcd35885bfe4c700042ce7cb39554).sequencerUptimeFeed(); // staticcall
        require(!0);
        (bool success, bytes memory ret0) = address(0).latestRoundData(); // staticcall
        require(!0, CustomError_032b3d00());
        require(!0, CustomError_032b3d00());
        require(0, CustomError_032b3d00());
        var_b = address(arg0);
        (bool success, bytes memory ret0) = address(0x0f5fcd35885bfe4c700042ce7cb39554).priceFeed(var_b); // staticcall
        require(((var_h + 0xc0) > 0xffffffffffffffff) | ((var_h + 0xc0) < var_h));
        var_a = 0;
        var_e = 0;
        require(var_a);
        var_p = address(var_e);
        (bool success, bytes memory ret0) = address(0x0f5fcd35885bfe4c700042ce7cb39554).priceFeed(var_p); // staticcall
        (bool success, bytes memory ret0) = address(arg0).decimals(); // staticcall
        if (0xc0 > ret0.length) {
        }
        (bool success, bytes memory ret0) = address(arg0).decimals(); // staticcall
        if (0x20 > ret0.length) {
        }
        if (0xc0 > ret0.length) {
        }
        require(0 > 0x0e10, CustomError_032b3d00());
        require(0, CustomError_032b3d00());
        require(!0, CustomError_032b3d00());
        if (0xa0 > ret0.length) {
        }
        if (0x20 > ret0.length) {
        }
        if (0x20 > ret0.length) {
        }
        if (0x20 > ret0.length) {
        }
    }
    
    /// @custom:selector    0x691a3f64
    /// @custom:signature   buyFrom(address arg0) public payable returns (uint64)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function buyFrom(address arg0) public payable returns (uint64) {
        require(0xb391851b863fc1c90dae91696076896f81596f7d == address(this));
        require((msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc) < 0x20);
        require(arg0 - (address(arg0)));
        require(bytes1(store_b) == 0x02, CustomError_e5713d2e());
        var_c = 0xef12baf30bcf0cc21812c5388aa868bb270b7e92a8e80dccf997b88c1aabb722;
        (bool success, bytes memory ret0) = address(0x0f5fcd35885bfe4c700042ce7cb39554).Unresolved_bd02d0f5(var_c); // staticcall
        require(!0);
        address var_c = address(arg0);
        (bool success, bytes memory ret0) = address(0x0f5fcd35885bfe4c700042ce7cb39554).Unresolved_db28465c(var_c); // staticcall
        require(!0);
        (bool success, bytes memory ret0) = address(arg0).decimals(); // staticcall
        require(0 > 0x4d);
        require(!(0 == 0x01) | !0);
        require((store_a >> 0xc0) < block.timestamp);
        require((store_a >> 0xc0) > ((store_a >> 0xc0) + 0x01e13380));
        store_a = (uint192(store_a)) | (uint64(((store_a >> 0xc0) + 0x01e13380) << 0xc0));
        address var_f = msg.sender;
        var_b = 0x64;
        require(((var_i + 0xa0) > 0xffffffffffffffff) | ((var_i + 0xa0) < var_i));
        uint256 var_i = var_i + 0xa0;
        (bool success, bytes memory ret0) = address(arg0).Unresolved_23b872dd(var_f); // call
        require(!ret0.length);
        require(!var_j);
        require(!var_j, CustomError_5274afe7());
        require(!var_j, CustomError_5274afe7());
        require(var_j, CustomError_5274afe7());
        require(((0x60 + var_j) - 0x60) < 0x20, CustomError_5274afe7());
        require(var_b - var_b, CustomError_5274afe7());
        require(!var_b, CustomError_5274afe7());
        emit Event_accb1eec(address(arg0), 0, uint64((store_a >> 0xc0) + 0x01e13380));
        return uint64((store_a >> 0xc0) + 0x01e13380);
        require(!(address(arg0).code.length), CustomError_9996b315());
        require(ret0.length > 0xffffffffffffffff, CustomError_1425ea42());
        require(((var_i + (uint248((0x20 + (0x1f + ret0.length)) + 0x1f))) > 0xffffffffffffffff) | ((var_i + (uint248((0x20 + (0x1f + ret0.length)) + 0x1f))) < var_i), CustomError_1425ea42());
        var_i = var_i + (uint248((0x20 + (0x1f + ret0.length)) + 0x1f));
        require(!var_i.length, CustomError_1425ea42());
        require(!var_i.length, CustomError_9996b315());
        require(!(address(arg0).code.length), CustomError_9996b315());
        require(var_i.length, CustomError_5274afe7());
        require(var_i.length, CustomError_5274afe7());
        emit Event_accb1eec(address(arg0), 0, uint64((store_a >> 0xc0) + 0x01e13380));
        return uint64((store_a >> 0xc0) + 0x01e13380);
        if (0x20 > ret0.length) {
        }
        require(0 == (address(arg0) == (address(store_a))), CustomError_c891add2());
        (bool success, bytes memory ret0) = address(0x0f5fcd35885bfe4c700042ce7cb39554).sequencerUptimeFeed(); // staticcall
        require(!0);
        (bool success, bytes memory ret0) = address(0).latestRoundData(); // staticcall
        require(!0, CustomError_032b3d00());
        require(!0, CustomError_032b3d00());
        require(0, CustomError_032b3d00());
        var_c = address(arg0);
        (bool success, bytes memory ret0) = address(0x0f5fcd35885bfe4c700042ce7cb39554).priceFeed(var_c); // staticcall
        require(((var_i + 0xc0) > 0xffffffffffffffff) | ((var_i + 0xc0) < var_i));
        var_i = var_i + 0xc0;
        uint256 var_b = 0;
        uint256 var_e = 0;
        require(var_b);
        uint256 var_r = address(var_e);
        (bool success, bytes memory ret0) = address(0x0f5fcd35885bfe4c700042ce7cb39554).priceFeed(var_r); // staticcall
        (bool success, bytes memory ret0) = address(arg0).decimals(); // staticcall
        if (0 > 0x4d) {
            if (!0x01) {
                require(0 > 0x4d, CustomError_227bc153());
                require(!0x01, CustomError_227bc153());
                require(!(!0 | (0x0de0b6b3a7640000 == 0)), CustomError_227bc153());
                require(0 == (0 < 0), CustomError_227bc153());
                require(!(0 > (0 - (0 < 0))), CustomError_227bc153());
                require(!0, CustomError_227bc153());
                require(0, CustomError_227bc153());
            }
            require(!(((0 | ((0 - (0 < 0)) - (0 > 0) * 0x01)) * 0x80) > (((0 | ((0 - (0 < 0)) - (0 > 0) * 0x01)) * 0x80) + 0x01)), CustomError_227bc153());
        }
        require(!0);
        require(!bytes1(var_j));
        require(bytes1(var_j) > 0x4d);
        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        require(address(var_a));
        require(!uint32(var_s));
        (bool success, bytes memory ret0) = address(var_a).latestRoundData(); // staticcall
        require(0 > 0, CustomError_3b36a5b9());
        require(0 > (0 + (uint32(var_s))), CustomError_3b36a5b9());
        require(block.timestamp > (0 + (uint32(var_s))), CustomError_3b36a5b9());
        require(0xa0 > ret0.length);
        require(((var_i + 0xa0) > 0xffffffffffffffff) | ((var_i + 0xa0) < var_i));
        var_i = var_i + 0xa0;
        require(((var_i + 0xa0) - var_i) < 0xa0);
        require(var_i.length - (uint80(var_i.length)));
        require(var_t - (uint80(var_t)));
        require(address(arg0));
        (bool success, bytes memory ret0) = address(arg0).decimals(); // staticcall
        if (0x20 > ret0.length) {
        }
        if (0x20 > ret0.length) {
        }
        if (0xc0 > ret0.length) {
        }
        (bool success, bytes memory ret0) = address(arg0).decimals(); // staticcall
        if (0x20 > ret0.length) {
        }
        if (0xc0 > ret0.length) {
        }
        require(0 > 0x0e10, CustomError_032b3d00());
        require(0, CustomError_032b3d00());
        require(!0, CustomError_032b3d00());
        if (0xa0 > ret0.length) {
        }
        if (0x20 > ret0.length) {
        }
        if (0x20 > ret0.length) {
        }
        var_c = address(arg0);
        (bool success, bytes memory ret0) = address(0x0f5fcd35885bfe4c700042ce7cb39554).assetCategory(var_c); // staticcall
        require(!0);
        (bool success, bytes memory ret0) = address(arg0).decimals(); // staticcall
        if (0x20 > ret0.length) {
        }
        require(0 == (address(arg0) == (address(store_a))), CustomError_c891add2());
        (bool success, bytes memory ret0) = address(0x0f5fcd35885bfe4c700042ce7cb39554).sequencerUptimeFeed(); // staticcall
        require(!0);
        (bool success, bytes memory ret0) = address(0).latestRoundData(); // staticcall
        require(!0, CustomError_032b3d00());
        require(!0, CustomError_032b3d00());
        require(0, CustomError_032b3d00());
        var_c = address(arg0);
        (bool success, bytes memory ret0) = address(0x0f5fcd35885bfe4c700042ce7cb39554).priceFeed(var_c); // staticcall
        require(((var_i + 0xc0) > 0xffffffffffffffff) | ((var_i + 0xc0) < var_i));
        var_b = 0;
        var_e = 0;
        require(var_b);
        var_r = address(var_e);
        (bool success, bytes memory ret0) = address(0x0f5fcd35885bfe4c700042ce7cb39554).priceFeed(var_r); // staticcall
        (bool success, bytes memory ret0) = address(arg0).decimals(); // staticcall
        if (0xc0 > ret0.length) {
        }
        (bool success, bytes memory ret0) = address(arg0).decimals(); // staticcall
        if (0x20 > ret0.length) {
        }
        if (0xc0 > ret0.length) {
        }
        require(0 > 0x0e10, CustomError_032b3d00());
        require(0, CustomError_032b3d00());
        require(!0, CustomError_032b3d00());
        if (0xa0 > ret0.length) {
        }
        if (0x20 > ret0.length) {
        }
        if (0x20 > ret0.length) {
        }
        if (0x20 > ret0.length) {
        }
    }
    
    /// @custom:selector    0xa9714e0c
    /// @custom:signature   Unresolved_a9714e0c(address arg0, uint64 arg1, uint64 arg2, uint256 arg3) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint64", "bytes8", "int64"]
    /// @param              arg2 ["uint64", "bytes8", "int64"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    function Unresolved_a9714e0c(address arg0, uint64 arg1, uint64 arg2, uint256 arg3) public payable {
        require(0xb391851b863fc1c90dae91696076896f81596f7d == address(this));
        require((msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc) < 0x80);
        require(arg0 - (address(arg0)));
        require(arg1 - (uint64(arg1)));
        require(arg2 - (uint64(arg2)));
        require(arg3 > 0xffffffffffffffff);
        require(!(arg3 + 0x23) < msg.data.length);
        require(arg3 > 0xffffffffffffffff);
        require(((arg3 + (arg3)) + 0x24) > msg.data.length, CustomError_ce610ef9());
        require(uint64(arg1) < (uint64(arg2)), CustomError_ce610ef9());
        require(uint64(arg1) > block.timestamp, CustomError_ce610ef9());
        var_c = 0x42cfb1d770ab564d12981722bc0b87960b916fdd6fa0c54a5335ba8302c46b60;
        (bool success, bytes memory ret0) = address(0x0f5fcd35885bfe4c700042ce7cb39554).Unresolved_21f8a721(var_c); // staticcall
        if (((var_g + 0x80) > 0xffffffffffffffff) | ((var_g + 0x80) < var_g)) {
            require(((var_g + 0x80) > 0xffffffffffffffff) | ((var_g + 0x80) < var_g), CustomError_ce610ef9());
        }
        require(!(uint64(arg1) < (uint64(arg2))), CustomError_ce610ef9());
    }
}
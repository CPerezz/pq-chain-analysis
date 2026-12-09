// heimdall 0.9.2 (decompile), runtime code of 0xde185d7902340086cc4c37322584e246dc5ee198, read at block 26,588,000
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
    uint256 public constant ROUTER = 336500490639696938740846407518776785746900349351;
    uint256 public constant ESCROW = 7603511680070612548403984744564925364490454148142076353236611500248079802192;
    
    mapping(bytes32 => bytes32) storage_map_c;
    mapping(bytes32 => bytes32) storage_map_a;
    bytes32 store_e;
    bytes32 store_f;
    bytes32 store_b;
    bytes32 store_d;
    
    event Approval(address, address, uint256);
    error ERC721InvalidOwner(address);
    event ApprovalForAll(address, address, bool);
    event Transfer(address, address, uint256);
    
    /// @custom:selector    0xec703b2c
    /// @custom:signature   proven(uint32 arg0) public view returns (address)
    /// @param              arg0 ["uint32", "bytes4", "int32"]
    function proven(uint32 arg0) public view returns (address) {
        require(arg0 == (uint32(arg0)));
        uint32 var_b = arg0;
        return address(storage_map_a[var_b] / 0x01);
    }
    
    /// @custom:selector    0x42842e0e
    /// @custom:signature   Unresolved_42842e0e(address arg0) public pure
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_42842e0e(address arg0) public pure {
        require(arg0 == (address(arg0)));
    }
    
    /// @custom:selector    0x06fdde03
    /// @custom:signature   name() public view returns (string memory)
    function name() public view returns (string memory) {
        if (store_b) {
            if (store_b - ((store_b / 0x02) < 0x20)) {
                uint256 var_c = var_c + (0x20 + (((0x1f + (store_b / 0x02)) / 0x20) * 0x20));
                if (store_b) {
                    if (store_b - ((store_b / 0x02) < 0x20)) {
                        if (!store_b / 0x02) {
                            if (0x1f < (store_b / 0x02)) {
                                uint256 var_a = 0;
                                if ((0x20 + var_c) + (store_b / 0x02) > (0x20 + (0x20 + var_c))) {
                                    return abi.encodePacked((var_c + 0x20) - var_c, var_c.length);
                                    return abi.encodePacked((var_c + 0x20) - var_c, var_c.length);
                                    return abi.encodePacked((var_c + 0x20) - var_c, var_c.length);
                                }
                            }
                        }
                    }
                }
            }
        }
    }
    
    /// @custom:selector    0xa22cb465
    /// @custom:signature   Unresolved_a22cb465(address arg0, uint256 arg1) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_a22cb465(address arg0, uint256 arg1) public payable {
        require(arg0 == (address(arg0)));
        require(arg1 == arg1);
        require(address(arg0) - 0, CustomError_5b08ba18());
        var_a = address(arg0);
        storage_map_c[var_a] = (arg1 * 0x01) | (uint248(storage_map_c[var_a]));
        emit ApprovalForAll(address(msg.sender), address(arg0), arg1);
    }
    
    /// @custom:selector    0xb5700e68
    /// @custom:signature   lightClient() public payable returns (address)
    function lightClient() public payable returns (address) {
        uint256 var_b = ((0x04 + var_c) + 0x20) - (0x04 + var_c);
        require(bytes1(store_d));
        require(bytes1(store_d) - ((store_d / 0x02) < 0x20));
        require(bytes1(store_d) == 0);
        require(bytes1(store_d) == 0x01);
        require(!0 < (store_d / 0x02));
        (bool success, bytes memory ret0) = address(0x3af134307d5ee90faa2ba9cdba14ba66414cf1a7).Unresolved_7eb78932(var_b); // staticcall
        uint256 var_c = var_c + (uint248(ret0.length + 0x1f));
        require(!((var_c + ret0.length) - var_c) < 0x20);
        require(var_g == (address(var_g)));
        return address(var_g);
    }
    
    /// @custom:selector    0xb88d4fde
    /// @custom:signature   Unresolved_b88d4fde(address arg0) public pure
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_b88d4fde(address arg0) public pure {
        require(arg0 == (address(arg0)));
    }
    
    /// @custom:selector    0x23b872dd
    /// @custom:signature   Unresolved_23b872dd(address arg0) public pure
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_23b872dd(address arg0) public pure {
        require(arg0 == (address(arg0)));
    }
    
    /// @custom:selector    0x5f6ef767
    /// @custom:signature   Unresolved_5f6ef767(uint256 arg0, uint256 arg1) public pure
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_5f6ef767(uint256 arg0, uint256 arg1) public pure {
        require(!arg0 > 0xffffffffffffffff);
        require(!((var_a + 0x40) > 0xffffffffffffffff) | ((var_a + 0x40) < var_a));
        uint256 var_a = var_a + 0x40;
        require(!(arg0 + 0) > 0xffffffffffffffff);
        require(!(arg0 + (arg0 + 0)) > 0xffffffffffffffff);
        require(!((var_a + (uint248(((arg0 + (arg0 + 0) * 0x20) + 0x20) + 0x1f))) > 0xffffffffffffffff) | ((var_a + (uint248(((arg0 + (arg0 + 0) * 0x20) + 0x20) + 0x1f))) < var_a));
        var_a = var_a + (uint248(((arg0 + (arg0 + 0) * 0x20) + 0x20) + 0x1f));
        require(!((0x04 + arg0) + (arg0 + 0) + 0x20) < (((0x04 + arg0) + (arg0 + 0) + 0x20) + (arg0 + (arg0 + 0) * 0x20)));
        require(!(arg0 + (arg0 + 0) + 0x20) > 0xffffffffffffffff);
        require(!((arg0 + (arg0 + 0) + 0x20) + (arg0 + (arg0 + 0) + 0x20)) > 0xffffffffffffffff);
        require(!((var_a + (uint248((((arg0 + (arg0 + 0) + 0x20) + (arg0 + (arg0 + 0) + 0x20) + 0x1f) + 0x20) + 0x1f))) > 0xffffffffffffffff) | ((var_a + (uint248((((arg0 + (arg0 + 0) + 0x20) + (arg0 + (arg0 + 0) + 0x20) + 0x1f) + 0x20) + 0x1f))) < var_a));
        var_a = var_a + (uint248((((arg0 + (arg0 + 0) + 0x20) + (arg0 + (arg0 + 0) + 0x20) + 0x1f) + 0x20) + 0x1f));
        require(!(arg0 + 0x20) > 0xffffffffffffffff);
    }
    
    /// @custom:selector    0x70a08231
    /// @custom:signature   balanceOf(address arg0) public view returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function balanceOf(address arg0) public view returns (uint256) {
        require(arg0 == (address(arg0)));
        require(address(arg0) - 0, CustomError_89c62b64());
        address var_a = address(arg0);
        return storage_map_c[var_a];
    }
    
    /// @custom:selector    0xc87b56dd
    /// @custom:signature   tokenURI(uint256 arg0) public view returns (bytes memory)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function tokenURI(uint256 arg0) public view returns (bytes memory) {
        require(arg0 == arg0);
        uint256 var_a = arg0;
        require(address(storage_map_c[var_a] / 0x01) - 0, CustomError_7e273289());
        require(bytes1(store_e), CustomError_7e273289());
        require(bytes1(store_e) - ((store_e / 0x02) < 0x20), CustomError_7e273289());
        uint256 var_d = var_d + (0x20 + (((0x1f + (store_e / 0x02)) / 0x20) * 0x20));
        require(bytes1(store_e), CustomError_7e273289());
        require(bytes1(store_e) - ((store_e / 0x02) < 0x20), CustomError_7e273289());
        require(!(store_e / 0x02), CustomError_7e273289());
        require(0x1f < (store_e / 0x02), CustomError_7e273289());
        var_a = 0x07;
        require((0x20 + var_d) + (store_e / 0x02) > (0x20 + (0x20 + var_d)), CustomError_7e273289());
        require(var_d.length > 0, CustomError_7e273289());
        require(arg0 < 0x184f03e93ff9f4daa797ed6e38ed64bf6a1f010000000000000000, CustomError_7e273289());
        require(0x184f03e93ff9f4daa797ed6e38ed64bf6a1f010000000000000000, CustomError_7e273289());
        require((arg0 / 0x184f03e93ff9f4daa797ed6e38ed64bf6a1f010000000000000000) < 0x04ee2d6d415b85acef8100000000, CustomError_7e273289());
        require(0x04ee2d6d415b85acef8100000000, CustomError_7e273289());
        require(((arg0 / 0x184f03e93ff9f4daa797ed6e38ed64bf6a1f010000000000000000) / 0x04ee2d6d415b85acef8100000000) < 0x2386f26fc10000, CustomError_7e273289());
        require(0x2386f26fc10000, CustomError_7e273289());
        require((((arg0 / 0x184f03e93ff9f4daa797ed6e38ed64bf6a1f010000000000000000) / 0x04ee2d6d415b85acef8100000000) / 0x2386f26fc10000) < 0x05f5e100, CustomError_7e273289());
        require(0x05f5e100, CustomError_7e273289());
        require(((((arg0 / 0x184f03e93ff9f4daa797ed6e38ed64bf6a1f010000000000000000) / 0x04ee2d6d415b85acef8100000000) / 0x2386f26fc10000) / 0x05f5e100) < 0x2710, CustomError_7e273289());
        require(0x2710, CustomError_7e273289());
        require((((((arg0 / 0x184f03e93ff9f4daa797ed6e38ed64bf6a1f010000000000000000) / 0x04ee2d6d415b85acef8100000000) / 0x2386f26fc10000) / 0x05f5e100) / 0x2710) < 0x64, CustomError_7e273289());
        require(0x64, CustomError_7e273289());
        require(((((((arg0 / 0x184f03e93ff9f4daa797ed6e38ed64bf6a1f010000000000000000) / 0x04ee2d6d415b85acef8100000000) / 0x2386f26fc10000) / 0x05f5e100) / 0x2710) / 0x64) < 0x0a, CustomError_7e273289());
        require(!(0x80 > 0xffffffffffffffff), CustomError_7e273289());
        var_d = var_d + 0xa0;
        require(!0x80, CustomError_7e273289());
        require(!0x01, CustomError_7e273289());
        var_d = ((0x20 + var_d) + var_d.length) + var_d.length;
        return abi.encodePacked((var_d + 0x20) - var_d, var_d.length);
        require(0x0a, CustomError_7e273289());
        require((arg0 / 0x0a) - 0, CustomError_7e273289());
        require(!0x01, CustomError_7e273289());
        var_d = ((0x20 + var_d) + var_d.length) + var_d.length;
        return abi.encodePacked((var_d + 0x20) - var_d, var_d.length);
        require(0x0a, CustomError_7e273289());
        var_d = ((0x20 + var_d) + var_d.length) + var_d.length;
        return abi.encodePacked((var_d + 0x20) - var_d, var_d.length);
        var_d = 0x20 + var_d;
        return abi.encodePacked((var_d + 0x20) - var_d, var_d.length);
    }
    
    /// @custom:selector    0x6bb3471a
    /// @custom:signature   clientId() public view returns (bytes memory)
    function clientId() public view returns (bytes memory) {
        if (store_d) {
            if (store_d - ((store_d / 0x02) < 0x20)) {
                uint256 var_c = var_c + (0x20 + (((0x1f + (store_d / 0x02)) / 0x20) * 0x20));
                if (store_d) {
                    if (store_d - ((store_d / 0x02) < 0x20)) {
                        if (!store_d / 0x02) {
                            if (0x1f < (store_d / 0x02)) {
                                var_a = 0x06;
                                if ((0x20 + var_c) + (store_d / 0x02) > (0x20 + (0x20 + var_c))) {
                                    return abi.encodePacked((var_c + 0x20) - var_c, var_c.length);
                                    return abi.encodePacked((var_c + 0x20) - var_c, var_c.length);
                                    return abi.encodePacked((var_c + 0x20) - var_c, var_c.length);
                                }
                            }
                        }
                    }
                }
            }
        }
    }
    
    /// @custom:selector    0x081812fc
    /// @custom:signature   getApproved(uint256 arg0) public view returns (address)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function getApproved(uint256 arg0) public view returns (address) {
        require(arg0 == arg0);
        uint256 var_a = arg0;
        require(address(storage_map_c[var_a] / 0x01) - 0, CustomError_7e273289());
        var_a = arg0;
        return address(storage_map_c[var_a] / 0x01);
    }
    
    /// @custom:selector    0xe985e9c5
    /// @custom:signature   Unresolved_e985e9c5(address arg0) public pure
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_e985e9c5(address arg0) public pure {
        require(arg0 == (address(arg0)));
    }
    
    /// @custom:selector    0x95d89b41
    /// @custom:signature   symbol() public view returns (string memory)
    function symbol() public view returns (string memory) {
        if (store_f) {
            if (store_f - ((store_f / 0x02) < 0x20)) {
                uint256 var_c = var_c + (0x20 + (((0x1f + (store_f / 0x02)) / 0x20) * 0x20));
                if (store_f) {
                    if (store_f - ((store_f / 0x02) < 0x20)) {
                        if (!store_f / 0x02) {
                            if (0x1f < (store_f / 0x02)) {
                                var_a = 0x01;
                                if ((0x20 + var_c) + (store_f / 0x02) > (0x20 + (0x20 + var_c))) {
                                    return abi.encodePacked((var_c + 0x20) - var_c, var_c.length);
                                    return abi.encodePacked((var_c + 0x20) - var_c, var_c.length);
                                    return abi.encodePacked((var_c + 0x20) - var_c, var_c.length);
                                }
                            }
                        }
                    }
                }
            }
        }
    }
    
    /// @custom:selector    0x04951891
    /// @custom:signature   claim(uint32 arg0) public payable
    /// @param              arg0 ["uint32", "bytes4", "int32"]
    function claim(uint32 arg0) public payable {
        require(arg0 == (uint32(arg0)));
        uint32 var_a = uint32(arg0);
        require(address(storage_map_c[var_a] / 0x01) - 0, CustomError_73c6ac6e());
        require(address(storage_map_c[var_a] / 0x01) - 0, CustomError_73c6ac6e());
        var_a = uint32(arg0);
        require(0 == 0, CustomError_73c6ac6e());
        require(!(!0 == 0), CustomError_73c6ac6e());
        require(address(storage_map_c[var_a] / 0x01) == 0, CustomError_73c6ac6e());
        var_a = 0;
        require(bytes1(storage_map_c[var_a] / 0x01), CustomError_73c6ac6e());
        require(bytes1(storage_map_c[var_a] / 0x01), CustomError_73c6ac6e());
        require(address(storage_map_c[var_a] / 0x01) == 0, CustomError_73c6ac6e());
        require(0, CustomError_73c6ac6e());
        require(!0, CustomError_73c6ac6e());
        var_a = uint32(arg0);
        require(address(storage_map_c[var_a] / 0x01) - 0, CustomError_73c6ac6e());
        require(!(!0 == 0), CustomError_73c6ac6e());
        require(!(!(address(storage_map_c[var_a] / 0x01)) == 0), CustomError_73c6ac6e());
        var_a = 0;
        require(!(!bytes1(storage_map_c[var_a] / 0x01)), CustomError_73c6ac6e());
        require(!0, CustomError_73c6ac6e());
        emit Approval(address(storage_map_c[var_a] / 0x01), 0, uint32(arg0));
        var_a = uint32(arg0);
        storage_map_c[var_a] = 0 | (uint96(storage_map_c[var_a]));
        var_a = address(storage_map_c[var_a] / 0x01);
        storage_map_c[var_a] = storage_map_c[var_a] - 0x01;
        require(address(storage_map_c[var_a] / 0x01) == 0, CustomError_73c6ac6e());
        var_a = address(storage_map_c[var_a] / 0x01);
        storage_map_c[var_a] = storage_map_c[var_a] + 0x01;
        var_a = uint32(arg0);
        storage_map_c[var_a] = (address(storage_map_c[var_a] / 0x01) * 0x01) | (uint96(storage_map_c[var_a]));
        emit Transfer(address(storage_map_c[var_a] / 0x01), address(storage_map_c[var_a] / 0x01), uint32(arg0));
        require(address(storage_map_c[var_a] / 0x01) == 0, CustomError_73c6ac6e());
        require(!(!(address(storage_map_c[var_a] / 0x01)) == 0), CustomError_a9fbf51f());
        require(address(storage_map_c[var_a] / 0x01) - 0, CustomError_177e802f());
        var_a = uint32(arg0);
        if (address(storage_map_c[var_a] / 0x01) == 0) {
        }
        if (address(storage_map_c[var_a] / 0x01) == 0) {
        }
    }
    
    /// @custom:selector    0x76b1905c
    /// @custom:signature   Unresolved_76b1905c(uint64 arg0, address arg1, uint256 arg2, uint256 arg3) public payable
    /// @param              arg0 ["uint64", "bytes8", "int64"]
    /// @param              arg1 ["address", "uint128", "bytes16", "int128"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    function Unresolved_76b1905c(uint64 arg0, address arg1, uint256 arg2, uint256 arg3) public payable {
        require(arg0 == (uint64(arg0)));
        require(!arg4 > 0xffffffffffffffff);
        uint256 var_b = ((0x04 + var_c) + 0x20) - (0x04 + var_c);
        require(bytes1(store_d));
        require(bytes1(store_d) - ((store_d / 0x02) < 0x20));
        require(bytes1(store_d) == 0);
        require(bytes1(store_d) == 0x01);
        require(!0 < (store_d / 0x02));
        (bool success, bytes memory ret0) = address(0x3af134307d5ee90faa2ba9cdba14ba66414cf1a7).Unresolved_7eb78932(var_b); // staticcall
        uint256 var_c = var_c + (uint248(ret0.length + 0x1f));
        require(!((var_c + ret0.length) - var_c) < 0x20);
        require(var_g == (address(var_g)));
        var_f = uint64(arg0);
        (bool success, bytes memory ret0) = address(var_g).Unresolved_23842fb8(var_f); // staticcall
        var_c = var_c + (uint248(ret0.length + 0x1f));
        require(!((var_c + ret0.length) - var_c) < 0x20);
        require(var_g == (var_g));
        require(arg1 == (address(arg1)));
        require(arg2 == arg2);
    }
    
    /// @custom:selector    0x095ea7b3
    /// @custom:signature   approve(address arg0, uint256 arg1) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function approve(address arg0, uint256 arg1) public payable {
        require(arg0 == (address(arg0)));
        require(arg1 == arg1);
        require(0x01, CustomError_a9fbf51f());
        require(!(!(address(msg.sender)) == 0), CustomError_a9fbf51f());
        uint256 var_a = arg1;
        require(address(storage_map_c[var_a] / 0x01) - 0, CustomError_a9fbf51f());
        require(!(!(address(msg.sender)) == 0), CustomError_a9fbf51f());
        require(!(!(address(storage_map_c[var_a] / 0x01)) == (address(msg.sender))), CustomError_a9fbf51f());
        var_a = address(msg.sender);
        require(!(!bytes1(storage_map_c[var_a] / 0x01)), CustomError_a9fbf51f());
        require(!0x01, CustomError_a9fbf51f());
        var_a = arg1;
        storage_map_c[var_a] = (address(arg0) * 0x01) | (uint96(storage_map_c[var_a]));
        emit Approval(address(storage_map_c[var_a] / 0x01), address(arg0), arg1);
        var_a = arg1;
        storage_map_c[var_a] = (address(arg0) * 0x01) | (uint96(storage_map_c[var_a]));
        require(!(!(address(storage_map_c[var_a] / 0x01)) == (address(msg.sender))), CustomError_a9fbf51f());
        var_a = arg1;
        storage_map_c[var_a] = (address(arg0) * 0x01) | (uint96(storage_map_c[var_a]));
        require(!0x01);
        var_a = arg1;
        storage_map_c[var_a] = (address(arg0) * 0x01) | (uint96(storage_map_c[var_a]));
    }
    
    /// @custom:selector    0x6352211e
    /// @custom:signature   ownerOf(uint256 arg0) public view returns (address)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function ownerOf(uint256 arg0) public view returns (address) {
        require(arg0 == arg0);
        uint256 var_a = arg0;
        require(address(storage_map_c[var_a] / 0x01) - 0, CustomError_7e273289());
        return address(storage_map_c[var_a] / 0x01);
    }
    
    /// @custom:selector    0x01ffc9a7
    /// @custom:signature   supportsInterface(bytes4 arg0) public pure returns (bool)
    /// @param              arg0 ["uint32", "bytes4", "int32"]
    function supportsInterface(bytes4 arg0) public pure returns (bool) {
        require(arg0 == (uint32(arg0)));
        require(uint32(arg0) == 0x80ac58cd00000000000000000000000000000000000000000000000000000000);
        require(uint32(arg0) == 0x80ac58cd00000000000000000000000000000000000000000000000000000000);
        return !(!(uint32(arg0)) == 0x80ac58cd00000000000000000000000000000000000000000000000000000000);
        return !(!(uint32(arg0)) == 0x01ffc9a700000000000000000000000000000000000000000000000000000000);
    }
}
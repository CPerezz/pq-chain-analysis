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
    address public unresolved_8da5cb5b; // storage slot: 0x00
    bytes32 store_t; // storage slot: 0x00
    string public unresolved_06fdde03; // storage slot: 0x01
    string public unresolved_95d89b41; // storage slot: 0x02
    bytes32 store_f; // storage slot: 0x07
    uint8 store_l; // storage slot: 0x07
    address public burnContract; // storage slot: 0x08
    bytes32 store_k; // storage slot: 0x08
    bytes32 store_m; // storage slot: 0x09
    bytes32 store_i; // storage slot: 0x0a
    uint256 public remainingBurn; // storage slot: 0x0b
    uint256 public burnPool; // storage slot: 0x0c
    uint256 public burnFraction; // storage slot: 0x0d
    uint256 public burnShare; // storage slot: 0x0e
    
    mapping(bytes32 => address) storage_map_g; // storage slot: 0x03
    mapping(address => bytes32) storage_map_s; // storage slot: 0x04
    mapping(uint256 => bytes32) storage_map_o; // storage slot: 0x05
    mapping(address => mapping(address => bytes32)) storage_map_p; // storage slot: 0x06
    mapping(uint256 => bytes32) storage_map_r; // storage slot: 0x0f
    mapping(uint8 => bytes32) storage_map_q; // storage slot: 0x10
    mapping(bytes32 => uint8) storage_map_h; // storage slot: 0x11
    
    event Event_17307eab();
    event Event_8be0079c();
    event Event_8c5be1e5();
    
    /// @custom:selector    0x08003f78
    /// @custom:signature   burnTokens() public
    function burnTokens() public {
        require(burnContract, "No burn contract specified");
        if (!(burnPool & burnShare > type(uint256).max / burnPool) && (burnPool >= burnPool * burnShare / 0x0de0b6b3a7640000 && remainingBurn >= burnPool)) {
            remainingBurn -= burnPool;
            burnPool = 0;
            (bool success, bytes memory ret0) = address(address(store_f / 0x0100)).Unresolved_a9059cbb{ value: 0 }(burnContract); // call
            if (success) {
                uint256 var_d = var_d + (ret0.length + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
                if (var_d + ret0.length - var_d >= 0x20) {
                    require(var_e == 0x01, "Transfer failed");
                    (bool success, bytes memory ret0) = address(burnContract).Unresolved_0d1118ce{ value: 0 }(address(store_f / 0x0100)); // call
                    revert();
                }
            }
            revert();
        }
    }
    
    /// @custom:selector    0x6ba4c138
    /// @custom:signature   claim(uint256[] arg0) public returns (bool)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function claim(uint256[] arg0) public returns (bool) {
        require(arg0 <= 0xffffffffffffffff);
        require(msg.data.length > 0x04 + arg0 + 0x1f);
        if (msg.data[0x04 + arg0] <= 0xffffffffffffffff && !(var_a + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x20 + (msg.data[0x04 + arg0] << 0x05) + 0x1f) < var_a | var_a + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x20 + (msg.data[0x04 + arg0] << 0x05) + 0x1f) > 0xffffffffffffffff)) {
            require(var_c > 0, "Passed no NFT-IDs");
            if (0 >= var_c) {
                require(0 > 0, "Claimed no payout sum");
                (bool success, bytes memory ret0) = address(address(store_f / 0x0100)).Unresolved_a9059cbb{ value: 0 }(msg.sender); // call
                require(success);
                uint256 var_a = var_a + (ret0.length + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
                require(var_a + ret0.length - var_a >= 0x20);
                require(var_c == 0x01, "Transfer failed");
                return true;
            } else {
                if (0 < var_c) {
                    require(storage_map_g[var_k].field_0, "ERC721: owner query for nonexistent token");
                    require(storage_map_g[var_k].field_0.field_0 == msg.sender, "You don't own the NFT");
                    require(storage_map_h[var_k].field_0, "NFT is not active");
                    require(uint32(storage_map_h[var_k] / 0x01000000000000000000) < uint32(storage_map_h[var_k] / 0x010000000000), "NFT is completely claimed");
                }
            }
        }
    }
    
    /// @custom:selector    0x21df6d4a
    /// @custom:signature   remainingPayout() public view returns (uint256)
    function remainingPayout() public view returns (uint256) {
        return store_i;
    }
    
    /// @custom:selector    0x37beafe0
    /// @custom:signature   setBurnContract(address arg0) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function setBurnContract(address arg0) public {
        require(true);
        require(msg.sender == unresolved_8da5cb5b, "Ownable: caller is not the owner");
        store_k = arg0 | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_k;
    }
    
    /// @custom:selector    0x384995cd
    /// @custom:signature   setBurnFraction(uint256 arg0) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function setBurnFraction(uint256 arg0) public {
        require(msg.sender == unresolved_8da5cb5b, "Ownable: caller is not the owner");
        require(arg0 <= 0x0de0b6b3a7640000, "Burn fraction must not be greater than 1e18");
        burnFraction = arg0;
    }
    
    /// @custom:selector    0x96cf4feb
    /// @custom:signature   setBurnShare(uint256 arg0) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function setBurnShare(uint256 arg0) public {
        require(msg.sender == unresolved_8da5cb5b, "Ownable: caller is not the owner");
        require(arg0 <= 0x0de0b6b3a7640000, "Burn share must not be greater than 1e18");
        burnShare = arg0;
    }
    
    /// @custom:selector    0x10c6c1c2
    /// @custom:signature   stakingNFTs(uint256 arg0) public view returns (bool)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function stakingNFTs(uint256 arg0) public view returns (bool) {
        return abi.encodePacked(storage_map_h[arg0].field_0, uint32(storage_map_h[arg0] / 0x0100), uint32(storage_map_h[arg0] / 0x010000000000), uint32(storage_map_h[arg0] / 0x01000000000000000000), storage_map_h[arg0].field_1, storage_map_h[arg0].field_2, storage_map_h[arg0].field_3.field_0.field_0);
    }
    
    /// @custom:selector    0x29c68dc1
    /// @custom:signature   toggleActive() public returns (bool)
    function toggleActive() public returns (bool) {
        require(msg.sender == unresolved_8da5cb5b, "Ownable: caller is not the owner");
        store_f = !store_l | store_f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00;
        return uint8(!store_l);
    }
    
    /// @custom:selector    0x0d0e96da
    /// @custom:signature   totalNFTs() public view returns (uint256)
    function totalNFTs() public view returns (uint256) {
        return store_m;
    }
    
    /// @custom:selector    0x01ffc9a7
    /// @custom:signature   Unresolved_01ffc9a7(uint32 arg0) public pure returns (bool)
    /// @param              arg0 ["uint32", "bytes4", "int32"]
    function Unresolved_01ffc9a7(uint32 arg0) public pure returns (bool) {
        require(arg0 == (arg0 & 0xffffffff00000000000000000000000000000000000000000000000000000000));
        if (0x80ac58cd00000000000000000000000000000000000000000000000000000000 == (arg0 & 0xffffffff00000000000000000000000000000000000000000000000000000000)) {
            return 0x80ac58cd00000000000000000000000000000000000000000000000000000000 == (arg0 & 0xffffffff00000000000000000000000000000000000000000000000000000000);
        } else {
            return (arg0 & 0xffffffff00000000000000000000000000000000000000000000000000000000) == 0x01ffc9a700000000000000000000000000000000000000000000000000000000;
        }
    }
    
    /// @custom:selector    0x081812fc
    /// @custom:signature   Unresolved_081812fc(uint256 arg0) public view returns (address)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_081812fc(uint256 arg0) public view returns (address) {
        require(storage_map_g[arg0].field_0, "ERC721: approved query for nonexistent token");
        return storage_map_o[arg0].field_0.field_0;
    }
    
    /// @custom:selector    0x095ea7b3
    /// @custom:signature   Unresolved_095ea7b3(address arg0, uint256 arg1) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_095ea7b3(address arg0, uint256 arg1) public {
        require(true);
        require(storage_map_g[arg1].field_0, "ERC721: owner query for nonexistent token");
        require(arg0 - storage_map_g[arg1].field_0.field_0, "ERC721: approval to current owner");
        require(storage_map_g[arg1].field_0.field_0 != msg.sender, "ERC721: approve caller is not owner nor approved for all");
        require(storage_map_p[storage_map_g[arg1].field_0.field_0][msg.sender].field_0, "ERC721: approve caller is not owner nor approved for all");
        storage_map_o[arg1] = arg0 | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & storage_map_o[arg1];
        require(storage_map_g[arg1].field_0, "ERC721: owner query for nonexistent token");
        emit Event_8c5be1e5(storage_map_g[arg1].field_0.field_0, arg0, arg1);
    }
    
    /// @custom:selector    0x150b7a02
    /// @custom:signature   Unresolved_150b7a02(address arg0) public pure
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_150b7a02(address arg0) public pure {
        require(true);
    }
    
    /// @custom:selector    0x23b872dd
    /// @custom:signature   Unresolved_23b872dd(address arg0) public pure
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_23b872dd(address arg0) public pure {
        require(true);
    }
    
    /// @custom:selector    0x2518b8b3
    /// @custom:signature   Unresolved_2518b8b3(bool arg0, uint256 arg1, uint256 arg2) public
    /// @param              arg0 ["bool", "uint8", "bytes1", "int8"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    function Unresolved_2518b8b3(bool arg0, uint256 arg1, uint256 arg2) public {
        require(arg0 == uint8(arg0));
        require(arg2 <= 0xffffffffffffffff);
        if (msg.data[0x04 + arg2] <= 0xffffffffffffffff && !(var_a + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x20 + (msg.data[0x04 + arg2] << 0x05) + 0x1f) < var_a | var_a + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x20 + (msg.data[0x04 + arg2] << 0x05) + 0x1f) > 0xffffffffffffffff)) {
            if (0x04 + arg2 + 0x20 >= 0x20 + (0x04 + arg2 + (msg.data[0x04 + arg2] << 0x05))) {
                require(0x01 == store_l, "Staking contract is not active");
                require(storage_map_q[uint8(arg0)].field_0, "Cannot stake for given years");
                require(arg1 > 0, "Amount needs to be greater than 0");
                (bool success, bytes memory ret0) = address(address(store_f / 0x0100)).Unresolved_dd62ed3e(msg.sender); // staticcall
                require(success);
                uint256 var_a = var_a + (ret0.length + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
                require(var_a + ret0.length - var_a >= 0x20);
                require(var_h >= arg1, "Set token allowance first");
                if (!var_h) {
                    (bool success, bytes memory ret0) = address(address(store_f / 0x0100)).Unresolved_23b872dd{ value: 0 }(msg.sender); // call
                    revert();
                } else {
                    if (var_h <= 0xffffffffffffffff) {
                        uint256 var_a = var_a + (0x20 + 0x20 * var_h);
                        uint256 var_l = msg.data[msg.data.length:msg.data.length + var_h * 0x20];
                        if (0 - var_h) {
                            if (!var_h && 0 <= 0xffffffffffffffff) {
                                var_p = msg.data[msg.data.length:msg.data.length];
                            }
                        } else {
                            uint256 var_a = 0x40 + var_a;
                            if (0 >= var_h) {
                                if (0 >= var_h) {
                                    (bool success, bytes memory ret0) = address(address(store_f / 0x0100)).Unresolved_23b872dd{ value: 0 }(msg.sender); // call
                                    if (success) {
                                        uint256 var_a = var_a + (ret0.length + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
                                        if (var_a + ret0.length - var_a >= 0x20) {
                                            require(var_h, "Transfer failed");
                                        }
                                    }
                                    revert();
                                } else {
                                    if (0 < var_h) {
                                        if (0x41 - var_ab) {
                                            if (0x1b <= ~(var_ac >> 0xff) && 0x1b != uint8(0x1b + (var_ac >> 0xff))) {
                                                uint256 var_a = var_a + 0x20;
                                                require(memory[0x20]);
                                            }
                                        } else {
                                            if (var_ac <= 0x7fffffffffffffffffffffffffffffff5d576e7357a4501ddfe92f46681b20a0) {
                                                uint256 var_a = var_a + 0x20;
                                                require(memory[0x20]);
                                            } else {
                                                if (0x03 <= 0x04) {
                                                    if (0x03 <= 0x04) {
                                                        if (0x03 <= 0x04) {
                                                            require(0x03 > 0x04, "ECDSA: invalid signature 's' value");
                                                            revert("ECDSA: invalid signature length");
                                                        }
                                                        revert("ECDSA: invalid signature");
                                                    }
                                                    require(storage_map_r[0].field_2.field_0 == 0, "Signature is invalid");
                                                    require(storage_map_r[0].field_0, "Staking partner is not active");
                                                    if (0 < 0 && 0 < var_h) {
                                                        require(address(var_l), "Cannot use partner multiple times");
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
            } else {
                require(msg.data[0x04 + arg2 + 0x20] <= 0xffffffffffffffff);
            }
        }
    }
    
    /// @custom:selector    0x3dddb6eb
    /// @custom:signature   Unresolved_3dddb6eb(bool arg0) public view returns (bool)
    /// @param              arg0 ["bool", "uint8", "bytes1", "int8"]
    function Unresolved_3dddb6eb(bool arg0) public view returns (bool) {
        require(arg0 == uint8(arg0));
        return abi.encodePacked(storage_map_q[arg0].field_0, storage_map_q[arg0].field_1, storage_map_q[arg0].field_2);
    }
    
    /// @custom:selector    0x42842e0e
    /// @custom:signature   Unresolved_42842e0e(address arg0) public pure
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_42842e0e(address arg0) public pure {
        require(true);
    }
    
    /// @custom:selector    0x520dc51a
    /// @custom:signature   Unresolved_520dc51a(address arg0) public view
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_520dc51a(address arg0) public view {
        require(true);
    }
    
    /// @custom:selector    0x6352211e
    /// @custom:signature   Unresolved_6352211e(uint256 arg0) public view returns (address)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_6352211e(uint256 arg0) public view returns (address) {
        require(storage_map_g[arg0].field_0, "ERC721: owner query for nonexistent token");
        return storage_map_g[arg0].field_0.field_0;
    }
    
    /// @custom:selector    0x70a08231
    /// @custom:signature   Unresolved_70a08231(address arg0) public view returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_70a08231(address arg0) public view returns (uint256) {
        require(true);
        require(arg0, "ERC721: balance query for the zero address");
        return storage_map_s[arg0];
    }
    
    /// @custom:selector    0x70dcab6b
    /// @custom:signature   Unresolved_70dcab6b(bool arg0, uint256 arg1, uint256 arg2, uint256 arg3) public
    /// @param              arg0 ["bool", "uint8", "bytes1", "int8"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    function Unresolved_70dcab6b(bool arg0, uint256 arg1, uint256 arg2, uint256 arg3) public {
        require(arg0 == uint8(arg0));
        require(msg.sender == unresolved_8da5cb5b, "Ownable: caller is not the owner");
        require(uint8(arg0) > 0, "Can not set a configuration with 0 years");
        storage_map_q[uint8(arg0)] = var_g | 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00 & storage_map_q[uint8(arg0)];
        storage_map_q[uint8(arg0)].field_1 = var_h;
        storage_map_q[uint8(arg0)].field_2 = var_i;
    }
    
    /// @custom:selector    0x715018a6
    /// @custom:signature   Unresolved_715018a6() public
    function Unresolved_715018a6() public {
        require(msg.sender == unresolved_8da5cb5b, "Ownable: caller is not the owner");
        store_t = store_t & 0xffffffffffffffffffffffff0000000000000000000000000000000000000000;
        emit Event_8be0079c(unresolved_8da5cb5b, 0);
    }
    
    /// @custom:selector    0xa22cb465
    /// @custom:signature   Unresolved_a22cb465(address arg0, uint256 arg1) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_a22cb465(address arg0, uint256 arg1) public {
        require(true);
        require(msg.sender - arg0, "ERC721: approve to caller");
        storage_map_p[msg.sender][arg0] = arg1 | 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00 & storage_map_p[msg.sender][arg0];
        emit Event_17307eab(msg.sender, arg0, arg1);
    }
    
    /// @custom:selector    0xb88d4fde
    /// @custom:signature   Unresolved_b88d4fde(address arg0) public pure
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_b88d4fde(address arg0) public pure {
        require(true);
    }
    
    /// @custom:selector    0xc87b56dd
    /// @custom:signature   Unresolved_c87b56dd(uint256 arg0) public view
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_c87b56dd(uint256 arg0) public view {
        require(storage_map_g[arg0].field_0, "ERC721Metadata: URI query for nonexistent token");
    }
    
    /// @custom:selector    0xe0fdb1c0
    /// @custom:signature   Unresolved_e0fdb1c0(address arg0, uint256 arg1, uint256 arg2, uint256 arg3) public pure
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    function Unresolved_e0fdb1c0(address arg0, uint256 arg1, uint256 arg2, uint256 arg3) public pure {
        if (!msg.value) {
            require(arg2 <= 0xffffffffffffffff);
            if (msg.data[0x04 + arg2] <= 0xffffffffffffffff && !(var_a + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & msg.data[0x04 + arg2] + 0x1f) + 0x1f) < var_a | var_a + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & msg.data[0x04 + arg2] + 0x1f) + 0x1f) > 0xffffffffffffffff)) {
                require(arg3 <= 0xffffffffffffffff);
            }
        }
        revert();
    }
    
    /// @custom:selector    0xe985e9c5
    /// @custom:signature   Unresolved_e985e9c5(address arg0) public pure
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_e985e9c5(address arg0) public pure {
        require(true);
    }
    
    /// @custom:selector    0xf2fde38b
    /// @custom:signature   Unresolved_f2fde38b(address arg0) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_f2fde38b(address arg0) public {
        require(true);
        require(msg.sender == unresolved_8da5cb5b, "Ownable: caller is not the owner");
        require(arg0, "Ownable: new owner is the zero address");
        store_t = arg0 | store_t & 0xffffffffffffffffffffffff0000000000000000000000000000000000000000;
        emit Event_8be0079c(unresolved_8da5cb5b, arg0);
    }
    
    /// @custom:selector    0xfc0c546a
    /// @custom:signature   Unresolved_fc0c546a() public view returns (address)
    function Unresolved_fc0c546a() public view returns (address) {
        return address(store_f / 0x0100);
    }
}
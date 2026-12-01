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
    uint256 public constant unresolved_0f2cdd6c = 2;
    uint256 public constant unresolved_32cb6b0c = 1501;
    
    bytes store_g; // storage slot: 0x00
    bytes32 store_m; // storage slot: 0x01
    string public unresolved_06fdde03; // storage slot: 0x02
    string public unresolved_95d89b41; // storage slot: 0x03
    address public unresolved_8da5cb5b; // storage slot: 0x08
    bytes32 store_n; // storage slot: 0x08
    uint256 store_e; // storage slot: 0x09
    bytes store_b; // storage slot: 0x0a
    bytes32 store_i; // storage slot: 0x0b
    uint8 store_c; // storage slot: 0x0b
    
    mapping(uint256 => bytes) storage_map_h; // storage slot: 0x04
    mapping(address => bytes32) storage_map_f; // storage slot: 0x05
    mapping(uint256 => bytes32) storage_map_k; // storage slot: 0x06
    mapping(address => mapping(address => bytes32)) storage_map_l; // storage slot: 0x07
    mapping(address => bytes32) storage_map_a; // storage slot: 0x0c
    
    error CustomError_00000000();
    event Event_17307eab();
    event Event_8be0079c();
    event Event_8c5be1e5();
    event Transfer(address, address, uint256);
    
    /// @custom:selector    0x5b045d27
    /// @custom:signature   _allowed(address arg0) public view returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function _allowed(address arg0) public view returns (uint256) {
        require(true);
        return storage_map_a[arg0];
    }
    
    /// @custom:selector    0xd547cfb7
    /// @custom:signature   baseTokenURI() public view returns (string memory)
    function baseTokenURI() public view returns (string memory) {
        if ((store_b & 0x01) != (store_b >> 0x01 < 0x20) && (store_b & 0x01) != (store_b >> 0x01 < 0x20)) {
            return abi.encodePacked(0x20, var_f);
        }
    }
    
    /// @custom:selector    0x564566a8
    /// @custom:signature   isSaleActive() public view returns (bool)
    function isSaleActive() public view returns (bool) {
        return store_c;
    }
    
    /// @custom:selector    0x60b02f70
    /// @custom:signature   reserveMint(uint256 arg0, address arg1) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    function reserveMint(uint256 arg0, address arg1) public payable {
        require(true);
        require(msg.sender == unresolved_8da5cb5b, "Ownable: caller is not the owner");
        require(arg0 < store_e, "Mint exceeds reserve supply");
        if (store_e >= arg0) {
            store_e -= arg0;
            require(arg1, CustomError_2e076300());
            require(arg0, CustomError_b562e8dd());
            storage_map_f[arg1] = 0x010000000000000000 * uint64(arg0 + uint64((uint64(arg0 + storage_map_f[arg1].field_0) | storage_map_f[arg1] & 0xffffffffffffffffffffffffffffffffffffffffffffffff0000000000000000) / 0x010000000000000000)) | (uint64(arg0 + storage_map_f[arg1].field_0) | storage_map_f[arg1] & 0xffffffffffffffffffffffffffffffff00000000000000000000000000000000);
            storage_map_h[store_g] = uint64(block.timestamp) * 0x010000000000000000000000000000000000000000 | (arg1 | 0xffffffff00000000000000000000000000000000000000000000000000000000 & storage_map_h[store_g]);
            if (!0x01) {
                emit Transfer(0, arg1, store_g);
                store_g += 0x01;
            } else {
                emit Transfer(0, arg1, store_g);
                require(arg1.code.length);
                (bool success, bytes memory ret0) = address(arg1).Unresolved_150b7a02{ value: 0 }(msg.sender); // call
                if (!success) {
                    if (!success) {
                        if (!ret0.length) {
                            require(var_m, CustomError_d1a57ed6());
                        } else {
                            require(var_k, CustomError_d1a57ed6());
                        }
                    }
                } else {
                    uint256 var_a = var_a + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & ret0.length + 0x1f);
                    require(var_a + ret0.length - var_a >= 0x20);
                    require(var_k == (var_k & 0xffffffff00000000000000000000000000000000000000000000000000000000));
                    require(0x150b7a0200000000000000000000000000000000000000000000000000000000 == (0xffffffff00000000000000000000000000000000000000000000000000000000 & var_k), CustomError_d1a57ed6());
                    store_g += 0x01;
                    if (!ret0.length) {
                        require(var_m, CustomError_d1a57ed6());
                    } else {
                        require(var_k, CustomError_d1a57ed6());
                    }
                }
            }
        }
    }
    
    /// @custom:selector    0x7d8966e4
    /// @custom:signature   toggleSale() public payable
    function toggleSale() public payable {
        require(msg.sender == unresolved_8da5cb5b, "Ownable: caller is not the owner");
        store_i = !store_c | store_i & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00;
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
        if (arg0 >= store_g) {
            require(arg0 < store_g, CustomError_cf4700e4());
        } else {
            require(!uint8(storage_map_h[arg0] / 0x0100000000000000000000000000000000000000000000000000000000), CustomError_cf4700e4());
        }
        return storage_map_k[arg0].field_0.field_0;
    }
    
    /// @custom:selector    0x095ea7b3
    /// @custom:signature   Unresolved_095ea7b3(address arg0, uint256 arg1) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_095ea7b3(address arg0, uint256 arg1) public payable {
        require(true);
        require(arg1 < store_g, CustomError_df2d9b42());
        require(!uint8(storage_map_h[arg1] / 0x0100000000000000000000000000000000000000000000000000000000), CustomError_df2d9b42());
        if (address(var_k)) {
            require(arg0 != address(var_k), CustomError_943f7b8c());
            if (address(var_k) == msg.sender) {
                require(address(var_k) == msg.sender, CustomError_cfb3b942());
            } else {
                require(storage_map_l[address(var_k)][msg.sender].field_0, CustomError_cfb3b942());
            }
            storage_map_k[arg1] = arg0 | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & storage_map_k[arg1];
            emit Event_8c5be1e5(address(var_k), arg0, arg1);
        }
    }
    
    /// @custom:selector    0x18160ddd
    /// @custom:signature   Unresolved_18160ddd() public view returns (uint256)
    function Unresolved_18160ddd() public view returns (uint256) {
        return store_g - store_m;
    }
    
    /// @custom:selector    0x23b872dd
    /// @custom:signature   Unresolved_23b872dd(address arg0) public pure
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_23b872dd(address arg0) public pure {
        require(true);
    }
    
    /// @custom:selector    0x42842e0e
    /// @custom:signature   Unresolved_42842e0e(address arg0) public pure
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_42842e0e(address arg0) public pure {
        require(true);
    }
    
    /// @custom:selector    0x55f804b3
    /// @custom:signature   Unresolved_55f804b3(uint256 arg0) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_55f804b3(uint256 arg0) public payable {
        require(arg0 <= 0xffffffffffffffff);
        require(msg.data.length > 0x04 + arg0 + 0x1f);
        if (msg.data[0x04 + arg0] <= 0xffffffffffffffff && !(var_a + (0x3f + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & msg.data[0x04 + arg0] + 0x1f) & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < var_a | var_a + (0x3f + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & msg.data[0x04 + arg0] + 0x1f) & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) > 0xffffffffffffffff)) {
            require(msg.sender == unresolved_8da5cb5b, "Ownable: caller is not the owner");
            if ((store_b & 0x01) != (store_b >> 0x01 < 0x20)) {
                store_b = 0x01 + (var_f + var_f);
            }
        }
    }
    
    /// @custom:selector    0x6352211e
    /// @custom:signature   Unresolved_6352211e(uint256 arg0) public view returns (address)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_6352211e(uint256 arg0) public view returns (address) {
        require(arg0 < store_g, CustomError_df2d9b42());
        require(!uint8(storage_map_h[arg0] / 0x0100000000000000000000000000000000000000000000000000000000), CustomError_df2d9b42());
        if (!address(var_k)) {
            var_j = storage_map_h[type(uint256).max + arg0].field_0;
            return var_j;
        } else {
            return address(var_k);
        }
    }
    
    /// @custom:selector    0x70a08231
    /// @custom:signature   Unresolved_70a08231(address arg0) public view returns (uint64)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_70a08231(address arg0) public view returns (uint64) {
        require(true);
        require(arg0, CustomError_8f4eb604());
        return storage_map_f[arg0].field_0;
    }
    
    /// @custom:selector    0x715018a6
    /// @custom:signature   Unresolved_715018a6() public payable
    function Unresolved_715018a6() public payable {
        require(msg.sender == unresolved_8da5cb5b, "Ownable: caller is not the owner");
        store_n = store_n & 0xffffffffffffffffffffffff0000000000000000000000000000000000000000;
        emit Event_8be0079c(unresolved_8da5cb5b, 0);
    }
    
    /// @custom:selector    0x8395dab9
    /// @custom:signature   Unresolved_8395dab9(uint256 arg0, uint256 arg1, uint256 arg2, bool arg3) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["bool", "uint8", "bytes1", "int8"]
    function Unresolved_8395dab9(uint256 arg0, uint256 arg1, uint256 arg2, bool arg3) public payable {
        require(msg.data.length - 0x04 + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 >= 0x60);
        if (!(var_a + 0x60 > 0xffffffffffffffff | var_a + 0x60 < var_a)) {
            uint256 var_a = var_a + 0x60;
            require(arg3 == uint8(arg3));
            require(store_c, "Sale not active");
            uint256 var_a = 0x20 + var_a;
            require(memory[0x20]);
            require(address(var_q), "ECDSA: invalid signature");
            require(address(var_q) == 0x96113cec2defde1b6d8e7050cbe4d9b17e620caf, "Invalid coupon");
            require(storage_map_a[msg.sender] > ~arg0, "Exceeds Mint Limit");
        }
    }
    
    /// @custom:selector    0xa22cb465
    /// @custom:signature   Unresolved_a22cb465(address arg0, uint256 arg1) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_a22cb465(address arg0, uint256 arg1) public payable {
        require(true);
        require(msg.sender != arg0, CustomError_b06307db());
        storage_map_l[msg.sender][arg0] = arg1 | 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00 & storage_map_l[msg.sender][arg0];
        emit Event_17307eab(msg.sender, arg0, arg1);
    }
    
    /// @custom:selector    0xb88d4fde
    /// @custom:signature   Unresolved_b88d4fde(address arg0) public pure
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_b88d4fde(address arg0) public pure {
        require(true);
    }
    
    /// @custom:selector    0xc87b56dd
    /// @custom:signature   Unresolved_c87b56dd(uint256 arg0) public view returns (bytes memory)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_c87b56dd(uint256 arg0) public view returns (bytes memory) {
        require(arg0 < store_g, "Nonexistent token");
        require(!uint8(storage_map_h[arg0] / 0x0100000000000000000000000000000000000000000000000000000000), "Nonexistent token");
        if ((store_b & 0x01) != (store_b >> 0x01 < 0x20) && (store_b & 0x01) != (store_b >> 0x01 < 0x20)) {
            return abi.encodePacked(0x20, var_j);
        }
    }
    
    /// @custom:selector    0xe985e9c5
    /// @custom:signature   Unresolved_e985e9c5(address arg0) public pure
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_e985e9c5(address arg0) public pure {
        require(true);
    }
    
    /// @custom:selector    0xf2fde38b
    /// @custom:signature   Unresolved_f2fde38b(address arg0) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_f2fde38b(address arg0) public payable {
        require(true);
        require(msg.sender == unresolved_8da5cb5b, "Ownable: caller is not the owner");
        require(arg0, "Ownable: new owner is the zero address");
        store_n = arg0 | store_n & 0xffffffffffffffffffffffff0000000000000000000000000000000000000000;
        emit Event_8be0079c(unresolved_8da5cb5b, arg0);
    }
}
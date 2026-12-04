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
    string public unresolved_06fdde03; // storage slot: 0x00
    string public unresolved_95d89b41; // storage slot: 0x01
    bytes32[] store_x; // storage slot: 0x08
    address store_f; // storage slot: 0x0a
    bytes32 store_ae; // storage slot: 0x0a
    bytes public unresolved_6c0360eb; // storage slot: 0x0b
    bytes32 store_p; // storage slot: 0x0c
    uint256 public OGs; // storage slot: 0x0d
    bytes32 store_n; // storage slot: 0x0e
    bytes32 store_o; // storage slot: 0x0f
    uint256 public EXs; // storage slot: 0x10
    address store_ac; // storage slot: 0x11
    bytes32 store_k; // storage slot: 0x11
    bytes32[] store_ad; // storage slot: 0x12
    uint256 public GenesisMintDate; // storage slot: 0x18
    uint256 public RestMintDate; // storage slot: 0x19
    uint256 public EXMintDate; // storage slot: 0x1a
    address store_q; // storage slot: 0x1b
    bytes32 store_s; // storage slot: 0x1b
    address store_ag; // storage slot: 0x1c
    address store_r; // storage slot: 0x1c
    bytes32[] store_a; // storage slot: 0x1d
    
    mapping(uint256 => address) public unresolved_6352211e; // storage slot: 0x02
    mapping(address => bytes) storage_map_y; // storage slot: 0x03
    mapping(uint256 => bytes32) storage_map_v; // storage slot: 0x04
    mapping(address => mapping(address => bytes32)) storage_map_w; // storage slot: 0x05
    mapping(address => mapping(uint256 => bytes)) storage_map_z; // storage slot: 0x06
    mapping(uint256 => uint256) storage_map_aa; // storage slot: 0x07
    mapping(uint256 => bytes) storage_map_c; // storage slot: 0x13
    mapping(bytes32 => bytes32) storage_map_b; // storage slot: 0x14
    mapping(address => bytes32) storage_map_e; // storage slot: 0x15
    mapping(address => bytes32) storage_map_t; // storage slot: 0x16
    mapping(address => uint8) storage_map_d; // storage slot: 0x17
    
    event Event_17307eab();
    event Event_8be0079c();
    event Event_8c5be1e5();
    
    /// @custom:selector    0x756c896b
    /// @custom:signature   _AllIndexes(uint256 arg0) public view returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function _AllIndexes(uint256 arg0) public view returns (uint256) {
        require(arg0 < store_a);
        return store_a[arg0];
    }
    
    /// @custom:selector    0xcbf916b9
    /// @custom:signature   _allTokensMinted(uint256 arg0) public view returns (bool)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function _allTokensMinted(uint256 arg0) public view returns (bool) {
        return storage_map_b[arg0].field_0;
    }
    
    /// @custom:selector    0x8d17e712
    /// @custom:signature   _tokenURI(uint256 arg0) public view returns (string memory)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function _tokenURI(uint256 arg0) public view returns (string memory) {
        if ((storage_map_c[arg0] & 0x01) != (storage_map_c[arg0] >> 0x01 < 0x20) && (storage_map_c[arg0] & 0x01) != (storage_map_c[arg0] >> 0x01 < 0x20)) {
            return abi.encodePacked(0x20, var_g);
        }
    }
    
    /// @custom:selector    0xd7cb54a2
    /// @custom:signature   _validators(address arg0) public view returns (bool)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function _validators(address arg0) public view returns (bool) {
        require(true);
        return storage_map_d[arg0].field_0;
    }
    
    /// @custom:selector    0x89b3addd
    /// @custom:signature   _whitelisterMinted(address arg0) public view returns (bool)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function _whitelisterMinted(address arg0) public view returns (bool) {
        require(true);
        return storage_map_e[arg0].field_0;
    }
    
    /// @custom:selector    0xdd515a3f
    /// @custom:signature   changeEXDate(uint256 arg0) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function changeEXDate(uint256 arg0) public {
        require(msg.sender == store_f, "Ownable: caller is not the owner");
        EXMintDate = arg0;
    }
    
    /// @custom:selector    0x20451fa6
    /// @custom:signature   changeEXs(uint256 arg0) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function changeEXs(uint256 arg0) public {
        require(msg.sender == store_f, "Ownable: caller is not the owner");
        EXs = arg0;
    }
    
    /// @custom:selector    0x2e24e7cc
    /// @custom:signature   changeGenesisDate(uint256 arg0) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function changeGenesisDate(uint256 arg0) public {
        require(msg.sender == store_f, "Ownable: caller is not the owner");
        GenesisMintDate = arg0;
    }
    
    /// @custom:selector    0xa50e6ae1
    /// @custom:signature   changeRestDate(uint256 arg0) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function changeRestDate(uint256 arg0) public {
        require(msg.sender == store_f, "Ownable: caller is not the owner");
        RestMintDate = arg0;
    }
    
    /// @custom:selector    0xcf04fb94
    /// @custom:signature   changeVerifier(address arg0) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function changeVerifier(address arg0) public {
        require(true);
        require(msg.sender == store_f, "Ownable: caller is not the owner");
        store_k = arg0 | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_k;
    }
    
    /// @custom:selector    0x3376ef16
    /// @custom:signature   combine(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3, uint256 arg4, uint256 arg5, uint256 arg6) public view
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    /// @param              arg5 ["uint256", "bytes32", "int256"]
    /// @param              arg6 ["uint256", "bytes32", "int256"]
    function combine(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3, uint256 arg4, uint256 arg5, uint256 arg6) public view {
        require(block.timestamp >= EXMintDate, "ZuckBots: Not the time yet!");
        require(unresolved_6352211e[arg0].field_0, "ERC721: invalid token ID");
        require(unresolved_6352211e[arg0].field_0.field_0 == msg.sender, "ZuckBots: You do not own the first hooligan.");
        require(unresolved_6352211e[arg1].field_0, "ERC721: invalid token ID");
        require(unresolved_6352211e[arg1].field_0.field_0 == msg.sender, "ZuckBots: You do not own the second hooligan.");
        require(unresolved_6352211e[arg2].field_0, "ERC721: invalid token ID");
        require(unresolved_6352211e[arg2].field_0.field_0 == msg.sender, "ZuckBots: You do not own the third hooligan.");
        if (unresolved_6352211e[arg3].field_0) {
            revert("ZuckBots: You do not own the fourth hooligan.");
        } else {
            revert("ERC721: invalid token ID");
        }
    }
    
    /// @custom:selector    0x1d3fd91a
    /// @custom:signature   crusher(uint256 arg0) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function crusher(uint256 arg0) public {
        require(msg.sender == store_f, "Ownable: caller is not the owner");
        OGs = arg0;
        require(store_f, "ERC721: mint to the zero address");
        if (!unresolved_6352211e[0x01].field_0) {
            revert("ERC721: address zero is not a valid owner");
        } else {
            revert("ERC721: token already minted");
        }
    }
    
    /// @custom:selector    0xd5cf2128
    /// @custom:signature   GENs() public view returns (uint256)
    function GENs() public view returns (uint256) {
        return store_n;
    }
    
    /// @custom:selector    0x1181c76a
    /// @custom:signature   LBs() public view returns (uint256)
    function LBs() public view returns (uint256) {
        return store_o;
    }
    
    /// @custom:selector    0xd49d5181
    /// @custom:signature   MAX() public view returns (uint256)
    function MAX() public view returns (uint256) {
        return store_p;
    }
    
    /// @custom:selector    0x1249c58b
    /// @custom:signature   mint() public view
    function mint() public view {
        require(0x01 == storage_map_d[msg.sender].field_0, "ZuckBots: You are not a validator.");
        if (0x05 < store_a && (0x05 < store_a && (store_a[0x05] <= 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe && store_a[0x05] < store_a[0x05] + 0x01))) {
            require(msg.sender, "ERC721: mint to the zero address");
            if (!unresolved_6352211e[store_a[0x05]].field_0) {
                revert("ERC721: address zero is not a valid owner");
            } else {
                revert("ERC721: token already minted");
            }
        }
    }
    
    /// @custom:selector    0xf7db7ebc
    /// @custom:signature   mintGenesis(address arg0, uint256[] arg1) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function mintGenesis(address arg0, uint256[] arg1) public payable {
        require(true);
        require(arg1 <= 0xffffffffffffffff);
        if (msg.data[0x04 + arg1] <= 0xffffffffffffffff && !(var_a + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & (msg.data[0x04 + arg1] << 0x05) + 0x20 + 0x1f) < var_a | var_a + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & (msg.data[0x04 + arg1] << 0x05) + 0x20 + 0x1f) > 0xffffffffffffffff)) {
            require(msg.data.length >= 0x20 + (0x04 + arg1 + (msg.data[0x04 + arg1] << 0x05)));
            require(block.timestamp >= GenesisMintDate, "ZuckBots: Not sale time yet!");
            if (0 < store_a) {
                require(store_a[0] < 0x22b8, "ZuckBots: Not enough OGs to mint anymore.");
                if (0 >= var_d) {
                    require(0 > 0, "ZuckBots: You don't have any ZuckBots to mint.");
                    if (0 < store_a && (store_a[0] > 0x06bb && (0 < store_a && (store_a[0] > 0x108b && (0 < store_a && (store_a[0] > 0x02d1 && (0 < store_a && (store_a[0] > 0x0b83 && (0 < store_a && (store_a[0] > 0x14cf && (0 < store_a && store_a[0] > 0x1dbe))))))))))) {
                        if (store_a[0] > 0x1dbe) {
                            require(store_q.code.length);
                            (bool success, bytes memory ret0) = address(store_q).Unresolved_d9c24caf{ value: 0 }(arg0); // call
                            require(success);
                            if (0 < store_a && (0 < store_a && (store_a[0] <= type(uint256).max && store_a[0] < store_a[0]))) {
                                require(arg0, "ERC721: mint to the zero address");
                                if (!unresolved_6352211e[store_a[0]].field_0) {
                                    revert("ERC721: address zero is not a valid owner");
                                } else {
                                    revert("ERC721: token already minted");
                                }
                            }
                        } else {
                            if (store_q.code.length) {
                                (bool success, bytes memory ret0) = address(store_q).Unresolved_d9c24caf{ value: 0 }(arg0, 0x01); // call
                            }
                            revert();
                        }
                    }
                } else {
                    if (0 < var_d && !storage_map_b[var_n].field_0 && 0 < var_d) {
                        require(store_r.code.length);
                        (bool success, bytes memory ret0) = address(store_r).Unresolved_6352211e(var_n, 0x2e); // staticcall
                        require(success);
                        uint256 var_a = var_a + (ret0.length + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
                        require(var_a + ret0.length - var_a >= 0x20);
                        require(var_d == address(var_d));
                        require(address(var_d) == arg0, "ZuckBots: 'to' does not own that Hooligan.");
                        if (0x01 <= type(uint256).max && 0 < var_d) {
                            storage_map_b[var_n] = 0x01 | 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00 & storage_map_b[var_n];
                        }
                    }
                }
            }
        }
    }
    
    /// @custom:selector    0x43d655ba
    /// @custom:signature   mintRest(uint256 arg0) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function mintRest(uint256 arg0) public {
        require(block.timestamp >= RestMintDate, "ZuckBots: Not the time yet!");
        if (store_p >= 0x08 && 0x02 < store_a) {
            require(store_a[0x02] < store_p - 0x08, "ZuckBots: Not enough to mint anymore.");
            require(store_q.code.length);
            (bool success, bytes memory ret0) = address(store_q).Unresolved_00fdd58e(msg.sender); // staticcall
            require(success);
            uint256 var_e = var_e + (ret0.length + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
            require(var_e + ret0.length - var_e >= 0x20);
            require(arg0 <= var_f, "ZuckBots: You don't own that many of those.");
            require(store_q.code.length);
            (bool success, bytes memory ret0) = address(store_q).Unresolved_861629f6{ value: 0 }(msg.sender); // call
            require(success);
            if (0 >= arg0 && (arg0 >= 0 && (0x02 < store_a && (0x02 < store_a && (store_a[0x02] <= ~arg0 && store_a[0x02] < store_a[0x02] + arg0))))) {
                require(msg.sender, "ERC721: mint to the zero address");
                if (!unresolved_6352211e[store_a[0x02]].field_0) {
                    revert("ERC721: address zero is not a valid owner");
                } else {
                    revert("ERC721: token already minted");
                }
            }
        }
    }
    
    /// @custom:selector    0x29971aad
    /// @custom:signature   reedemOthersA() public
    function reedemOthersA() public {
        require(block.timestamp >= RestMintDate, "ZuckBots: Not the time yet!");
        if (store_p >= 0x01 && 0x03 < store_a) {
            require(store_a[0x03] < store_p - 0x01, "ZuckBots: Not enough to mint anymore.");
            require(store_q.code.length);
            (bool success, bytes memory ret0) = address(store_q).Unresolved_00fdd58e(msg.sender); // staticcall
            require(success);
            uint256 var_e = var_e + (ret0.length + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
            require(var_e + ret0.length - var_e >= 0x20);
            if (var_f && 0 < var_f) {
                require(store_q.code.length);
                (bool success, bytes memory ret0) = address(store_q).Unresolved_861629f6{ value: 0 }(msg.sender); // call
                require(success);
                if (store_p >= 0x02 && 0x03 < store_a) {
                    if (store_a[0x03] != store_p - 0x02) {
                        if (0x03 < store_a && (0x03 < store_a && (store_a[0x03] <= 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe && store_a[0x03] < store_a[0x03] + 0x01))) {
                            require(msg.sender, "ERC721: mint to the zero address");
                            if (!unresolved_6352211e[store_a[0x03]].field_0) {
                                revert("ERC721: address zero is not a valid owner");
                            } else {
                                revert("ERC721: token already minted");
                            }
                        }
                    } else {
                        require(store_q.code.length);
                        (bool success, bytes memory ret0) = address(store_q).Unresolved_d9c24caf{ value: 0 }(msg.sender, 0x04); // call
                        require(success);
                    }
                }
            }
        }
    }
    
    /// @custom:selector    0xa5f2b2af
    /// @custom:signature   reedemOthersB() public
    function reedemOthersB() public {
        require(block.timestamp >= RestMintDate, "ZuckBots: Not the time yet!");
        if (0x01 <= ~store_p && 0x04 < store_a) {
            require(store_a[0x04] < 0x01 + store_p, "ZuckBots: Not enough to mint anymore.");
            require(store_q.code.length);
            (bool success, bytes memory ret0) = address(store_q).Unresolved_00fdd58e(msg.sender); // staticcall
            require(success);
            uint256 var_e = var_e + (ret0.length + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
            require(var_e + ret0.length - var_e >= 0x20);
            if (var_f && 0 < var_f) {
                require(store_q.code.length);
                (bool success, bytes memory ret0) = address(store_q).Unresolved_861629f6{ value: 0 }(msg.sender); // call
                require(success);
                if (0x04 < store_a) {
                    if (store_a[0x04] != store_p) {
                        if (0x04 < store_a && (0x04 < store_a && (store_a[0x04] <= 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe && store_a[0x04] < store_a[0x04] + 0x01))) {
                            require(msg.sender, "ERC721: mint to the zero address");
                            if (!unresolved_6352211e[store_a[0x04]].field_0) {
                                revert("ERC721: address zero is not a valid owner");
                            } else {
                                revert("ERC721: token already minted");
                            }
                        }
                    } else {
                        if (store_q.code.length) {
                            (bool success, bytes memory ret0) = address(store_q).Unresolved_d9c24caf{ value: 0 }(msg.sender, 0x05); // call
                        }
                        revert();
                    }
                }
            }
        }
    }
    
    /// @custom:selector    0x9c31c5ec
    /// @custom:signature   setItemsContract(address arg0) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function setItemsContract(address arg0) public {
        require(true);
        require(msg.sender == store_f, "Ownable: caller is not the owner");
        store_s = arg0 | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_s;
    }
    
    /// @custom:selector    0xd3dced4f
    /// @custom:signature   signaturePasses(address arg0) public view returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function signaturePasses(address arg0) public view returns (uint256) {
        require(true);
        return storage_map_t[arg0];
    }
    
    /// @custom:selector    0x01ffc9a7
    /// @custom:signature   Unresolved_01ffc9a7(uint32 arg0) public pure returns (bool)
    /// @param              arg0 ["uint32", "bytes4", "int32"]
    function Unresolved_01ffc9a7(uint32 arg0) public pure returns (bool) {
        require(arg0 == (arg0 & 0xffffffff00000000000000000000000000000000000000000000000000000000));
        if (0x780e9d6300000000000000000000000000000000000000000000000000000000 == (arg0 & 0xffffffff00000000000000000000000000000000000000000000000000000000)) {
            return 0x780e9d6300000000000000000000000000000000000000000000000000000000 == (arg0 & 0xffffffff00000000000000000000000000000000000000000000000000000000);
        } else {
            if (0x80ac58cd00000000000000000000000000000000000000000000000000000000 == (arg0 & 0xffffffff00000000000000000000000000000000000000000000000000000000)) {
                return 0x80ac58cd00000000000000000000000000000000000000000000000000000000 == (arg0 & 0xffffffff00000000000000000000000000000000000000000000000000000000);
            } else {
                return (arg0 & 0xffffffff00000000000000000000000000000000000000000000000000000000) == 0x01ffc9a700000000000000000000000000000000000000000000000000000000;
            }
        }
    }
    
    /// @custom:selector    0x081812fc
    /// @custom:signature   Unresolved_081812fc(uint256 arg0) public view returns (address)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_081812fc(uint256 arg0) public view returns (address) {
        require(unresolved_6352211e[arg0].field_0, "ERC721: invalid token ID");
        return storage_map_v[arg0].field_0.field_0;
    }
    
    /// @custom:selector    0x095ea7b3
    /// @custom:signature   Unresolved_095ea7b3(address arg0, uint256 arg1) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_095ea7b3(address arg0, uint256 arg1) public {
        require(true);
        require(unresolved_6352211e[arg1].field_0, "ERC721: invalid token ID");
        require(arg0 != unresolved_6352211e[arg1].field_0.field_0, "ERC721: approval to current owner");
        require(unresolved_6352211e[arg1].field_0.field_0 != msg.sender, "ERC721: approve caller is not token owner nor approved for all");
        require(storage_map_w[unresolved_6352211e[arg1].field_0.field_0][msg.sender].field_0, "ERC721: approve caller is not token owner nor approved for all");
        storage_map_v[arg1] = arg0 | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & storage_map_v[arg1];
        require(unresolved_6352211e[arg1].field_0, "ERC721: invalid token ID");
        emit Event_8c5be1e5(unresolved_6352211e[arg1].field_0.field_0, arg0, arg1);
    }
    
    /// @custom:selector    0x18160ddd
    /// @custom:signature   Unresolved_18160ddd() public view returns (uint256)
    function Unresolved_18160ddd() public view returns (uint256) {
        return store_x;
    }
    
    /// @custom:selector    0x1fd01de1
    /// @custom:signature   Unresolved_1fd01de1(address arg0) public pure
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_1fd01de1(address arg0) public pure {
        require(true);
    }
    
    /// @custom:selector    0x23b872dd
    /// @custom:signature   Unresolved_23b872dd(address arg0) public pure
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_23b872dd(address arg0) public pure {
        require(true);
    }
    
    /// @custom:selector    0x2f745c59
    /// @custom:signature   Unresolved_2f745c59(address arg0, uint256 arg1) public view returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_2f745c59(address arg0, uint256 arg1) public view returns (uint256) {
        require(true);
        require(arg0, "ERC721: address zero is not a valid owner");
        require(arg1 < storage_map_y[arg0], "ERC721Enumerable: owner index out of bounds");
        return storage_map_z[arg0][arg1];
    }
    
    /// @custom:selector    0x3b51be4b
    /// @custom:signature   Unresolved_3b51be4b(uint256 arg0, uint256 arg1) public returns (address)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_3b51be4b(uint256 arg0, uint256 arg1) public returns (address) {
        require(arg1 <= 0xffffffffffffffff);
        if (msg.data[0x04 + arg1] <= 0xffffffffffffffff && !(var_a + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & msg.data[0x04 + arg1] + 0x1f) + 0x1f) < var_a | var_a + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & msg.data[0x04 + arg1] + 0x1f) + 0x1f) > 0xffffffffffffffff)) {
            uint256 var_c = msg.data[0x04 + arg1 + 0x20:0x04 + arg1 + 0x20 + msg.data[0x04 + arg1]];
            uint256 var_a = 0x40 + var_a;
            uint256 var_a = 0x20 + (var_f + (0x20 + var_a)) + 0x20;
            require(memory[0x20]);
            return address(var_r);
        }
    }
    
    /// @custom:selector    0x42842e0e
    /// @custom:signature   Unresolved_42842e0e(address arg0) public pure
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_42842e0e(address arg0) public pure {
        require(true);
    }
    
    /// @custom:selector    0x42966c68
    /// @custom:signature   Unresolved_42966c68(uint256 arg0) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_42966c68(uint256 arg0) public {
        require(0x01 == storage_map_d[msg.sender].field_0, "ZuckBots: You are not a validator.");
        require(unresolved_6352211e[arg0].field_0, "ERC721: invalid token ID");
        require(unresolved_6352211e[arg0].field_0.field_0, "ERC721: address zero is not a valid owner");
        if (storage_map_y[unresolved_6352211e[arg0].field_0.field_0] >= 0x01) {
            storage_map_aa[arg0] = 0;
            storage_map_z[storage_map_aa[arg0].field_0.field_0][storage_map_z[storage_map_aa[arg0].field_0.field_0] - 0x01] = 0;
            storage_map_v[arg0] = 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & storage_map_v[arg0];
            revert("ERC721: invalid token ID");
        }
    }
    
    /// @custom:selector    0x4f6ccce7
    /// @custom:signature   Unresolved_4f6ccce7(uint256 arg0) public view returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_4f6ccce7(uint256 arg0) public view returns (uint256) {
        require(arg0 < store_x, "ERC721Enumerable: global index out of bounds");
        if (arg0 < store_x) {
            return store_x[arg0];
        }
    }
    
    /// @custom:selector    0x55f804b3
    /// @custom:signature   Unresolved_55f804b3(uint256 arg0) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_55f804b3(uint256 arg0) public {
        require(arg0 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg0] <= 0xffffffffffffffff);
        require(msg.sender == store_f, "Ownable: caller is not the owner");
        if ((unresolved_6c0360eb & 0x01) != (unresolved_6c0360eb >> 0x01 < 0x20)) {
            unresolved_6c0360eb = 0x01 + (msg.data[0x04 + arg0] + msg.data[0x04 + arg0]);
        }
    }
    
    /// @custom:selector    0x6d20c792
    /// @custom:signature   Unresolved_6d20c792(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    function Unresolved_6d20c792(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3) public payable {
        require(arg1 <= 0xffffffffffffffff);
        if (msg.data[0x04 + arg1] <= 0xffffffffffffffff && !(var_a + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & msg.data[0x04 + arg1] + 0x1f) + 0x1f) < var_a | var_a + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & msg.data[0x04 + arg1] + 0x1f) + 0x1f) > 0xffffffffffffffff)) {
            uint256 var_a = var_a + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & msg.data[0x04 + arg1] + 0x1f) + 0x1f);
            uint256 var_c = msg.data[0x04 + arg1 + 0x20:0x04 + arg1 + 0x20 + msg.data[0x04 + arg1]];
            if (0x01 < store_a) {
                require(store_a[0x01] < OGs, "ZuckBots: Not enough OGs to mint anymore.");
                uint256 var_a = 0x54 + var_a;
                require(keccak256(memory[0x20 + var_a:0x20 + var_a + var_h]) == arg0, "ZuckBots: You are not the one signed to mint.");
                uint256 var_a = 0x40 + var_a;
                if (0 >= var_h) {
                    uint256 var_a = 0x20 + (var_h + (0x20 + var_a)) + 0x20;
                    require(memory[0x20]);
                    require(address(var_v) == store_ac, "ZuckBots: You are not whitelisted.");
                    if (0 < store_ad && !(store_ad[0] & arg2 > type(uint256).max / store_ad[0])) {
                        require(store_ad[0] * arg2 <= msg.value, "ZuckBots: The amount paid is not enough.");
                        require(storage_map_t[msg.sender] > ~arg2, "ZuckBots: You are asking for too much.");
                    }
                } else {
                    uint256 var_a = 0x20 + (var_h + (0x20 + var_a)) + 0x20;
                    revert();
                }
            }
        }
    }
    
    /// @custom:selector    0x70a08231
    /// @custom:signature   Unresolved_70a08231(address arg0) public view returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_70a08231(address arg0) public view returns (uint256) {
        require(true);
        require(arg0, "ERC721: address zero is not a valid owner");
        return storage_map_y[arg0];
    }
    
    /// @custom:selector    0x715018a6
    /// @custom:signature   Unresolved_715018a6() public
    function Unresolved_715018a6() public {
        require(msg.sender == store_f, "Ownable: caller is not the owner");
        store_ae = store_ae & 0xffffffffffffffffffffffff0000000000000000000000000000000000000000;
        emit Event_8be0079c(store_f, 0);
    }
    
    /// @custom:selector    0x7e74ef91
    /// @custom:signature   Unresolved_7e74ef91(uint256 arg0, uint256 arg1) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_7e74ef91(uint256 arg0, uint256 arg1) public payable {
        require(arg1 <= 0xffffffffffffffff);
        if (msg.data[0x04 + arg1] <= 0xffffffffffffffff && !(var_a + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & msg.data[0x04 + arg1] + 0x1f) + 0x1f) < var_a | var_a + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & msg.data[0x04 + arg1] + 0x1f) + 0x1f) > 0xffffffffffffffff)) {
            uint256 var_a = var_a + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & msg.data[0x04 + arg1] + 0x1f) + 0x1f);
            if (0x01 < store_a) {
                require(store_a[0x01] < OGs, "ZuckBots: Not enough OGs to mint anymore.");
                if (0x01 < store_ad) {
                    require(msg.value >= store_ad[0x01], "ZuckBots: Value below price.");
                    uint256 var_a = 0x34 + var_a;
                    require(keccak256(memory[0x20 + var_a:0x20 + var_a + var_g]) == arg0, "ZuckBots: You are not the one signed to mint.");
                    require(!storage_map_e[msg.sender].field_0, "ZuckBots: You have already minted.");
                    storage_map_e[msg.sender] = 0x01 | 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00 & storage_map_e[msg.sender];
                    uint256 var_a = 0x40 + var_a;
                    uint256 var_a = 0x20 + (var_g + (0x20 + var_a)) + 0x20;
                    require(memory[0x20]);
                    require(address(var_v) == store_ac, "ZuckBots: You are not whitelisted.");
                    if (0x01 < store_a && (store_a[0x01] > 0x3161 && (0x01 < store_a && (store_a[0x01] > 0x2a9e && (0x01 < store_a && (store_a[0x01] > 0x2528 && (0x01 < store_a && (store_a[0x01] > 0x2856 && (0x01 < store_a && (store_a[0x01] > 0x3027 && (0x01 < store_a && store_a[0x01] > 0x33e9))))))))))) {
                        if (store_a[0x01] > 0x33e9) {
                            require(store_q.code.length);
                            (bool success, bytes memory ret0) = address(store_q).give{ value: 0 }(msg.sender, 0, 0x01); // call
                            require(success);
                            if (0x01 < store_a && (0x01 < store_a && (store_a[0x01] <= 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe && store_a[0x01] < store_a[0x01] + 0x01))) {
                                require(msg.sender, "ERC721: mint to the zero address");
                                if (!unresolved_6352211e[store_a[0x01]].field_0) {
                                    revert("ERC721: address zero is not a valid owner");
                                } else {
                                    revert("ERC721: token already minted");
                                }
                            }
                        } else {
                            if (store_q.code.length) {
                                (bool success, bytes memory ret0) = address(store_q).give{ value: 0 }(msg.sender, 0x01, 0x01); // call
                            }
                            revert();
                        }
                    }
                }
            }
        }
    }
    
    /// @custom:selector    0x853828b6
    /// @custom:signature   Unresolved_853828b6() public payable
    function Unresolved_853828b6() public payable {
        require(msg.sender == store_f, "Ownable: caller is not the owner");
        payable(address(msg.sender)).transfer(address(this).balance);
        require(success);
    }
    
    /// @custom:selector    0x8da5cb5b
    /// @custom:signature   Unresolved_8da5cb5b() public view returns (address)
    function Unresolved_8da5cb5b() public view returns (address) {
        return store_f;
    }
    
    /// @custom:selector    0xa22cb465
    /// @custom:signature   Unresolved_a22cb465(address arg0, uint256 arg1) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_a22cb465(address arg0, uint256 arg1) public {
        require(true);
        require(msg.sender != arg0, "ERC721: approve to caller");
        storage_map_w[msg.sender][arg0] = arg1 | 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00 & storage_map_w[msg.sender][arg0];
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
        require(unresolved_6352211e[arg0].field_0, "ERC721Metadata: URI query for nonexistent token");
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
        require(msg.sender == store_f, "Ownable: caller is not the owner");
        require(arg0, "Ownable: new owner is the zero address");
        store_ae = arg0 | store_ae & 0xffffffffffffffffffffffff0000000000000000000000000000000000000000;
        emit Event_8be0079c(store_f, arg0);
    }
    
    /// @custom:selector    0x438b6300
    /// @custom:signature   walletOfOwner(address arg0) public view returns (bytes memory)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function walletOfOwner(address arg0) public view returns (bytes memory) {
        require(true);
        require(arg0, "ERC721: address zero is not a valid owner");
        if (storage_map_y[arg0] <= 0xffffffffffffffff) {
            if (0 >= storage_map_y[arg0]) {
                return abi.encodePacked(0x20, var_h);
            } else {
                require(arg0, "ERC721: address zero is not a valid owner");
                require(0 < storage_map_y[arg0], "ERC721Enumerable: owner index out of bounds");
            }
        }
    }
    
    /// @custom:selector    0x366dbc7d
    /// @custom:signature   walletOfOwnerFromOriginal(address arg0) public returns (bytes memory)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function walletOfOwnerFromOriginal(address arg0) public returns (bytes memory) {
        require(true);
        require(store_ag.code.length);
        (bool success, bytes memory ret0) = address(store_ag).Unresolved_70a08231(arg0); // staticcall
        require(success);
        uint256 var_c = var_c + (ret0.length + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
        require(var_c + ret0.length - var_c >= 0x20);
        if (var_d <= 0xffffffffffffffff) {
            if (0 >= var_d) {
                return ;
            } else {
                require(store_ag.code.length);
                (bool success, bytes memory ret0) = address(store_ag).Unresolved_14104620(arg0); // staticcall
                require(success);
                uint256 var_c = var_c + (ret0.length + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
                require(var_c + ret0.length - var_c >= 0x20);
            }
        }
    }
}
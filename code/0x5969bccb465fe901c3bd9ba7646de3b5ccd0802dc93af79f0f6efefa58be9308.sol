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
    uint256 public constant FUND_MANAGER_ROLE = 5210308844192689109819336075889108213736843031890755150036783612474042835471;
    uint256 public constant SIGNER_ROLE = 102655434171155357625921223596128619834448582336474538707449181985608080842608;
    uint256 public constant unresolved_a217fddf = 0;
    uint256 public constant unresolved_e63ab1e9 = 46064591742365316646970276594743220339571119322154097890182397547851832722986;
    
    bytes32 store_e; // storage slot: 0x01
    uint8 store_d; // storage slot: 0x01
    uint256 store_f; // storage slot: 0x02
    
    mapping(uint256 => mapping(address => bytes32)) storage_map_c; // storage slot: 0x00
    mapping(address => mapping(uint256 => uint8)) storage_map_a; // storage slot: 0x03
    mapping(uint256 => uint8) storage_map_b; // storage slot: 0x059f08e7d7ba1c82eddc57afae67f80df851baf38a099607a779825038c3ce5b
    
    error RequestExpired();
    event Event_2f878811();
    event Event_5db9ee0a();
    event Event_62e78cea();
    event Event_f6391f5c();
    
    /// @custom:selector    0xb314e611
    /// @custom:signature   _nonceUsed(address arg0, uint256 arg1) public view returns (bool)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function _nonceUsed(address arg0, uint256 arg1) public view returns (bool) {
        require(true);
        return storage_map_a[arg0][arg1].field_0;
    }
    
    /// @custom:selector    0x1647795e
    /// @custom:signature   nonceUsed(address arg0, uint256 arg1) public view returns (bool)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function nonceUsed(address arg0, uint256 arg1) public view returns (bool) {
        require(true);
        return storage_map_a[arg0][arg1].field_0;
    }
    
    /// @custom:selector    0x01ffc9a7
    /// @custom:signature   Unresolved_01ffc9a7(uint32 arg0) public pure returns (bool)
    /// @param              arg0 ["uint32", "bytes4", "int32"]
    function Unresolved_01ffc9a7(uint32 arg0) public pure returns (bool) {
        require(arg0 == (arg0 & 0xffffffff00000000000000000000000000000000000000000000000000000000));
        if (0x7965db0b00000000000000000000000000000000000000000000000000000000 == (arg0 & 0xffffffff00000000000000000000000000000000000000000000000000000000)) {
            return 0x7965db0b00000000000000000000000000000000000000000000000000000000 == (arg0 & 0xffffffff00000000000000000000000000000000000000000000000000000000);
        } else {
            return (arg0 & 0xffffffff00000000000000000000000000000000000000000000000000000000) == 0x01ffc9a700000000000000000000000000000000000000000000000000000000;
        }
    }
    
    /// @custom:selector    0x056819be
    /// @custom:signature   Unresolved_056819be(address arg0, uint256 arg1, uint256 arg2, uint256 arg3, uint48 arg4) public returns (bool)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["uint48", "bytes6", "int48"]
    function Unresolved_056819be(address arg0, uint256 arg1, uint256 arg2, uint256 arg3, uint48 arg4) public returns (bool) {
        require(true);
        require(arg1 <= 0xffffffffffffffff);
        if (!(var_a + 0xa0 < var_a | var_a + 0xa0 > 0xffffffffffffffff)) {
            uint256 var_a = var_a + 0xa0;
            require(msg.data[0x04 + arg1] <= 0xffffffffffffffff);
            if (msg.data[0x04 + arg1 + msg.data[0x04 + arg1]] <= 0xffffffffffffffff && !(var_a + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & (msg.data[0x04 + arg1 + msg.data[0x04 + arg1]] + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) + 0x20 + 0x1f) < var_a | var_a + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & (msg.data[0x04 + arg1 + msg.data[0x04 + arg1]] + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) + 0x20 + 0x1f) > 0xffffffffffffffff)) {
                uint256 var_a = var_a + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & (msg.data[0x04 + arg1 + msg.data[0x04 + arg1]] + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) + 0x20 + 0x1f);
                require(msg.data[0x04 + arg1 + 0x20] == address(msg.data[0x04 + arg1 + 0x20]));
                require(msg.data[0x04 + arg1 + 0x80] == uint48(msg.data[0x04 + arg1 + 0x80]));
                uint256 var_a = var_a + 0x0100;
                if (var_x <= 0x7fffffffffffffffffffffffffffffff5d576e7357a4501ddfe92f46681b20a0) {
                    require(memory[0x20]);
                } else {
                    if (0x03 <= 0x03 && (0x03 <= 0x03 && 0x03 <= 0x03)) {
                        require(0x03 > 0x03, CustomError_d78bce0c());
                    }
                }
            }
        }
    }
    
    /// @custom:selector    0x248a9ca3
    /// @custom:signature   Unresolved_248a9ca3(uint256 arg0) public view returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_248a9ca3(uint256 arg0) public view returns (uint256) {
        return storage_map_c[arg0].field_1;
    }
    
    /// @custom:selector    0x2f2ff15d
    /// @custom:signature   Unresolved_2f2ff15d(uint256 arg0, address arg1) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_2f2ff15d(uint256 arg0, address arg1) public {
        require(true);
        require(storage_map_c[storage_map_c[arg0].field_1][msg.sender].field_0, CustomError_e2517d3f());
        if (!storage_map_c[arg0][arg1].field_0) {
            storage_map_c[arg0][arg1] = 0x01 | 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00 & storage_map_c[arg0][arg1];
            emit Event_2f878811(arg0, arg1, msg.sender);
        }
    }
    
    /// @custom:selector    0x34b5a077
    /// @custom:signature   Unresolved_34b5a077(address arg0, uint256 arg1, uint256 arg2, uint256 arg3, uint48 arg4) public view returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["uint48", "bytes6", "int48"]
    function Unresolved_34b5a077(address arg0, uint256 arg1, uint256 arg2, uint256 arg3, uint48 arg4) public view returns (uint256) {
        require(true);
        require(arg1 <= 0xffffffffffffffff);
        if (!(var_a + 0xa0 < var_a | var_a + 0xa0 > 0xffffffffffffffff)) {
            uint256 var_a = var_a + 0xa0;
            require(msg.data[0x04 + arg1] <= 0xffffffffffffffff);
            if (msg.data[0x04 + arg1 + msg.data[0x04 + arg1]] <= 0xffffffffffffffff && !(var_a + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & (msg.data[0x04 + arg1 + msg.data[0x04 + arg1]] + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) + 0x20 + 0x1f) < var_a | var_a + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & (msg.data[0x04 + arg1 + msg.data[0x04 + arg1]] + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) + 0x20 + 0x1f) > 0xffffffffffffffff)) {
                uint256 var_a = var_a + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & (msg.data[0x04 + arg1 + msg.data[0x04 + arg1]] + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) + 0x20 + 0x1f);
                require(msg.data[0x04 + arg1 + 0x20] == address(msg.data[0x04 + arg1 + 0x20]));
                require(msg.data[0x04 + arg1 + 0x80] == uint48(msg.data[0x04 + arg1 + 0x80]));
                uint256 var_a = var_a + 0x0100;
                return keccak256(memory[0:0x3c]);
            }
        }
    }
    
    /// @custom:selector    0x36568abe
    /// @custom:signature   Unresolved_36568abe(uint256 arg0, address arg1) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_36568abe(uint256 arg0, address arg1) public {
        require(true);
        require(msg.sender == arg1, CustomError_6697b232());
        if (storage_map_c[arg0][arg1].field_0) {
            storage_map_c[arg0][arg1] = 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00 & storage_map_c[arg0][arg1];
            emit Event_f6391f5c(arg0, arg1, msg.sender);
        }
    }
    
    /// @custom:selector    0x3f4ba83a
    /// @custom:signature   Unresolved_3f4ba83a() public
    function Unresolved_3f4ba83a() public {
        require(storage_map_c[0x65d7a28e3265b37a6474929f336521b332c1681b933f6cb9f3376673440d862a][msg.sender].field_0, CustomError_e2517d3f());
        require(store_d, CustomError_8dfc202b());
        store_e = 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00 & store_e;
        emit Event_5db9ee0a(var_d);
    }
    
    /// @custom:selector    0x5c975abb
    /// @custom:signature   Unresolved_5c975abb() public view returns (bool)
    function Unresolved_5c975abb() public view returns (bool) {
        return store_d;
    }
    
    /// @custom:selector    0x8456cb59
    /// @custom:signature   Unresolved_8456cb59() public
    function Unresolved_8456cb59() public {
        require(storage_map_c[0x65d7a28e3265b37a6474929f336521b332c1681b933f6cb9f3376673440d862a][msg.sender].field_0, CustomError_e2517d3f());
        require(!store_d, CustomError_d93c0665());
        store_e = 0x01 | 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00 & store_e;
        emit Event_62e78cea(var_d);
    }
    
    /// @custom:selector    0x91d14854
    /// @custom:signature   Unresolved_91d14854(uint256 arg0, address arg1) public view returns (bool)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_91d14854(uint256 arg0, address arg1) public view returns (bool) {
        require(true);
        return storage_map_c[arg0][arg1].field_0;
    }
    
    /// @custom:selector    0xcdc09b4b
    /// @custom:signature   Unresolved_cdc09b4b(address arg0) public pure
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_cdc09b4b(address arg0) public pure {
        require(true);
    }
    
    /// @custom:selector    0xd547741f
    /// @custom:signature   Unresolved_d547741f(uint256 arg0, address arg1) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_d547741f(uint256 arg0, address arg1) public {
        require(true);
        require(storage_map_c[storage_map_c[arg0].field_1][msg.sender].field_0, CustomError_e2517d3f());
        if (storage_map_c[arg0][arg1].field_0) {
            storage_map_c[arg0][arg1] = 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00 & storage_map_c[arg0][arg1];
            emit Event_f6391f5c(arg0, arg1, msg.sender);
        }
    }
    
    /// @custom:selector    0xd833caee
    /// @custom:signature   Unresolved_d833caee(uint256 arg0, address arg1, uint256 arg2, uint256 arg3, uint48 arg4) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["uint48", "bytes6", "int48"]
    function Unresolved_d833caee(uint256 arg0, address arg1, uint256 arg2, uint256 arg3, uint48 arg4) public {
        require(arg0 <= 0xffffffffffffffff);
        require(!store_d, CustomError_d93c0665());
        require(store_f - 0x02, CustomError_3ee5aeb5());
        store_f = 0x02;
        if (!(var_a + 0xa0 < var_a | var_a + 0xa0 > 0xffffffffffffffff)) {
            uint256 var_a = var_a + 0xa0;
            require(msg.data[0x04 + arg0] <= 0xffffffffffffffff);
            if (msg.data[0x04 + arg0 + msg.data[0x04 + arg0]] <= 0xffffffffffffffff && !(var_a + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & (msg.data[0x04 + arg0 + msg.data[0x04 + arg0]] + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) + 0x20 + 0x1f) < var_a | var_a + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & (msg.data[0x04 + arg0 + msg.data[0x04 + arg0]] + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) + 0x20 + 0x1f) > 0xffffffffffffffff)) {
                uint256 var_a = var_a + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & (msg.data[0x04 + arg0 + msg.data[0x04 + arg0]] + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) + 0x20 + 0x1f);
                require(msg.data[0x04 + arg0 + 0x20] == address(msg.data[0x04 + arg0 + 0x20]));
                require(msg.data[0x04 + arg0 + 0x80] == uint48(msg.data[0x04 + arg0 + 0x80]));
                require(block.timestamp <= uint48(var_j), CustomError_fef01cd2());
                require(!storage_map_a[msg.sender][var_m].field_0, CustomError_1fb09b80());
                require(0 - var_n, CustomError_1f2a2005());
            }
        }
    }
}
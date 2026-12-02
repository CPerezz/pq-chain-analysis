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
    uint256 public constant BASE = 871523636336148864382368954537161385325382551141;
    uint256 public constant BASE_ORACLE = 577211592471716857224493424695992256899243553269;
    uint256 public constant MAX_ORDER_TTL = 3600;
    uint256 public constant ORACLE_STALENESS_THRESHOLD = 90000;
    uint256 public constant ORDER_SIGNER_ROLE = 43;
    uint256 public constant QUOTE = 917551056842671309452305380979543736893630245704;
    uint256 public constant SETTLEMENT = 822291337650735814848589760912749869912345848641;
    uint256 public constant unresolved_3147720d = 822094656259768996315824926312285769301351733494;
    uint256 public constant unresolved_5a2a6143 = 128;
    uint256 public constant unresolved_61a6b128 = 81665831398543151775401247598736231743767049069009409802594609026337294283677;
    uint256 public constant unresolved_d8590d41 = 1;
    uint256 public constant VAULT_RELAYER = 1148545163867520862501157639854945145181928554768;
    
    address public authority; // storage slot: 0x00
    bytes32 store_b; // storage slot: 0x00
    address store_d; // storage slot: 0x01
    bytes32 store_c; // storage slot: 0x01
    uint256 tauthority; // storage slot: unknown
    
    error CustomError_00000000();
    event AuthorityUpdated(address);
    event Event_4c341415();
    event Event_5db9ee0a();
    event Event_62e78cea();
    event Withdraw(address, address, uint256);
    
    /// @custom:selector    0x8fb36037
    /// @custom:signature   isConsumingScheduledOp() public view returns (uint256)
    function isConsumingScheduledOp() public view returns (uint256) {
        if (uint8(store_b / 0x010000000000000000000000000000000000000000)) {
            return 0x8fb3603700000000000000000000000000000000000000000000000000000000;
        } else {
            return 0;
        }
    }
    
    /// @custom:selector    0x7a9e5e4b
    /// @custom:signature   setAuthority(address arg0) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function setAuthority(address arg0) public payable {
        require(true);
        require(msg.sender == authority, CustomError_068ca9d8());
        require(0 - arg0.code.length, CustomError_c2f31e5e());
        store_b = arg0 | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_b;
        emit AuthorityUpdated(arg0);
    }
    
    /// @custom:selector    0xa1d524f9
    /// @custom:signature   setWithdrawReceiver(address arg0) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function setWithdrawReceiver(address arg0) public payable {
        require(true);
        require(0 <= 0x04);
        if (0x04 >= 0x04) {
            uint256 var_e = 0x84 + var_e;
            (bool success, bytes memory ret0) = address(authority).Unresolved_b7009613(msg.sender); // staticcall
        } else {
            (bool success, bytes memory ret0) = address(authority).Unresolved_b7009613(msg.sender); // staticcall
            require(0, CustomError_068ca9d8());
            store_b = 0x010000000000000000000000000000000000000000 | store_b & 0xffffffffffffffffffffff00ffffffffffffffffffffffffffffffffffffffff;
            if (authority.code.length) {
                (bool success, bytes memory ret0) = address(authority).Unresolved_94c7d7ee(msg.sender); // call
            }
            revert();
            if (address(this) == arg0) {
                require(address(this) != arg0, CustomError_161eb542());
            } else {
                require(arg0 != 0x9008d19f58aabd9ed0d60971565aa8510560ab41, CustomError_161eb542());
            }
            store_c = arg0 | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_c;
            emit Event_4c341415(msg.sender, arg0);
        }
    }
    
    /// @custom:selector    0x15337bc0
    /// @custom:signature   Unresolved_15337bc0(uint256 arg0) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_15337bc0(uint256 arg0) public payable {
        require(arg0 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg0] <= 0xffffffffffffffff);
        require(0 <= 0x04);
        if (0x04 >= 0x04) {
            uint256 var_e = 0x84 + var_e;
            (bool success, bytes memory ret0) = address(authority).Unresolved_b7009613(msg.sender); // staticcall
        } else {
            (bool success, bytes memory ret0) = address(authority).Unresolved_b7009613(msg.sender); // staticcall
            require(0, CustomError_068ca9d8());
            store_b = 0x010000000000000000000000000000000000000000 | store_b & 0xffffffffffffffffffffff00ffffffffffffffffffffffffffffffffffffffff;
            if (authority.code.length) {
                (bool success, bytes memory ret0) = address(authority).Unresolved_94c7d7ee(msg.sender); // call
            }
            revert();
            require(address(0x9008d19f58aabd9ed0d60971565aa8510560ab41).code.length);
            (bool success, bytes memory ret0) = address(0x9008d19f58aabd9ed0d60971565aa8510560ab41).Unresolved_15337bc0(0x20); // call
            require(success);
        }
    }
    
    /// @custom:selector    0x1626ba7e
    /// @custom:signature   Unresolved_1626ba7e(uint256 arg0, uint256 arg1) public payable returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_1626ba7e(uint256 arg0, uint256 arg1) public payable returns (uint256) {
        require(arg1 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg1] <= 0xffffffffffffffff);
        if (!uint8(store_b / 0x01000000000000000000000000000000000000000000)) {
            (bool success, bytes memory ret0) = address(address(this)).Unresolved_333daf92(arg0); // staticcall
            if (!success) {
                if (!success) {
                    return 0xffffffff00000000000000000000000000000000000000000000000000000000;
                }
            } else {
                uint256 var_e = var_e + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & ret0.length + 0x1f);
                if (var_e + ret0.length - var_e >= 0x20) {
                    if (var_h) {
                        return 0x1626ba7e00000000000000000000000000000000000000000000000000000000;
                    } else {
                        return 0xffffffff00000000000000000000000000000000000000000000000000000000;
                    }
                }
                revert();
            }
        } else {
            return 0xffffffff00000000000000000000000000000000000000000000000000000000;
        }
    }
    
    /// @custom:selector    0x333daf92
    /// @custom:signature   Unresolved_333daf92(uint256 arg0, uint256 arg1, address arg2) public payable returns (bool)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_333daf92(uint256 arg0, uint256 arg1, address arg2) public payable returns (bool) {
        require(arg1 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg1] <= 0xffffffffffffffff);
        if (address(this) == msg.sender) {
            (bool success, bytes memory ret0) = address(authority).Unresolved_a166aa89(address(this)); // staticcall
            if (success) {
                uint256 var_c = var_c + (ret0.length + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
                if (var_c + ret0.length - var_c >= 0x20) {
                    if (!var_d) {
                        require(0x04 + arg1 + 0x20 + msg.data[0x04 + arg1] - (0x04 + arg1 + 0x20) >= 0x20);
                        require(msg.data[0x04 + arg1 + 0x20] == uint8(msg.data[0x04 + arg1 + 0x20]));
                        if (uint8(msg.data[0x04 + arg1 + 0x20]) + type(uint256).max) {
                            return false;
                        } else {
                            require(0x04 + arg1 + 0x20 + msg.data[0x04 + arg1] - (0x04 + arg1 + 0x20) >= 0x01c0);
                            require(msg.data[0x04 + arg1 + 0x20] == uint8(msg.data[0x04 + arg1 + 0x20]));
                            require(0x04 + arg1 + 0x20 + msg.data[0x04 + arg1] - (0x04 + arg1 + 0x20) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 >= 0x0180);
                            if (!(var_c + 0x0180 < var_c | var_c + 0x0180 > 0xffffffffffffffff)) {
                                require(msg.data[0x04 + arg1 + 0x20 + 0x20] == address(msg.data[0x04 + arg1 + 0x20 + 0x20]));
                            }
                        }
                    } else {
                        return false;
                    }
                }
            }
            revert();
        } else {
            return false;
        }
    }
    
    /// @custom:selector    0x3f4ba83a
    /// @custom:signature   Unresolved_3f4ba83a(uint32 arg0) public payable
    /// @param              arg0 ["uint32", "bytes4", "int32"]
    function Unresolved_3f4ba83a(uint32 arg0) public payable {
        require(0 <= 0x04);
        if (0x04 >= 0x04) {
            uint256 var_e = 0x84 + var_e;
            (bool success, bytes memory ret0) = address(authority).Unresolved_b7009613(msg.sender); // staticcall
        } else {
            (bool success, bytes memory ret0) = address(authority).Unresolved_b7009613(msg.sender); // staticcall
            require(0, CustomError_068ca9d8());
            store_b = 0x010000000000000000000000000000000000000000 | store_b & 0xffffffffffffffffffffff00ffffffffffffffffffffffffffffffffffffffff;
            if (authority.code.length) {
                (bool success, bytes memory ret0) = address(authority).Unresolved_94c7d7ee(msg.sender); // call
            }
            revert();
            require(uint8(store_b / 0x01000000000000000000000000000000000000000000), CustomError_8dfc202b());
            store_b = 0xffffffffffffffffffff00ffffffffffffffffffffffffffffffffffffffffff & store_b;
            emit Event_5db9ee0a(msg.sender);
        }
    }
    
    /// @custom:selector    0x5c975abb
    /// @custom:signature   Unresolved_5c975abb() public view returns (bool)
    function Unresolved_5c975abb() public view returns (bool) {
        return uint8(store_b / 0x01000000000000000000000000000000000000000000);
    }
    
    /// @custom:selector    0x6f25cc6f
    /// @custom:signature   Unresolved_6f25cc6f(uint256 arg0, uint256 arg1) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_6f25cc6f(uint256 arg0, uint256 arg1) public payable {
        require(arg0 <= 0xffffffffffffffff);
        require(msg.data.length > 0x04 + arg0 + 0x1f);
        require(msg.data[0x04 + arg0] <= 0xffffffffffffffff);
        require(0 <= 0x04);
        if (0x04 >= 0x04) {
            uint256 var_e = 0x84 + var_e;
            (bool success, bytes memory ret0) = address(authority).Unresolved_b7009613(msg.sender); // staticcall
        } else {
            (bool success, bytes memory ret0) = address(authority).Unresolved_b7009613(msg.sender); // staticcall
            require(0, CustomError_068ca9d8());
            store_b = 0x010000000000000000000000000000000000000000 | store_b & 0xffffffffffffffffffffff00ffffffffffffffffffffffffffffffffffffffff;
            if (authority.code.length) {
                (bool success, bytes memory ret0) = address(authority).Unresolved_94c7d7ee(msg.sender); // call
            }
            revert();
            require(msg.data[0x04 + arg0] <= 0x80, CustomError_1533de43());
            if (0 < msg.data[0x04 + arg0] && 0 < msg.data[0x04 + arg0]) {
                require(msg.data[0x20 + (0x04 + arg0)] < msg.data.length - (0x20 + (0x04 + arg0)) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe1);
                require(msg.data[0x20 + (0x04 + arg0) + msg.data[0x20 + (0x04 + arg0)]] <= 0xffffffffffffffff);
                require(0x20 + (0x20 + (0x04 + arg0) + msg.data[0x20 + (0x04 + arg0)]) <= msg.data.length - msg.data[0x20 + (0x04 + arg0) + msg.data[0x20 + (0x04 + arg0)]]);
                if (0x38 == msg.data[0x20 + (0x04 + arg0) + msg.data[0x20 + (0x04 + arg0)]] && 0 < msg.data[0x04 + arg0]) {
                    require(msg.data[0x20 + (0x04 + arg0)] < msg.data.length - (0x20 + (0x04 + arg0)) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe1);
                    require(msg.data[0x20 + (0x04 + arg0) + msg.data[0x20 + (0x04 + arg0)]] <= 0xffffffffffffffff);
                    require(0x20 + (0x20 + (0x04 + arg0) + msg.data[0x20 + (0x04 + arg0)]) <= msg.data.length - msg.data[0x20 + (0x04 + arg0) + msg.data[0x20 + (0x04 + arg0)]]);
                    require(address(0x9008d19f58aabd9ed0d60971565aa8510560ab41).code.length);
                    (bool success, bytes memory ret0) = address(0x9008d19f58aabd9ed0d60971565aa8510560ab41).Unresolved_15337bc0(0x20); // call
                }
            }
        }
    }
    
    /// @custom:selector    0x8456cb59
    /// @custom:signature   Unresolved_8456cb59(uint32 arg0) public payable
    /// @param              arg0 ["uint32", "bytes4", "int32"]
    function Unresolved_8456cb59(uint32 arg0) public payable {
        require(0 <= 0x04);
        if (0x04 >= 0x04) {
            uint256 var_e = 0x84 + var_e;
            (bool success, bytes memory ret0) = address(authority).Unresolved_b7009613(msg.sender); // staticcall
        } else {
            (bool success, bytes memory ret0) = address(authority).Unresolved_b7009613(msg.sender); // staticcall
            require(0, CustomError_068ca9d8());
            store_b = 0x010000000000000000000000000000000000000000 | store_b & 0xffffffffffffffffffffff00ffffffffffffffffffffffffffffffffffffffff;
            if (authority.code.length) {
                (bool success, bytes memory ret0) = address(authority).Unresolved_94c7d7ee(msg.sender); // call
            }
            revert();
            require(!uint8(store_b / 0x01000000000000000000000000000000000000000000), CustomError_d93c0665());
            store_b = 0x01000000000000000000000000000000000000000000 | 0xffffffffffffffffffff00ffffffffffffffffffffffffffffffffffffffffff & store_b;
            emit Event_62e78cea(msg.sender);
        }
    }
    
    /// @custom:selector    0xe06e82da
    /// @custom:signature   withdrawReceiver() public view returns (address)
    function withdrawReceiver() public view returns (address) {
        return store_d;
    }
    
    /// @custom:selector    0x06b091f9
    /// @custom:signature   withdrawTokens(address arg0, uint256 arg1) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function withdrawTokens(address arg0, uint256 arg1) public payable {
        require(true);
        require(0 <= 0x04);
        if (0x04 >= 0x04) {
            uint256 var_e = 0x84 + var_e;
            (bool success, bytes memory ret0) = address(authority).Unresolved_b7009613(msg.sender); // staticcall
        } else {
            (bool success, bytes memory ret0) = address(authority).Unresolved_b7009613(msg.sender); // staticcall
            require(0, CustomError_068ca9d8());
            store_b = 0x010000000000000000000000000000000000000000 | store_b & 0xffffffffffffffffffffff00ffffffffffffffffffffffffffffffffffffffff;
            if (authority.code.length) {
                (bool success, bytes memory ret0) = address(authority).Unresolved_94c7d7ee(msg.sender); // call
            }
            revert();
            require(!tauthority, CustomError_3ee5aeb5());
            tauthority = 0x01;
            require(arg0, CustomError_161eb542());
            require(0 - arg1, CustomError_1533de43());
            (bool success, bytes memory ret0) = address(arg0).Unresolved_70a08231(address(this)); // staticcall
            require(success);
            uint256 var_e = var_e + (ret0.length + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
            require(var_e + ret0.length - var_e >= 0x20);
            require(arg1 <= var_p, CustomError_db42144d());
            (bool success, bytes memory ret0) = address(arg0).Unresolved_a9059cbb(store_d, arg1, var_s); // call
            if (success & 0xa9059cbb00000000000000000000000000000000000000000000000000000000 == 0x01) {
                require(success, CustomError_5274afe7());
            } else {
                require(!(!success & 0x01));
                require(success & (!ret0.length & arg0.code.length > 0), CustomError_5274afe7());
            }
            emit Withdraw(msg.sender, arg0, arg1);
            tauthority = 0;
        }
    }
}
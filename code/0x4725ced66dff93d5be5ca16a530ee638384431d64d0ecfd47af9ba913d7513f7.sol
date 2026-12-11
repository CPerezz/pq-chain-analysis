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
    uint256 public constant DELEGATION_TYPEHASH = 115455298075581564184558432148234323240725504225566814874374458102809867102037;
    uint256 public constant DOMAIN_TYPEHASH = 63630494520926674092677056046569304749177344945028501797992170511073678501990;
    uint256 public constant FEATURE_BURNS_ON_BEHALF = 16;
    uint256 public constant FEATURE_DELEGATIONS = 32;
    uint256 public constant FEATURE_DELEGATIONS_ON_BEHALF = 64;
    uint256 public constant FEATURE_EIP2612_PERMITS = 512;
    uint256 public constant FEATURE_EIP3009_RECEPTIONS = 2048;
    uint256 public constant FEATURE_EIP3009_TRANSFERS = 1024;
    uint256 public constant FEATURE_ERC1363_APPROVALS = 256;
    uint256 public constant FEATURE_ERC1363_TRANSFERS = 128;
    uint256 public constant FEATURE_OWN_BURNS = 8;
    uint256 public constant FEATURE_TRANSFERS = 1;
    uint256 public constant FEATURE_TRANSFERS_ON_BEHALF = 2;
    uint256 public constant FEATURE_UNSAFE_TRANSFERS = 4;
    uint256 public constant PERMIT_TYPEHASH = 49955707469362902507454157297736832118868343942642399513960811609542965143241;
    uint256 public constant RECEIVE_WITH_AUTHORIZATION_TYPEHASH = 94352812185613289957720973873769502329187738369062112543760182836747724471784;
    uint256 public constant ROLE_ACCESS_MANAGER = 57896044618658097711785492504343953926634992332820282019728792003956564819968;
    uint256 public constant ROLE_ERC20_RECEIVER = 262144;
    uint256 public constant ROLE_ERC20_SENDER = 524288;
    uint256 public constant ROLE_TOKEN_CREATOR = 65536;
    uint256 public constant ROLE_TOKEN_DESTROYER = 131072;
    uint256 public constant TOKEN_UID = 63916972779270822654674239507340628681864721198760004585515725801341301303403;
    string public constant unresolved_06fdde03 = "Artificial Liquid Intelligence Token";
    uint256 public constant unresolved_313ce567 = 18;
    uint256 public constant unresolved_3644e515 = 14414766171516665972406467940930883327142078759616341569537450583900765291684;
    string public constant unresolved_95d89b41 = "ALI";
    uint256 public constant unresolved_a0cc6a68 = 56306633564104940265533113178924840914391875988752422239815283474255924830823;
    uint256 public constant unresolved_d9169487 = 9744234862922869596605421539056514765632049317526109944573892473740930413609;
    
    bytes32 store_g; // storage slot: 0x01
    bytes store_f; // storage slot: 0x05
    
    mapping(address => bytes32) storage_map_a; // storage slot: 0x00
    mapping(address => uint256) public unresolved_70a08231; // storage slot: 0x02
    mapping(address => address) public votingDelegates; // storage slot: 0x03
    mapping(address => bytes) storage_map_e; // storage slot: 0x04
    mapping(address => bytes32) storage_map_i; // storage slot: 0x06
    mapping(address => mapping(uint256 => bytes32)) storage_map_d; // storage slot: 0x07
    mapping(address => mapping(address => uint256)) storage_map_b; // storage slot: 0x08
    
    event Approval(address, address, uint256, uint256);
    event AuthorizationCanceled(address, bytes32);
    event AuthorizationUsed(address, bytes32);
    event DelegateChanged(address, address, address);
    event Event_8c5be1e5();
    event RoleUpdated(address, address, uint256, uint256);
    event Transfer(address, address, address, uint256);
    event Transfer(address, address, uint256);
    event VotingPowerChanged(address, address, uint256, uint256);
    
    /// @custom:selector    0x3177029f
    /// @custom:signature   approveAndCall(address arg0, uint256 arg1) public payable returns (bool)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function approveAndCall(address arg0, uint256 arg1) public payable returns (bool) {
        require(true);
        require(0x0100 == (0x0100 & storage_map_a[address(this)]), "ERC1363 approvals are disabled");
        require(arg0, "approve to the zero address");
        storage_map_b[msg.sender][arg0] = arg1;
        emit Approval(msg.sender, arg0, storage_map_b[msg.sender][arg0], arg1);
        emit Event_8c5be1e5(msg.sender, arg0, arg1);
        require(arg0.code.length, "EOA spender");
        require(arg0.code.length);
        (bool success, bytes memory ret0) = address(arg0).Unresolved_7b04a2d0{ value: 0 }(msg.sender, arg1); // call
        require(success);
        uint256 var_a = var_a + (ret0.length + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
        require(var_a + ret0.length - var_a >= 0x20);
        require(var_k == (var_k & 0xffffffff00000000000000000000000000000000000000000000000000000000));
        require(0x7b04a2d000000000000000000000000000000000000000000000000000000000 == (var_k & 0xffffffff00000000000000000000000000000000000000000000000000000000), "invalid onApprovalReceived response");
        return true;
    }
    
    /// @custom:selector    0x9dc29fac
    /// @custom:signature   burn(address arg0, uint256 arg1) public view
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function burn(address arg0, uint256 arg1) public view {
        require(true);
        if (0x020000 == (0x020000 & storage_map_a[msg.sender])) {
            require(arg1, "zero value burn");
            require(arg0, "burn from the zero address");
            require(arg1 <= unresolved_70a08231[arg0], "burn amount exceeds balance");
        } else {
            if (msg.sender != arg0 && msg.sender != arg0) {
                if (0x10 == (0x10 & storage_map_a[address(this)])) {
                    require(storage_map_b[arg0][msg.sender] >= arg1, "burn amount exceeds allowance");
                } else {
                    if (0 >= var_m) {
                        revert("\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0");
                    } else {
                        revert("burns on behalf are disabled");
                    }
                }
            }
        }
    }
    
    /// @custom:selector    0xf9cf9271
    /// @custom:signature   delegateWithAuthorization(address arg0, bytes32 arg1, uint256 arg2, uint8 arg3, bytes32 arg4, bytes32 arg5) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["bool", "uint8", "bytes1", "int8"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    /// @param              arg5 ["uint256", "bytes32", "int256"]
    function delegateWithAuthorization(address arg0, bytes32 arg1, uint256 arg2, uint8 arg3, bytes32 arg4, bytes32 arg5) public payable {
        require(true);
        require(arg3 == uint8(arg3));
        require(0x40 == (0x40 & storage_map_a[address(this)]), "delegations on behalf are disabled");
        uint256 var_h = 0xa0 + var_h;
        require(arg5 <= 0x7fffffffffffffffffffffffffffffff5d576e7357a4501ddfe92f46681b20a0, "invalid signature 's' value");
        require(0x1b == uint8(arg3), "invalid signature 'v' value");
        uint256 var_h = var_h + 0x20;
        require(memory[0x20]);
        require(address(var_t), "invalid signature");
        require(block.timestamp < arg2, "signature expired");
        require(!storage_map_d[address(var_t)][arg1].field_0, "invalid nonce");
        storage_map_d[address(var_t)][arg1] = 0x01 | 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00 & storage_map_d[address(var_t)][arg1];
        emit AuthorizationCanceled(address(var_t), arg1);
        unresolved_70a08231[address(var_t)] = unresolved_70a08231[address(var_t)] & 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 | arg0;
        if (unresolved_70a08231[address(var_t)]) {
            if (storage_map_e[unresolved_70a08231[address(var_t)].field_0.field_0] >= 0x01 && (storage_map_e[unresolved_70a08231[address(var_t)].field_0.field_0] - 0x01 < storage_map_e[unresolved_70a08231[address(var_t)].field_0.field_0] && uint192(storage_map_e[unresolved_70a08231[address(var_t)].field_0.field_0][storage_map_e[unresolved_70a08231[address(var_t)].field_0.field_0] - 0x01] / 0x010000000000000000) >= storage_map_e[unresolved_70a08231[address(var_t)].field_0.field_0])) {
                storage_map_e[unresolved_70a08231[address(var_t)].field_0.field_0] += 0x01;
                storage_map_e[unresolved_70a08231[address(var_t)].field_0.field_0][storage_map_e[unresolved_70a08231[address(var_t)].field_0.field_0]] = uint64(var_l) | 0x010000000000000000 * uint192(var_u);
                emit VotingPowerChanged(address(var_t), storage_map_e[unresolved_70a08231[address(var_t)].field_0.field_0].field_0.field_0, uint192(storage_map_e[unresolved_70a08231[address(var_t)].field_0.field_0][storage_map_e[unresolved_70a08231[address(var_t)].field_0.field_0] - 0x01] / 0x010000000000000000), uint192(storage_map_e[unresolved_70a08231[address(var_t)].field_0.field_0][storage_map_e[unresolved_70a08231[address(var_t)].field_0.field_0] - 0x01] / 0x010000000000000000) - storage_map_e[unresolved_70a08231[address(var_t)].field_0.field_0]);
                if (!arg0) {
                    emit DelegateChanged(address(var_t), storage_map_e[unresolved_70a08231[address(var_t)].field_0.field_0].field_0.field_0, arg0);
                } else {
                    if (0 <= ~storage_map_e[arg0]) {
                        storage_map_e[arg0] += 0x01;
                        storage_map_e[arg0][storage_map_e[arg0]] = uint64(var_l) | 0x010000000000000000 * uint192(var_u);
                        emit VotingPowerChanged(address(var_t), arg0, 0, storage_map_e[arg0]);
                        emit DelegateChanged(address(var_t), storage_map_e[arg0].field_0.field_0, arg0);
                    }
                }
            }
        } else {
            emit DelegateChanged(address(var_t), unresolved_70a08231[address(var_t)].field_0.field_0, arg0);
        }
    }
    
    /// @custom:selector    0x64cb8b96
    /// @custom:signature   entireSupplyHistory() public view returns (bytes memory)
    function entireSupplyHistory() public view returns (bytes memory) {
        return abi.encodePacked(0x20, var_e);
    }
    
    /// @custom:selector    0x2b521416
    /// @custom:signature   features() public view returns (uint256)
    function features() public view returns (uint256) {
        var_c = storage_map_a[address(this)];
        return var_c;
    }
    
    /// @custom:selector    0x40c10f19
    /// @custom:signature   mint(address arg0, uint256 arg1) public view
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function mint(address arg0, uint256 arg1) public view {
        require(true);
        require(0x010000 == (0x010000 & storage_map_a[msg.sender]), "access denied");
        require(arg0, "zero address");
        require(store_g + arg1 > store_g, "zero value or arithmetic overflow");
        if (store_g <= ~arg1) {
            require(store_g + arg1 <= 0xffffffffffffffffffffffffffffffffffffffffffffffff, "total supply overflow (uint192)");
        }
    }
    
    /// @custom:selector    0x981b24d0
    /// @custom:signature   totalSupplyAt(uint256 arg0) public view returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function totalSupplyAt(uint256 arg0) public view returns (uint256) {
        require(arg0 < block.number, "block not yet mined");
        if (store_f) {
            if (store_f >= 0x01 && (store_f - 0x01 < store_f && 0 < store_f)) {
                return 0;
            }
        } else {
            return 0;
        }
    }
    
    /// @custom:selector    0x6641d9a0
    /// @custom:signature   totalSupplyHistory(uint256 arg0) public view returns (bytes memory)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function totalSupplyHistory(uint256 arg0) public view returns (bytes memory) {
        require(arg0 < store_f);
        return abi.encodePacked(store_f[arg0].field_0.field_0, uint192(store_f[arg0] / 0x010000000000000000));
    }
    
    /// @custom:selector    0xb66dbdc5
    /// @custom:signature   totalSupplyHistoryLength() public view returns (uint256)
    function totalSupplyHistoryLength() public view returns (uint256) {
        return store_f;
    }
    
    /// @custom:selector    0x1296ee62
    /// @custom:signature   transferAndCall(address arg0, uint256 arg1) public payable returns (bool)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function transferAndCall(address arg0, uint256 arg1) public payable returns (bool) {
        require(true);
        require(0x80 == (0x80 & storage_map_a[address(this)]), "ERC1363 transfers are disabled");
        require(msg.sender, "transfer from the zero address");
        require(arg0, "transfer to the zero address");
        require(msg.sender != arg0, "sender and recipient are the same (_from = _to)");
        require(address(this) != arg0, "invalid recipient (transfer to the token smart contract itself)");
        require(storage_map_b[msg.sender][msg.sender] >= arg1, "transfer amount exceeds allowance");
        require(arg1 <= unresolved_70a08231[msg.sender], "transfer amount exceeds balance");
        if (unresolved_70a08231[msg.sender] >= arg1) {
            unresolved_70a08231[msg.sender] -= arg1;
            if (unresolved_70a08231[arg0] <= ~arg1) {
                unresolved_70a08231[arg0] += arg1;
                if (storage_map_e[votingDelegates[arg0].field_0.field_0] >= 0x01 && (storage_map_e[votingDelegates[arg0].field_0.field_0] - 0x01 < storage_map_e[votingDelegates[arg0].field_0.field_0] && uint192(storage_map_e[votingDelegates[arg0].field_0.field_0][storage_map_e[votingDelegates[arg0].field_0.field_0] - 0x01] / 0x010000000000000000) >= arg1)) {
                    storage_map_e[votingDelegates[arg0].field_0.field_0] += 0x01;
                    storage_map_e[votingDelegates[arg0].field_0.field_0][storage_map_e[votingDelegates[arg0].field_0.field_0]] = uint64(var_i) | 0x010000000000000000 * uint192(var_j);
                    emit VotingPowerChanged(msg.sender, storage_map_e[votingDelegates[arg0].field_0.field_0].field_0.field_0, uint192(storage_map_e[votingDelegates[arg0].field_0.field_0][storage_map_e[votingDelegates[arg0].field_0.field_0] - 0x01] / 0x010000000000000000), uint192(storage_map_e[votingDelegates[arg0].field_0.field_0][storage_map_e[votingDelegates[arg0].field_0.field_0] - 0x01] / 0x010000000000000000) - arg1);
                    if (0 <= ~arg1) {
                        storage_map_e[storage_map_e[votingDelegates[arg0].field_0.field_0].field_0.field_0] += 0x01;
                        storage_map_e[storage_map_e[votingDelegates[arg0].field_0.field_0].field_0.field_0][storage_map_e[storage_map_e[votingDelegates[arg0].field_0.field_0].field_0.field_0]] = uint64(var_i) | 0x010000000000000000 * uint192(var_j);
                        emit VotingPowerChanged(msg.sender, storage_map_e[storage_map_e[votingDelegates[arg0].field_0.field_0].field_0.field_0].field_0.field_0, 0, arg1);
                        emit Transfer(msg.sender, msg.sender, arg0, arg1);
                        emit Transfer(msg.sender, arg0, arg1);
                        require(arg0.code.length, "EOA recipient");
                        require(arg0.code.length);
                        (bool success, bytes memory ret0) = address(arg0).Unresolved_88a7ca5c{ value: 0 }(msg.sender, msg.sender); // call
                        require(success);
                        uint256 var_a = var_a + (ret0.length + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
                        require(var_a + ret0.length - var_a >= 0x20);
                        require(var_i == (var_i & 0xffffffff00000000000000000000000000000000000000000000000000000000));
                        require(0x88a7ca5c00000000000000000000000000000000000000000000000000000000 == (var_i & 0xffffffff00000000000000000000000000000000000000000000000000000000), "invalid onTransferReceived response");
                        return true;
                    }
                }
            }
        }
    }
    
    /// @custom:selector    0x01ffc9a7
    /// @custom:signature   Unresolved_01ffc9a7(uint32 arg0) public pure returns (bool)
    /// @param              arg0 ["uint32", "bytes4", "int32"]
    function Unresolved_01ffc9a7(uint32 arg0) public pure returns (bool) {
        require(arg0 == (arg0 & 0xffffffff00000000000000000000000000000000000000000000000000000000));
        if (0x01ffc9a700000000000000000000000000000000000000000000000000000000 == (arg0 & 0xffffffff00000000000000000000000000000000000000000000000000000000)) {
            return 0x01ffc9a700000000000000000000000000000000000000000000000000000000 == (arg0 & 0xffffffff00000000000000000000000000000000000000000000000000000000);
        } else {
            return 0xbff533ba00000000000000000000000000000000000000000000000000000000 == (arg0 & 0xffffffff00000000000000000000000000000000000000000000000000000000);
        }
    }
    
    /// @custom:selector    0x095ea7b3
    /// @custom:signature   Unresolved_095ea7b3(address arg0, uint256 arg1) public payable returns (bool)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_095ea7b3(address arg0, uint256 arg1) public payable returns (bool) {
        require(true);
        require(arg0, "approve to the zero address");
        storage_map_b[msg.sender][arg0] = arg1;
        emit Approval(msg.sender, arg0, storage_map_b[msg.sender][arg0], arg1);
        emit Event_8c5be1e5(msg.sender, arg0, arg1);
        return true;
    }
    
    /// @custom:selector    0x18160ddd
    /// @custom:signature   Unresolved_18160ddd() public view returns (uint256)
    function Unresolved_18160ddd() public view returns (uint256) {
        return store_g;
    }
    
    /// @custom:selector    0x23b872dd
    /// @custom:signature   Unresolved_23b872dd(address arg0) public pure
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_23b872dd(address arg0) public pure {
        require(true);
    }
    
    /// @custom:selector    0x39509351
    /// @custom:signature   Unresolved_39509351(address arg0, uint256 arg1) public payable returns (bool)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_39509351(address arg0, uint256 arg1) public payable returns (bool) {
        require(true);
        require(storage_map_b[msg.sender][arg0] < storage_map_b[msg.sender][arg0] + arg1, "zero value approval increase or arithmetic overflow");
        if (storage_map_b[msg.sender][arg0] <= ~arg1) {
            require(arg0, "approve to the zero address");
            storage_map_b[msg.sender][arg0] += arg1;
            emit Approval(msg.sender, arg0, storage_map_b[msg.sender][arg0], storage_map_b[msg.sender][arg0] + arg1);
            emit Event_8c5be1e5(msg.sender, arg0, storage_map_b[msg.sender][arg0] + arg1);
            return true;
        }
    }
    
    /// @custom:selector    0x4000aea0
    /// @custom:signature   Unresolved_4000aea0(address arg0, uint256 arg1, uint256 arg2) public payable returns (bool)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    function Unresolved_4000aea0(address arg0, uint256 arg1, uint256 arg2) public payable returns (bool) {
        require(true);
        require(arg2 <= 0xffffffffffffffff);
        if (msg.data[0x04 + arg2] <= 0xffffffffffffffff && !(var_a + (0x3f + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & msg.data[0x04 + arg2] + 0x1f) & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < var_a | var_a + (0x3f + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & msg.data[0x04 + arg2] + 0x1f) & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) > 0xffffffffffffffff)) {
            uint256 var_c = msg.data[0x04 + arg2 + 0x20:0x04 + arg2 + 0x20 + msg.data[0x04 + arg2]];
            require(0x80 == (0x80 & storage_map_a[address(this)]), "ERC1363 transfers are disabled");
            require(msg.sender, "transfer from the zero address");
            require(arg0, "transfer to the zero address");
            require(msg.sender != arg0, "sender and recipient are the same (_from = _to)");
            require(address(this) != arg0, "invalid recipient (transfer to the token smart contract itself)");
            require(storage_map_b[msg.sender][msg.sender] >= arg1, "transfer amount exceeds allowance");
            require(arg1 <= unresolved_70a08231[msg.sender], "transfer amount exceeds balance");
            if (unresolved_70a08231[msg.sender] >= arg1) {
                unresolved_70a08231[msg.sender] -= arg1;
                if (unresolved_70a08231[arg0] <= ~arg1) {
                    unresolved_70a08231[arg0] += arg1;
                    if (storage_map_e[votingDelegates[arg0].field_0.field_0] >= 0x01 && (storage_map_e[votingDelegates[arg0].field_0.field_0] - 0x01 < storage_map_e[votingDelegates[arg0].field_0.field_0] && uint192(storage_map_e[votingDelegates[arg0].field_0.field_0][storage_map_e[votingDelegates[arg0].field_0.field_0] - 0x01] / 0x010000000000000000) >= arg1)) {
                        storage_map_e[votingDelegates[arg0].field_0.field_0] += 0x01;
                        storage_map_e[votingDelegates[arg0].field_0.field_0][storage_map_e[votingDelegates[arg0].field_0.field_0]] = uint64(var_j) | 0x010000000000000000 * uint192(var_c);
                        emit VotingPowerChanged(msg.sender, storage_map_e[votingDelegates[arg0].field_0.field_0].field_0.field_0, uint192(storage_map_e[votingDelegates[arg0].field_0.field_0][storage_map_e[votingDelegates[arg0].field_0.field_0] - 0x01] / 0x010000000000000000), uint192(storage_map_e[votingDelegates[arg0].field_0.field_0][storage_map_e[votingDelegates[arg0].field_0.field_0] - 0x01] / 0x010000000000000000) - arg1);
                        if (0 <= ~arg1) {
                            storage_map_e[storage_map_e[votingDelegates[arg0].field_0.field_0].field_0.field_0] += 0x01;
                            storage_map_e[storage_map_e[votingDelegates[arg0].field_0.field_0].field_0.field_0][storage_map_e[storage_map_e[votingDelegates[arg0].field_0.field_0].field_0.field_0]] = uint64(var_j) | 0x010000000000000000 * uint192(var_c);
                            emit VotingPowerChanged(msg.sender, storage_map_e[storage_map_e[votingDelegates[arg0].field_0.field_0].field_0.field_0].field_0.field_0, 0, arg1);
                            emit Transfer(msg.sender, msg.sender, arg0, arg1);
                            emit Transfer(msg.sender, arg0, arg1);
                            require(arg0.code.length, "EOA recipient");
                            require(arg0.code.length);
                            (bool success, bytes memory ret0) = address(arg0).Unresolved_88a7ca5c{ value: 0 }(msg.sender, msg.sender); // call
                            require(success);
                            uint256 var_a = var_a + (ret0.length + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
                            require(var_a + ret0.length - var_a >= 0x20);
                            require(var_j == (var_j & 0xffffffff00000000000000000000000000000000000000000000000000000000));
                            require(0x88a7ca5c00000000000000000000000000000000000000000000000000000000 == (var_j & 0xffffffff00000000000000000000000000000000000000000000000000000000), "invalid onTransferReceived response");
                            return true;
                        }
                    }
                }
            }
        }
    }
    
    /// @custom:selector    0x59b961ef
    /// @custom:signature   Unresolved_59b961ef(address arg0) public pure
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_59b961ef(address arg0) public pure {
        require(true);
    }
    
    /// @custom:selector    0x5a049a70
    /// @custom:signature   Unresolved_5a049a70(address arg0, uint256 arg1, bool arg2, uint256 arg3, uint256 arg4) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["bool", "uint8", "bytes1", "int8"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    function Unresolved_5a049a70(address arg0, uint256 arg1, bool arg2, uint256 arg3, uint256 arg4) public payable {
        require(true);
        require(arg2 == uint8(arg2));
        uint256 var_e = 0x80 + var_e;
        require(arg4 <= 0x7fffffffffffffffffffffffffffffff5d576e7357a4501ddfe92f46681b20a0, "invalid signature 's' value");
        require(0x1b == uint8(arg2), "invalid signature 'v' value");
        uint256 var_e = var_e + 0x20;
        require(memory[0x20]);
        require(address(var_q), "invalid signature");
        require(address(var_q) == arg0, "invalid signature");
        require(!storage_map_d[arg0][arg1].field_0, "invalid nonce");
        storage_map_d[arg0][arg1] = 0x01 | 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00 & storage_map_d[arg0][arg1];
        if (!0x01) {
            emit AuthorizationUsed(arg0, arg1);
        } else {
            emit AuthorizationCanceled(arg0, arg1);
        }
    }
    
    /// @custom:selector    0x5c19a95c
    /// @custom:signature   Unresolved_5c19a95c(address arg0) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_5c19a95c(address arg0) public payable {
        require(true);
        require(0x20 == (0x20 & storage_map_a[address(this)]), "delegations are disabled");
        unresolved_70a08231[msg.sender] = unresolved_70a08231[msg.sender] & 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 | arg0;
        if (unresolved_70a08231[msg.sender]) {
            if (storage_map_e[unresolved_70a08231[msg.sender].field_0.field_0] >= 0x01 && (storage_map_e[unresolved_70a08231[msg.sender].field_0.field_0] - 0x01 < storage_map_e[unresolved_70a08231[msg.sender].field_0.field_0] && uint192(storage_map_e[unresolved_70a08231[msg.sender].field_0.field_0][storage_map_e[unresolved_70a08231[msg.sender].field_0.field_0] - 0x01] / 0x010000000000000000) >= storage_map_e[unresolved_70a08231[msg.sender].field_0.field_0])) {
                storage_map_e[unresolved_70a08231[msg.sender].field_0.field_0] += 0x01;
                storage_map_e[unresolved_70a08231[msg.sender].field_0.field_0][storage_map_e[unresolved_70a08231[msg.sender].field_0.field_0]] = uint64(var_f) | 0x010000000000000000 * uint192(var_g);
                emit VotingPowerChanged(msg.sender, storage_map_e[unresolved_70a08231[msg.sender].field_0.field_0].field_0.field_0, uint192(storage_map_e[unresolved_70a08231[msg.sender].field_0.field_0][storage_map_e[unresolved_70a08231[msg.sender].field_0.field_0] - 0x01] / 0x010000000000000000), uint192(storage_map_e[unresolved_70a08231[msg.sender].field_0.field_0][storage_map_e[unresolved_70a08231[msg.sender].field_0.field_0] - 0x01] / 0x010000000000000000) - storage_map_e[unresolved_70a08231[msg.sender].field_0.field_0]);
                if (!arg0) {
                    emit DelegateChanged(msg.sender, storage_map_e[unresolved_70a08231[msg.sender].field_0.field_0].field_0.field_0, arg0);
                } else {
                    if (0 <= ~storage_map_e[arg0]) {
                        storage_map_e[arg0] += 0x01;
                        storage_map_e[arg0][storage_map_e[arg0]] = uint64(var_f) | 0x010000000000000000 * uint192(var_g);
                        emit VotingPowerChanged(msg.sender, arg0, 0, storage_map_e[arg0]);
                        emit DelegateChanged(msg.sender, storage_map_e[arg0].field_0.field_0, arg0);
                    }
                }
            }
        } else {
            emit DelegateChanged(msg.sender, unresolved_70a08231[msg.sender].field_0.field_0, arg0);
        }
    }
    
    /// @custom:selector    0x725f3626
    /// @custom:signature   Unresolved_725f3626(uint0 arg0) public view returns (bool)
    /// @param              arg0 ["uint0", "bytes0", "int0"]
    function Unresolved_725f3626(uint0 arg0) public view returns (bool) {
        return arg0 == (arg0 & storage_map_a[address(this)]);
    }
    
    /// @custom:selector    0x7ecebe00
    /// @custom:signature   Unresolved_7ecebe00(address arg0) public view returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_7ecebe00(address arg0) public view returns (uint256) {
        require(true);
        return storage_map_i[arg0];
    }
    
    /// @custom:selector    0xa457c2d7
    /// @custom:signature   Unresolved_a457c2d7(address arg0, uint256 arg1) public payable returns (bool)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_a457c2d7(address arg0, uint256 arg1) public payable returns (bool) {
        require(true);
        require(arg1, "zero value approval decrease");
        require(storage_map_b[msg.sender][arg0] >= arg1, "ERC20: decreased allowance below zero");
        if (storage_map_b[msg.sender][arg0] >= arg1) {
            require(arg0, "approve to the zero address");
            storage_map_b[msg.sender][arg0] -= arg1;
            emit Approval(msg.sender, arg0, storage_map_b[msg.sender][arg0], storage_map_b[msg.sender][arg0] - arg1);
            emit Event_8c5be1e5(msg.sender, arg0, storage_map_b[msg.sender][arg0] - arg1);
            return true;
        }
    }
    
    /// @custom:selector    0xa9059cbb
    /// @custom:signature   Unresolved_a9059cbb(address arg0, uint256 arg1) public payable returns (bool)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_a9059cbb(address arg0, uint256 arg1) public payable returns (bool) {
        require(true);
        if (0x04 != (0x04 & storage_map_a[address(this)])) {
            require(msg.sender, "transfer from the zero address");
            require(arg0, "transfer to the zero address");
            require(msg.sender != arg0, "sender and recipient are the same (_from = _to)");
            require(address(this) != arg0, "invalid recipient (transfer to the token smart contract itself)");
            if (arg1) {
                if (storage_map_b[msg.sender][msg.sender] >= arg1) {
                    revert("transfer amount exceeds balance");
                } else {
                    revert("transfer amount exceeds allowance");
                }
            } else {
                emit Transfer(msg.sender, arg0, arg1);
                if (arg0.code.length) {
                    require(arg0.code.length);
                    (bool success, bytes memory ret0) = address(arg0).Unresolved_88a7ca5c{ value: 0 }(msg.sender); // call
                    require(success);
                    uint256 var_c = var_c + (ret0.length + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
                    require(var_c + ret0.length - var_c >= 0x20);
                    require(var_m == (var_m & 0xffffffff00000000000000000000000000000000000000000000000000000000));
                    require(0x88a7ca5c00000000000000000000000000000000000000000000000000000000 == (var_m & 0xffffffff00000000000000000000000000000000000000000000000000000000), "invalid onTransferReceived response");
                }
                return true;
            }
        } else {
            if (0x02 == (0x02 & storage_map_a[address(this)])) {
                require(msg.sender, "transfer from the zero address");
                require(arg0, "transfer to the zero address");
                require(msg.sender != arg0, "sender and recipient are the same (_from = _to)");
                require(address(this) != arg0, "invalid recipient (transfer to the token smart contract itself)");
                if (arg1) {
                    require(storage_map_b[msg.sender][msg.sender] >= arg1, "transfer amount exceeds allowance");
                    require(arg1 <= unresolved_70a08231[msg.sender], "transfer amount exceeds balance");
                    if (unresolved_70a08231[msg.sender] >= arg1) {
                        unresolved_70a08231[msg.sender] -= arg1;
                        if (unresolved_70a08231[arg0] <= ~arg1) {
                            unresolved_70a08231[arg0] += arg1;
                            if (arg1) {
                                if (storage_map_e[votingDelegates[arg0].field_0.field_0] >= 0x01 && (storage_map_e[votingDelegates[arg0].field_0.field_0] - 0x01 < storage_map_e[votingDelegates[arg0].field_0.field_0] && uint192(storage_map_e[votingDelegates[arg0].field_0.field_0][storage_map_e[votingDelegates[arg0].field_0.field_0] - 0x01] / 0x010000000000000000) >= arg1)) {
                                    storage_map_e[votingDelegates[arg0].field_0.field_0] += 0x01;
                                    storage_map_e[votingDelegates[arg0].field_0.field_0][storage_map_e[votingDelegates[arg0].field_0.field_0]] = uint64(var_m) | 0x010000000000000000 * uint192(var_p);
                                    emit VotingPowerChanged(msg.sender, storage_map_e[votingDelegates[arg0].field_0.field_0].field_0.field_0, uint192(storage_map_e[votingDelegates[arg0].field_0.field_0][storage_map_e[votingDelegates[arg0].field_0.field_0] - 0x01] / 0x010000000000000000), uint192(storage_map_e[votingDelegates[arg0].field_0.field_0][storage_map_e[votingDelegates[arg0].field_0.field_0] - 0x01] / 0x010000000000000000) - arg1);
                                    if (!storage_map_e[votingDelegates[arg0].field_0.field_0].field_0.field_0) {
                                        emit Transfer(msg.sender, msg.sender, arg0, arg1);
                                        emit Transfer(msg.sender, arg0, arg1);
                                        return true;
                                    } else {
                                        if (0 <= ~arg1) {
                                            storage_map_e[storage_map_e[votingDelegates[arg0].field_0.field_0].field_0.field_0] += 0x01;
                                            storage_map_e[storage_map_e[votingDelegates[arg0].field_0.field_0].field_0.field_0][storage_map_e[storage_map_e[votingDelegates[arg0].field_0.field_0].field_0.field_0]] = uint64(var_m) | 0x010000000000000000 * uint192(var_p);
                                            emit VotingPowerChanged(msg.sender, storage_map_e[storage_map_e[votingDelegates[arg0].field_0.field_0].field_0.field_0].field_0.field_0, 0, arg1);
                                            emit Transfer(msg.sender, msg.sender, arg0, arg1);
                                            emit Transfer(msg.sender, arg0, arg1);
                                            return true;
                                        }
                                    }
                                }
                            } else {
                                emit Transfer(msg.sender, msg.sender, arg0, arg1);
                                emit Transfer(msg.sender, arg0, arg1);
                                return true;
                            }
                        }
                    }
                } else {
                    emit Transfer(msg.sender, arg0, arg1);
                    return true;
                }
            } else {
                require(0 < var_m, "\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0");
            }
        }
    }
    
    /// @custom:selector    0xae5b102e
    /// @custom:signature   Unresolved_ae5b102e(address arg0, uint0 arg1) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint0", "bytes0", "int0"]
    function Unresolved_ae5b102e(address arg0, uint0 arg1) public payable {
        require(true);
        require(0x8000000000000000000000000000000000000000000000000000000000000000 == (0x8000000000000000000000000000000000000000000000000000000000000000 & storage_map_a[msg.sender]), "access denied");
        storage_map_a[arg0] = (arg1 & storage_map_a[arg0] | storage_map_a[arg0]) & (storage_map_a[arg0] & (arg1 ^ type(uint256).max) ^ type(uint256).max);
        emit RoleUpdated(msg.sender, arg0, arg1, (arg1 & storage_map_a[arg0] | storage_map_a[arg0]) & (storage_map_a[arg0] & (arg1 ^ type(uint256).max) ^ type(uint256).max));
    }
    
    /// @custom:selector    0xb88d4fde
    /// @custom:signature   Unresolved_b88d4fde(address arg0) public pure
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_b88d4fde(address arg0) public pure {
        require(true);
    }
    
    /// @custom:selector    0xc1d34b89
    /// @custom:signature   Unresolved_c1d34b89(address arg0) public pure
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_c1d34b89(address arg0) public pure {
        require(true);
    }
    
    /// @custom:selector    0xc688d693
    /// @custom:signature   Unresolved_c688d693(address arg0, uint0 arg1) public view returns (bool)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint0", "bytes0", "int0"]
    function Unresolved_c688d693(address arg0, uint0 arg1) public view returns (bool) {
        require(true);
        return arg1 == (arg1 & storage_map_a[arg0]);
    }
    
    /// @custom:selector    0xcae9ca51
    /// @custom:signature   Unresolved_cae9ca51(address arg0, uint256 arg1, uint256 arg2) public payable returns (bool)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    function Unresolved_cae9ca51(address arg0, uint256 arg1, uint256 arg2) public payable returns (bool) {
        require(true);
        require(arg2 <= 0xffffffffffffffff);
        if (msg.data[0x04 + arg2] <= 0xffffffffffffffff && !(var_a + (0x3f + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & msg.data[0x04 + arg2] + 0x1f) & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < var_a | var_a + (0x3f + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & msg.data[0x04 + arg2] + 0x1f) & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) > 0xffffffffffffffff)) {
            require(0x0100 == (0x0100 & storage_map_a[address(this)]), "ERC1363 approvals are disabled");
            require(arg0, "approve to the zero address");
            storage_map_b[msg.sender][arg0] = arg1;
            emit Approval(msg.sender, arg0, storage_map_b[msg.sender][arg0], arg1);
            emit Event_8c5be1e5(msg.sender, arg0, arg1);
            require(arg0.code.length, "EOA spender");
            require(arg0.code.length);
            (bool success, bytes memory ret0) = address(arg0).Unresolved_7b04a2d0{ value: 0 }(msg.sender, arg1); // call
            require(success);
            uint256 var_a = var_a + (ret0.length + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
            require(var_a + ret0.length - var_a >= 0x20);
            require(var_l == (var_l & 0xffffffff00000000000000000000000000000000000000000000000000000000));
            require(0x7b04a2d000000000000000000000000000000000000000000000000000000000 == (var_l & 0xffffffff00000000000000000000000000000000000000000000000000000000), "invalid onApprovalReceived response");
            return true;
        }
    }
    
    /// @custom:selector    0xd505accf
    /// @custom:signature   Unresolved_d505accf(address arg0) public pure
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_d505accf(address arg0) public pure {
        require(true);
    }
    
    /// @custom:selector    0xd5bb7f67
    /// @custom:signature   Unresolved_d5bb7f67(uint0 arg0) public payable
    /// @param              arg0 ["uint0", "bytes0", "int0"]
    function Unresolved_d5bb7f67(uint0 arg0) public payable {
        require(0x8000000000000000000000000000000000000000000000000000000000000000 == (0x8000000000000000000000000000000000000000000000000000000000000000 & storage_map_a[msg.sender]), "access denied");
        storage_map_a[address(this)] = (arg0 & storage_map_a[address(this)] | storage_map_a[address(this)]) & (storage_map_a[address(this)] & (arg0 ^ type(uint256).max) ^ type(uint256).max);
        emit RoleUpdated(msg.sender, address(this), arg0, (arg0 & storage_map_a[address(this)] | storage_map_a[address(this)]) & (storage_map_a[address(this)] & (arg0 ^ type(uint256).max) ^ type(uint256).max));
    }
    
    /// @custom:selector    0xd8fbe994
    /// @custom:signature   Unresolved_d8fbe994(address arg0) public pure
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_d8fbe994(address arg0) public pure {
        require(true);
    }
    
    /// @custom:selector    0xdd62ed3e
    /// @custom:signature   Unresolved_dd62ed3e(address arg0) public pure
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_dd62ed3e(address arg0) public pure {
        require(true);
    }
    
    /// @custom:selector    0xe3ee160e
    /// @custom:signature   Unresolved_e3ee160e(address arg0) public pure
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_e3ee160e(address arg0) public pure {
        require(true);
    }
    
    /// @custom:selector    0xe94a0102
    /// @custom:signature   Unresolved_e94a0102(address arg0, uint256 arg1) public view returns (bool)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_e94a0102(address arg0, uint256 arg1) public view returns (bool) {
        require(true);
        return storage_map_d[arg0][arg1].field_0;
    }
    
    /// @custom:selector    0xef55bec6
    /// @custom:signature   Unresolved_ef55bec6(address arg0) public pure
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_ef55bec6(address arg0) public pure {
        require(true);
    }
    
    /// @custom:selector    0xf822d5aa
    /// @custom:signature   Unresolved_f822d5aa(address arg0, uint256 arg1, uint0 arg2) public view returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint0", "bytes0", "int0"]
    function Unresolved_f822d5aa(address arg0, uint256 arg1, uint0 arg2) public view returns (uint256) {
        require(true);
        return (arg2 & storage_map_a[arg0] | arg1) & (storage_map_a[arg0] & (arg2 ^ type(uint256).max) ^ type(uint256).max);
    }
    
    /// @custom:selector    0xfcc2c078
    /// @custom:signature   Unresolved_fcc2c078(uint0 arg0) public view returns (bool)
    /// @param              arg0 ["uint0", "bytes0", "int0"]
    function Unresolved_fcc2c078(uint0 arg0) public view returns (bool) {
        return arg0 == (arg0 & storage_map_a[msg.sender]);
    }
    
    /// @custom:selector    0x74d5e100
    /// @custom:signature   userRoles(address arg0) public view returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function userRoles(address arg0) public view returns (uint256) {
        require(true);
        return storage_map_a[arg0];
    }
    
    /// @custom:selector    0x94f4f930
    /// @custom:signature   votingPowerAt(address arg0, uint256 arg1) public view returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function votingPowerAt(address arg0, uint256 arg1) public view returns (uint256) {
        require(true);
        require(arg1 < block.number, "block not yet mined");
        if (storage_map_e[arg0]) {
            if (storage_map_e[arg0] >= 0x01 && (storage_map_e[arg0] - 0x01 < storage_map_e[arg0] && 0 < storage_map_e[arg0])) {
                return 0;
            }
        } else {
            return 0;
        }
    }
    
    /// @custom:selector    0x7fd491b0
    /// @custom:signature   votingPowerHistory(address arg0, uint256 arg1) public view returns (bytes memory)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function votingPowerHistory(address arg0, uint256 arg1) public view returns (bytes memory) {
        require(true);
        require(arg1 < storage_map_e[arg0]);
        return abi.encodePacked(storage_map_e[arg0][arg1].field_0.field_0, uint192(storage_map_e[arg0][arg1] / 0x010000000000000000));
    }
    
    /// @custom:selector    0x87793f3e
    /// @custom:signature   votingPowerHistoryLength(address arg0) public view returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function votingPowerHistoryLength(address arg0) public view returns (uint256) {
        require(true);
        return storage_map_e[arg0];
    }
    
    /// @custom:selector    0x7815ef0c
    /// @custom:signature   votingPowerHistoryOf(address arg0) public view returns (bytes memory)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function votingPowerHistoryOf(address arg0) public view returns (bytes memory) {
        require(true);
        return abi.encodePacked(0x20, var_g);
    }
    
    /// @custom:selector    0xbcc3f3bd
    /// @custom:signature   votingPowerOf(address arg0) public view returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function votingPowerOf(address arg0) public view returns (uint256) {
        require(true);
        if (!storage_map_e[arg0]) {
            return 0;
        } else {
            if (storage_map_e[arg0] >= 0x01 && storage_map_e[arg0] - 0x01 < storage_map_e[arg0]) {
                return uint192(storage_map_e[arg0][storage_map_e[arg0] - 0x01] / 0x010000000000000000);
            }
        }
    }
}
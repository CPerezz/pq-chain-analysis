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
    uint256 public constant MINIMUM_LIQUIDITY = 1000;
    uint256 public constant PERMIT_TYPEHASH = 49955707469362902507454157297736832118868343942642399513960811609542965143241;
    string public constant unresolved_06fdde03 = "Miniswap";
    uint256 public constant unresolved_313ce567 = 18;
    string public constant unresolved_95d89b41 = "MINI";
    uint256 public constant unresolved_c45a0155 = 197413813444278152727602290983991058116603058799;
    
    bytes32 store_h; // storage slot: 0x00
    bytes32 store_v; // storage slot: 0x03
    address public miner; // storage slot: 0x05
    bytes32 store_m; // storage slot: 0x05
    address public unresolved_0dfe1681; // storage slot: 0x06
    bytes32 store_n; // storage slot: 0x06
    address public token1; // storage slot: 0x07
    bytes32 store_o; // storage slot: 0x07
    address public MINI; // storage slot: 0x08
    bytes32 store_p; // storage slot: 0x08
    address public feeTemp; // storage slot: 0x09
    bytes32 store_q; // storage slot: 0x09
    bytes32 store_j; // storage slot: 0x0b
    bytes store_e; // storage slot: 0x0c
    uint112 store_f; // storage slot: 0x0c
    bytes32 store_r; // storage slot: 0x0d
    bytes32 store_s; // storage slot: 0x0e
    bytes32 store_g; // storage slot: 0x0f
    uint256 store_d; // storage slot: 0x10
    
    mapping(address => uint256) public unresolved_70a08231; // storage slot: 0x01
    mapping(address => mapping(address => uint256)) public unresolved_dd62ed3e; // storage slot: 0x02
    mapping(address => uint256) public unresolved_7ecebe00; // storage slot: 0x04
    mapping(address => bytes32) storage_map_l; // storage slot: 0x0a
    
    event Event_8c5be1e5();
    event Sync(uint112, uint112);
    event Transfer(address, address, uint256);
    
    /// @custom:selector    0x89afcb44
    /// @custom:signature   burn(address arg0) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function burn(address arg0) public payable {
        if (msg.sender == miner) {
            require(unresolved_0dfe1681.code.length);
            (bool success, bytes memory ret0) = address(unresolved_0dfe1681).Unresolved_70a08231(address(this)); // staticcall
            require(success);
            require(ret0.length >= 0x20);
            require(token1.code.length);
            (bool success, bytes memory ret0) = address(token1).Unresolved_70a08231(address(this)); // staticcall
            require(success);
            require(ret0.length >= 0x20);
            require(address(0x2294577031f113df4782b881cf0b140e94209a6f).code.length);
            (bool success, bytes memory ret0) = address(0x2294577031f113df4782b881cf0b140e94209a6f).feeTo(); // staticcall
            require(success);
            require(ret0.length >= 0x20);
        } else {
            require(0x01 == store_d, "Miniswap: LOCKED");
            store_d = 0;
            require(unresolved_0dfe1681.code.length);
            (bool success, bytes memory ret0) = address(unresolved_0dfe1681).Unresolved_70a08231(address(this)); // staticcall
            require(success);
            require(ret0.length >= 0x20);
            require(token1.code.length);
            (bool success, bytes memory ret0) = address(token1).Unresolved_70a08231(address(this)); // staticcall
            require(success);
            require(ret0.length >= 0x20);
            require(address(0x2294577031f113df4782b881cf0b140e94209a6f).code.length);
            (bool success, bytes memory ret0) = address(0x2294577031f113df4782b881cf0b140e94209a6f).feeTo(); // staticcall
            require(success);
            require(ret0.length >= 0x20);
            if (address(var_f) && uint112(store_e / 0x010000000000000000000000000000)) {
                require(store_f * uint112(store_e / 0x010000000000000000000000000000) / uint112(store_e / 0x010000000000000000000000000000) == store_f, "ds-math-mul-overflow");
                if (store_f * uint112(store_e / 0x010000000000000000000000000000) / 0x02 + 0x01 < store_f * uint112(store_e / 0x010000000000000000000000000000) && (store_f * uint112(store_e / 0x010000000000000000000000000000) / 0x02 + 0x01 && store_g > 0x03 && (store_g / 0x02 + 0x01 < store_g && (store_g / 0x02 + 0x01 && (store_g / (store_g / 0x02 + 0x01) + (store_g / 0x02 + 0x01)) / 0x02 >= store_g / 0x02 + 0x01)))) {
                    require(store_f * uint112(store_e / 0x010000000000000000000000000000) / 0x02 + 0x01 - (store_g / 0x02 + 0x01) <= store_f * uint112(store_e / 0x010000000000000000000000000000) / 0x02 + 0x01, "ds-math-sub-underflow");
                    if (store_f * uint112(store_e / 0x010000000000000000000000000000) / 0x02 + 0x01 - (store_g / 0x02 + 0x01)) {
                        require(store_h * (store_f * uint112(store_e / 0x010000000000000000000000000000) / 0x02 + 0x01 - (store_g / 0x02 + 0x01)) / (store_f * uint112(store_e / 0x010000000000000000000000000000) / 0x02 + 0x01 - (store_g / 0x02 + 0x01)) == store_h, "ds-math-mul-overflow");
                        require(!0x05, "ds-math-mul-overflow");
                        require(!0x05, "ds-math-mul-overflow");
                        require(store_g / 0x02 + 0x01 >= 0, "ds-math-add-overflow");
                        require(!(store_g / 0x02 + 0x01), "ds-math-add-overflow");
                    }
                }
            }
        }
    }
    
    /// @custom:selector    0x8d7cf63a
    /// @custom:signature   getMineFeeAmount(address arg0) public payable returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function getMineFeeAmount(address arg0) public payable returns (uint256) {
        if (store_j) {
            require(MINI.code.length);
            (bool success, bytes memory ret0) = address(MINI).Unresolved_70a08231(feeTemp); // staticcall
            require(success);
            require(ret0.length >= 0x20);
            require(store_j + 0x01 >= store_j, "ds-math-add-overflow");
            require(store_j + 0x01 - storage_map_l[arg0] <= store_j + 0x01, "ds-math-sub-underflow");
            require(var_f, "ds-math-mul-overflow");
            require(!var_f, "ds-math-mul-overflow");
        } else {
            return 0;
        }
    }
    
    /// @custom:selector    0xf8c8765e
    /// @custom:signature   initialize(address arg0, address arg1, address arg2, address arg3) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg2 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg3 ["address", "uint160", "bytes20", "int160"]
    function initialize(address arg0, address arg1, address arg2, address arg3) public payable {
        require(0x2294577031f113df4782b881cf0b140e94209a6f == msg.sender, "Miniswap: FORBIDDEN");
        store_m = 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_m | arg0;
        store_n = 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_n | arg2;
        store_o = 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_o | arg3;
        store_p = 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_p | arg1;
        bytes32 var_a = 0x01ea + (var_a + 0x20) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0;
        uint256 var_a = (0x01ea + (var_a + 0x20) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) + 0x48;
        assembly { addr := create2(0, var_a + 0x20, var_g, keccak256(memory[0x20 + var_a:0x20 + var_a + var_g])) }
        store_q = address(245) | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_q;
    }
    
    /// @custom:selector    0x7464fc3d
    /// @custom:signature   kLast() public view returns (uint256)
    function kLast() public view returns (uint256) {
        return store_g;
    }
    
    /// @custom:selector    0x5909c0d5
    /// @custom:signature   price0CumulativeLast() public view returns (uint256)
    function price0CumulativeLast() public view returns (uint256) {
        return store_r;
    }
    
    /// @custom:selector    0x5a3d5493
    /// @custom:signature   price1CumulativeLast() public view returns (uint256)
    function price1CumulativeLast() public view returns (uint256) {
        return store_s;
    }
    
    /// @custom:selector    0xbc25cf77
    /// @custom:signature   skim(address arg0) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function skim(address arg0) public payable {
        if (msg.sender == miner) {
            require(unresolved_0dfe1681.code.length);
        } else {
            require(0x01 == store_d, "Miniswap: LOCKED");
            store_d = 0;
            require(unresolved_0dfe1681.code.length);
            (bool success, bytes memory ret0) = address(unresolved_0dfe1681).Unresolved_70a08231(address(this)); // staticcall
            require(success);
            require(ret0.length >= 0x20);
            require(var_d - store_f <= var_d, "ds-math-sub-underflow");
            uint256 var_c = 0x40 + var_c;
            (bool success, bytes memory ret0) = address(unresolved_0dfe1681).Unresolved_00000000{ value: 0 }(var_l); // call
            if (ret0.length == 0) {
                if (!success) {
                    require(success, "Miniswap: TRANSFER_FAILED");
                    require(token1.code.length);
                } else {
                    if (var_o) {
                        require(var_o >= 0x20);
                    }
                }
            } else {
                require(!success, "Miniswap: TRANSFER_FAILED");
                require(success, "Miniswap: TRANSFER_FAILED");
                require(token1.code.length);
            }
        }
    }
    
    /// @custom:selector    0xfff6cae9
    /// @custom:signature   sync() public payable
    function sync() public payable {
        if (msg.sender == miner) {
            require(unresolved_0dfe1681.code.length);
            (bool success, bytes memory ret0) = address(unresolved_0dfe1681).Unresolved_70a08231(address(this)); // staticcall
            require(success);
            require(ret0.length >= 0x20);
            require(token1.code.length);
            (bool success, bytes memory ret0) = address(token1).Unresolved_70a08231(address(this)); // staticcall
            require(success);
            require(ret0.length >= 0x20);
            require(var_d <= 0xffffffffffffffffffffffffffff, "Miniswap: OVERFLOW");
            if (!uint32(uint32(block.timestamp) - uint32(store_e / 0x0100000000000000000000000000000000000000000000000000000000))) {
                store_e = uint32(block.timestamp) * 0x0100000000000000000000000000000000000000000000000000000000 | uint224(0x010000000000000000000000000000 * uint112(var_d) | 0xffffffff0000000000000000000000000000ffffffffffffffffffffffffffff & (uint112(var_d) | 0xffffffffffffffffffffffffffffffffffff0000000000000000000000000000 & store_e));
                emit Sync(uint112(uint32(block.timestamp) * 0x0100000000000000000000000000000000000000000000000000000000 | uint224(0x010000000000000000000000000000 * uint112(var_d) | 0xffffffff0000000000000000000000000000ffffffffffffffffffffffffffff & (uint112(var_d) | 0xffffffffffffffffffffffffffffffffffff0000000000000000000000000000 & store_e))), uint112((uint32(block.timestamp) * 0x0100000000000000000000000000000000000000000000000000000000 | uint224(0x010000000000000000000000000000 * uint112(var_d) | 0xffffffff0000000000000000000000000000ffffffffffffffffffffffffffff & (uint112(var_d) | 0xffffffffffffffffffffffffffffffffffff0000000000000000000000000000 & store_e))) / 0x010000000000000000000000000000));
            }
        } else {
            require(0x01 == store_d, "Miniswap: LOCKED");
            store_d = 0;
            require(unresolved_0dfe1681.code.length);
            (bool success, bytes memory ret0) = address(unresolved_0dfe1681).Unresolved_70a08231(address(this), 0x12); // staticcall
            require(success);
            require(ret0.length >= 0x20);
            require(token1.code.length);
            (bool success, bytes memory ret0) = address(token1).Unresolved_70a08231(address(this), 0x12); // staticcall
            require(success);
            require(ret0.length >= 0x20);
            require(var_d <= 0xffffffffffffffffffffffffffff, "Miniswap: OVERFLOW");
            if (!uint32(uint32(block.timestamp) - uint32(store_e / 0x0100000000000000000000000000000000000000000000000000000000))) {
                if (!uint32(uint32(block.timestamp) - uint32(store_e / 0x0100000000000000000000000000000000000000000000000000000000))) {
                    if (!uint32(uint32(block.timestamp) - uint32(store_e / 0x0100000000000000000000000000000000000000000000000000000000))) {
                        store_e = uint32(block.timestamp) * 0x0100000000000000000000000000000000000000000000000000000000 | uint224(0x010000000000000000000000000000 * uint112(var_d) | 0xffffffff0000000000000000000000000000ffffffffffffffffffffffffffff & (uint112(var_d) | 0xffffffffffffffffffffffffffffffffffff0000000000000000000000000000 & store_e));
                        emit Sync(uint112(uint32(block.timestamp) * 0x0100000000000000000000000000000000000000000000000000000000 | uint224(0x010000000000000000000000000000 * uint112(var_d) | 0xffffffff0000000000000000000000000000ffffffffffffffffffffffffffff & (uint112(var_d) | 0xffffffffffffffffffffffffffffffffffff0000000000000000000000000000 & store_e))), uint112((uint32(block.timestamp) * 0x0100000000000000000000000000000000000000000000000000000000 | uint224(0x010000000000000000000000000000 * uint112(var_d) | 0xffffffff0000000000000000000000000000ffffffffffffffffffffffffffff & (uint112(var_d) | 0xffffffffffffffffffffffffffffffffffff0000000000000000000000000000 & store_e))) / 0x010000000000000000000000000000));
                        store_d = 0x01;
                    }
                } else {
                    store_e = uint32(block.timestamp) * 0x0100000000000000000000000000000000000000000000000000000000 | uint224(0x010000000000000000000000000000 * uint112(var_d) | 0xffffffff0000000000000000000000000000ffffffffffffffffffffffffffff & (uint112(var_d) | 0xffffffffffffffffffffffffffffffffffff0000000000000000000000000000 & store_e));
                    emit Sync(uint112(uint32(block.timestamp) * 0x0100000000000000000000000000000000000000000000000000000000 | uint224(0x010000000000000000000000000000 * uint112(var_d) | 0xffffffff0000000000000000000000000000ffffffffffffffffffffffffffff & (uint112(var_d) | 0xffffffffffffffffffffffffffffffffffff0000000000000000000000000000 & store_e))), uint112((uint32(block.timestamp) * 0x0100000000000000000000000000000000000000000000000000000000 | uint224(0x010000000000000000000000000000 * uint112(var_d) | 0xffffffff0000000000000000000000000000ffffffffffffffffffffffffffff & (uint112(var_d) | 0xffffffffffffffffffffffffffffffffffff0000000000000000000000000000 & store_e))) / 0x010000000000000000000000000000));
                    store_d = 0x01;
                }
            }
        }
    }
    
    /// @custom:selector    0x96521716
    /// @custom:signature   totalFeeAmount() public view returns (uint256)
    function totalFeeAmount() public view returns (uint256) {
        return store_j;
    }
    
    /// @custom:selector    0x0902f1ac
    /// @custom:signature   Unresolved_0902f1ac() public view returns (bytes memory)
    function Unresolved_0902f1ac() public view returns (bytes memory) {
        return abi.encodePacked(store_e, uint112(store_e / 0x010000000000000000000000000000), uint32(store_e / 0x0100000000000000000000000000000000000000000000000000000000));
    }
    
    /// @custom:selector    0x095ea7b3
    /// @custom:signature   Unresolved_095ea7b3(address arg0, uint256 arg1) public payable returns (bool)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_095ea7b3(address arg0, uint256 arg1) public payable returns (bool) {
        unresolved_dd62ed3e[msg.sender][arg0] = arg1;
        emit Event_8c5be1e5(msg.sender, arg0, arg1);
        return true;
    }
    
    /// @custom:selector    0x18160ddd
    /// @custom:signature   Unresolved_18160ddd() public view returns (uint256)
    function Unresolved_18160ddd() public view returns (uint256) {
        return store_h;
    }
    
    /// @custom:selector    0x23b872dd
    /// @custom:signature   Unresolved_23b872dd(address arg0, address arg1, uint256 arg2) public payable returns (bool)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    function Unresolved_23b872dd(address arg0, address arg1, uint256 arg2) public payable returns (bool) {
        require(unresolved_70a08231[arg0] - arg2 <= unresolved_70a08231[arg0], "ds-math-sub-underflow");
        unresolved_70a08231[arg0] -= arg2;
        require(unresolved_70a08231[arg1] + arg2 >= unresolved_70a08231[arg1], "ds-math-add-overflow");
        unresolved_70a08231[arg1] += arg2;
        emit Transfer(arg0, arg1, arg2);
        return true;
    }
    
    /// @custom:selector    0x3644e515
    /// @custom:signature   Unresolved_3644e515() public view returns (uint256)
    function Unresolved_3644e515() public view returns (uint256) {
        return store_v;
    }
    
    /// @custom:selector    0x6a627842
    /// @custom:signature   Unresolved_6a627842(address arg0) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_6a627842(address arg0) public payable {
        if (msg.sender != miner) {
            require(0x01 == store_d, "Miniswap: LOCKED");
            store_d = 0;
        }
        if (store_j) {
            require(MINI.code.length);
            (bool success, bytes memory ret0) = address(MINI).Unresolved_70a08231(feeTemp); // staticcall
            require(success);
            require(ret0.length >= 0x20);
            require(store_j + 0x01 >= store_j, "ds-math-add-overflow");
            require(store_j + 0x01 - storage_map_l[arg0] <= store_j + 0x01, "ds-math-sub-underflow");
            require(var_f, "ds-math-mul-overflow");
            require(!var_f, "ds-math-mul-overflow");
        } else {
            require(unresolved_0dfe1681.code.length);
            (bool success, bytes memory ret0) = address(unresolved_0dfe1681).Unresolved_70a08231(address(this)); // staticcall
            require(success);
            require(ret0.length >= 0x20);
            require(token1.code.length);
            (bool success, bytes memory ret0) = address(token1).Unresolved_70a08231(address(this)); // staticcall
            require(success);
            require(ret0.length >= 0x20);
        }
    }
    
    /// @custom:selector    0xa9059cbb
    /// @custom:signature   Unresolved_a9059cbb(address arg0, uint256 arg1) public payable returns (bool)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_a9059cbb(address arg0, uint256 arg1) public payable returns (bool) {
        require(unresolved_70a08231[msg.sender] - arg1 <= unresolved_70a08231[msg.sender], "ds-math-sub-underflow");
        unresolved_70a08231[msg.sender] -= arg1;
        require(unresolved_70a08231[arg0] + arg1 >= unresolved_70a08231[arg0], "ds-math-add-overflow");
        unresolved_70a08231[arg0] += arg1;
        emit Transfer(msg.sender, arg0, arg1);
        return true;
    }
    
    /// @custom:selector    0xd505accf
    /// @custom:signature   Unresolved_d505accf(address arg0, address arg1, uint256 arg2, uint256 arg3, bool arg4, uint256 arg5, uint256 arg6) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["bool", "uint8", "bytes1", "int8"]
    /// @param              arg5 ["uint256", "bytes32", "int256"]
    /// @param              arg6 ["uint256", "bytes32", "int256"]
    function Unresolved_d505accf(address arg0, address arg1, uint256 arg2, uint256 arg3, bool arg4, uint256 arg5, uint256 arg6) public payable {
        require(arg3 >= block.timestamp, "Miniswap: EXPIRED");
        unresolved_7ecebe00[arg0] += 0x01;
        uint256 var_j = var_j + 0xe0;
        uint256 var_j = var_j + 0x0162;
        require(memory[0x20]);
        if (!address(var_v)) {
            require(address(var_v), "Miniswap: INVALID_SIGNATURE");
        } else {
            require(address(var_v) == arg0, "Miniswap: INVALID_SIGNATURE");
        }
        unresolved_dd62ed3e[arg0][arg1] = arg2;
        emit Event_8c5be1e5(arg0, arg1, arg2);
    }
    
    /// @custom:selector    0xd7dc4e43
    /// @custom:signature   Unresolved_d7dc4e43(uint256 arg0, uint256 arg1, address arg2, address arg3, uint256 arg4) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg3 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    function Unresolved_d7dc4e43(uint256 arg0, uint256 arg1, address arg2, address arg3, uint256 arg4) public payable {
        require(arg4 <= 0x0100000000);
        require(0x04 + arg4 + 0x20 <= 0x04 + (msg.data.length - 0x04));
        require(!(msg.data[0x04 + arg4] > 0x0100000000 | 0x20 + (0x04 + arg4) + msg.data[0x04 + arg4] > 0x04 + (msg.data.length - 0x04)));
        if (msg.sender == miner) {
            if (arg0 > 0) {
                require(arg1 < uint112(store_e / 0x010000000000000000000000000000), "Miniswap: INSUFFICIENT_LIQUIDITY");
                require(arg2 != token1, "Miniswap: INVALID_TO");
                require(arg2.code.length);
                (bool success, bytes memory ret0) = address(arg2).Unresolved_2fd2a1de{ value: 0 }(msg.sender); // call
                require(success);
                require(unresolved_0dfe1681.code.length);
                (bool success, bytes memory ret0) = address(unresolved_0dfe1681).Unresolved_70a08231(address(this)); // staticcall
                require(success);
                require(ret0.length >= 0x20);
                require(token1.code.length);
                (bool success, bytes memory ret0) = address(token1).Unresolved_70a08231(address(this)); // staticcall
                require(success);
                require(ret0.length < 0x20, "Miniswap: INSUFFICIENT_INPUT_AMOUNT");
            } else {
                uint256 var_b = 0x20 + (0x04 + var_f) - (0x04 + var_f);
                revert("Miniswap: INSUFFICIENT_OUTPUT_AMOUNT");
            }
        } else {
            require(0x01 == store_d, "Miniswap: LOCKED");
            store_d = 0;
            require(arg0, "Miniswap: INSUFFICIENT_OUTPUT_AMOUNT");
            require(arg1 < uint112(store_e / 0x010000000000000000000000000000), "Miniswap: INSUFFICIENT_LIQUIDITY");
            require(arg2 != token1, "Miniswap: INVALID_TO");
            uint256 var_f = 0x40 + var_f;
            uint256 var_f = var_f + 0x64;
            (bool success, bytes memory ret0) = address(unresolved_0dfe1681).Unresolved_00000000{ value: 0 }(var_p); // call
            if (ret0.length == 0) {
                if (!success) {
                    require(success, "Miniswap: TRANSFER_FAILED");
                    require(arg2.code.length);
                    (bool success, bytes memory ret0) = address(arg2).Unresolved_2fd2a1de{ value: 0 }(msg.sender); // call
                    require(success);
                    require(unresolved_0dfe1681.code.length);
                    (bool success, bytes memory ret0) = address(unresolved_0dfe1681).Unresolved_70a08231(address(this)); // staticcall
                    require(success);
                    require(ret0.length >= 0x20);
                    require(token1.code.length);
                    (bool success, bytes memory ret0) = address(token1).Unresolved_70a08231(address(this)); // staticcall
                    require(success);
                    require(ret0.length >= 0x20);
                    require(var_j <= uint112(store_e / 0x010000000000000000000000000000) - arg1, "Miniswap: INSUFFICIENT_INPUT_AMOUNT");
                    require(0 > 0, "Miniswap: INSUFFICIENT_INPUT_AMOUNT");
                    require(!0x03, "ds-math-mul-overflow");
                    if (!0x03e8) {
                        if (!0x03e8) {
                            revert("ds-math-sub-underflow");
                        } else {
                            revert("ds-math-mul-overflow");
                        }
                    }
                } else {
                    if (var_v) {
                        require(var_v >= 0x20);
                    }
                }
            } else {
                uint256 var_f = var_f + (ret0.length + 0x3f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
                revert("Miniswap: TRANSFER_FAILED");
            }
        }
    }
    
    /// @custom:selector    0x18eb696a
    /// @custom:signature   userInFeeAmount(address arg0) public view returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function userInFeeAmount(address arg0) public view returns (uint256) {
        return storage_map_l[arg0];
    }
}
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
    uint256 public constant currencyAddress = 1248875146012964071876423320777688075155124985543;
    uint256 public constant unresolved_e5a6b10f = 1248875146012964071876423320777688075155124985543;
    
    address store_i; // storage slot: 0x00
    bytes32 store_h; // storage slot: 0x00
    bytes32[] store_k; // storage slot: 0x01
    uint256 public teamAmount; // storage slot: 0x02
    bytes store_a; // storage slot: 0x03
    bytes store_e; // storage slot: keccak256(keccak256(address(arg0), 0x05)) + arg1 * 0x03 + 0x01
    bytes store_f; // storage slot: keccak256(keccak256(address(arg0), 0x05)) + arg1 * 0x03 + 0x02
    bytes store_l; // storage slot: arg1 * 0x03 + keccak256(keccak256(arg0, 0x05)) + 0x01
    bytes store_m; // storage slot: arg1 * 0x03 + keccak256(keccak256(arg0, 0x05)) + 0x02
    bytes32 store_n; // storage slot: 0x02 + (0x03 * (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff + storage_map_d[address(arg0)]) + keccak256(keccak256(address(arg0), 0x05)))
    bytes32 store_o; // storage slot: keccak256(keccak256(address(arg0), 0x05)) + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff + storage_map_d[address(arg0)]) * 0x03 + 0x01
    bytes32 store_p; // storage slot: keccak256(keccak256(address(arg0), 0x05)) + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff + storage_map_d[address(arg0)]) * 0x03 + 0x02
    
    mapping(uint16 => bytes) storage_map_b; // storage slot: 0x04
    mapping(address => bytes) storage_map_d; // storage slot: 0x05
    mapping(address => address) public ref; // storage slot: 0x06
    mapping(address => bytes) storage_map_c; // storage slot: 0x07
    mapping(address => bytes32) storage_map_q; // storage slot: 0x08
    
    event Event_8be0079c();
    event PaymentWithdrawn(address, uint256);
    
    /// @custom:selector    0xd94a862b
    /// @custom:signature   getPlans() public view returns (bytes memory)
    function getPlans() public view returns (bytes memory) {
        if (uint16(store_a / 0x010000000000000000000000000000000000000000) <= 0xffffffffffffffff) {
            uint256 var_b = 0x80 + var_b;
            uint256 var_b = 0x80 + var_b;
            uint256 var_d = msg.data[msg.data.length:msg.data.length + 0x80];
            if (0 >= uint16(store_a / 0x010000000000000000000000000000000000000000)) {
                return abi.encodePacked(0x20, var_d);
            } else {
                if ((storage_map_b[0] & 0x01) - (storage_map_b[0] >> 0x01 < 0x20)) {
                    uint256 var_b = var_b + (0x20 + (0x1f + (storage_map_b[0] >> 0x01)) / 0x20 * 0x20);
                    if ((storage_map_b[0] & 0x01) - (storage_map_b[0] >> 0x01 < 0x20)) {
                        uint256 var_b = var_b + 0x80;
                        uint256 var_b = var_b + 0x80;
                    }
                }
            }
        }
    }
    
    /// @custom:selector    0x04f6d646
    /// @custom:signature   getRefInfo(address arg0) public view returns (bytes memory)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function getRefInfo(address arg0) public view returns (bytes memory) {
        require(true);
        return abi.encodePacked(storage_map_c[arg0], storage_map_c[arg0], storage_map_c[arg0]);
    }
    
    /// @custom:selector    0x3ae9a18e
    /// @custom:signature   getSubscription(address arg0, uint256 arg1) public view returns (bytes memory)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function getSubscription(address arg0, uint256 arg1) public view returns (bytes memory) {
        require(true);
        if (arg1 < storage_map_d[arg0]) {
            return abi.encodePacked(uint16(var_m), uint8(var_o), var_q, var_s);
        }
    }
    
    /// @custom:selector    0x32d350f6
    /// @custom:signature   getSubscriptionCount(address arg0) public view returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function getSubscriptionCount(address arg0) public view returns (uint256) {
        require(true);
        return storage_map_d[arg0];
    }
    
    /// @custom:selector    0xb1620616
    /// @custom:signature   plans(uint256 arg0) public view returns (bool)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function plans(uint256 arg0) public view returns (bool) {
        if ((storage_map_b[arg0] & 0x01) - (storage_map_b[arg0] >> 0x01 < 0x20) && (storage_map_b[arg0] & 0x01) - (storage_map_b[arg0] >> 0x01 < 0x20)) {
            return abi.encodePacked(0x80, storage_map_b[arg0].field_9.field_0, storage_map_b[arg0].field_10, storage_map_b[arg0].field_11, var_g);
        }
    }
    
    /// @custom:selector    0xa37d1556
    /// @custom:signature   refAmount(address arg0) public view returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function refAmount(address arg0) public view returns (uint256) {
        require(true);
        return storage_map_c[arg0];
    }
    
    /// @custom:selector    0x26590896
    /// @custom:signature   refWithdraw() public payable
    function refWithdraw() public payable {
        require(!uint8(store_h / 0x010000000000000000000000000000000000000000), "Pausable: paused");
        require(msg.sender, "ValueMattersPayment: recipient is the zero address");
        storage_map_c[msg.sender] = 0;
        require(storage_map_c[msg.sender], "ValueMattersPayment: no referral amount");
        (bool success, bytes memory ret0) = address(0xdac17f958d2ee523a2206206994597c13d831ec7).Unresolved_70a08231(address(this)); // staticcall
        require(success);
        uint256 var_e = var_e + (ret0.length + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
        require(var_e + ret0.length - var_e >= 0x20);
        require(var_f >= storage_map_c[msg.sender], "ValueMattersPayment: insufficient balance");
        require(address(0xdac17f958d2ee523a2206206994597c13d831ec7).code.length);
        (bool success, bytes memory ret0) = address(0xdac17f958d2ee523a2206206994597c13d831ec7).Unresolved_a9059cbb{ value: 0 }(msg.sender); // call
        require(success);
        emit PaymentWithdrawn(msg.sender, storage_map_c[msg.sender]);
    }
    
    /// @custom:selector    0x1525ff7d
    /// @custom:signature   setTeamWallet(address arg0) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function setTeamWallet(address arg0) public payable {
        require(true);
        require(msg.sender == store_i, "Ownable: caller is not the owner");
        require(arg0, "ValueMattersPayment: teamWallet is the zero address");
        store_a = arg0 | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_a;
    }
    
    /// @custom:selector    0x59927044
    /// @custom:signature   teamWallet() public view returns (address)
    function teamWallet() public view returns (address) {
        return store_a;
    }
    
    /// @custom:selector    0x3b71a57d
    /// @custom:signature   Unresolved_3b71a57d(uint256 arg0, uint256 arg1) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_3b71a57d(uint256 arg0, uint256 arg1) public payable {
        require(arg0 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg0] <= 0xffffffffffffffff);
        require(msg.sender == store_i, "Ownable: caller is not the owner");
        if (0 < msg.data[0x04 + arg0] && (0 < msg.data[0x04 + arg0] && 0 < store_k)) {
            store_k[0] = msg.data[0x20 + (0x04 + arg0)];
        }
    }
    
    /// @custom:selector    0x3ceaa104
    /// @custom:signature   Unresolved_3ceaa104(address arg0, uint256 arg1) public view returns (bytes memory)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_3ceaa104(address arg0, uint256 arg1) public view returns (bytes memory) {
        require(true);
        require(arg1 < storage_map_d[arg0]);
        return abi.encodePacked(storage_map_d[arg0][arg1 * 0x03].field_0.field_0, uint8(storage_map_d[arg0][arg1 * 0x03] / 0x010000), store_l, store_m);
    }
    
    /// @custom:selector    0x5c975abb
    /// @custom:signature   Unresolved_5c975abb() public view returns (bool)
    function Unresolved_5c975abb() public view returns (bool) {
        return uint8(store_h / 0x010000000000000000000000000000000000000000);
    }
    
    /// @custom:selector    0x6ef162ed
    /// @custom:signature   Unresolved_6ef162ed(uint16 arg0, uint256 arg1, uint256 arg2, uint256 arg3, uint256 arg4) public payable
    /// @param              arg0 ["uint16", "bytes2", "int16"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg10 ["uint256", "bytes32", "int256"]
    /// @param              arg11 ["uint256", "bytes32", "int256"]
    /// @param              arg12 ["uint256", "bytes32", "int256"]
    function Unresolved_6ef162ed(uint16 arg0, uint256 arg1, uint256 arg2, uint256 arg3, uint256 arg4) public payable {
        if (arg1 <= 0xffffffffffffffff && (msg.data[0x04 + arg1] <= 0xffffffffffffffff && (msg.data.length >= 0xc4 && msg.data.length >= 0x0144))) {
            require(msg.sender == store_i, "Ownable: caller is not the owner");
            uint256 var_a = 0xe0 + (var_a + (msg.data[0x04 + arg1] + 0x1f) / 0x20 * 0x20);
            uint256 var_a = 0x80 + var_a;
            uint256 var_a = 0x80 + var_a;
            require(arg0 <= uint16(store_a / 0x010000000000000000000000000000000000000000), "Invalid plan id");
            if (var_p <= 0xffffffffffffffff && ((storage_map_b[uint16(store_a / 0x010000000000000000000000000000000000000000)] & 0x01) - (storage_map_b[uint16(store_a / 0x010000000000000000000000000000000000000000)] >> 0x01 < 0x20) && var_p > 0x1f == 0x01)) {
                storage_map_b[uint16(store_a / 0x010000000000000000000000000000000000000000)][0] = ~(type(uint256).max >> (0xf8 & var_p << 0x03)) & var_q;
                storage_map_b[uint16(store_a / 0x010000000000000000000000000000000000000000)] = (var_p << 0x01) + 0x01;
            }
        }
        revert();
    }
    
    /// @custom:selector    0x715018a6
    /// @custom:signature   Unresolved_715018a6() public payable
    function Unresolved_715018a6() public payable {
        require(msg.sender == store_i, "Ownable: caller is not the owner");
        store_h = store_h & 0xffffffffffffffffffffffff0000000000000000000000000000000000000000;
        emit Event_8be0079c(store_i, 0);
    }
    
    /// @custom:selector    0x76a911bc
    /// @custom:signature   Unresolved_76a911bc(address arg0) public view returns (bytes memory)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_76a911bc(address arg0) public view returns (bytes memory) {
        require(true);
        if (!storage_map_d[arg0]) {
            return abi.encodePacked(0, uint16(var_n), uint8(var_p), var_r, var_t);
        } else {
            if (storage_map_d[arg0] && type(uint256).max + storage_map_d[arg0] < storage_map_d[arg0]) {
                if (store_n <= block.timestamp) {
                    if (!(type(uint256).max + storage_map_d[arg0])) {
                        return abi.encodePacked(0, uint16(var_n), uint8(var_p), var_r, var_t);
                    }
                } else {
                    if (type(uint256).max + storage_map_d[arg0] < storage_map_d[arg0]) {
                        return abi.encodePacked(type(uint256).max + storage_map_d[arg0], uint16(var_n), uint8(var_p), var_r, var_t);
                    }
                }
            }
        }
    }
    
    /// @custom:selector    0x8da5cb5b
    /// @custom:signature   Unresolved_8da5cb5b() public view returns (address)
    function Unresolved_8da5cb5b() public view returns (address) {
        return store_i;
    }
    
    /// @custom:selector    0x93d60990
    /// @custom:signature   Unresolved_93d60990(uint256 arg0) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_93d60990(uint256 arg0) public payable {
        require(!uint8(store_h / 0x010000000000000000000000000000000000000000), "Pausable: paused");
        require(msg.sender == store_a, "ValueMattersPayment: not team wallet");
        require(arg0 > 0, "ValueMattersPayment: no referral amount");
        require(teamAmount >= arg0, "ValueMattersPayment: insufficient balance");
        require(address(0xdac17f958d2ee523a2206206994597c13d831ec7).code.length);
        (bool success, bytes memory ret0) = address(0xdac17f958d2ee523a2206206994597c13d831ec7).Unresolved_a9059cbb{ value: 0 }(store_a); // call
        require(success);
        if (teamAmount - arg0 <= teamAmount) {
            teamAmount -= arg0;
            emit PaymentWithdrawn(store_a, arg0);
        }
    }
    
    /// @custom:selector    0xa2247595
    /// @custom:signature   Unresolved_a2247595(address arg0) public view returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_a2247595(address arg0) public view returns (uint256) {
        require(true);
        return storage_map_q[arg0];
    }
    
    /// @custom:selector    0xbd300089
    /// @custom:signature   Unresolved_bd300089() public view returns (uint16)
    function Unresolved_bd300089() public view returns (uint16) {
        return uint16(store_a / 0x010000000000000000000000000000000000000000);
    }
    
    /// @custom:selector    0xd19cb62a
    /// @custom:signature   Unresolved_d19cb62a(uint256 arg0) public view returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_d19cb62a(uint256 arg0) public view returns (uint256) {
        require(arg0 < store_k);
        return store_k[arg0];
    }
    
    /// @custom:selector    0xe27693b1
    /// @custom:signature   Unresolved_e27693b1(address arg0) public pure
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_e27693b1(address arg0) public pure {
        require(true);
    }
    
    /// @custom:selector    0xf2fde38b
    /// @custom:signature   Unresolved_f2fde38b(address arg0) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_f2fde38b(address arg0) public payable {
        require(true);
        require(msg.sender == store_i, "Ownable: caller is not the owner");
        require(arg0, "Ownable: new owner is the zero address");
        store_h = arg0 | store_h & 0xffffffffffffffffffffffff0000000000000000000000000000000000000000;
        emit Event_8be0079c(store_i, arg0);
    }
}
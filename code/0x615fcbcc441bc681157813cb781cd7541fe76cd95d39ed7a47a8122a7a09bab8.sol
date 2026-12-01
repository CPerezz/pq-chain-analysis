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
    bytes32 store_v; // storage slot: 0x00
    uint8 store_ad; // storage slot: 0x00
    bytes32 store_t; // storage slot: 0x01
    bytes32 store_ab; // storage slot: 0x02
    bytes32 store_ac; // storage slot: 0x03
    address store_w; // storage slot: 0x04
    bytes store_k; // storage slot: 0x05
    bytes32 store_ae; // storage slot: 0x06
    bytes store_j; // storage slot: 0x08
    uint64 store_f; // storage slot: 0x0b
    uint64 store_g; // storage slot: 0x12
    bytes store_h; // storage slot: 0x13
    bytes32 store_b; // storage slot: 0x16
    bytes32 store_e; // storage slot: 0x17
    bytes32 store_q; // storage slot: 0x18
    uint8 store_i; // storage slot: 0x1b
    address store_s; // storage slot: 0x1f
    bytes store_c; // storage slot: 0x20
    bytes32 store_m; // storage slot: 0x01 + (0x02 + keccak256(arg1, 0x1a))
    bytes32 store_n; // storage slot: keccak256(arg1, 0x1a) + 0x01 + 0x03
    bytes32 store_o; // storage slot: keccak256(arg1, 0x1a) + 0x01 + 0x04
    bytes32 store_x; // storage slot: 0x01 + (0x02 + keccak256(arg0, 0x1a))
    bytes32 store_y; // storage slot: keccak256(arg0, 0x1a) + 0x01 + 0x03
    bytes32 store_z; // storage slot: keccak256(arg0, 0x1a) + 0x01 + 0x04
    uint8 store_aa; // storage slot: keccak256(arg0, 0x1a) + 0x01 + 0x05
    uint8 store_p; // storage slot: keccak256(arg1, 0x1a) + 0x01 + 0x05
    
    mapping(uint256 => bytes32) storage_map_r; // storage slot: 0x0a
    mapping(uint256 => uint8) storage_map_l; // storage slot: 0x1a
    mapping(uint64 => bytes32) storage_map_a; // storage slot: 0x21
    mapping(uint64 => bytes32) storage_map_d; // storage slot: 0x22
    mapping(address => uint256) public unresolved_70a08231; // storage slot: 0x23
    
    event BlockHashReverted(uint64, bytes32);
    
    /// @custom:selector    0x37da8ec5
    /// @custom:signature   blockHashes(uint64 arg0) public view returns (uint256)
    /// @param              arg0 ["uint64", "bytes8", "int64"]
    function blockHashes(uint64 arg0) public view returns (uint256) {
        require(true);
        if (storage_map_a[arg0]) {
            if (storage_map_a[arg0]) {
                return storage_map_a[arg0];
            } else {
                return store_b;
            }
        } else {
            if (!store_c) {
                return storage_map_a[arg0];
            } else {
                return store_b;
            }
        }
    }
    
    /// @custom:selector    0x1e703806
    /// @custom:signature   blockMerkleRoots(uint64 arg0) public view returns (uint256)
    /// @param              arg0 ["uint64", "bytes8", "int64"]
    function blockMerkleRoots(uint64 arg0) public view returns (uint256) {
        require(true);
        if (storage_map_d[arg0]) {
            if (storage_map_d[arg0]) {
                return storage_map_d[arg0];
            } else {
                return store_e;
            }
        } else {
            if (!store_c) {
                return storage_map_d[arg0];
            } else {
                return store_e;
            }
        }
    }
    
    /// @custom:selector    0x4466ec2c
    /// @custom:signature   bridgeState() public view returns (bytes memory)
    function bridgeState() public view returns (bytes memory) {
        return abi.encodePacked(var_g, var_i, var_k, var_m);
    }
    
    /// @custom:selector    0xacb99828
    /// @custom:signature   challenge(address arg0, uint256 arg1) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function challenge(address arg0, uint256 arg1) public {
        require(true);
        require(block.timestamp < store_c, "No block can be challenged at this time");
        require(arg1 < store_j, "Signature index out of range");
        require(!storage_map_l[arg1].field_0, "This signature was skipped");
        uint256 var_c = var_c + 0x60;
        if (var_c + 0x60 <= 0x20 + (var_c + 0x20)) {
            uint256 var_c = var_c + 0x60;
            uint256 var_c = 0x40 + (0x20 + var_c);
            if (uint8(var_r)) {
                uint256 var_c = 0x20 + var_c;
                address var_ae = ecrecover(keccak256(memory[0x20 + var_c:0x20 + var_c + var_r]), uint8(var_z), var_ab, var_ad);
                require(memory[0x20]);
                require(address(var_ae) != address(keccak256(memory[0x20 + var_c:0x20 + var_c + var_r])), "Can't challenge valid signature");
                uint256 var_c = 0x40 + var_c;
                if (store_t <= unresolved_70a08231[store_s]) {
                    unresolved_70a08231[store_s] -= store_t;
                    payable(address(arg0)).transfer(store_t / 0x02);
                    require(success);
                    payable(address(address(store_v / 0x0100))).transfer(store_t - store_t / 0x02);
                    require(success);
                    emit BlockHashReverted(store_g, store_b);
                    store_c = 0;
                } else {
                    if (0 >= var_r) {
                        revert("\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0");
                    } else {
                        revert("SafeMath: subtraction overflow");
                    }
                }
            } else {
                if (0x20 + var_c + var_r - (0x20 + var_c) >= 0x40 && var_am == (var_am & 0xffffffffffffffffff0000000000000000000000000000000000000000000000)) {
                    var_an = storage_map_r[arg1].field_1;
                    if (store_w.code.length) {
                        (bool success, bytes memory ret0) = address(store_w).check(var_an, var_ar, var_at, var_ap, 0xffffffffffffffffff0000000000000000000000000000000000000000000000 & var_am); // staticcall
                        if (success) {
                            uint256 var_c = var_c + (ret0.length + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
                            if (var_c + ret0.length - var_c >= 0x20) {
                                require(!var_r, "Can't challenge valid signature");
                            }
                        }
                    }
                }
                revert();
            }
        }
    }
    
    /// @custom:selector    0xa3155fbb
    /// @custom:signature   checkBlockProducerSignatureInHead(uint256 arg0) public returns (bool)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function checkBlockProducerSignatureInHead(uint256 arg0) public returns (bool) {
        require(arg0 < store_j, "Signature index out of range");
        require(!storage_map_l[arg0].field_0, "This signature was skipped");
        uint256 var_c = var_c + 0x60;
        if (var_c + 0x60 <= 0x20 + (var_c + 0x20)) {
            uint256 var_c = var_c + 0x60;
            uint256 var_c = 0x40 + (0x20 + var_c);
            if (uint8(var_r)) {
                uint256 var_c = 0x20 + var_c;
                address var_ae = ecrecover(keccak256(memory[0x20 + var_c:0x20 + var_c + var_r]), uint8(var_z), var_ab, var_ad);
                require(memory[0x20]);
                return address(var_ae) == address(keccak256(memory[0x20 + var_c:0x20 + var_c + var_r]));
            } else {
                require(0x20 + var_c + var_r - (0x20 + var_c) >= 0x40);
                require(var_af == (var_af & 0xffffffffffffffffff0000000000000000000000000000000000000000000000));
                if (!storage_map_r[arg0].field_1) {
                    return storage_map_r[arg0].field_1;
                } else {
                    var_ag = storage_map_r[arg0].field_1;
                    require(store_w.code.length);
                    (bool success, bytes memory ret0) = address(store_w).check(var_ag, var_ak, var_am, var_ai, 0xffffffffffffffffff0000000000000000000000000000000000000000000000 & var_af); // staticcall
                    require(success);
                    uint256 var_c = var_c + (ret0.length + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
                    require(var_c + ret0.length - var_c >= 0x20);
                    return var_r;
                }
            }
        }
    }
    
    /// @custom:selector    0x04554443
    /// @custom:signature   lockDuration() public view returns (uint256)
    function lockDuration() public view returns (uint256) {
        return store_ab;
    }
    
    /// @custom:selector    0x7875a55c
    /// @custom:signature   lockEthAmount() public view returns (uint256)
    function lockEthAmount() public view returns (uint256) {
        return store_t;
    }
    
    /// @custom:selector    0xb3bf91e7
    /// @custom:signature   replaceDuration() public view returns (uint256)
    function replaceDuration() public view returns (uint256) {
        return store_ac;
    }
    
    /// @custom:selector    0x09d7e8e7
    /// @custom:signature   Unresolved_09d7e8e7(uint256 arg0) public view
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_09d7e8e7(uint256 arg0) public view {
        require(arg0 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg0] <= 0xffffffffffffffff);
        require(!(0x20 + (var_a + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & msg.data[0x04 + arg0] + 0x1f)) < var_a | 0x20 + (var_a + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & msg.data[0x04 + arg0] + 0x1f)) > 0xffffffffffffffff));
        require(msg.data.length >= 0x20 + (msg.data[0x04 + arg0] + (0x04 + arg0)));
        require(!store_ad, "NearBridge: already initialized");
        uint256 var_a = 0x40 + var_a;
        require(var_m >= var_n + 0x01, "Borsh: Out of range");
        if (var_n < var_o) {
            require(var_m >= var_n + 0x01, "Borsh: Out of range");
        }
    }
    
    /// @custom:selector    0x158ef93e
    /// @custom:signature   Unresolved_158ef93e() public view returns (bool)
    function Unresolved_158ef93e() public view returns (bool) {
        return store_ad;
    }
    
    /// @custom:selector    0x160bc0ba
    /// @custom:signature   Unresolved_160bc0ba(uint256 arg0) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_160bc0ba(uint256 arg0) public {
        require(arg0 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg0] <= 0xffffffffffffffff);
        require(!(0x20 + (var_a + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & msg.data[0x04 + arg0] + 0x1f)) < var_a | 0x20 + (var_a + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & msg.data[0x04 + arg0] + 0x1f)) > 0xffffffffffffffff));
        require(msg.data.length >= 0x20 + (msg.data[0x04 + arg0] + (0x04 + arg0)));
        require(store_ae, "NearBridge: validators need to be initialized first");
        require(!store_ad, "NearBridge: already initialized");
        store_v = 0x01 | 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00 & store_v;
        uint256 var_a = 0x40 + var_a;
        uint256 var_a = var_a + 0x0120;
        uint256 var_a = 0x60 + var_a;
        uint256 var_a = var_a + 0x0120;
        uint256 var_a = 0x60 + var_a;
        require(var_ay >= var_az + 0x20, "Borsh: Out of range");
        require(var_ay >= var_az + 0x20, "Borsh: Out of range");
        uint256 var_a = 0x20 + var_a;
        bytes var_az = sha256(0, 0x60, 0x20 + var_az, var_a, 0, 0, var_a);
        require(var_ay >= var_az + 0x01, "Borsh: Out of range");
        if (var_az < var_bk) {
            require(var_ay >= var_az + 0x01, "Borsh: Out of range");
        }
    }
    
    /// @custom:selector    0x3ccfd60b
    /// @custom:signature   Unresolved_3ccfd60b() public
    function Unresolved_3ccfd60b() public {
        if (msg.sender != store_s) {
            require(msg.sender != store_s);
            if (store_t <= unresolved_70a08231[msg.sender]) {
                unresolved_70a08231[msg.sender] -= store_t;
                payable(address(msg.sender)).transfer(store_t);
                require(success);
            } else {
                if (0 >= var_i) {
                    revert("\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0");
                } else {
                    revert("SafeMath: subtraction overflow");
                }
            }
        } else {
            require(block.timestamp >= store_c);
        }
    }
    
    /// @custom:selector    0x6d2d6ae0
    /// @custom:signature   Unresolved_6d2d6ae0(uint256 arg0) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_6d2d6ae0(uint256 arg0) public {
        require(arg0 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg0] <= 0xffffffffffffffff);
        require(!(0x20 + (var_a + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & msg.data[0x04 + arg0] + 0x1f)) < var_a | 0x20 + (var_a + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & msg.data[0x04 + arg0] + 0x1f)) > 0xffffffffffffffff));
        require(msg.data.length >= 0x20 + (msg.data[0x04 + arg0] + (0x04 + arg0)));
        require(store_ad, "NearBridge: Contract is not initialized.");
        require(unresolved_70a08231[msg.sender] >= store_t, "Balance is not enough");
        uint256 var_a = 0x40 + var_a;
        uint256 var_a = var_a + 0x0120;
        uint256 var_a = 0x60 + var_a;
        uint256 var_a = var_a + 0x0120;
        uint256 var_a = 0x60 + var_a;
        require(var_ba >= var_bb + 0x20, "Borsh: Out of range");
        require(var_ba >= var_bb + 0x20, "Borsh: Out of range");
        uint256 var_a = 0x20 + var_a;
        bytes var_bb = sha256(0, 0x60, 0x20 + var_bb, var_a, 0, 0, var_a);
        require(var_ba >= var_bb + 0x01, "Borsh: Out of range");
        if (var_bb < var_bm) {
            require(var_ba >= var_bb + 0x01, "Borsh: Out of range");
        }
    }
    
    /// @custom:selector    0xd0e30db0
    /// @custom:signature   Unresolved_d0e30db0() public payable
    function Unresolved_d0e30db0() public payable {
        require(msg.value == store_t);
        require(msg.value + unresolved_70a08231[msg.sender] >= unresolved_70a08231[msg.sender], "SafeMath: addition overflow");
        unresolved_70a08231[msg.sender] += msg.value;
    }
}
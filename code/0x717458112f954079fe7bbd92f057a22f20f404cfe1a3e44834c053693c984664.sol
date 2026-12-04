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
    bytes32 store_l; // storage slot: 0x00
    bytes32 store_m; // storage slot: 0x01
    address public unresolved_8da5cb5b; // storage slot: 0x02
    bytes32 store_k; // storage slot: 0x02
    uint256 store_g; // storage slot: 0x03
    bytes32 store_f; // storage slot: 0x04
    uint8 store_e; // storage slot: 0x04
    address public getPaymaster; // storage slot: 0x0a
    bytes32 store_p; // storage slot: 0x0a
    
    mapping(bytes32 => bytes32) storage_map_i; // storage slot: 0x05
    mapping(bytes32 => uint8) storage_map_o; // storage slot: 0x06
    mapping(bytes32 => uint8) storage_map_n; // storage slot: 0x07
    mapping(bytes32 => uint8) storage_map_h; // storage slot: 0x08
    mapping(address => bytes32) storage_map_j; // storage slot: 0x09
    mapping(address => bytes32) storage_map_b; // storage slot: 0x0b
    mapping(address => bytes32) storage_map_c; // storage slot: 0x0c
    
    error CustomError_00000000();
    event Event_075d473a();
    event Event_418cbf94();
    event Event_5cd25511();
    event Event_5db9ee0a();
    event Event_62e78cea();
    event Event_8be0079c();
    event Event_c8c75f1b();
    event Event_dacca4ff();
    event WithdrawSignerAdded(address);
    event WithdrawSignerRemoved(address);
    event Withdrawal(address, address, uint256, address);
    
    /// @custom:selector    0x318f9aba
    /// @custom:signature   addInternalSender(address arg0) public payable returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function addInternalSender(address arg0) public payable returns (uint256) {
        require(msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc >= 0x20);
        require(!(arg0 - arg0));
        require(!(msg.sender - unresolved_8da5cb5b), CustomError_118cdaa7());
        require(arg0, "LiquidityBank: invalid internal sender");
        require(!storage_map_b[arg0].field_0, "LiquidityBank: internal sender already exists");
        storage_map_b[arg0] = storage_map_b[arg0] & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00 | 0x01;
        emit Event_075d473a(arg0);
        return ;
    }
    
    /// @custom:selector    0x215f2ecb
    /// @custom:signature   addWithdrawSigner(address arg0) public payable returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function addWithdrawSigner(address arg0) public payable returns (uint256) {
        require(msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc >= 0x20);
        require(!(arg0 - arg0));
        require(!(msg.sender - unresolved_8da5cb5b), CustomError_118cdaa7());
        require(arg0, "LiquidityBank: invalid withdraw signer");
        require(!storage_map_c[arg0].field_0, "LiquidityBank: withdraw signer already exists");
        storage_map_c[arg0] = storage_map_c[arg0] & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00 | 0x01;
        emit WithdrawSignerAdded(arg0);
        return ;
    }
    
    /// @custom:selector    0xeef8b246
    /// @custom:signature   isWithdrawSigner(address arg0) public view returns (bool)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function isWithdrawSigner(address arg0) public view returns (bool) {
        require(msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc >= 0x20);
        require(!(arg0 - arg0));
        var_c = storage_map_c[arg0].field_0;
        return var_c;
    }
    
    /// @custom:selector    0x6423617f
    /// @custom:signature   removeInternalSender(address arg0) public payable returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function removeInternalSender(address arg0) public payable returns (uint256) {
        require(msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc >= 0x20);
        require(!(arg0 - arg0));
        require(!(msg.sender - unresolved_8da5cb5b), CustomError_118cdaa7());
        require(arg0, "LiquidityBank: invalid internal sender");
        require(storage_map_b[arg0].field_0, "LiquidityBank: internal sender not found");
        storage_map_b[arg0] = storage_map_b[arg0] & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00;
        emit Event_c8c75f1b(arg0);
        return ;
    }
    
    /// @custom:selector    0x304b5ca5
    /// @custom:signature   removeWithdrawSigner(address arg0) public payable returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function removeWithdrawSigner(address arg0) public payable returns (uint256) {
        require(msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc >= 0x20);
        require(!(arg0 - arg0));
        require(!(msg.sender - unresolved_8da5cb5b), CustomError_118cdaa7());
        require(arg0, "LiquidityBank: invalid withdraw signer");
        require(storage_map_c[arg0].field_0, "LiquidityBank: withdraw signer not found");
        storage_map_c[arg0] = storage_map_c[arg0] & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00;
        emit WithdrawSignerRemoved(arg0);
        return ;
    }
    
    /// @custom:selector    0x37a66d85
    /// @custom:signature   setPaused() public payable returns (uint256)
    function setPaused() public payable returns (uint256) {
        require(msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc >= 0);
        require(!(msg.sender - unresolved_8da5cb5b), CustomError_118cdaa7());
        require(!store_e, CustomError_d93c0665());
        store_f = store_f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00 | 0x01;
        emit Event_62e78cea(msg.sender);
        return ;
    }
    
    /// @custom:selector    0x3c89edce
    /// @custom:signature   setUnpaused() public payable returns (uint256)
    function setUnpaused() public payable returns (uint256) {
        require(msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc >= 0);
        require(!(msg.sender - unresolved_8da5cb5b), CustomError_118cdaa7());
        require(store_e, CustomError_8dfc202b());
        store_f = 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00 & store_f;
        emit Event_5db9ee0a(msg.sender);
        return ;
    }
    
    /// @custom:selector    0x101916e0
    /// @custom:signature   Unresolved_101916e0(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    function Unresolved_101916e0(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3) public payable {
        require(msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc >= 0x20);
        require(arg0 <= 0xffffffffffffffff);
        require(msg.data.length - arg0 + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc >= 0x80);
        require(store_g != 0x02, CustomError_3ee5aeb5());
        store_g = 0x02;
        require(!store_e, CustomError_d93c0665());
        (bool success, bytes memory ret0) = address(getPaymaster).Unresolved_4da29415(tx.origin); // staticcall
        require(success);
        if (!success) {
            require(0, "Origin not whitelisted");
            require(!storage_map_h[msg.data[0x04 + arg0]].field_0, "Order locked");
            require(msg.data[0x04 + arg0 + 0x20] < msg.data.length - (0x04 + arg0) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe1);
            require(msg.data[0x04 + arg0 + msg.data[0x04 + arg0 + 0x20]] <= 0xffffffffffffffff);
            require(0x20 + (0x04 + arg0 + msg.data[0x04 + arg0 + 0x20]) <= msg.data.length - (msg.data[0x04 + arg0 + msg.data[0x04 + arg0 + 0x20]] << 0x06));
            require(msg.data[0x04 + arg0 + msg.data[0x04 + arg0 + 0x20]], "Order token info required");
            require(!storage_map_i[msg.data[0x04 + arg0]].field_1, "Order already processed");
            require(msg.data[0x04 + arg0 + 0x20] < msg.data.length - (0x04 + arg0) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe1);
            require(msg.data[0x04 + arg0 + msg.data[0x04 + arg0 + 0x20]] <= 0xffffffffffffffff);
            require(0x20 + (0x04 + arg0 + msg.data[0x04 + arg0 + 0x20]) <= msg.data.length - (msg.data[0x04 + arg0 + msg.data[0x04 + arg0 + 0x20]] << 0x06));
            if (msg.data[0x04 + arg0 + msg.data[0x04 + arg0 + 0x20]] <= 0xffffffffffffffff && !(var_h + (0x20 + (msg.data[0x04 + arg0 + msg.data[0x04 + arg0 + 0x20]] << 0x05) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) > 0xffffffffffffffff | var_h + (0x20 + (msg.data[0x04 + arg0 + msg.data[0x04 + arg0 + 0x20]] << 0x05) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < var_h)) {
                uint256 var_h = var_h + (0x20 + (msg.data[0x04 + arg0 + msg.data[0x04 + arg0 + 0x20]] << 0x05) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
                uint256 var_a = msg.data[0x04 + arg0 + msg.data[0x04 + arg0 + 0x20]];
                if (msg.data[0x04 + arg0 + msg.data[0x04 + arg0 + 0x20]] <= 0xffffffffffffffff) {
                    require(msg.data[0x04 + arg0 + 0x20] < msg.data.length - (0x04 + arg0) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe1);
                    require(msg.data[0x04 + arg0 + msg.data[0x04 + arg0 + 0x20]] <= 0xffffffffffffffff);
                    require(0x20 + (0x04 + arg0 + msg.data[0x04 + arg0 + 0x20]) <= msg.data.length - (msg.data[0x04 + arg0 + msg.data[0x04 + arg0 + 0x20]] << 0x06));
                    if (!(var_h + (var_h + 0x20 - var_h + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) > 0xffffffffffffffff | var_h + (var_h + 0x20 - var_h + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < var_h)) {
                        uint256 var_h = var_h + (var_h + 0x20 - var_h + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
                        if (!(var_h + 0xa0 > 0xffffffffffffffff | var_h + 0xa0 < var_h)) {
                            uint256 var_h = var_h + 0xa0;
                            if (address(this) == 0x128f4fbde99e0628d822f5082c164c82d9516171) {
                                if (block.chainid != 0x01) {
                                    if (!(var_h + 0xc0 > 0xffffffffffffffff | var_h + 0xc0 < var_h)) {
                                        uint256 var_h = var_h + 0xc0;
                                        require(msg.data[0x04 + arg0 + 0x60] < msg.data.length - (0x04 + arg0) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe1);
                                        require(msg.data[0x04 + arg0 + msg.data[0x04 + arg0 + 0x60]] <= 0xffffffffffffffff);
                                        require(0x20 + (0x04 + arg0 + msg.data[0x04 + arg0 + 0x60]) <= msg.data.length - msg.data[0x04 + arg0 + msg.data[0x04 + arg0 + 0x60]]);
                                    }
                                } else {
                                    require(msg.data[0x04 + arg0 + 0x60] < msg.data.length - (0x04 + arg0) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe1);
                                    require(msg.data[0x04 + arg0 + msg.data[0x04 + arg0 + 0x60]] <= 0xffffffffffffffff);
                                    require(0x20 + (0x04 + arg0 + msg.data[0x04 + arg0 + 0x60]) <= msg.data.length - msg.data[0x04 + arg0 + msg.data[0x04 + arg0 + 0x60]]);
                                }
                            }
                        }
                    }
                }
            }
        }
    }
    
    /// @custom:selector    0x252fe48f
    /// @custom:signature   Unresolved_252fe48f(address arg0) public payable returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_252fe48f(address arg0) public payable returns (uint256) {
        require(msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc >= 0x20);
        require(!(arg0 - arg0));
        require(!(msg.sender - unresolved_8da5cb5b), CustomError_118cdaa7());
        require(arg0, "LiquidityBank: invalid verifying signer");
        require(storage_map_j[arg0].field_0, "LiquidityBank: verifying signer not found");
        storage_map_j[arg0] = storage_map_j[arg0] & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00;
        emit Event_5cd25511(arg0);
        return ;
    }
    
    /// @custom:selector    0x2c4abb14
    /// @custom:signature   Unresolved_2c4abb14(address arg0) public view returns (bool)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_2c4abb14(address arg0) public view returns (bool) {
        require(msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc >= 0x20);
        require(!(arg0 - arg0));
        var_c = storage_map_b[arg0].field_0;
        return var_c;
    }
    
    /// @custom:selector    0x451263f4
    /// @custom:signature   Unresolved_451263f4(address arg0) public payable returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_451263f4(address arg0) public payable returns (uint256) {
        require(msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc >= 0x20);
        require(!(arg0 - arg0));
        require(!(msg.sender - unresolved_8da5cb5b), CustomError_118cdaa7());
        require(arg0, "LiquidityBank: invalid verifying signer");
        require(!storage_map_j[arg0].field_0, "LiquidityBank: verifying signer already exists");
        storage_map_j[arg0] = storage_map_j[arg0] & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00 | 0x01;
        emit Event_418cbf94(arg0);
        return ;
    }
    
    /// @custom:selector    0x5c975abb
    /// @custom:signature   Unresolved_5c975abb() public view returns (bool)
    function Unresolved_5c975abb() public view returns (bool) {
        require(msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc >= 0);
        return store_e;
    }
    
    /// @custom:selector    0x65bd4f0e
    /// @custom:signature   Unresolved_65bd4f0e(uint256 arg0) public view returns (bool)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_65bd4f0e(uint256 arg0) public view returns (bool) {
        require(msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc >= 0x20);
        var_c = storage_map_h[arg0].field_0;
        return var_c;
    }
    
    /// @custom:selector    0x715018a6
    /// @custom:signature   Unresolved_715018a6() public payable returns (uint256)
    function Unresolved_715018a6() public payable returns (uint256) {
        require(msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc >= 0);
        require(!(msg.sender - unresolved_8da5cb5b), CustomError_118cdaa7());
        store_k = store_k & 0xffffffffffffffffffffffff0000000000000000000000000000000000000000;
        emit Event_8be0079c(unresolved_8da5cb5b, 0);
        return ;
    }
    
    /// @custom:selector    0x84b0196e
    /// @custom:signature   Unresolved_84b0196e() public view
    function Unresolved_84b0196e() public view {
        require(msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc >= 0);
        require(0x4c697175696469747942616e6b0000000000000000000000000000000000000d == 0xff, CustomError_b3512b0c());
        if ((store_l & 0x01) != (store_l >> 0x01 < 0x20) && !(var_d + (var_d + 0x20 - var_d + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) > 0xffffffffffffffff | var_d + (var_d + 0x20 - var_d + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < var_d)) {
            uint256 var_d = var_d + (var_d + 0x20 - var_d + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
            if (0x3100000000000000000000000000000000000000000000000000000000000001 == 0xff) {
                if ((store_m & 0x01) != (store_m >> 0x01 < 0x20) && (0x01 == (store_m & 0x01) && !(var_d + (var_d + 0x20 - var_d + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) > 0xffffffffffffffff | var_d + (var_d + 0x20 - var_d + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < var_d))) {
                    uint256 var_d = var_d + (var_d + 0x20 - var_d + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
                }
            } else {
                require(0x01 <= 0x1f, CustomError_b3512b0c());
            }
        }
    }
    
    /// @custom:selector    0x863d51c9
    /// @custom:signature   Unresolved_863d51c9(uint256 arg0, uint256 arg1, address arg2, uint256 arg3, address arg4, uint256 arg5) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg5 ["uint256", "bytes32", "int256"]
    function Unresolved_863d51c9(uint256 arg0, uint256 arg1, address arg2, uint256 arg3, address arg4, uint256 arg5) public payable {
        require(msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc >= 0x20);
        require(arg0 <= 0xffffffffffffffff);
        require(msg.data.length - arg0 + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc >= 0xc0);
        require(store_g != 0x02, CustomError_3ee5aeb5());
        store_g = 0x02;
        require(!store_e, CustomError_d93c0665());
        (bool success, bytes memory ret0) = address(getPaymaster).Unresolved_4da29415(tx.origin); // staticcall
        require(success);
        if (!success) {
            require(0, "Origin not whitelisted");
            require(!storage_map_h[msg.data[0x04 + arg0]].field_0, "Order locked");
            require(msg.data[arg0 + 0x24] < msg.data.length - (0x04 + arg0) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe1);
            require(msg.data[0x04 + arg0 + msg.data[arg0 + 0x24]] <= 0xffffffffffffffff);
            require(0x20 + (0x04 + arg0 + msg.data[arg0 + 0x24]) <= msg.data.length - (msg.data[0x04 + arg0 + msg.data[arg0 + 0x24]] << 0x06));
            require(msg.data[0x04 + arg0 + msg.data[arg0 + 0x24]], "Release token info required");
            require(msg.data[arg0 + 0x24] < msg.data.length - (0x04 + arg0) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe1);
            require(msg.data[0x04 + arg0 + msg.data[arg0 + 0x24]] <= 0xffffffffffffffff);
            require(0x20 + (0x04 + arg0 + msg.data[arg0 + 0x24]) <= msg.data.length - (msg.data[0x04 + arg0 + msg.data[arg0 + 0x24]] << 0x06));
            if (msg.data[0x04 + arg0 + msg.data[arg0 + 0x24]] <= 0xffffffffffffffff && !(var_h + (0x20 + (msg.data[0x04 + arg0 + msg.data[arg0 + 0x24]] << 0x05) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) > 0xffffffffffffffff | var_h + (0x20 + (msg.data[0x04 + arg0 + msg.data[arg0 + 0x24]] << 0x05) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < var_h)) {
                uint256 var_h = var_h + (0x20 + (msg.data[0x04 + arg0 + msg.data[arg0 + 0x24]] << 0x05) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
                uint256 var_a = msg.data[0x04 + arg0 + msg.data[arg0 + 0x24]];
                if (msg.data[0x04 + arg0 + msg.data[arg0 + 0x24]] <= 0xffffffffffffffff) {
                    require(msg.data[arg0 + 0x24] < msg.data.length - (0x04 + arg0) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe1);
                    require(msg.data[0x04 + arg0 + msg.data[arg0 + 0x24]] <= 0xffffffffffffffff);
                    require(0x20 + (0x04 + arg0 + msg.data[arg0 + 0x24]) <= msg.data.length - (msg.data[0x04 + arg0 + msg.data[arg0 + 0x24]] << 0x06));
                    if (0 >= msg.data[0x04 + arg0 + msg.data[arg0 + 0x24]]) {
                        if (!(var_h + (var_h + 0x20 - var_h + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) > 0xffffffffffffffff | var_h + (var_h + 0x20 - var_h + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < var_h)) {
                            uint256 var_h = var_h + (var_h + 0x20 - var_h + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
                            require(!(msg.data[arg0 + 0x44] - address(msg.data[arg0 + 0x44])));
                            require(!(msg.data[arg0 + 0x84] - address(msg.data[arg0 + 0x84])));
                            if (!(var_h + 0xe0 > 0xffffffffffffffff | var_h + 0xe0 < var_h)) {
                                uint256 var_h = var_h + 0xe0;
                                if (address(this) == 0x128f4fbde99e0628d822f5082c164c82d9516171) {
                                    if (block.chainid != 0x01) {
                                        if (!(var_h + 0xc0 > 0xffffffffffffffff | var_h + 0xc0 < var_h)) {
                                            uint256 var_h = var_h + 0xc0;
                                            require(msg.data[arg0 + 0xa4] < msg.data.length - (0x04 + arg0) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe1);
                                            require(msg.data[0x04 + arg0 + msg.data[arg0 + 0xa4]] <= 0xffffffffffffffff);
                                            require(0x20 + (0x04 + arg0 + msg.data[arg0 + 0xa4]) <= msg.data.length - msg.data[0x04 + arg0 + msg.data[arg0 + 0xa4]]);
                                            if (msg.data[0x04 + arg0 + msg.data[arg0 + 0xa4]] <= 0xffffffffffffffff && !(var_h + (0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + msg.data[0x04 + arg0 + msg.data[arg0 + 0xa4]]) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) > 0xffffffffffffffff | var_h + (0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + msg.data[0x04 + arg0 + msg.data[arg0 + 0xa4]]) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < var_h)) {
                                                uint256 var_h = var_h + (0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + msg.data[0x04 + arg0 + msg.data[arg0 + 0xa4]]) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
                                                uint256 var_i = msg.data[0x20 + (0x04 + arg0 + msg.data[arg0 + 0xa4]):0x20 + (0x04 + arg0 + msg.data[arg0 + 0xa4]) + msg.data[0x04 + arg0 + msg.data[arg0 + 0xa4]]];
                                                require(memory[0x20]);
                                                if (0 < 0x04) {
                                                    require(0x03 != 0, CustomError_d78bce0c());
                                                    address var_e = address(var_e);
                                                    require(storage_map_j[address(var_e)].field_0, "Invalid release order");
                                                    require(block.timestamp <= msg.data[arg0 + 0x64], "Order expired");
                                                    if (storage_map_n[msg.data[0x04 + arg0]].field_0 < 0x02) {
                                                        require(!storage_map_n[msg.data[0x04 + arg0]].field_0, "Order already processed");
                                                        require(storage_map_o[msg.data[0x04 + arg0]].field_0 >= 0x02, "Order already refunded");
                                                    }
                                                    revert CustomError_fce698f7();
                                                }
                                            }
                                        }
                                    } else {
                                        require(msg.data[arg0 + 0xa4] < msg.data.length - (0x04 + arg0) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe1);
                                        require(msg.data[0x04 + arg0 + msg.data[arg0 + 0xa4]] <= 0xffffffffffffffff);
                                        require(0x20 + (0x04 + arg0 + msg.data[arg0 + 0xa4]) <= msg.data.length - msg.data[0x04 + arg0 + msg.data[arg0 + 0xa4]]);
                                    }
                                }
                            }
                        }
                    } else {
                        require(msg.data[arg0 + 0x24] < msg.data.length - (0x04 + arg0) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe1);
                        require(msg.data[0x04 + arg0 + msg.data[arg0 + 0x24]] <= 0xffffffffffffffff);
                        require(0x20 + (0x04 + arg0 + msg.data[arg0 + 0x24]) <= msg.data.length - (msg.data[0x04 + arg0 + msg.data[arg0 + 0x24]] << 0x06));
                        if (0 < msg.data[0x04 + arg0 + msg.data[arg0 + 0x24]]) {
                            require(!(msg.data[0x20 + (0x04 + arg0 + msg.data[arg0 + 0x24])] - address(msg.data[0x20 + (0x04 + arg0 + msg.data[arg0 + 0x24])])));
                        }
                    }
                }
            }
        }
    }
    
    /// @custom:selector    0xa0897609
    /// @custom:signature   Unresolved_a0897609(uint256 arg0) public view returns (bool)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_a0897609(uint256 arg0) public view returns (bool) {
        require(msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc >= 0x20);
        if (storage_map_o[arg0].field_0 < 0x02) {
            var_d = storage_map_o[arg0].field_0;
            return var_d;
        }
    }
    
    /// @custom:selector    0xa4e865d5
    /// @custom:signature   Unresolved_a4e865d5(address arg0) public view returns (bool)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_a4e865d5(address arg0) public view returns (bool) {
        require(msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc >= 0x20);
        require(!(arg0 - arg0));
        var_c = storage_map_j[arg0].field_0;
        return var_c;
    }
    
    /// @custom:selector    0xb695c935
    /// @custom:signature   Unresolved_b695c935(uint256 arg0) public view returns (bool)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_b695c935(uint256 arg0) public view returns (bool) {
        require(msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc >= 0x20);
        if (storage_map_n[arg0].field_0 < 0x02) {
            var_d = storage_map_n[arg0].field_0;
            return var_d;
        }
    }
    
    /// @custom:selector    0xc617b667
    /// @custom:signature   Unresolved_c617b667(uint256 arg0, address arg1, uint256 arg2, uint256 arg3) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    function Unresolved_c617b667(uint256 arg0, address arg1, uint256 arg2, uint256 arg3) public payable {
        require(msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc >= 0x20);
        require(arg0 <= 0xffffffffffffffff);
        require(msg.data.length - arg0 + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc >= 0x80);
        require(store_g != 0x02, CustomError_3ee5aeb5());
        store_g = 0x02;
        require(!store_e, CustomError_d93c0665());
        (bool success, bytes memory ret0) = address(getPaymaster).Unresolved_4da29415(tx.origin); // staticcall
        require(success);
        if (!success) {
            require(0, "Origin not whitelisted");
            require(storage_map_b[msg.sender].field_0, "Invalid internal sender");
            require(!storage_map_h[msg.data[0x04 + arg0]].field_0, "Order locked");
            require(!(msg.data[0x04 + arg0 + 0x20] - address(msg.data[0x04 + arg0 + 0x20])));
            uint256 var_h = msg.data[0x04 + arg0];
            if (!(var_k + 0xa0 > 0xffffffffffffffff | var_k + 0xa0 < var_k)) {
                uint256 var_k = var_k + 0xa0;
                if (address(this) == 0x128f4fbde99e0628d822f5082c164c82d9516171) {
                    if (block.chainid != 0x01) {
                        if (!(var_k + 0xc0 > 0xffffffffffffffff | var_k + 0xc0 < var_k)) {
                            uint256 var_k = var_k + 0xc0;
                            require(msg.data[0x04 + arg0 + 0x60] < msg.data.length - (0x04 + arg0) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe1);
                            require(msg.data[0x04 + arg0 + msg.data[0x04 + arg0 + 0x60]] <= 0xffffffffffffffff);
                            require(0x20 + (0x04 + arg0 + msg.data[0x04 + arg0 + 0x60]) <= msg.data.length - msg.data[0x04 + arg0 + msg.data[0x04 + arg0 + 0x60]]);
                            if (msg.data[0x04 + arg0 + msg.data[0x04 + arg0 + 0x60]] <= 0xffffffffffffffff && !(var_k + (0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + msg.data[0x04 + arg0 + msg.data[0x04 + arg0 + 0x60]]) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) > 0xffffffffffffffff | var_k + (0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + msg.data[0x04 + arg0 + msg.data[0x04 + arg0 + 0x60]]) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < var_k)) {
                                uint256 var_k = var_k + (0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + msg.data[0x04 + arg0 + msg.data[0x04 + arg0 + 0x60]]) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
                                uint256 var_w = msg.data[0x20 + (0x04 + arg0 + msg.data[0x04 + arg0 + 0x60]):0x20 + (0x04 + arg0 + msg.data[0x04 + arg0 + 0x60]) + msg.data[0x04 + arg0 + msg.data[0x04 + arg0 + 0x60]]];
                                if (var_y > 0x7fffffffffffffffffffffffffffffff5d576e7357a4501ddfe92f46681b20a0) {
                                    require(0x03 >= 0x04, CustomError_d78bce0c());
                                } else {
                                    var_x = keccak256(memory[var_k:var_k + 0x42]);
                                    require(memory[0x20]);
                                }
                            }
                        }
                    } else {
                        require(msg.data[0x04 + arg0 + 0x60] < msg.data.length - (0x04 + arg0) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe1);
                        require(msg.data[0x04 + arg0 + msg.data[0x04 + arg0 + 0x60]] <= 0xffffffffffffffff);
                        require(0x20 + (0x04 + arg0 + msg.data[0x04 + arg0 + 0x60]) <= msg.data.length - msg.data[0x04 + arg0 + msg.data[0x04 + arg0 + 0x60]]);
                    }
                }
            }
        }
    }
    
    /// @custom:selector    0xcb56f48c
    /// @custom:signature   Unresolved_cb56f48c(address arg0) public payable returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_cb56f48c(address arg0) public payable returns (uint256) {
        require(msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc >= 0x20);
        require(!(arg0 - arg0));
        require(!(msg.sender - unresolved_8da5cb5b), CustomError_118cdaa7());
        require(arg0, "LiquidityBank: invalid paymaster");
        store_p = store_p & 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 | arg0;
        emit Event_dacca4ff(getPaymaster, arg0);
        return ;
    }
    
    /// @custom:selector    0xd9876e61
    /// @custom:signature   Unresolved_d9876e61(uint256 arg0) public view returns (address)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_d9876e61(uint256 arg0) public view returns (address) {
        require(msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc >= 0x20);
        var_c = storage_map_i[arg0].field_0;
        return var_c;
    }
    
    /// @custom:selector    0xf1db4763
    /// @custom:signature   Unresolved_f1db4763(uint256 arg0) public view returns (bool)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_f1db4763(uint256 arg0) public view returns (bool) {
        require(msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc >= 0x20);
        var_c = storage_map_h[arg0].field_0;
        return var_c;
    }
    
    /// @custom:selector    0xf2fde38b
    /// @custom:signature   Unresolved_f2fde38b(address arg0) public payable returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_f2fde38b(address arg0) public payable returns (uint256) {
        require(msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc >= 0x20);
        require(!(arg0 - arg0));
        require(!(msg.sender - unresolved_8da5cb5b), CustomError_118cdaa7());
        require(arg0, CustomError_1e4fbdf7());
        store_k = store_k & 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 | arg0;
        emit Event_8be0079c(unresolved_8da5cb5b, arg0);
        return ;
    }
    
    /// @custom:selector    0x3d6e16f5
    /// @custom:signature   withdraw(int256 arg0, address arg1, address arg2) public payable returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg2 ["address", "uint160", "bytes20", "int160"]
    function withdraw(int256 arg0, address arg1, address arg2) public payable returns (uint256) {
        require(msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc >= 0x60);
        require(!(arg1 - arg1));
        require(!(arg2 - arg2));
        require(!store_e, "Invalid withdraw signer");
        require(msg.sender != unresolved_8da5cb5b, "Invalid withdraw signer");
        require(storage_map_c[msg.sender].field_0, "Invalid withdraw signer");
        require(store_g != 0x02, CustomError_3ee5aeb5());
        store_g = 0x02;
        require(arg2, "Withdraw address cannot be zero");
        if (arg0 - type(uint256).max) {
            require(arg0 > 0, "Withdraw amount must be greater than zero");
            if (!(var_i + 0x80 > 0xffffffffffffffff | var_i + 0x80 < var_i)) {
                uint256 var_i = var_i + 0x80;
                (bool success, bytes memory ret0) = address(arg1).Unresolved_a9059cbb{ value: 0 }(arg2); // call
                if (!ret0.length) {
                    require(!success, CustomError_9996b315());
                    require(var_k, CustomError_1425ea42());
                } else {
                    if (ret0.length <= 0xffffffffffffffff && !(var_i + (0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + ret0.length) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) > 0xffffffffffffffff | var_i + (0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + ret0.length) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < var_i)) {
                        uint256 var_i = var_i + (0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + ret0.length) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
                        if (success) {
                            require(arg1.code.length, CustomError_9996b315());
                            require(!var_p, CustomError_5274afe7());
                            emit Withdrawal(msg.sender, arg2, arg0, arg1);
                            store_g = 0x01;
                            return ;
                        } else {
                            require(var_p, CustomError_1425ea42());
                        }
                    }
                }
            }
        } else {
            if (arg1) {
                (bool success, bytes memory ret0) = address(arg1).Unresolved_70a08231(address(this), arg2); // staticcall
                require(success);
                if (!success && !(var_i + 0x80 > 0xffffffffffffffff | var_i + 0x80 < var_i)) {
                    uint256 var_i = var_i + 0x80;
                    (bool success, bytes memory ret0) = address(arg1).Unresolved_a9059cbb{ value: 0 }(arg2); // call
                    if (!ret0.length) {
                        if (success) {
                            require(var_k, CustomError_9996b315());
                            require(var_k, CustomError_9996b315());
                            require(0x60 + var_k + 0x20 - 0x80 >= 0x20);
                            require(!(0x44 - 0x44));
                            require(0x44, CustomError_5274afe7());
                            emit Withdrawal(msg.sender, arg2, 0, arg1);
                            store_g = 0x01;
                            return ;
                        } else {
                            require(var_k, CustomError_1425ea42());
                        }
                    } else {
                        if (ret0.length <= 0xffffffffffffffff && !(var_i + (0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + ret0.length) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) > 0xffffffffffffffff | var_i + (0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + ret0.length) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < var_i)) {
                            uint256 var_i = var_i + (0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + ret0.length) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
                            if (success) {
                                require(arg1.code.length, CustomError_9996b315());
                                require(!var_p, CustomError_5274afe7());
                                emit Withdrawal(msg.sender, arg2, 0, arg1);
                                store_g = 0x01;
                                return ;
                            } else {
                                require(var_p, CustomError_1425ea42());
                            }
                        }
                    }
                }
            } else {
                if (!(var_i + 0x80 > 0xffffffffffffffff | var_i + 0x80 < var_i)) {
                    uint256 var_i = var_i + 0x80;
                    (bool success, bytes memory ret0) = address(arg1).Unresolved_a9059cbb{ value: 0 }(arg2); // call
                    if (!ret0.length) {
                        if (success) {
                            require(var_k, CustomError_9996b315());
                            require(var_k, CustomError_9996b315());
                            require(!var_k, CustomError_5274afe7());
                            emit Withdrawal(msg.sender, arg2, address(this).balance, arg1);
                            store_g = 0x01;
                            return ;
                        } else {
                            require(var_k, CustomError_1425ea42());
                        }
                    } else {
                        if (ret0.length <= 0xffffffffffffffff && !(var_i + (0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + ret0.length) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) > 0xffffffffffffffff | var_i + (0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + ret0.length) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < var_i)) {
                            if (success) {
                                require(arg1.code.length, CustomError_9996b315());
                                require(!var_p, CustomError_5274afe7());
                                emit Withdrawal(msg.sender, arg2, address(this).balance, arg1);
                                store_g = 0x01;
                                return ;
                            } else {
                                require(var_p, CustomError_1425ea42());
                            }
                        }
                    }
                }
            }
        }
    }
}
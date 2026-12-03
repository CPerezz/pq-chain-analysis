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
    uint256 public constant unresolved_313ce567 = 18;
    
    bytes32 store_o; // storage slot: 0x00
    uint8 store_p; // storage slot: 0x00
    uint256 public unresolved_18160ddd; // storage slot: 0x35
    string public unresolved_06fdde03; // storage slot: 0x36
    string public unresolved_95d89b41; // storage slot: 0x37
    bytes32 store_h; // storage slot: 0x98
    bytes32[] store_i; // storage slot: 0x99
    uint256 store_a; // storage slot: 0x9a
    address public unresolved_8da5cb5b; // storage slot: 0xc9
    bytes32 store_m; // storage slot: 0xc9
    bytes32 store_l; // storage slot: 0xfb
    uint8 store_e; // storage slot: 0xfb
    bytes32 store_q; // storage slot: 0x012d
    bytes32[] store_k; // storage slot: 0x012f
    
    mapping(address => bytes32) storage_map_c; // storage slot: 0x33
    mapping(address => mapping(address => uint256)) storage_map_d; // storage slot: 0x34
    mapping(address => bytes32) storage_map_b; // storage slot: 0x97
    mapping(address => bytes32) storage_map_n; // storage slot: 0x0161
    
    event Event_5db9ee0a();
    event Event_62e78cea();
    event Event_8be0079c();
    event Event_8c5be1e5();
    event Snapshot(uint256);
    event Transfer(address, address, uint256);
    
    /// @custom:selector    0x4ee2cd7e
    /// @custom:signature   balanceOfAt(address arg0, uint256 arg1) public view returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function balanceOfAt(address arg0, uint256 arg1) public view returns (uint256) {
        if (0x04 + (msg.data.length - 0x04) - 0x04 >= 0x40) {
            require(arg1 > 0, "ERC20Snapshot: id is 0");
            require(arg1 <= store_a, "ERC20Snapshot: nonexistent id");
            if (0 >= storage_map_b[arg0] && 0 > 0 && type(uint256).max <= 0) {
                if (0 - storage_map_b[arg0]) {
                    if (0 < storage_map_b[arg0].field_1) {
                        return storage_map_b[arg0].field_1[0];
                    }
                } else {
                    return storage_map_c[arg0];
                }
            }
        }
        revert();
    }
    
    /// @custom:selector    0x79cc6790
    /// @custom:signature   burnFrom(address arg0, uint256 arg1) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function burnFrom(address arg0, uint256 arg1) public payable {
        if (0x04 + (msg.data.length - 0x04) - 0x04 >= 0x40) {
            if (storage_map_d[arg0][msg.sender] == type(uint256).max) {
                require(arg0, "ERC20: burn from the zero address");
                require(!store_e, "Pausable: paused");
                if (storage_map_c[arg0] - 0x01 <= storage_map_c[arg0] && storage_map_c[arg0] - 0x01 < storage_map_c[arg0]) {
                    storage_map_c[arg0] += 0x01;
                    storage_map_c[arg0][storage_map_c[arg0] + 0x01 - 0x01] = store_a;
                    storage_map_c[arg0].field_1 += 0x01;
                    storage_map_c[arg0].field_1[storage_map_c[arg0].field_1 + 0x01 - 0x01] = storage_map_c[arg0];
                    if (storage_map_c[0] - 0x01 <= storage_map_c[0] && storage_map_c[0] - 0x01 < storage_map_c[0]) {
                        storage_map_c[0] += 0x01;
                        storage_map_c[0][storage_map_c[0] + 0x01 - 0x01] = store_a;
                        storage_map_c[0].field_1 += 0x01;
                        storage_map_c[0].field_1[storage_map_c[0].field_1 + 0x01 - 0x01] = storage_map_c[0];
                        require(storage_map_c[arg0] >= arg1, "ERC20: burn amount exceeds balance");
                        storage_map_c[arg0] -= arg1;
                        unresolved_18160ddd -= arg1;
                        emit Transfer(arg0, 0, arg1);
                    }
                }
            } else {
                require(storage_map_d[arg0][msg.sender] >= arg1, "ERC20: insufficient allowance");
                if (arg0) {
                    revert("ERC20: approve to the zero address");
                } else {
                    revert("ERC20: approve from the zero address");
                }
            }
        }
        revert();
    }
    
    /// @custom:selector    0xd9d98ce4
    /// @custom:signature   flashFee(address arg0, uint256 arg1) public pure returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function flashFee(address arg0, uint256 arg1) public pure returns (uint256) {
        require(0x04 + (msg.data.length - 0x04) - 0x04 >= 0x40);
        require(true);
        require(arg0 == address(this), "ERC20FlashMint: wrong token");
        return 0;
    }
    
    /// @custom:selector    0x613255ab
    /// @custom:signature   maxFlashLoan(address arg0) public view returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function maxFlashLoan(address arg0) public view returns (uint256) {
        require(0x04 + (msg.data.length - 0x04) - 0x04 >= 0x20);
        require(true);
        if (arg0 == address(this)) {
            if (type(uint256).max - unresolved_18160ddd <= type(uint256).max) {
                return type(uint256).max - unresolved_18160ddd;
            }
        } else {
            return 0;
        }
    }
    
    /// @custom:selector    0x9711715a
    /// @custom:signature   snapshot() public payable
    function snapshot() public payable {
        require(unresolved_8da5cb5b == msg.sender, "Ownable: caller is not the owner");
        store_a += 0x01;
        emit Snapshot(store_a);
    }
    
    /// @custom:selector    0x981b24d0
    /// @custom:signature   totalSupplyAt(uint256 arg0) public view returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function totalSupplyAt(uint256 arg0) public view returns (uint256) {
        if (0x04 + (msg.data.length - 0x04) - 0x04 >= 0x20) {
            require(arg0 > 0, "ERC20Snapshot: id is 0");
            require(arg0 <= store_a, "ERC20Snapshot: nonexistent id");
            if (0 >= store_h && 0 > 0 && type(uint256).max <= 0) {
                if (0 - store_h) {
                    if (0 < store_i) {
                        return store_i[0];
                    }
                } else {
                    return unresolved_18160ddd;
                }
            }
        }
        revert();
    }
    
    /// @custom:selector    0x095ea7b3
    /// @custom:signature   Unresolved_095ea7b3(address arg0, uint256 arg1) public payable returns (bool)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_095ea7b3(address arg0, uint256 arg1) public payable returns (bool) {
        require(0x04 + (msg.data.length - 0x04) - 0x04 >= 0x40);
        require(true);
        require(msg.sender, "ERC20: approve from the zero address");
        require(arg0, "ERC20: approve to the zero address");
        storage_map_d[msg.sender][arg0] = arg1;
        emit Event_8c5be1e5(msg.sender, arg0, arg1);
        return true;
    }
    
    /// @custom:selector    0x23b872dd
    /// @custom:signature   Unresolved_23b872dd(address arg0) public pure
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_23b872dd(address arg0) public pure {
        require(0x04 + (msg.data.length - 0x04) - 0x04 >= 0x60);
        require(true);
    }
    
    /// @custom:selector    0x3644e515
    /// @custom:signature   Unresolved_3644e515() public view
    function Unresolved_3644e515() public view {
    }
    
    /// @custom:selector    0x39509351
    /// @custom:signature   Unresolved_39509351(address arg0, uint256 arg1) public payable returns (bool)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_39509351(address arg0, uint256 arg1) public payable returns (bool) {
        require(0x04 + (msg.data.length - 0x04) - 0x04 >= 0x40);
        require(true);
        if (storage_map_d[msg.sender][arg0] <= storage_map_d[msg.sender][arg0] + arg1) {
            require(msg.sender, "ERC20: approve from the zero address");
            require(arg0, "ERC20: approve to the zero address");
            storage_map_d[msg.sender][arg0] += arg1;
            emit Event_8c5be1e5(msg.sender, arg0, storage_map_d[msg.sender][arg0] + arg1);
            return true;
        }
    }
    
    /// @custom:selector    0x3f4ba83a
    /// @custom:signature   Unresolved_3f4ba83a() public payable
    function Unresolved_3f4ba83a() public payable {
        require(unresolved_8da5cb5b == msg.sender, "Ownable: caller is not the owner");
        require(store_e, "Pausable: not paused");
        store_l = 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00 & store_l;
        emit Event_5db9ee0a(msg.sender);
    }
    
    /// @custom:selector    0x42966c68
    /// @custom:signature   Unresolved_42966c68(uint256 arg0) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_42966c68(uint256 arg0) public payable {
        if (0x04 + (msg.data.length - 0x04) - 0x04 >= 0x20) {
            require(msg.sender, "ERC20: burn from the zero address");
            require(!store_e, "Pausable: paused");
            if (storage_map_c[msg.sender] - 0x01 <= storage_map_c[msg.sender] && storage_map_c[msg.sender] - 0x01 < storage_map_c[msg.sender]) {
                storage_map_c[msg.sender] += 0x01;
                storage_map_c[msg.sender][storage_map_c[msg.sender] + 0x01 - 0x01] = store_a;
                storage_map_c[msg.sender].field_1 += 0x01;
                storage_map_c[msg.sender].field_1[storage_map_c[msg.sender].field_1 + 0x01 - 0x01] = storage_map_c[msg.sender];
                if (storage_map_c[0] - 0x01 <= storage_map_c[0] && storage_map_c[0] - 0x01 < storage_map_c[0]) {
                    storage_map_c[0] += 0x01;
                    storage_map_c[0][storage_map_c[0] + 0x01 - 0x01] = store_a;
                    storage_map_c[0].field_1 += 0x01;
                    storage_map_c[0].field_1[storage_map_c[0].field_1 + 0x01 - 0x01] = storage_map_c[0];
                    require(storage_map_c[msg.sender] >= arg0, "ERC20: burn amount exceeds balance");
                    storage_map_c[msg.sender] -= arg0;
                    unresolved_18160ddd -= arg0;
                    emit Transfer(msg.sender, 0, arg0);
                }
            }
        }
        revert();
    }
    
    /// @custom:selector    0x5c975abb
    /// @custom:signature   Unresolved_5c975abb() public view returns (bool)
    function Unresolved_5c975abb() public view returns (bool) {
        return store_e;
    }
    
    /// @custom:selector    0x5cffe9de
    /// @custom:signature   Unresolved_5cffe9de(address arg0, address arg1, uint256 arg2, uint256 arg3) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    function Unresolved_5cffe9de(address arg0, address arg1, uint256 arg2, uint256 arg3) public payable {
        if (0x04 + (msg.data.length - 0x04) - 0x04 >= 0x80) {
            require(arg3 <= 0xffffffffffffffff);
            require(0x04 + arg3 + 0x1f < 0x04 + (msg.data.length - 0x04));
            require(msg.data[0x04 + arg3] <= 0xffffffffffffffff);
            require(0x04 + arg3 + 0x20 + msg.data[0x04 + arg3] <= 0x04 + (msg.data.length - 0x04));
            require(arg2 <= 0, "ERC20FlashMint: amount exceeds maxFlashLoan");
            require(arg1 == address(this), "ERC20FlashMint: wrong token");
            require(arg0, "ERC20: mint to the zero address");
            require(!store_e, "Pausable: paused");
            if (storage_map_c[0] - 0x01 <= storage_map_c[0] && storage_map_c[0] - 0x01 < storage_map_c[0]) {
                if (storage_map_c[0][storage_map_c[0] - 0x01] >= store_a) {
                    if (storage_map_c[arg0] - 0x01 <= storage_map_c[arg0] && (storage_map_c[arg0] - 0x01 < storage_map_c[arg0] && unresolved_18160ddd <= unresolved_18160ddd + arg2)) {
                        unresolved_18160ddd += arg2;
                        storage_map_c[arg0] += arg2;
                        emit Transfer(0, arg0, arg2);
                        (bool success, bytes memory ret0) = address(arg0).Unresolved_23e30c8b{ value: 0 }(msg.sender); // call
                        require(success);
                        uint256 var_j = var_j + (ret0.length + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
                        require(var_j + ret0.length - var_j < 0x20, "ERC20FlashMint: invalid return value");
                    }
                } else {
                    storage_map_c[0] += 0x01;
                    storage_map_c[0][storage_map_c[0] + 0x01 - 0x01] = store_a;
                    storage_map_c[0].field_1 += 0x01;
                    storage_map_c[0].field_1[storage_map_c[0].field_1 + 0x01 - 0x01] = storage_map_c[0];
                }
            }
        }
        revert();
    }
    
    /// @custom:selector    0x70a08231
    /// @custom:signature   Unresolved_70a08231(address arg0) public view returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_70a08231(address arg0) public view returns (uint256) {
        require(0x04 + (msg.data.length - 0x04) - 0x04 >= 0x20);
        require(true);
        return storage_map_c[arg0];
    }
    
    /// @custom:selector    0x715018a6
    /// @custom:signature   Unresolved_715018a6() public payable
    function Unresolved_715018a6() public payable {
        require(unresolved_8da5cb5b == msg.sender, "Ownable: caller is not the owner");
        store_m = 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_m;
        emit Event_8be0079c(unresolved_8da5cb5b, 0);
    }
    
    /// @custom:selector    0x7ecebe00
    /// @custom:signature   Unresolved_7ecebe00(address arg0) public view returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_7ecebe00(address arg0) public view returns (uint256) {
        require(0x04 + (msg.data.length - 0x04) - 0x04 >= 0x20);
        require(true);
        return storage_map_n[arg0];
    }
    
    /// @custom:selector    0x8129fc1c
    /// @custom:signature   Unresolved_8129fc1c() public payable
    function Unresolved_8129fc1c() public payable {
        if (!uint8(store_o / 0x0100)) {
            uint256 var_b = var_n;
            revert("Initializable: contract is already initialized");
        } else {
            require(store_p == 0x01, "Initializable: contract is already initialized");
            store_o = 0x01 | 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00 & store_o;
            if (uint8(store_o / 0x0100)) {
                require(uint8(store_o / 0x0100), "Initializable: contract is not initializing");
                require(uint8(store_o / 0x0100), "Initializable: contract is not initializing");
            } else {
                store_o = 0x0100 | 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00ff & store_o;
                uint256 var_c = 0x40 + var_c;
                revert("Initializable: contract is not initializing");
            }
        }
    }
    
    /// @custom:selector    0x8456cb59
    /// @custom:signature   Unresolved_8456cb59() public payable
    function Unresolved_8456cb59() public payable {
        require(unresolved_8da5cb5b == msg.sender, "Ownable: caller is not the owner");
        require(!store_e, "Pausable: paused");
        store_l = 0x01 | 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00 & store_l;
        emit Event_62e78cea(msg.sender);
    }
    
    /// @custom:selector    0x84b0196e
    /// @custom:signature   Unresolved_84b0196e() public view
    function Unresolved_84b0196e() public view {
        require(store_q == 0, "EIP712: Uninitialized");
        if ((store_k & 0x01) - (store_k / 0x02 < 0x20)) {
            uint256 var_a = var_a + (0x20 + (0x1f + store_k / 0x02) / 0x20 * 0x20);
        }
    }
    
    /// @custom:selector    0xa457c2d7
    /// @custom:signature   Unresolved_a457c2d7(address arg0, uint256 arg1) public payable returns (bool)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_a457c2d7(address arg0, uint256 arg1) public payable returns (bool) {
        require(0x04 + (msg.data.length - 0x04) - 0x04 >= 0x40);
        require(true);
        require(storage_map_d[msg.sender][arg0] >= arg1, "ERC20: decreased allowance below zero");
        require(msg.sender, "ERC20: approve from the zero address");
        require(arg0, "ERC20: approve to the zero address");
        storage_map_d[msg.sender][arg0] -= arg1;
        emit Event_8c5be1e5(msg.sender, arg0, storage_map_d[msg.sender][arg0] - arg1);
        return true;
    }
    
    /// @custom:selector    0xa9059cbb
    /// @custom:signature   Unresolved_a9059cbb(address arg0, uint256 arg1) public payable returns (bool)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_a9059cbb(address arg0, uint256 arg1) public payable returns (bool) {
        if (0x04 + (msg.data.length - 0x04) - 0x04 >= 0x40) {
            require(msg.sender, "ERC20: transfer from the zero address");
            require(arg0, "ERC20: transfer to the zero address");
            require(!store_e, "Pausable: paused");
            if (msg.sender && (arg0 && (storage_map_c[msg.sender] - 0x01 <= storage_map_c[msg.sender] && storage_map_c[msg.sender] - 0x01 < storage_map_c[msg.sender]))) {
                if (storage_map_c[msg.sender][storage_map_c[msg.sender] - 0x01] >= store_a) {
                    if (storage_map_c[arg0] - 0x01 <= storage_map_c[arg0] && storage_map_c[arg0] - 0x01 < storage_map_c[arg0]) {
                        require(storage_map_c[msg.sender] >= arg1, "ERC20: transfer amount exceeds balance");
                        storage_map_c[msg.sender] -= arg1;
                        storage_map_c[arg0] += arg1;
                        emit Transfer(msg.sender, arg0, arg1);
                        return true;
                    }
                } else {
                    storage_map_c[msg.sender] += 0x01;
                    storage_map_c[msg.sender][storage_map_c[msg.sender] + 0x01 - 0x01] = store_a;
                    storage_map_c[msg.sender].field_1 += 0x01;
                    storage_map_c[msg.sender].field_1[storage_map_c[msg.sender].field_1 + 0x01 - 0x01] = storage_map_c[msg.sender];
                }
            }
        }
        revert();
    }
    
    /// @custom:selector    0xd505accf
    /// @custom:signature   Unresolved_d505accf(address arg0) public pure
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_d505accf(address arg0) public pure {
        require(0x04 + (msg.data.length - 0x04) - 0x04 >= 0xe0);
        require(true);
    }
    
    /// @custom:selector    0xdd62ed3e
    /// @custom:signature   Unresolved_dd62ed3e(address arg0) public pure
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_dd62ed3e(address arg0) public pure {
        require(0x04 + (msg.data.length - 0x04) - 0x04 >= 0x40);
        require(true);
    }
    
    /// @custom:selector    0xf2fde38b
    /// @custom:signature   Unresolved_f2fde38b(address arg0) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_f2fde38b(address arg0) public payable {
        require(0x04 + (msg.data.length - 0x04) - 0x04 >= 0x20);
        require(true);
        require(unresolved_8da5cb5b == msg.sender, "Ownable: caller is not the owner");
        require(arg0, "Ownable: new owner is the zero address");
        store_m = arg0 | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_m;
        emit Event_8be0079c(unresolved_8da5cb5b, arg0);
    }
}
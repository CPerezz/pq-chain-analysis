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
    bytes public constant unresolved_d0e30db0 = ;
    
    bytes32 store_o; // storage slot: 0x02
    uint8 store_i; // storage slot: 0x02
    address[] public custodians; // storage slot: 0x05
    address[] public custodians_cold; // storage slot: 0x06
    bytes32 store_m; // storage slot: 0x09
    address public coldWallet; // storage slot: 0x0b
    bytes32 store_j; // storage slot: 0x0b
    address public impl_proposal; // storage slot: 0x0e
    bytes32 store_k; // storage slot: 0x0e
    uint256 public admin_nonce; // storage slot: 0x0f
    address store_p; // storage slot: 0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc
    bytes32 store_n; // storage slot: 0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc
    uint8 store_t; // storage slot: keccak256(memory[var_a + 0x20:var_a + 0x20 + (0x20 + var_e)])
    
    mapping(address => bytes32) storage_map_a; // storage slot: 0x01
    mapping(address => bytes32) storage_map_b; // storage slot: 0x03
    mapping(address => bytes32) storage_map_c; // storage slot: 0x04
    mapping(address => bytes32) storage_map_l; // storage slot: 0x08
    mapping(address => bytes32) storage_map_r; // storage slot: 0x0a
    mapping(address => bytes32) storage_map_s; // storage slot: 0x0c
    mapping(address => bytes32) storage_map_q; // storage slot: 0x0d
    
    event Event_5db9ee0a();
    event Event_62e78cea();
    event Event_bc7cd75a();
    event PauserAdded(address);
    event PauserRemoved(address);
    event WhitelistAdminAdded(address);
    event WhitelistAdminRemoved(address);
    event WhitelistedAdded(address);
    event WhitelistedRemoved(address);
    
    /// @custom:selector    0x82dc1ec4
    /// @custom:signature   addPauser(address arg0) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function addPauser(address arg0) public {
        require(true);
        require(msg.sender, "Roles: account is the zero address");
        require(storage_map_a[msg.sender].field_0, "PauserRole: caller does not have the Pauser role");
        require(arg0, "Roles: account is the zero address");
        require(!storage_map_a[arg0].field_0, "Roles: account already has role");
        storage_map_a[arg0] = 0x01 | 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00 & storage_map_a[arg0];
        emit PauserAdded(arg0);
    }
    
    /// @custom:selector    0x7362d9c8
    /// @custom:signature   addWhitelistAdmin(address arg0) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function addWhitelistAdmin(address arg0) public {
        require(true);
        require(msg.sender, "Roles: account is the zero address");
        require(storage_map_b[msg.sender].field_0, "WhitelistAdminRole: caller does not have the WhitelistAdmin role");
        require(arg0, "Roles: account is the zero address");
        require(!storage_map_b[arg0].field_0, "Roles: account already has role");
        storage_map_b[arg0] = 0x01 | 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00 & storage_map_b[arg0];
        emit WhitelistAdminAdded(arg0);
    }
    
    /// @custom:selector    0x10154bad
    /// @custom:signature   addWhitelisted(address arg0) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function addWhitelisted(address arg0) public {
        require(true);
        require(msg.sender, "Roles: account is the zero address");
        require(storage_map_b[msg.sender].field_0, "WhitelistAdminRole: caller does not have the WhitelistAdmin role");
        require(arg0, "Roles: account is the zero address");
        require(!storage_map_c[arg0].field_0, "Roles: account already has role");
        storage_map_c[arg0] = 0x01 | 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00 & storage_map_c[arg0];
        emit WhitelistedAdded(arg0);
    }
    
    /// @custom:selector    0x0c660be4
    /// @custom:signature   changeMember(address[] arg0, address[] arg1) public pure
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function changeMember(address[] arg0, address[] arg1) public pure {
        require(arg0 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg0] <= 0xffffffffffffffff);
        require(!(var_a + (0x20 * msg.data[0x04 + arg0] + 0x20) < var_a | var_a + (0x20 * msg.data[0x04 + arg0] + 0x20) > 0xffffffffffffffff));
        if (0 >= msg.data[0x04 + arg0]) {
            require(arg1 <= 0xffffffffffffffff);
        } else {
            require(msg.data[0x04 + arg0 + 0x20] == address(msg.data[0x04 + arg0 + 0x20]));
        }
    }
    
    /// @custom:selector    0x35c80c8c
    /// @custom:signature   isCustodian(address arg0) public view returns (bool)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function isCustodian(address arg0) public view returns (bool) {
        require(true);
        if (0 >= custodians) {
            return false;
        } else {
            if (0 < custodians) {
                return true;
            }
        }
    }
    
    /// @custom:selector    0x46fbf68e
    /// @custom:signature   isPauser(address arg0) public view returns (bool)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function isPauser(address arg0) public view returns (bool) {
        require(true);
        require(arg0, "Roles: account is the zero address");
        return storage_map_a[arg0].field_0;
    }
    
    /// @custom:selector    0xbb5f747b
    /// @custom:signature   isWhitelistAdmin(address arg0) public view returns (bool)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function isWhitelistAdmin(address arg0) public view returns (bool) {
        require(true);
        require(arg0, "Roles: account is the zero address");
        return storage_map_b[arg0].field_0;
    }
    
    /// @custom:selector    0x291d9549
    /// @custom:signature   removeWhitelisted(address arg0) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function removeWhitelisted(address arg0) public {
        require(true);
        require(msg.sender, "Roles: account is the zero address");
        require(storage_map_b[msg.sender].field_0, "WhitelistAdminRole: caller does not have the WhitelistAdmin role");
        require(arg0, "Roles: account is the zero address");
        require(storage_map_c[arg0].field_0, "Roles: account does not have role");
        storage_map_c[arg0] = 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00 & storage_map_c[arg0];
        emit WhitelistedRemoved(arg0);
    }
    
    /// @custom:selector    0x6ef8d66d
    /// @custom:signature   renouncePauser() public
    function renouncePauser() public {
        require(msg.sender, "Roles: account is the zero address");
        require(storage_map_a[msg.sender].field_0, "Roles: account does not have role");
        storage_map_a[msg.sender] = 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00 & storage_map_a[msg.sender];
        emit PauserRemoved(msg.sender);
    }
    
    /// @custom:selector    0x4c5a628c
    /// @custom:signature   renounceWhitelistAdmin() public
    function renounceWhitelistAdmin() public {
        require(msg.sender, "Roles: account is the zero address");
        require(storage_map_b[msg.sender].field_0, "Roles: account does not have role");
        storage_map_b[msg.sender] = 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00 & storage_map_b[msg.sender];
        emit WhitelistAdminRemoved(msg.sender);
    }
    
    /// @custom:selector    0xd6cd9473
    /// @custom:signature   renounceWhitelisted() public
    function renounceWhitelisted() public {
        require(msg.sender, "Roles: account is the zero address");
        require(storage_map_c[msg.sender].field_0, "Roles: account does not have role");
        storage_map_c[msg.sender] = 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00 & storage_map_c[msg.sender];
        emit WhitelistedRemoved(msg.sender);
    }
    
    /// @custom:selector    0x06087e5b
    /// @custom:signature   setColdWallet(address arg0) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function setColdWallet(address arg0) public {
        require(true);
        require(msg.sender, "Roles: account is the zero address");
        require(storage_map_b[msg.sender].field_0, "caller does not have the WhitelistAdmin role");
        require(store_i, "not paused");
        store_j = arg0 | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_j;
    }
    
    /// @custom:selector    0x83453832
    /// @custom:signature   setImplProposal(address arg0) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function setImplProposal(address arg0) public {
        require(true);
        require(msg.sender, "Roles: account is the zero address");
        require(storage_map_b[msg.sender].field_0, "caller does not have the WhitelistAdmin role");
        store_k = arg0 | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_k;
    }
    
    /// @custom:selector    0x0ad3aa19
    /// @custom:signature   Unresolved_0ad3aa19(address arg0) public pure
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_0ad3aa19(address arg0) public pure {
        require(true);
    }
    
    /// @custom:selector    0x11eaf601
    /// @custom:signature   Unresolved_11eaf601(address arg0) public pure
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_11eaf601(address arg0) public pure {
        require(true);
    }
    
    /// @custom:selector    0x1761d7ce
    /// @custom:signature   Unresolved_1761d7ce(address arg0) public view returns (bool)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_1761d7ce(address arg0) public view returns (bool) {
        require(true);
        return storage_map_l[arg0].field_0;
    }
    
    /// @custom:selector    0x1f61aebe
    /// @custom:signature   Unresolved_1f61aebe() public view returns (uint256)
    function Unresolved_1f61aebe() public view returns (uint256) {
        return store_m;
    }
    
    /// @custom:selector    0x243aa7c9
    /// @custom:signature   Unresolved_243aa7c9(uint256 arg0, uint256 arg1) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_243aa7c9(uint256 arg0, uint256 arg1) public {
        require(arg0 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg0] <= 0xffffffffffffffff);
        require(!(var_a + (0x20 * msg.data[0x04 + arg0] + 0x20) < var_a | var_a + (0x20 * msg.data[0x04 + arg0] + 0x20) > 0xffffffffffffffff));
        uint256 var_a = var_a + (0x20 * msg.data[0x04 + arg0] + 0x20);
        if (0 >= msg.data[0x04 + arg0]) {
            require(msg.sender, "Roles: account is the zero address");
            require(storage_map_b[msg.sender].field_0, "caller does not have the WhitelistAdmin role");
            require(store_i, "not paused");
            if (custodians * 0x02 % 0x03) {
                require(var_j >= 0x01 + custodians * 0x02 / 0x03, "signature invalid");
                require(var_j <= custodians, "signature invalid");
                if (0 >= var_j) {
                    if (0 >= custodians) {
                        require(0 >= 0x01 + custodians * 0x02 / 0x03, "insufficient signatures");
                        admin_nonce += 0x01;
                        if (!impl_proposal.codehash) {
                            require(impl_proposal.codehash, "non-contract address");
                        } else {
                            require(impl_proposal.codehash != 0xc5d2460186f7233c927e7db2dcc703c0e500b653ca82273b7bfad8045d85a470, "non-contract address");
                        }
                        store_n = impl_proposal;
                        emit Event_bc7cd75a(impl_proposal);
                    }
                } else {
                    if (0 < var_j) {
                        require(0x41 == var_r);
                        if (uint8(var_s) >= 0x1b) {
                            uint256 var_a = 0x20 + var_a;
                            require(memory[0x20]);
                        } else {
                            uint256 var_a = 0x20 + var_a;
                            revert();
                        }
                    }
                }
            }
        } else {
            require(msg.data[0x20 + (0x04 + arg0) + msg.data[0x20 + (0x04 + arg0)]] <= 0xffffffffffffffff);
            require(!(var_a + ((0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + msg.data[0x20 + (0x04 + arg0) + msg.data[0x20 + (0x04 + arg0)]]) + 0x20) < var_a | var_a + ((0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + msg.data[0x20 + (0x04 + arg0) + msg.data[0x20 + (0x04 + arg0)]]) + 0x20) > 0xffffffffffffffff));
        }
    }
    
    /// @custom:selector    0x26f589ff
    /// @custom:signature   Unresolved_26f589ff(address arg0) public pure
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_26f589ff(address arg0) public pure {
        require(true);
    }
    
    /// @custom:selector    0x3af32abf
    /// @custom:signature   Unresolved_3af32abf(address arg0) public view returns (bool)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_3af32abf(address arg0) public view returns (bool) {
        require(true);
        require(arg0, "Roles: account is the zero address");
        return storage_map_c[arg0].field_0;
    }
    
    /// @custom:selector    0x3f4ba83a
    /// @custom:signature   Unresolved_3f4ba83a() public
    function Unresolved_3f4ba83a() public {
        require(msg.sender, "Roles: account is the zero address");
        require(storage_map_a[msg.sender].field_0, "PauserRole: caller does not have the Pauser role");
        require(store_i, "Pausable: not paused");
        store_o = 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00 & store_o;
        emit Event_5db9ee0a(msg.sender);
    }
    
    /// @custom:selector    0x5c60da1b
    /// @custom:signature   Unresolved_5c60da1b() public view returns (address)
    function Unresolved_5c60da1b() public view returns (address) {
        return store_p;
    }
    
    /// @custom:selector    0x5c975abb
    /// @custom:signature   Unresolved_5c975abb() public view returns (bool)
    function Unresolved_5c975abb() public view returns (bool) {
        return store_i;
    }
    
    /// @custom:selector    0x65481ff7
    /// @custom:signature   Unresolved_65481ff7(address arg0) public pure
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_65481ff7(address arg0) public pure {
        require(true);
    }
    
    /// @custom:selector    0x8456cb59
    /// @custom:signature   Unresolved_8456cb59() public
    function Unresolved_8456cb59() public {
        require(msg.sender, "Roles: account is the zero address");
        require(storage_map_a[msg.sender].field_0, "PauserRole: caller does not have the Pauser role");
        require(!store_i, "Pausable: paused");
        store_o = 0x01 | 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00 & store_o;
        emit Event_62e78cea(msg.sender);
    }
    
    /// @custom:selector    0xa971a0ad
    /// @custom:signature   Unresolved_a971a0ad(address arg0) public view returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_a971a0ad(address arg0) public view returns (uint256) {
        require(true);
        return storage_map_q[arg0];
    }
    
    /// @custom:selector    0xbba15758
    /// @custom:signature   Unresolved_bba15758(uint256 arg0, uint256 arg1) public view
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_bba15758(uint256 arg0, uint256 arg1) public view {
        require(arg0 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg0] <= 0xffffffffffffffff);
        require(!(var_a + (0x20 * msg.data[0x04 + arg0] + 0x20) < var_a | var_a + (0x20 * msg.data[0x04 + arg0] + 0x20) > 0xffffffffffffffff));
        uint256 var_a = var_a + (0x20 * msg.data[0x04 + arg0] + 0x20);
        if (0 >= msg.data[0x04 + arg0]) {
            require(msg.sender, "Roles: account is the zero address");
            require(storage_map_b[msg.sender].field_0, "caller does not have the WhitelistAdmin role");
            require(store_i, "not paused");
        } else {
            require(msg.data[0x20 + (0x04 + arg0) + msg.data[0x20 + (0x04 + arg0)]] <= 0xffffffffffffffff);
            require(!(var_a + ((0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + msg.data[0x20 + (0x04 + arg0) + msg.data[0x20 + (0x04 + arg0)]]) + 0x20) < var_a | var_a + ((0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + msg.data[0x20 + (0x04 + arg0) + msg.data[0x20 + (0x04 + arg0)]]) + 0x20) > 0xffffffffffffffff));
        }
    }
    
    /// @custom:selector    0xca44f465
    /// @custom:signature   Unresolved_ca44f465() public view
    function Unresolved_ca44f465() public view {
        require(0 < custodians, "not custodian");
    }
    
    /// @custom:selector    0xd121b696
    /// @custom:signature   Unresolved_d121b696(address arg0) public view returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_d121b696(address arg0) public view returns (uint256) {
        require(true);
        return storage_map_r[arg0];
    }
    
    /// @custom:selector    0xd29ab55b
    /// @custom:signature   Unresolved_d29ab55b(address arg0) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_d29ab55b(address arg0) public {
        require(true);
        require(arg0, "relayer address is zero");
        require(msg.sender, "Roles: account is the zero address");
        require(storage_map_b[msg.sender].field_0, "caller does not have the WhitelistAdmin role");
        storage_map_l[arg0] = 0x01 | 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00 & storage_map_l[arg0];
    }
    
    /// @custom:selector    0xd50fd1f4
    /// @custom:signature   Unresolved_d50fd1f4(address arg0) public view returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_d50fd1f4(address arg0) public view returns (uint256) {
        require(true);
        return storage_map_s[arg0];
    }
    
    /// @custom:selector    0xdc5724e4
    /// @custom:signature   Unresolved_dc5724e4(address arg0) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_dc5724e4(address arg0) public {
        require(true);
        require(msg.sender, "Roles: account is the zero address");
        require(storage_map_b[msg.sender].field_0, "caller does not have the WhitelistAdmin role");
        storage_map_l[arg0] = 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00 & storage_map_l[arg0];
    }
    
    /// @custom:selector    0xfb80c747
    /// @custom:signature   Unresolved_fb80c747(uint256 arg0) public view returns (bool)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_fb80c747(uint256 arg0) public view returns (bool) {
        require(arg0 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg0] <= 0xffffffffffffffff);
        require(!(var_a + ((0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + msg.data[0x04 + arg0]) + 0x20) < var_a | var_a + ((0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + msg.data[0x04 + arg0]) + 0x20) > 0xffffffffffffffff));
        return store_t;
    }
    
    /// @custom:selector    0x97833876
    /// @custom:signature   updateColdWallet(address arg0) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function updateColdWallet(address arg0) public {
        require(true);
        require(msg.sender, "Roles: account is the zero address");
        require(storage_map_b[msg.sender].field_0, "caller does not have the WhitelistAdmin role");
        require(store_i, "not paused");
        require(arg0.codehash, "_factory must be contract");
        require(arg0.codehash != 0xc5d2460186f7233c927e7db2dcc703c0e500b653ca82273b7bfad8045d85a470, "_factory must be contract");
        require(coldWallet.code.length);
        (bool success, bytes memory ret0) = address(coldWallet).Unresolved_5bb47808{ value: 0 }(arg0); // call
        require(success);
    }
}
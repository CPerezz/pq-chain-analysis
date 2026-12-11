# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · candidate  (as of 2026-11-18)
A paymaster's signers must be replaced before their accounts take real code

Contract: MixinPaymaster 0xb942ec944a432ef9985cee4abc6996ad151a79e0
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0, the operator's own (this address)
Activity: 0 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0xb942ec944a432ef9985cee4abc6996ad151a79e0#code)

Why this severity: Works until a signer moves to real code; the admin or manager can install another signer first.

What happens: Sponsors an ERC-4337 operation only when the paymaster signature recovers to a key in its signer set. If a signer's account takes real code, its signature stops counting; an EIP-7702 delegation keeps working. The admin or manager can add another key first. It has no EntryPoint deposit at the block.

What the team can do: Add a new signer with addSigner and remove each old one with removeSigner before a signer's account takes real code.

Evidence:
- [The code](https://etherscan.io/address/0xb942ec944a432ef9985cee4abc6996ad151a79e0#code) checks the recovered address against its signer map; addSigner and removeSigner are admin- or manager-only.
- [The address](https://etherscan.io/address/0xb942ec944a432ef9985cee4abc6996ad151a79e0#code) has signers 0xD32d..., 0x7EC8... and 0xa6F2...; 0xD32d... is the admin and 0x7EC8... the manager.
- [The address](https://etherscan.io/address/0xb942ec944a432ef9985cee4abc6996ad151a79e0#code) has no EntryPoint deposit at the block.

# Sentences of What happens

- what-1: Sponsors an ERC-4337 operation only when the paymaster signature recovers to a key in its signer set.  (checks: accept, refuse, ec, signer-admin, signer-manager, signer-third, sel-validate, sel-signers)
- what-2: If a signer's account takes real code, its signature stops counting; an EIP-7702 delegation keeps working.  (checks: eip, ec)
- what-3: The admin or manager can add another key first.  (checks: admin, manager, add-admin, add-manager, sel-add)
- what-4: It has no EntryPoint deposit at the block.  (checks: deposit)

# Other parts and their checks

- evidence-1: checks accept, refuse, sel-signers, sel-add, sel-remove, add-plain, admin, manager, add-admin, add-manager
- evidence-2: checks signer-admin, signer-manager, signer-third, admin, manager
- evidence-3: checks deposit
- justification: checks signer-admin, signer-manager, signer-third, admin, manager, add-admin, add-manager, eip
- action: checks sel-add, sel-remove, add-admin, add-manager
- whose (operator): checks deposit, withdraw-plain, eth
- pattern PQ-17, severity INFORMATIONAL, impact liveness, evidence level bytecode
- facts the author states beside the tool's: {"name": "MixinPaymaster"}

# The author's checks, as run

- [ok] code-addr: the address runs a 15,597-byte contract, not a proxy or a delegation
    {"code": "0xb942ec944a432ef9985cee4abc6996ad151a79e0", "is": "contract", "bytes": 15597}
    found: contract, 15,597 bytes
- [ok] sel-signers: the code has a signer map getter
    {"selector": "0xb942ec944a432ef9985cee4abc6996ad151a79e0", "fn": "signers(address)"}
    found: 0x736c0d5b present
- [ok] sel-add: the code has a function that adds a signer
    {"selector": "0xb942ec944a432ef9985cee4abc6996ad151a79e0", "fn": "addSigner(address)"}
    found: 0xeb12d61e present
- [ok] sel-remove: the code has a function that removes a signer
    {"selector": "0xb942ec944a432ef9985cee4abc6996ad151a79e0", "fn": "removeSigner(address)"}
    found: 0x0e316ab7 present
- [ok] sel-role: the code has the role check the signer functions are guarded by
    {"selector": "0xb942ec944a432ef9985cee4abc6996ad151a79e0", "fn": "hasRole(bytes32,address)"}
    found: 0x91d14854 present
- [ok] sel-1271: the code has no ERC-1271 path for a signer with code
    {"selector": "0xb942ec944a432ef9985cee4abc6996ad151a79e0", "fn": "isValidSignature(bytes32,bytes)", "absent": true}
    found: 0x1626ba7e absent
- [ok] sel-validate: the code has the EntryPoint's paymaster validation entry point
    {"selector": "0xb942ec944a432ef9985cee4abc6996ad151a79e0", "fn": "validatePaymasterUserOp((address,uint256,bytes,bytes,bytes32,uint256,bytes32,bytes,bytes),bytes32,uint256)"}
    found: 0x52b7512c present
- [ok] sel-entrypoint: the code exposes its EntryPoint
    {"selector": "0xb942ec944a432ef9985cee4abc6996ad151a79e0", "fn": "entryPoint()"}
    found: 0xb0d691fe present
- [ok] ec: the code prepares the ecrecover precompile 0x01 and staticcalls it
    {"bytecode": "0xb942ec944a432ef9985cee4abc6996ad151a79e0", "has": "0x6001888888886040515f8152602001604052604051612cc19493929190613c9c565b6020604051602081039080840390855afa"}
    found: present in 15,597 bytes
- [ok] accept: a signature by a key whose signers entry is set is accepted (validationData 0)
    {"call": "0xb942ec944a432ef9985cee4abc6996ad151a79e0", "fn": "validatePaymasterUserOp((address,uint256,bytes,bytes,bytes32,uint256,bytes32,bytes,bytes),bytes32,uint256)(bytes,uint256)", "args": [["0x0000000000000000000000000000000000001234", 0, "0x", "0x", "0x0000000000000000000000000000000000000000000000000000000000000000", 0, "0x0000000000000000000000000000000000000000000000000000000000000000", "0xb942ec944a432ef9985cee4abc6996ad151a79e0000000000000000000000000000186a000000000000000000000000000000000010000000000000000000000008d64a50dd9b9a8c453090cf8d60c969148daaced4f3f1d0193610f7ae8610a7b177ca728bfb98e6c5135bd82c5a23bfa75a8d6756db57703c915a598405131841c", "0x"], "0x2793173b462c5f1a16ae6ca6e722a0bdf9bc3f569bae91066cf3c9725ec13d06", 0], "from": "0x4337084D9E255Ff0702461CF8895CE9E3b5Ff108", "override": {"0xb942ec944a432ef9985cee4abc6996ad151a79e0": {"stateDiff": {"0x8106c013befa7fc094acd463dd9d8a22877f32b8c5dd316d5f3add4cdc32907b": "0x0000000000000000000000000000000000000000000000000000000000000001"}}}, "is": ["0x", 0]}
    found: 0x, 0
- [ok] refuse: the same signature is refused (validationData 1) when that entry is not set
    {"call": "0xb942ec944a432ef9985cee4abc6996ad151a79e0", "fn": "validatePaymasterUserOp((address,uint256,bytes,bytes,bytes32,uint256,bytes32,bytes,bytes),bytes32,uint256)(bytes,uint256)", "args": [["0x0000000000000000000000000000000000001234", 0, "0x", "0x", "0x0000000000000000000000000000000000000000000000000000000000000000", 0, "0x0000000000000000000000000000000000000000000000000000000000000000", "0xb942ec944a432ef9985cee4abc6996ad151a79e0000000000000000000000000000186a000000000000000000000000000000000010000000000000000000000008d64a50dd9b9a8c453090cf8d60c969148daaced4f3f1d0193610f7ae8610a7b177ca728bfb98e6c5135bd82c5a23bfa75a8d6756db57703c915a598405131841c", "0x"], "0x2793173b462c5f1a16ae6ca6e722a0bdf9bc3f569bae91066cf3c9725ec13d06", 0], "from": "0x4337084D9E255Ff0702461CF8895CE9E3b5Ff108", "is": ["0x", 1]}
    found: 0x, 1
- [ok] admin: 0xD32d... holds DEFAULT_ADMIN_ROLE
    {"call": "0xb942ec944a432ef9985cee4abc6996ad151a79e0", "fn": "hasRole(bytes32,address)(bool)", "args": ["0x0000000000000000000000000000000000000000000000000000000000000000", "0xd32d67bab2a34ae75df1d3067bd31ff28def4c7d"], "is": true}
    found: True
- [ok] manager: 0x7EC8... holds MANAGER_ROLE
    {"call": "0xb942ec944a432ef9985cee4abc6996ad151a79e0", "fn": "hasRole(bytes32,address)(bool)", "args": ["0x241ecf16d79d0f8dbfb92cbc07fe17840425976cf0667f022fe9877caa831b08", "0x7ec82680e07c518ac87e079a28ddbe132c312453"], "is": true}
    found: True
- [ok] signer-admin: 0xD32d... is an approved signer
    {"call": "0xb942ec944a432ef9985cee4abc6996ad151a79e0", "fn": "signers(address)(bool)", "args": ["0xd32d67bab2a34ae75df1d3067bd31ff28def4c7d"], "is": true}
    found: True
- [ok] signer-manager: 0x7EC8... is an approved signer
    {"call": "0xb942ec944a432ef9985cee4abc6996ad151a79e0", "fn": "signers(address)(bool)", "args": ["0x7ec82680e07c518ac87e079a28ddbe132c312453"], "is": true}
    found: True
- [ok] signer-third: 0xa6F2... is an approved signer
    {"call": "0xb942ec944a432ef9985cee4abc6996ad151a79e0", "fn": "signers(address)(bool)", "args": ["0xa6f2a2565dc1638594d06c6908015074b385fbd3"], "is": true}
    found: True
- [ok] add-admin: the admin can add a signer
    {"call": "0xb942ec944a432ef9985cee4abc6996ad151a79e0", "fn": "addSigner(address)()", "args": ["0x000000000000000000000000000000000000dead"], "from": "0xd32d67bab2a34ae75df1d3067bd31ff28def4c7d", "is": "0x"}
    found: 
- [ok] add-manager: the manager can add a signer
    {"call": "0xb942ec944a432ef9985cee4abc6996ad151a79e0", "fn": "addSigner(address)()", "args": ["0x000000000000000000000000000000000000dead"], "from": "0x7ec82680e07c518ac87e079a28ddbe132c312453", "is": "0x"}
    found: 
- [ok] add-plain: an address with neither role is refused
    {"call": "0xb942ec944a432ef9985cee4abc6996ad151a79e0", "fn": "addSigner(address)()", "args": ["0x000000000000000000000000000000000000dead"], "from": "0x0000000000000000000000000000000000000001", "reverts_with": "0xe2517d3f"}
    found: reverted (eth_call: {'code': 3, 'message': 'execution reverted', 'data': '0xe2517d3f0000000000000000000000000000000000000000000000000000000000000001241ecf16d79d0f8dbfb92c)
- [ok] withdraw-plain: only the admin withdraws the EntryPoint deposit
    {"call": "0xb942ec944a432ef9985cee4abc6996ad151a79e0", "fn": "withdrawTo(address,uint256)()", "args": ["0x000000000000000000000000000000000000dead", 0], "from": "0x0000000000000000000000000000000000000001", "reverts_with": "0xe2517d3f"}
    found: reverted (eth_call: {'code': 3, 'message': 'execution reverted', 'data': '0xe2517d3f00000000000000000000000000000000000000000000000000000000000000010000000000000000000000)
- [ok] deposit: the EntryPoint deposit is zero
    {"call": "0xb942ec944a432ef9985cee4abc6996ad151a79e0", "fn": "getDeposit()(uint256)", "is": 0}
    found: 0
- [ok] eth: the address holds no ETH
    {"call": "0xca11bde05977b3631167028862be2a173976ca11", "fn": "getEthBalance(address)(uint256)", "args": ["0xb942ec944a432ef9985cee4abc6996ad151a79e0"], "is": 0}
    found: 0
- [ok] entrypoint: its EntryPoint is v0.8
    {"call": "0xb942ec944a432ef9985cee4abc6996ad151a79e0", "fn": "entryPoint()(address)", "is": "0x4337084D9E255Ff0702461CF8895CE9E3b5Ff108"}
    found: 0x4337084d9e255ff0702461cf8895ce9e3b5ff108
- [ok] code-admin: the admin is an account without code
    {"code": "0xd32d67bab2a34ae75df1d3067bd31ff28def4c7d", "is": "empty"}
    found: empty, 0 bytes
- [ok] code-manager: the manager is an account without code
    {"code": "0x7ec82680e07c518ac87e079a28ddbe132c312453", "is": "empty"}
    found: empty, 0 bytes
- [ok] code-third: the third signer is an account without code
    {"code": "0xa6f2a2565dc1638594d06c6908015074b385fbd3", "is": "empty"}
    found: empty, 0 bytes
- [ok] nonce-admin: the admin has never sent a transaction
    {"nonce": "0xd32d67bab2a34ae75df1d3067bd31ff28def4c7d", "is": 0}
    found: 0
- [ok] nonce-manager: the manager has never sent a transaction
    {"nonce": "0x7ec82680e07c518ac87e079a28ddbe132c312453", "is": 0}
    found: 0
- [ok] nonce-third: the third signer has never sent a transaction
    {"nonce": "0xa6f2a2565dc1638594d06c6908015074b385fbd3", "is": 0}
    found: 0
- [skip] eip: the EIP says ecrecover returns nothing for an account with real code, and a delegation still recovers
    {"ref": "https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md"}
    found: a written record, not re-run
- [ok] name-src: the verified source names the contract MixinPaymaster
    {"source": "0xb942ec944a432ef9985cee4abc6996ad151a79e0", "file": "src/MixinPaymaster.sol", "line": 8, "has": "contract MixinPaymaster is SingletonPaymasterV8"}
    found: src/MixinPaymaster.sol lines 8-8: contract MixinPaymaster is SingletonPaymasterV8 {

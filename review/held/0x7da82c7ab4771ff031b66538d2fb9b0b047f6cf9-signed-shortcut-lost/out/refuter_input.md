# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
Multisig owners' signed confirmations stop counting once they take real code

Contract: MultiSigWallet 0x7da82c7ab4771ff031b66538d2fb9b0b047f6cf9 · Golem: Multisig
Found by: eip-8151-impact · A signed shortcut (a permit, a signed order, a relayed call) stops working for an account with real code; the direct call still works.
Holds in ETH and priced tokens: $17,205,296, whose funds not established (this address)
Activity: 0 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0x7da82c7ab4771ff031b66538d2fb9b0b047f6cf9#code)

Why this severity: An owner with real code loses only its signed confirmation; it still confirms by its own call, and can be replaced.

What happens: This wallet holds 9,534 ETH and runs a transaction once 3 of its 7 owners confirm it, by direct call or by ECDSA signature. An owner whose account takes real code can no longer sign, and a signed batch including it fails; it still confirms by its own call. An EIP-7702 delegation keeps working.

What the team can do: Have an owner confirm by calling confirmTransaction, or replace it (removeOwner, addOwner), before its account moves to real code.

Evidence:
- [confirmTransactionWithSignatures](https://etherscan.io/address/0x7da82c7ab4771ff031b66538d2fb9b0b047f6cf9#code) counts ECDSA signatures and throws if any does not recover to an owner.
- [confirmTransaction](https://etherscan.io/address/0x7da82c7ab4771ff031b66538d2fb9b0b047f6cf9#code) counts an owner's own call with no signature; owners change only by a wallet transaction.

# Sentences of What happens

- what-1: This wallet holds 9,534 ETH and runs a transaction once 3 of its 7 owners confirm it, by direct call or by ECDSA signature.  (checks: eth, required, ownercount, confirm, ecdsa, addconf, isconf)
- what-2: An owner whose account takes real code can no longer sign, and a signed batch including it fails; it still confirms by its own call. An EIP-7702 delegation keeps working.  (checks: ecdsa, confirm, direct-o1, eip)

# Other parts and their checks

- evidence-1: checks ecdsa, addconf
- evidence-2: checks confirm, ownerexists, isconf, onlywallet, addowner, removeowner, exec
- justification: checks ecdsa, confirm, ownerexists, isconf, direct-o1, direct-o0, onlywallet, addowner, removeowner, exec, eip
- action: checks confirm, direct-o1, direct-o0, onlywallet, addowner, removeowner, exec
- pattern PQ-19, severity INFORMATIONAL, impact liveness, evidence level source
- facts the author states beside the tool's: {"label": "Golem: Multisig"}

# The author's checks, as run

- [ok] ecdsa: each signature in a signed batch must recover to a stored owner, else the whole call throws
    {"source": "0x7da82c7ab4771ff031b66538d2fb9b0b047f6cf9", "file": "MultiSigWallet.sol", "lines": [40, 41], "has": "if (!isOwner[ecrecover(transactionHash, v[i], rs[i], rs[v.length + i])])"}
    found: MultiSigWallet.sol lines 40-41: if (!isOwner[ecrecover(transactionHash, v[i], rs[i], rs[v.length + i])]) throw;
- [ok] addconf: a signed batch records a confirmation for each recovered owner
    {"source": "0x7da82c7ab4771ff031b66538d2fb9b0b047f6cf9", "file": "MultiSigWallet.sol", "line": 181, "has": "addConfirmation(transactionHash, ecrecover(transactionHash, v[i], rs[i], rs[i + v.length]));"}
    found: MultiSigWallet.sol lines 181-181: addConfirmation(transactionHash, ecrecover(transactionHash, v[i], rs[i], rs[i + v.length]));
- [ok] confirm: confirmTransaction records the calling owner's confirmation with no signature, then tries to execute
    {"source": "0x7da82c7ab4771ff031b66538d2fb9b0b047f6cf9", "file": "MultiSigWallet.sol", "lines": [168, 173], "has": "addConfirmation(transactionHash, msg.sender);"}
    found: MultiSigWallet.sol lines 168-173: function confirmTransaction(bytes32 transactionHash) public ownerExists(msg.sender) { addConfirmation(transactionHash, m
- [ok] ownerexists: confirmTransaction accepts any caller that is a stored owner
    {"source": "0x7da82c7ab4771ff031b66538d2fb9b0b047f6cf9", "file": "MultiSigWallet.sol", "lines": [50, 53], "has": "if (!isOwner[owner])"}
    found: MultiSigWallet.sol lines 50-53: modifier ownerExists(address owner) { if (!isOwner[owner]) throw;
- [ok] isconf: execution counts confirmations from the one record both paths write
    {"source": "0x7da82c7ab4771ff031b66538d2fb9b0b047f6cf9", "file": "MultiSigWallet.sol", "lines": [230, 234], "has": "if (confirmations[transactionHash][owners[i]])"}
    found: MultiSigWallet.sol lines 230-234: for (uint i=0; i<owners.length; i++) if (confirmations[transactionHash][owners[i]]) count += 1; if (count == required) r
- [ok] direct-o1: owner 0xd962...6641 can confirm by a direct call at the block
    {"call": "0x7da82c7ab4771ff031b66538d2fb9b0b047f6cf9", "fn": "confirmTransaction(bytes32)()", "args": ["0x1111111111111111111111111111111111111111111111111111111111111111"], "from": "0xd962eeb51c45b0585310c834fa93bcaf71bf6641", "is": ""}
    found: 
- [ok] direct-o0: owner 0x3562...12b8 can confirm by a direct call at the block
    {"call": "0x7da82c7ab4771ff031b66538d2fb9b0b047f6cf9", "fn": "confirmTransaction(bytes32)()", "args": ["0x1111111111111111111111111111111111111111111111111111111111111111"], "from": "0x3562d3fe8595a24ce3cf10c3d0c812a9d3b312b8", "is": ""}
    found: 
- [ok] direct-other: a caller that is not an owner cannot confirm
    {"call": "0x7da82c7ab4771ff031b66538d2fb9b0b047f6cf9", "fn": "confirmTransaction(bytes32)()", "args": ["0x1111111111111111111111111111111111111111111111111111111111111111"], "from": "0x000000000000000000000000000000000000dead", "reverts": true}
    found: reverted (eth_call: {'code': -32003, 'message': 'EVM error: InvalidJump'})
- [ok] required: three owner confirmations are needed
    {"call": "0x7da82c7ab4771ff031b66538d2fb9b0b047f6cf9", "fn": "required()(uint256)", "is": "3"}
    found: 3
- [ok] ownercount: the owner list (slot 3) has seven entries
    {"storage": "0x7da82c7ab4771ff031b66538d2fb9b0b047f6cf9", "slot": "0x0000000000000000000000000000000000000000000000000000000000000003", "is": "0x0000000000000000000000000000000000000000000000000000000000000007"}
    found: 0x0000000000000000000000000000000000000000000000000000000000000007
- [ok] onlywallet: owner changes are callable only by the wallet itself
    {"source": "0x7da82c7ab4771ff031b66538d2fb9b0b047f6cf9", "file": "MultiSigWallet.sol", "lines": [32, 35], "has": "if (msg.sender != address(this))"}
    found: MultiSigWallet.sol lines 32-35: modifier onlyWallet() { if (msg.sender != address(this)) throw; _;
- [ok] addowner: addOwner runs only as a wallet transaction
    {"source": "0x7da82c7ab4771ff031b66538d2fb9b0b047f6cf9", "file": "MultiSigWallet.sol", "lines": [89, 92], "has": "onlyWallet"}
    found: MultiSigWallet.sol lines 89-92: function addOwner(address owner) external onlyWallet ownerDoesNotExist(owner)
- [ok] removeowner: removeOwner runs only as a wallet transaction
    {"source": "0x7da82c7ab4771ff031b66538d2fb9b0b047f6cf9", "file": "MultiSigWallet.sol", "lines": [99, 102], "has": "onlyWallet"}
    found: MultiSigWallet.sol lines 99-102: function removeOwner(address owner) external onlyWallet ownerExists(owner)
- [ok] exec: a confirmed transaction is called from the wallet, so one addressed to the wallet itself can change owners
    {"source": "0x7da82c7ab4771ff031b66538d2fb9b0b047f6cf9", "file": "MultiSigWallet.sol", "line": 192, "has": "if (!tx.destination.call.value(tx.value)(tx.data))"}
    found: MultiSigWallet.sol lines 192-192: if (!tx.destination.call.value(tx.value)(tx.data))
- [ok] addowner-direct: an owner cannot add an owner by calling directly; it takes a wallet transaction
    {"call": "0x7da82c7ab4771ff031b66538d2fb9b0b047f6cf9", "fn": "addOwner(address)()", "args": ["0x000000000000000000000000000000000000dEaD"], "from": "0xd962eeb51c45b0585310c834fa93bcaf71bf6641", "reverts": true}
    found: reverted (eth_call: {'code': -32003, 'message': 'EVM error: InvalidJump'})
- [ok] no1271: the final ERC-1271 magic value is not in the code
    {"bytecode": "0x7da82c7ab4771ff031b66538d2fb9b0b047f6cf9", "has": "0x1626ba7e", "absent": true}
    found: absent in 4,694 bytes
- [ok] nolegacy: the legacy ERC-1271 magic value is not in the code
    {"bytecode": "0x7da82c7ab4771ff031b66538d2fb9b0b047f6cf9", "has": "0x20c13b0b", "absent": true}
    found: absent in 4,694 bytes
- [ok] gas: the recovery calls pass all gas but 25,050, not a fixed amount
    {"bytecode": "0x7da82c7ab4771ff031b66538d2fb9b0b047f6cf9", "has": "0x61da5a03f1"}
    found: present in 4,694 bytes
- [ok] code-o0: owner 0x3562...12b8 has no code
    {"code": "0x3562d3fe8595a24ce3cf10c3d0c812a9d3b312b8", "is": "empty"}
    found: empty, 0 bytes
- [ok] code-o1: owner 0xd962...6641 has no code
    {"code": "0xd962eeb51c45b0585310c834fa93bcaf71bf6641", "is": "empty"}
    found: empty, 0 bytes
- [ok] code-o2: owner 0xb21f...1eb6 has no code
    {"code": "0xb21f27b9c4137849c8a991fe1c18ab72a2f81eb6", "is": "empty"}
    found: empty, 0 bytes
- [ok] code-o3: owner 0x375f...eb5d has no code
    {"code": "0x375f71d809995d1129ffed391a737fd9097eeb5d", "is": "empty"}
    found: empty, 0 bytes
- [ok] code-o4: owner 0xa298...8e3d has no code
    {"code": "0xa2983bc3aa06b00da21bf99d37a148b45b538e3d", "is": "empty"}
    found: empty, 0 bytes
- [ok] code-o5: owner 0x30d0...584d has no code
    {"code": "0x30d07c15bda4814ac3cae97f7ed03b3d1461584d", "is": "empty"}
    found: empty, 0 bytes
- [ok] code-o6: owner 0xa03e...5159 has no code
    {"code": "0xa03e9590601f8ad2ad13bb23bcd362a481cf5159", "is": "empty"}
    found: empty, 0 bytes
- [ok] eth: the wallet holds 9,534.34 ETH
    {"call": "0xca11bde05977b3631167028862be2a173976ca11", "fn": "getEthBalance(address)(uint256)", "args": ["0x7da82c7ab4771ff031b66538d2fb9b0b047f6cf9"], "is": "9534344346947593314476"}
    found: 9534344346947593314476
- [skip] eip: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
    {"ref": "https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md"}
    found: a written record, not re-run

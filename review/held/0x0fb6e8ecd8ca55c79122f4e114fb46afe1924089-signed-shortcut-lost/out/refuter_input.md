# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
Vault owners whose accounts take real code lose signed automation orders

Contract: PrivateVaultAutomator 0x0fb6e8ecd8ca55c79122f4e114fb46afe1924089
Found by: eip-8151-impact · A signed shortcut (a permit, a signed order, a relayed call) stops working for an account with real code; the direct call still works.
Holds in ETH and priced tokens: $0, users' funds
Activity: 3,726 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0x0fb6e8ecd8ca55c79122f4e114fb46afe1924089#code)

Why this severity: Works until a vault owner moves to real code; that owner then loses automation but still calls the vault directly.

What happens: Operators of this automator run a multicall on a user's vault when the vault owner signed an order or allowance with ECDSA. An owner whose account takes real code stops passing that check; an EIP-7702 delegation keeps working. The owner can still call the vault directly.

What the team can do: Ask vault owners to call their vault directly before their account takes real code, or accept ERC-1271 approvals from them.

Evidence:
- [executeMulticallWithUserOrder](https://etherscan.io/address/0x0fb6e8ecd8ca55c79122f4e114fb46afe1924089#code) requires the order's ECDSA signer to equal the vault's owner.
- An operator [ran a multicall](https://etherscan.io/tx/0xd68df703826129327d463de35743d067fbe02c8c72cb9647bc54bfa33fee5831) under an agent allowance signed by its vault's owner, who can also call that vault directly.

# Sentences of What happens

- what-1: Operators of this automator run a multicall on a user's vault when the vault owner signed an order or allowance with ECDSA.  (checks: order-role, order-owner, allow-cmp, recover)
- what-2: An owner whose account takes real code stops passing that check; an EIP-7702 delegation keeps working.  (checks: order-cmp, recover)
- what-3: The owner can still call the vault directly.  (checks: direct-owner, direct-other)

# Other parts and their checks

- evidence-1: checks order-owner, order-cmp, recover
- evidence-2: checks tx-order, sel-allow, allow-cmp, vault-owner, direct-owner
- justification: checks order-cmp, recover, direct-owner
- action: checks recover, direct-owner
- whose (users): checks order-owner, vault-owner
- pattern PQ-19, severity INFORMATIONAL, impact liveness, evidence level source

# The author's checks, as run

- [ok] order-role: only an operator runs a user order, while the contract is not paused
    {"source": "0x0fb6e8ecd8ca55c79122f4e114fb46afe1924089", "file": "contracts/private-vault/core/PrivateVaultAutomator.sol", "line": 66, "has": "external onlyRole(OPERATOR_ROLE_HASH) whenNotPaused"}
    found: contracts/private-vault/core/PrivateVaultAutomator.sol lines 66-66: ) external onlyRole(OPERATOR_ROLE_HASH) whenNotPaused {
- [ok] order-owner: the order is checked against the vault owner, then the vault's multicall runs
    {"source": "0x0fb6e8ecd8ca55c79122f4e114fb46afe1924089", "file": "contracts/private-vault/core/PrivateVaultAutomator.sol", "lines": [67, 68], "has": "_validateOrder(abiEncodedUserOrder, orderSignature, vault.vaultOwner());"}
    found: contracts/private-vault/core/PrivateVaultAutomator.sol lines 67-68: _validateOrder(abiEncodedUserOrder, orderSignature, vault.vaultOwner()); vault.multicall(targets, callValues, data, call
- [ok] order-cmp: the recovered order signer must equal the vault owner
    {"source": "0x0fb6e8ecd8ca55c79122f4e114fb46afe1924089", "file": "contracts/private-vault/core/PrivateVaultAutomator.sol", "lines": [92, 93], "has": "require(userAddress == actor, InvalidSignature());"}
    found: contracts/private-vault/core/PrivateVaultAutomator.sol lines 92-93: address userAddress = _recoverOrder(abiEncodedUserOrder, orderSignature); require(userAddress == actor, InvalidSignature
- [ok] allow-cmp: a signed agent allowance must also recover to the vault owner
    {"source": "0x0fb6e8ecd8ca55c79122f4e114fb46afe1924089", "file": "contracts/private-vault/core/PrivateVaultAutomator.sol", "lines": [82, 83], "has": "require(actor == IPrivateVault(vault).vaultOwner(), InvalidSignature());"}
    found: contracts/private-vault/core/PrivateVaultAutomator.sol lines 82-83: address actor = _recoverAgentAllowance(abiEncodedAgentAllowance, signature); require(actor == IPrivateVault(vault).vault
- [ok] recover: orders and allowances are recovered with ECDSA only
    {"source": "0x0fb6e8ecd8ca55c79122f4e114fb46afe1924089", "file": "contracts/private-vault/core/CustomEIP712.sol", "lines": [24, 32], "has": "return ECDSA.recover(digest, signature);"}
    found: contracts/private-vault/core/CustomEIP712.sol lines 24-32: function _recoverOrder(bytes memory order, bytes memory signature) internal view returns (address) { bytes32 digest = _h
- [ok] paused: the automator is not paused at the block
    {"call": "0x0fb6e8ecd8ca55c79122f4e114fb46afe1924089", "fn": "paused()(bool)", "args": [], "is": "false"}
    found: False
- [ok] tx-order: an operator ran a multicall on vault 0x2886f5a5 under a signed agent allowance successfully
    {"tx": "0xd68df703826129327d463de35743d067fbe02c8c72cb9647bc54bfa33fee5831", "to": "0x0fb6e8ecd8ca55c79122f4e114fb46afe1924089", "ok": true}
    found: block 26,412,083, to 0x0fb6e8ecd8ca55c79122f4e114fb46afe1924089, succeeded
- [ok] vault-owner: the example vault belongs to the user who signed its order
    {"call": "0x2886f5a53d6d1e4e2bc3f2b2fb2e05a5a8315caf", "fn": "vaultOwner()(address)", "args": [], "is": "0x3372c9cf2a099928c3d22f7996eb635f7c8d759e"}
    found: 0x3372c9cf2a099928c3d22f7996eb635f7c8d759e
- [ok] direct-owner: the vault owner may call the vault's multicall directly
    {"call": "0x2886f5a53d6d1e4e2bc3f2b2fb2e05a5a8315caf", "data": "0x94c4d556000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000000000a000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000000e00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000", "from": "0x3372c9cf2a099928c3d22f7996eb635f7c8d759e", "is": "0x"}
    found: 0x
- [ok] direct-other: an unrelated caller is refused, so the direct call is an owner's right
    {"call": "0x2886f5a53d6d1e4e2bc3f2b2fb2e05a5a8315caf", "data": "0x94c4d556000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000000000a000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000000e00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000", "from": "0x000000000000000000000000000000000000dead", "reverts_with": "0x82b42900"}
    found: reverted (eth_call: {'data': '0x82b42900', 'code': 3, 'message': 'execution reverted'})
- [ok] sel-allow: 0x9d83fd7f, the example transaction's selector, is executeMulticallWithAgentAllowance
    {"selector": "0x0fb6e8ecd8ca55c79122f4e114fb46afe1924089", "fn": "executeMulticallWithAgentAllowance(address,address[],uint256[],bytes[],uint8[],bytes,bytes)"}
    found: 0x9d83fd7f present

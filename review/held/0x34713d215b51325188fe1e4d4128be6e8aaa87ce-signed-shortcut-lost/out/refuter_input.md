# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
AIDaUSBD holders whose accounts take real code lose permit

Contract: AIDollarAlphaUSBD 0x34713d215b51325188fe1e4d4128be6e8aaa87ce
Found by: eip-8151-impact · A signed shortcut (a permit, a signed order, a relayed call) stops working for an account with real code; the direct call still works.
Holds in ETH and priced tokens: $0 (this address)
Activity: 0 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0x34713d215b51325188fe1e4d4128be6e8aaa87ce#code)

Why this severity: A holder loses only the signed way, and only by moving its account to real code; the direct approve call still works.

What happens: This vault takes USBD and issues AIDaUSBD shares. A holder approves a spender by ECDSA permit or by a direct approve call. A holder whose account takes real code loses the permit; an EIP-7702 delegation keeps working. The permit path is live; no shares exist and withdrawals are off.

What the team can do: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.

Evidence:
- [permit](https://etherscan.io/address/0x34713d215b51325188fe1e4d4128be6e8aaa87ce#code) recovers the signer with ECDSA and requires it to equal the holder; the code never asks the holder's account.
- [approve](https://etherscan.io/address/0x34713d215b51325188fe1e4d4128be6e8aaa87ce#code) sets the caller's own allowance without a signature.
- [The vault](https://etherscan.io/address/0x34713d215b51325188fe1e4d4128be6e8aaa87ce#code) has issued no shares and its withdrawals are switched off; the admin's toggleWithdraw can switch them back on.

# Sentences of What happens

- what-1: This vault takes USBD and issues AIDaUSBD shares.  (checks: asset, asset-symbol, deposit, deposit-transfer)
- what-2: A holder approves a spender by ECDSA permit or by a direct approve call.  (checks: permit-fn, permit-body, recover, set-allowance, approve-fn, approve-body, approve-sets)
- what-3: A holder whose account takes real code loses the permit; an EIP-7702 delegation keeps working.  (checks: recover, match, no-1271)
- what-4: The permit path is live; no shares exist and withdrawals are off.  (checks: deadline, nonce, recover, match, supply, withdraw-off, withdraw-guard, toggle)

# Other parts and their checks

- evidence-1: checks permit-body, recover, match, no-1271
- evidence-2: checks approve-fn, approve-body, approve-sets
- evidence-3: checks supply, withdraw-off, withdraw-guard, toggle, admin
- justification: checks recover, match, approve-fn, approve-body, approve-sets
- action: checks recover, match, approve-fn, approve-body, approve-sets
- pattern PQ-19, severity INFORMATIONAL, impact liveness, evidence level source
- facts the author states beside the tool's: {"admin": "0xf3262049e2caa969696eec379eb4293e6595fdd3"}

# The author's checks, as run

- [ok] permit-fn: the runtime code has the EIP-2612 permit entry point
    {"selector": "0x34713d215b51325188fe1e4d4128be6e8aaa87ce", "fn": "permit(address,address,uint256,uint256,uint8,bytes32,bytes32)"}
    found: 0xd505accf present
- [ok] approve-fn: the runtime code has a direct approve entry point
    {"selector": "0x34713d215b51325188fe1e4d4128be6e8aaa87ce", "fn": "approve(address,uint256)"}
    found: 0x095ea7b3 present
- [ok] permit-body: permit is defined here, and this is its whole body
    {"source": "0x34713d215b51325188fe1e4d4128be6e8aaa87ce", "file": "lib/openzeppelin-contracts/contracts/token/ERC20/extensions/ERC20Permit.sol", "lines": [44, 67], "has": "function permit("}
    found: lib/openzeppelin-contracts/contracts/token/ERC20/extensions/ERC20Permit.sol lines 44-67: function permit( address owner, address spender, uint256 value, uint256 deadline, uint8 v, bytes32 r, bytes32 s ) public
- [ok] deadline: guard: the deadline is the caller's own argument, set ahead by the holder
    {"source": "0x34713d215b51325188fe1e4d4128be6e8aaa87ce", "file": "lib/openzeppelin-contracts/contracts/token/ERC20/extensions/ERC20Permit.sol", "line": 53, "has": "if (block.timestamp > deadline) {"}
    found: lib/openzeppelin-contracts/contracts/token/ERC20/extensions/ERC20Permit.sol lines 53-53: if (block.timestamp > deadline) {
- [ok] nonce: guard: a per-holder counter that a fresh signature meets
    {"source": "0x34713d215b51325188fe1e4d4128be6e8aaa87ce", "file": "lib/openzeppelin-contracts/contracts/utils/Nonces.sol", "line": 33, "has": "return _nonces[owner]++;"}
    found: lib/openzeppelin-contracts/contracts/utils/Nonces.sol lines 33-33: return _nonces[owner]++;
- [ok] recover: permit recovers the signer with ECDSA
    {"source": "0x34713d215b51325188fe1e4d4128be6e8aaa87ce", "file": "lib/openzeppelin-contracts/contracts/token/ERC20/extensions/ERC20Permit.sol", "line": 61, "has": "address signer = ECDSA.recover(hash, v, r, s);"}
    found: lib/openzeppelin-contracts/contracts/token/ERC20/extensions/ERC20Permit.sol lines 61-61: address signer = ECDSA.recover(hash, v, r, s);
- [ok] match: guard: the recovered address must be the holder
    {"source": "0x34713d215b51325188fe1e4d4128be6e8aaa87ce", "file": "lib/openzeppelin-contracts/contracts/token/ERC20/extensions/ERC20Permit.sol", "line": 62, "has": "if (signer != owner) {"}
    found: lib/openzeppelin-contracts/contracts/token/ERC20/extensions/ERC20Permit.sol lines 62-62: if (signer != owner) {
- [ok] set-allowance: permit's last state change sets the holder's own allowance
    {"source": "0x34713d215b51325188fe1e4d4128be6e8aaa87ce", "file": "lib/openzeppelin-contracts/contracts/token/ERC20/extensions/ERC20Permit.sol", "line": 66, "has": "_approve(owner, spender, value);"}
    found: lib/openzeppelin-contracts/contracts/token/ERC20/extensions/ERC20Permit.sol lines 66-66: _approve(owner, spender, value);
- [ok] approve-body: approve acts for the caller with no signature
    {"source": "0x34713d215b51325188fe1e4d4128be6e8aaa87ce", "file": "lib/openzeppelin-contracts/contracts/token/ERC20/ERC20.sol", "lines": [132, 136], "has": "address owner = _msgSender();"}
    found: lib/openzeppelin-contracts/contracts/token/ERC20/ERC20.sol lines 132-136: function approve(address spender, uint256 value) public virtual returns (bool) { address owner = _msgSender(); _approve(
- [ok] approve-sets: approve sets the caller's own allowance
    {"source": "0x34713d215b51325188fe1e4d4128be6e8aaa87ce", "file": "lib/openzeppelin-contracts/contracts/token/ERC20/ERC20.sol", "line": 134, "has": "_approve(owner, spender, value);"}
    found: lib/openzeppelin-contracts/contracts/token/ERC20/ERC20.sol lines 134-134: _approve(owner, spender, value);
- [ok] no-1271: the runtime code has no ERC-1271 entry point
    {"selector": "0x34713d215b51325188fe1e4d4128be6e8aaa87ce", "fn": "isValidSignature(bytes32,bytes)", "absent": true}
    found: 0x1626ba7e absent
- [ok] own-validator: the code's own signature check is a different, non-standard function
    {"selector": "0x34713d215b51325188fe1e4d4128be6e8aaa87ce", "fn": "isValidateSignature(bytes32,bytes)"}
    found: 0x952a6fe9 present
- [ok] validator-view: isValidateSignature is a view that answers for a manager's signature
    {"source": "0x34713d215b51325188fe1e4d4128be6e8aaa87ce", "file": "contracts/pre-vaults/BaseAIDollarAlpha.sol", "lines": [117, 122], "has": "function isValidateSignature(bytes32 hash, bytes memory signature) public view returns (bytes4)"}
    found: contracts/pre-vaults/BaseAIDollarAlpha.sol lines 117-122: function isValidateSignature(bytes32 hash, bytes memory signature) public view returns (bytes4) { if (hasRole(MANAGER_RO
- [ok] supply: the vault has issued no shares
    {"call": "0x34713d215b51325188fe1e4d4128be6e8aaa87ce", "fn": "totalSupply()(uint256)", "is": 0}
    found: 0
- [ok] withdraw-off: withdrawals are switched off at the block
    {"call": "0x34713d215b51325188fe1e4d4128be6e8aaa87ce", "fn": "withdrawEnabled()(bool)", "is": false}
    found: False
- [ok] withdraw-guard: withdraw and redeem revert while the switch is off
    {"source": "0x34713d215b51325188fe1e4d4128be6e8aaa87ce", "file": "contracts/pre-vaults/BaseAIDollarAlpha.sol", "line": 103, "has": "require(withdrawEnabled, \"Withdraw is disabled\");"}
    found: contracts/pre-vaults/BaseAIDollarAlpha.sol lines 103-103: require(withdrawEnabled, "Withdraw is disabled");
- [ok] toggle: toggleWithdraw flips the switch, and only the admin role can call it
    {"source": "0x34713d215b51325188fe1e4d4128be6e8aaa87ce", "file": "contracts/pre-vaults/BaseAIDollarAlpha.sol", "lines": [46, 49], "has": "function toggleWithdraw() external onlyRole(DEFAULT_ADMIN_ROLE)"}
    found: contracts/pre-vaults/BaseAIDollarAlpha.sol lines 46-49: function toggleWithdraw() external onlyRole(DEFAULT_ADMIN_ROLE) { withdrawEnabled = !withdrawEnabled; emit WithdrawToggl
- [ok] admin: the admin role is held by one address
    {"call": "0x34713d215b51325188fe1e4d4128be6e8aaa87ce", "fn": "getRoleMember(bytes32,uint256)(address)", "args": ["0x0000000000000000000000000000000000000000000000000000000000000000", 0], "is": "0xf3262049e2caa969696eec379eb4293e6595fdd3"}
    found: 0xf3262049e2caa969696eec379eb4293e6595fdd3
- [ok] admin-code: the admin role holder is a contract
    {"code": "0xf3262049e2caa969696eec379eb4293e6595fdd3", "is": "contract", "bytes": 171}
    found: contract, 171 bytes
- [ok] admin-version: the admin contract is Safe 1.4.1
    {"call": "0xf3262049e2caa969696eec379eb4293e6595fdd3", "fn": "VERSION()(string)", "is": "1.4.1"}
    found: 1.4.1
- [ok] admin-threshold: the admin Safe needs two owners to act
    {"call": "0xf3262049e2caa969696eec379eb4293e6595fdd3", "fn": "getThreshold()(uint256)", "is": 2}
    found: 2
- [ok] asset: the vault's asset is the USBD token
    {"call": "0x34713d215b51325188fe1e4d4128be6e8aaa87ce", "fn": "asset()(address)", "is": "0x6bede1c6009a78c222d9bdb7974bb67847fdb68c"}
    found: 0x6bede1c6009a78c222d9bdb7974bb67847fdb68c
- [ok] asset-symbol: the asset's symbol is USBD
    {"call": "0x6bede1c6009a78c222d9bdb7974bb67847fdb68c", "fn": "symbol()(string)", "is": "USBD"}
    found: USBD
- [ok] deposit: deposit takes the asset and mints shares
    {"source": "0x34713d215b51325188fe1e4d4128be6e8aaa87ce", "file": "contracts/pre-vaults/BaseAIDollarAlpha.sol", "lines": [87, 92], "has": "function deposit(uint256 assets, address receiver) public virtual override nonReentrant returns (uint256)"}
    found: contracts/pre-vaults/BaseAIDollarAlpha.sol lines 87-92: function deposit(uint256 assets, address receiver) public virtual override nonReentrant returns (uint256) { require(tota
- [ok] deposit-transfer: a deposit pulls the asset in and mints shares to the receiver
    {"source": "0x34713d215b51325188fe1e4d4128be6e8aaa87ce", "file": "lib/openzeppelin-contracts/contracts/token/ERC20/extensions/ERC4626.sol", "lines": [243, 255], "has": "SafeERC20.safeTransferFrom(_asset, caller, address(this), assets);"}
    found: lib/openzeppelin-contracts/contracts/token/ERC20/extensions/ERC4626.sol lines 243-255: function _deposit(address caller, address receiver, uint256 assets, uint256 shares) internal virtual { // If _asset is E
- [ok] usbd-balance: the vault holds no USBD
    {"call": "0x6bede1c6009a78c222d9bdb7974bb67847fdb68c", "fn": "balanceOf(address)(uint256)", "args": ["0x34713d215b51325188fe1e4d4128be6e8aaa87ce"], "is": 0}
    found: 0
- [ok] eth-balance: the vault holds no ETH
    {"call": "0xca11bde05977b3631167028862be2a173976ca11", "fn": "getEthBalance(address)(uint256)", "args": ["0x34713d215b51325188fe1e4d4128be6e8aaa87ce"], "is": 0}
    found: 0
- [ok] cap: the deposit cap is set and leaves room
    {"call": "0x34713d215b51325188fe1e4d4128be6e8aaa87ce", "fn": "maxDepositLimit()(uint256)", "is": 100000000000000000000000000}
    found: 100000000000000000000000000
- [ok] total-deposit: nothing has been deposited
    {"call": "0x34713d215b51325188fe1e4d4128be6e8aaa87ce", "fn": "totalDeposit()(uint256)", "is": 0}
    found: 0

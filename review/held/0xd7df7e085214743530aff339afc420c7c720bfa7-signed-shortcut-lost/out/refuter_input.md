# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
SY-zs-weETH holders whose accounts take real code lose permit

Contract: PendleZtakeWeETHSY 0xd7df7e085214743530aff339afc420c7c720bfa7 · project pendle
Found by: eip-8151-impact · A signed shortcut (a permit, a signed order, a relayed call) stops working for an account with real code; the direct call still works.
Holds in ETH and priced tokens: $0 (this address)
Activity: 376 transactions in 90 days
Upgradeable: yes
Code: verified (https://etherscan.io/address/0xe2713ea76ffcbf09ab161c5769ae55dfc286cc70#code)

Why this severity: A holder loses only the signed permit, and only by moving its account to real code; a direct approve call stays open.

What happens: SY-zs-weETH is a share token with about 41 shares outstanding; a holder approves a spender by permit or by a direct call. The permit recovers the signer with ECDSA and must equal the holder. A holder whose account takes real code loses permit and keeps approve; an EIP-7702 delegation still works.

What the team can do: Tell holders whose accounts take real code to call approve directly; permit stops for them, an EIP-7702 delegation keeps it.

Evidence:
- [permit](https://etherscan.io/address/0xe2713ea76ffcbf09ab161c5769ae55dfc286cc70#code) recovers the signer with ECDSA and requires it to equal the holder; the code never asks the holder's account.
- [approve](https://etherscan.io/address/0xe2713ea76ffcbf09ab161c5769ae55dfc286cc70#code) sets the caller's own allowance without a signature.
- [This transaction](https://etherscan.io/tx/0x74ccdce091ba37c0de9157b92f2b1114faaa897db5d089c3d89b60ebd726f4cd) used permit to set a holder's allowance to zero; that holder's nonce is 1.

# Sentences of What happens

- what-1: SY-zs-weETH is a share token with about 41 shares outstanding; a holder approves a spender by permit or by a direct call.  (checks: symbol, supply, permit-sel, approve-sel)
- what-2: The permit recovers the signer with ECDSA and must equal the holder.  (checks: recover, match, permit-body)
- what-3: A holder whose account takes real code loses permit and keeps approve; an EIP-7702 delegation still works.  (checks: recover, match, ecrecover, throw, no-1271, no-1271-legacy, approve-direct)

# Other parts and their checks

- evidence-1: checks permit-body, recover, match, permit-approve, no-1271, no-1271-legacy
- evidence-2: checks approve-sel, approve-direct
- evidence-3: checks permit-tx, permit-nonce, permit-log
- justification: checks recover, match, approve-direct
- action: checks recover, match, approve-direct
- pattern PQ-19, severity INFORMATIONAL, impact liveness, evidence level source
- facts the author states beside the tool's: {"project": "pendle"}

# The author's checks, as run

- [ok] permit-body: the whole permit body: it recovers with ECDSA and calls no account of the holder
    {"source": "0xe2713ea76ffcbf09ab161c5769ae55dfc286cc70", "file": "contracts/pendle/contracts/core/erc20/PendleERC20PermitUpg.sol", "lines": [44, 55], "has": ") public virtual override { require(block.timestamp <= deadline, \"ERC20Permit: expired deadline\"); bytes32 structHash = keccak256(abi.encode(_PERMIT_TYPEHASH, owner, spender, value, _useNonce(owner), deadline)); bytes32 hash = _hashTypedDataV4(structHash); address signer = ECDSA.recover(hash, v, r, s); require(signer == owner, \"ERC20Permit: invalid signature\"); _approve(owner, spender, value); }"}
    found: contracts/pendle/contracts/core/erc20/PendleERC20PermitUpg.sol lines 44-55: ) public virtual override { require(block.timestamp <= deadline, "ERC20Permit: expired deadline"); bytes32 structHash = 
- [ok] recover: permit recovers the signer with ECDSA
    {"source": "0xe2713ea76ffcbf09ab161c5769ae55dfc286cc70", "file": "contracts/pendle/contracts/core/erc20/PendleERC20PermitUpg.sol", "line": 51, "has": "address signer = ECDSA.recover(hash, v, r, s);"}
    found: contracts/pendle/contracts/core/erc20/PendleERC20PermitUpg.sol lines 51-51: address signer = ECDSA.recover(hash, v, r, s);
- [ok] match: the recovered address must be the holder named in the call
    {"source": "0xe2713ea76ffcbf09ab161c5769ae55dfc286cc70", "file": "contracts/pendle/contracts/core/erc20/PendleERC20PermitUpg.sol", "line": 52, "has": "require(signer == owner, \"ERC20Permit: invalid signature\");"}
    found: contracts/pendle/contracts/core/erc20/PendleERC20PermitUpg.sol lines 52-52: require(signer == owner, "ERC20Permit: invalid signature");
- [ok] permit-approve: a valid permit sets the allowance of the holder named in it
    {"source": "0xe2713ea76ffcbf09ab161c5769ae55dfc286cc70", "file": "contracts/pendle/contracts/core/erc20/PendleERC20PermitUpg.sol", "line": 54, "has": "_approve(owner, spender, value);"}
    found: contracts/pendle/contracts/core/erc20/PendleERC20PermitUpg.sol lines 54-54: _approve(owner, spender, value);
- [ok] ecrecover: the recovery is the ecrecover precompile; an empty answer is an error
    {"source": "0xe2713ea76ffcbf09ab161c5769ae55dfc286cc70", "file": "@openzeppelin/contracts/utils/cryptography/ECDSA.sol", "lines": [139, 141], "has": "address signer = ecrecover(hash, v, r, s); if (signer == address(0)) { return (address(0), RecoverError.InvalidSignature);"}
    found: @openzeppelin/contracts/utils/cryptography/ECDSA.sol lines 139-141: address signer = ecrecover(hash, v, r, s); if (signer == address(0)) { return (address(0), RecoverError.InvalidSignature
- [ok] throw: recover reverts on that error
    {"source": "0xe2713ea76ffcbf09ab161c5769ae55dfc286cc70", "file": "@openzeppelin/contracts/utils/cryptography/ECDSA.sol", "line": 153, "has": "_throwError(error);"}
    found: @openzeppelin/contracts/utils/cryptography/ECDSA.sol lines 153-153: _throwError(error);
- [ok] approve-direct: approve sets the caller's own allowance with no signature
    {"source": "0xe2713ea76ffcbf09ab161c5769ae55dfc286cc70", "file": "contracts/pendle/contracts/core/erc20/PendleERC20Upg.sol", "lines": [144, 146], "has": "function approve(address spender, uint256 amount) external virtual override returns (bool) { address owner = _msgSender(); _approve(owner, spender, amount);"}
    found: contracts/pendle/contracts/core/erc20/PendleERC20Upg.sol lines 144-146: function approve(address spender, uint256 amount) external virtual override returns (bool) { address owner = _msgSender(
- [ok] pause-gate: the pause gates token movements only; approve and permit do not reach it
    {"source": "0xe2713ea76ffcbf09ab161c5769ae55dfc286cc70", "file": "contracts/pendle/contracts/core/StandardizedYield/SYBaseUpg.sol", "line": 179, "has": ") internal virtual override whenNotPaused {}"}
    found: contracts/pendle/contracts/core/StandardizedYield/SYBaseUpg.sol lines 179-179: function _beforeTokenTransfer(address, address, uint256) internal virtual override whenNotPaused {}
- [ok] team: the code names Pendle as the team that wrote it
    {"source": "0xe2713ea76ffcbf09ab161c5769ae55dfc286cc70", "file": "contracts/pendle/contracts/core/erc20/PendleERC20Upg.sol", "line": 12, "has": "Pendle's ERC20 implementation"}
    found: contracts/pendle/contracts/core/erc20/PendleERC20Upg.sol lines 12-12: * @dev Pendle's ERC20 implementation, modified from @openzeppelin implementation
- [ok] permit-sel: permit is in the deployed code
    {"selector": "0xe2713ea76ffcbf09ab161c5769ae55dfc286cc70", "fn": "permit(address,address,uint256,uint256,uint8,bytes32,bytes32)"}
    found: 0xd505accf present
- [ok] approve-sel: approve is in the deployed code
    {"selector": "0xe2713ea76ffcbf09ab161c5769ae55dfc286cc70", "fn": "approve(address,uint256)"}
    found: 0x095ea7b3 present
- [ok] no-1271: the runtime code has no ERC-1271 selector
    {"bytecode": "0xe2713ea76ffcbf09ab161c5769ae55dfc286cc70", "has": "1626ba7e", "absent": true}
    found: absent in 18,064 bytes
- [ok] no-1271-legacy: the runtime code has no legacy ERC-1271 selector
    {"bytecode": "0xe2713ea76ffcbf09ab161c5769ae55dfc286cc70", "has": "20c13b0b", "absent": true}
    found: absent in 18,064 bytes
- [ok] not-paused: the token is not paused at the block
    {"call": "0xd7df7e085214743530aff339afc420c7c720bfa7", "fn": "paused()(bool)", "is": false}
    found: False
- [ok] supply: about 41 shares are outstanding at the block
    {"call": "0xd7df7e085214743530aff339afc420c7c720bfa7", "fn": "totalSupply()(uint256)", "is": 40831786998508470507}
    found: 40831786998508470507
- [ok] self-balance: this contract holds none of its own shares
    {"call": "0xd7df7e085214743530aff339afc420c7c720bfa7", "fn": "balanceOf(address)(uint256)", "args": ["0xd7df7e085214743530aff339afc420c7c720bfa7"], "is": 0}
    found: 0
- [ok] symbol: the token's symbol at the block
    {"call": "0xd7df7e085214743530aff339afc420c7c720bfa7", "fn": "symbol()(string)", "is": "SY-zs-weETH"}
    found: SY-zs-weETH
- [ok] permit-tx: a holder's permit call went to this address and succeeded
    {"tx": "0x74ccdce091ba37c0de9157b92f2b1114faaa897db5d089c3d89b60ebd726f4cd", "to": "0xd7df7e085214743530aff339afc420c7c720bfa7", "ok": true}
    found: block 19,820,310, to 0xd7df7e085214743530aff339afc420c7c720bfa7, succeeded
- [ok] permit-nonce: that holder has used one permit
    {"call": "0xd7df7e085214743530aff339afc420c7c720bfa7", "fn": "nonces(address)(uint256)", "args": ["0xF89B5f360fc018FCF6833600f8A7AB81D2A59E9c"], "is": 1}
    found: 1
- [ok] permit-log: the contract emitted one Approval for that holder in that block
    {"logs": "0xd7df7e085214743530aff339afc420c7c720bfa7", "topic": "0x8c5be1e5ebec7d5bd14f71427d1e84f3dd0314c0f7b2291e5b200ac8c7c3b925", "topics": ["0x000000000000000000000000f89b5f360fc018fcf6833600f8a7ab81d2a59e9c"], "from": 19820310, "to": 19820310, "count": 1}
    found: 1 logs in blocks 19,820,310 to 19,820,310, the last in block 19,820,310
- [ok] impl-slot: the proxy points at the implementation whose source is cited
    {"storage": "0xd7df7e085214743530aff339afc420c7c720bfa7", "slot": "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc", "is": "0xe2713ea76ffcbf09ab161c5769ae55dfc286cc70"}
    found: 0x000000000000000000000000e2713ea76ffcbf09ab161c5769ae55dfc286cc70

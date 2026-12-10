# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · candidate  (as of 2026-11-18)
Signed reward claims fail once the admin key's account takes real code

Contract: Staker 0x00346845fb86aec9d627109ff70cf4a27a6525fe · project house-of-panda
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $95, whose funds not established
Activity: 0 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0x00346845fb86aec9d627109ff70cf4a27a6525fe#code)

Why this severity: Nothing breaks unless the admin key holder moves that account to real code, and the owner can install another key first.

What happens: One claim path pays a staker's rewards on a signature from the stored admin key. If that key's account takes real code, its signature stops counting and the path fails until the owner installs another key. The contract is not paused at the block, and stakers can also collect by calling it directly.

What the team can do: Replace the admin key with changeAdmin before that account moves to real code; an EIP-7702 delegation keeps working.

Evidence:
- The [verified source](https://etherscan.io/address/0x00346845fb86aec9d627109ff70cf4a27a6525fe#code) recovers the claim's signature with bare ecrecover and compares it with the stored admin key.
- Only the [owner](https://etherscan.io/address/0x75a056b587113bc5a6017cb9e8d90af439fe21f8) can replace that key, with changeAdmin.
- At the block the admin key is [0x331119be…49adf4](https://etherscan.io/address/0x331119be9fe1e34ca823e221192fd8847849adf4), an account without code.

# Sentences of What happens

- what-1: One claim path pays a staker's rewards on a signature from the stored admin key.  (checks: sigcheck, ecdsa, adminkey)
- what-2: If that key's account takes real code, its signature stops counting and the path fails until the owner installs another key.  (checks: ecdsa, rotate, owner, ownereoa)
- what-3: The contract is not paused at the block, and stakers can also collect by calling it directly.  (checks: paused, direct)

# Other parts and their checks

- evidence-1: checks ecdsa, sigcheck
- evidence-2: checks rotate, owner
- evidence-3: checks adminkey, admincode
- justification: checks ecdsa, rotate
- action: checks rotate, owner
- pattern PQ-17, severity INFORMATIONAL, impact liveness, evidence level source
- facts the author states beside the tool's: {"project": "house-of-panda"}

# The author's checks, as run

- [ok] sigcheck: the signed claim path requires the signature of the stored admin key
    {"source": "0x00346845fb86aec9d627109ff70cf4a27a6525fe", "file": "Staker.sol", "line": 453, "has": "require(_isSigner(admin, message, sig), \"x signature\");"}
    found: Staker.sol lines 453-453: require(_isSigner(admin, message, sig), "x signature");
- [ok] ecdsa: the signature is recovered with bare ecrecover and compared with the named account
    {"source": "0x00346845fb86aec9d627109ff70cf4a27a6525fe", "file": "SigVerifier.sol", "lines": [34, 39], "has": "return ecrecover(message, sig.v, sig.r, sig.s) == account;"}
    found: SigVerifier.sol lines 34-39: function _isSigner( address account, bytes32 message, Sig memory sig ) internal override pure returns (bool) { return ec
- [ok] adminkey: the signing key the claim path trusts, as stored at the block
    {"call": "0x00346845fb86aec9d627109ff70cf4a27a6525fe", "fn": "admin()(address)", "is": "0x331119be9fe1e34ca823e221192fd8847849adf4"}
    found: 0x331119be9fe1e34ca823e221192fd8847849adf4
- [ok] admincode: the admin key's account has no code, so the path works until that account takes real code
    {"code": "0x331119be9fe1e34ca823e221192fd8847849adf4", "is": "empty"}
    found: empty, 0 bytes
- [ok] adminnonce: the admin key has sent transactions at the block
    {"nonce": "0x331119be9fe1e34ca823e221192fd8847849adf4", "is": 123}
    found: 123
- [ok] rotate: the owner alone can install a new admin key
    {"source": "0x00346845fb86aec9d627109ff70cf4a27a6525fe", "file": "Staker.sol", "lines": [122, 124], "has": "function changeAdmin(address newAdmin_) external onlyOwner"}
    found: Staker.sol lines 122-124: function changeAdmin(address newAdmin_) external onlyOwner { _setAdmin(newAdmin_); }
- [ok] owner: the owner that can call changeAdmin, at the block
    {"call": "0x00346845fb86aec9d627109ff70cf4a27a6525fe", "fn": "owner()(address)", "is": "0x75a056b587113bc5a6017cb9e8d90af439fe21f8"}
    found: 0x75a056b587113bc5a6017cb9e8d90af439fe21f8
- [ok] ownereoa: the owner is an account without code, able to send the changeAdmin transaction
    {"code": "0x75a056b587113bc5a6017cb9e8d90af439fe21f8", "is": "empty"}
    found: empty, 0 bytes
- [ok] paused: the contract is not paused at the block
    {"call": "0x00346845fb86aec9d627109ff70cf4a27a6525fe", "fn": "paused()(bool)", "is": false}
    found: False
- [ok] direct: the direct claim path takes no signature parameter
    {"source": "0x00346845fb86aec9d627109ff70cf4a27a6525fe", "file": "Staker.sol", "lines": [306, 309], "has": "function collectRewards( uint32 projectId, uint16 rewardType ) external nonReentrant returns (bool) {"}
    found: Staker.sol lines 306-309: function collectRewards( uint32 projectId, uint16 rewardType ) external nonReentrant returns (bool) {
- [ok] nometa: the runtime code has no meta-transaction entry point; its one recovery is the admin check
    {"selector": "0x00346845fb86aec9d627109ff70cf4a27a6525fe", "fn": "executeMetaTransaction(address,bytes,bytes32,bytes32,uint8)", "absent": true}
    found: 0x0c53c51c absent
- [ok] pm: the project manager address the claim paths read is set (first slot of the contract's own variables)
    {"storage": "0x00346845fb86aec9d627109ff70cf4a27a6525fe", "slot": "3", "is": "0xb224d609ec38e01d7caaf731b2465f33b8105229"}
    found: 0x000000000000000000000000b224d609ec38e01d7caaf731b2465f33b8105229
- [ok] coin: the reward token in storage is the USDT contract (next slot)
    {"storage": "0x00346845fb86aec9d627109ff70cf4a27a6525fe", "slot": "4", "is": "0xdac17f958d2ee523a2206206994597c13d831ec7"}
    found: 0x000000000000000000000000dac17f958d2ee523a2206206994597c13d831ec7
- [ok] team: the verified source names the project this contract belongs to
    {"source": "0x00346845fb86aec9d627109ff70cf4a27a6525fe", "file": "Staker.sol", "line": 7, "has": "This contract is a part of the House of Panda project."}
    found: Staker.sol lines 7-7: * This contract is a part of the House of Panda project.

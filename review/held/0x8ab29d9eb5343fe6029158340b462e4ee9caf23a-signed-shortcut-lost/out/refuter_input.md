# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
dEURO holders whose accounts take real code lose permit and signed transfers

Contract: DecentralizedEURO 0x8ab29d9eb5343fe6029158340b462e4ee9caf23a
Found by: eip-8151-impact · A signed shortcut (a permit, a signed order, a relayed call) stops working for an account with real code; the direct call still works.
Holds in ETH and priced tokens: $0, users' funds (this address)
Activity: 0 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0x8ab29d9eb5343fe6029158340b462e4ee9caf23a#code)

Why this severity: Breaks only if a holder moves to real code, and that holder can still approve and transfer directly.

What happens: This euro token's permit and signed transfers accept a holder's ECDSA signature only. A holder whose account takes real code loses them; an EIP-7702 delegation keeps working, and direct approve and transfer still work. At the block this deployment has no tokens in circulation.

What the team can do: Tell holders whose accounts take real code to approve and transfer directly; their permits and signed transfers stop working.

Evidence:
- [permit](https://etherscan.io/address/0x8ab29d9eb5343fe6029158340b462e4ee9caf23a#code) recovers the signer with ECDSA and requires the owner; transferWithAuthorization does the same for the payer.
- [totalSupply](https://etherscan.io/address/0x8ab29d9eb5343fe6029158340b462e4ee9caf23a#readContract) is zero at the block.

# Sentences of What happens

- what-1: This euro token's permit and signed transfers accept a holder's ECDSA signature only.  (checks: permit, auth, ecdsa)
- what-2: A holder whose account takes real code loses them; an EIP-7702 delegation keeps working, and direct approve and transfer still work.  (checks: permit, auth, ecdsa, direct-transfer, direct-approve)
- what-3: At the block this deployment has no tokens in circulation.  (checks: supply)

# Other parts and their checks

- evidence-1: checks permit, permit-cmp, auth
- evidence-2: checks supply
- justification: checks permit, auth, direct-transfer, direct-approve
- action: checks permit, auth, direct-transfer, direct-approve
- whose (users): checks permit, direct-transfer
- pattern PQ-19, severity INFORMATIONAL, impact liveness, evidence level source

# The author's checks, as run

- [ok] permit: permit recovers the signer of the owner's approval with ECDSA
    {"source": "0x8ab29d9eb5343fe6029158340b462e4ee9caf23a", "file": "@openzeppelin/contracts/token/ERC20/extensions/ERC20Permit.sol", "line": 61, "has": "address signer = ECDSA.recover(hash, v, r, s);"}
    found: @openzeppelin/contracts/token/ERC20/extensions/ERC20Permit.sol lines 61-61: address signer = ECDSA.recover(hash, v, r, s);
- [ok] permit-cmp: permit reverts unless the recovered address is the owner
    {"source": "0x8ab29d9eb5343fe6029158340b462e4ee9caf23a", "file": "@openzeppelin/contracts/token/ERC20/extensions/ERC20Permit.sol", "line": 62, "has": "if (signer != owner) {"}
    found: @openzeppelin/contracts/token/ERC20/extensions/ERC20Permit.sol lines 62-62: if (signer != owner) {
- [ok] auth: signed transfers require the recovered address to be the payer
    {"source": "0x8ab29d9eb5343fe6029158340b462e4ee9caf23a", "file": "contracts/impl/ERC3009.sol", "line": 164, "has": "require(ECDSA.recover(hash, v, r, s) == from, _INVALID_SIGNATURE_ERROR);"}
    found: contracts/impl/ERC3009.sol lines 164-164: require(ECDSA.recover(hash, v, r, s) == from, _INVALID_SIGNATURE_ERROR);
- [ok] ecdsa: ECDSA.recover calls the ecrecover precompile, with no ERC-1271 branch
    {"source": "0x8ab29d9eb5343fe6029158340b462e4ee9caf23a", "file": "@openzeppelin/contracts/utils/cryptography/ECDSA.sol", "line": 148, "has": "address signer = ecrecover(hash, v, r, s);"}
    found: @openzeppelin/contracts/utils/cryptography/ECDSA.sol lines 148-148: address signer = ecrecover(hash, v, r, s);
- [ok] direct-transfer: a holder can transfer its tokens by calling transfer itself
    {"source": "0x8ab29d9eb5343fe6029158340b462e4ee9caf23a", "file": "@openzeppelin/contracts/token/ERC20/ERC20.sol", "lines": [104, 106], "has": "_transfer(owner, to, value);"}
    found: @openzeppelin/contracts/token/ERC20/ERC20.sol lines 104-106: function transfer(address to, uint256 value) public virtual returns (bool) { address owner = _msgSender(); _transfer(own
- [ok] direct-approve: a holder can approve a spender by calling approve itself
    {"source": "0x8ab29d9eb5343fe6029158340b462e4ee9caf23a", "file": "@openzeppelin/contracts/token/ERC20/ERC20.sol", "lines": [127, 129], "has": "_approve(owner, spender, value);"}
    found: @openzeppelin/contracts/token/ERC20/ERC20.sol lines 127-129: function approve(address spender, uint256 value) public virtual returns (bool) { address owner = _msgSender(); _approve(
- [ok] supply: no tokens exist at the block
    {"call": "0x8ab29d9eb5343fe6029158340b462e4ee9caf23a", "fn": "totalSupply()(uint256)", "args": [], "is": "0"}
    found: 0

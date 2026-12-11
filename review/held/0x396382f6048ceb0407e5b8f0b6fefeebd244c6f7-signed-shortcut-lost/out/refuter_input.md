# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
PalladiumV3 holders whose accounts take real code lose permit

Contract: PalladiumV3 0x396382f6048ceb0407e5b8f0b6fefeebd244c6f7
Found by: eip-8151-impact · A signed shortcut (a permit, a signed order, a relayed call) stops working for an account with real code; the direct call still works.
Holds in ETH and priced tokens: $0 (this address)
Activity: 68 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0x396382f6048ceb0407e5b8f0b6fefeebd244c6f7#code)

Why this severity: A holder loses only the signed way, and only by moving its account to real code; the direct call still works.

What happens: The PalladiumV3 token lets a holder approve a spender with an ECDSA-signed permit or a direct approve call. A holder whose account takes real code loses permit; an EIP-7702 delegation keeps working. The token is not paused, has a supply, and permit has no pause check, so the path is live.

What the team can do: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.

Evidence:
- [permit](https://etherscan.io/address/0x396382f6048ceb0407e5b8f0b6fefeebd244c6f7#code) recovers the signer with ECDSA and reverts unless it is the holder; permit never asks the holder's account.
- [approve](https://etherscan.io/address/0x396382f6048ceb0407e5b8f0b6fefeebd244c6f7#code) sets the caller's own allowance without a signature.

# Sentences of What happens

- what-1: The PalladiumV3 token lets a holder approve a spender with an ECDSA-signed permit or a direct approve call.  (checks: permit-fn, permit-body, recover, recover-lib, ecdsa, signer-match, approve-fn, approve-body, symbol)
- what-2: A holder whose account takes real code loses permit; an EIP-7702 delegation keeps working.  (checks: ecdsa, recover, recover-lib, signer-match, no-1271, no-1271-legacy, permit-body)
- what-3: The token is not paused, has a supply, and permit has no pause check, so the path is live.  (checks: paused, supply, permit-body)

# Other parts and their checks

- evidence-1: checks permit-body, recover, recover-lib, signer-match, ecdsa, no-1271, no-1271-legacy
- evidence-2: checks approve-fn, approve-body
- justification: checks recover, signer-match, no-1271, approve-body
- action: checks permit-body, approve-body, approve-fn
- pattern PQ-19, severity INFORMATIONAL, impact liveness, evidence level source

# The author's checks, as run

- [ok] permit-fn: the code has the permit function
    {"selector": "0x396382f6048ceb0407e5b8f0b6fefeebd244c6f7", "fn": "permit(address,address,uint256,uint256,uint8,bytes32,bytes32)"}
    found: 0xd505accf present
- [ok] approve-fn: the code has a direct approve function
    {"selector": "0x396382f6048ceb0407e5b8f0b6fefeebd244c6f7", "fn": "approve(address,uint256)"}
    found: 0x095ea7b3 present
- [ok] permit-body: permit's whole body: a deadline check, the digest, an ECDSA recovery, the signer check, the approval
    {"source": "0x396382f6048ceb0407e5b8f0b6fefeebd244c6f7", "file": "PalladiumV3.sol", "lines": [4909, 4932], "has": "function permit( address owner, address spender, uint256 value, uint256 deadline, uint8 v, bytes32 r, bytes32 s ) public virtual { if (block.timestamp > deadline) { revert ERC2612ExpiredSignature(deadline); } bytes32 structHash = keccak256(abi.encode(PERMIT_TYPEHASH, owner, spender, value, _useNonce(owner), deadline)); bytes32 hash = _hashTypedDataV4(structHash); address signer = ECDSA.recover(hash, v, r, s); if (signer != owner) { revert ERC2612InvalidSigner(signer, owner); } _approve(owner, spender, value); }"}
    found: PalladiumV3.sol lines 4909-4932: function permit( address owner, address spender, uint256 value, uint256 deadline, uint8 v, bytes32 r, bytes32 s ) public
- [ok] recover: permit recovers the signer with ECDSA
    {"source": "0x396382f6048ceb0407e5b8f0b6fefeebd244c6f7", "file": "PalladiumV3.sol", "line": 4926, "has": "address signer = ECDSA.recover(hash, v, r, s);"}
    found: PalladiumV3.sol lines 4926-4926: address signer = ECDSA.recover(hash, v, r, s);
- [ok] signer-match: the recovered address must be the holder named in the call, or permit reverts
    {"source": "0x396382f6048ceb0407e5b8f0b6fefeebd244c6f7", "file": "PalladiumV3.sol", "lines": [4927, 4929], "has": "if (signer != owner) { revert ERC2612InvalidSigner(signer, owner); }"}
    found: PalladiumV3.sol lines 4927-4929: if (signer != owner) { revert ERC2612InvalidSigner(signer, owner); }
- [ok] recover-lib: ECDSA.recover goes to tryRecover for these arguments
    {"source": "0x396382f6048ceb0407e5b8f0b6fefeebd244c6f7", "file": "PalladiumV3.sol", "lines": [1108, 1112], "has": "function recover(bytes32 hash, uint8 v, bytes32 r, bytes32 s) internal pure returns (address) { (address recovered, RecoverError error, bytes32 errorArg) = tryRecover(hash, v, r, s);"}
    found: PalladiumV3.sol lines 1108-1112: function recover(bytes32 hash, uint8 v, bytes32 r, bytes32 s) internal pure returns (address) { (address recovered, Reco
- [ok] ecdsa: tryRecover calls the ecrecover precompile that EIP-8151 changes
    {"source": "0x396382f6048ceb0407e5b8f0b6fefeebd244c6f7", "file": "PalladiumV3.sol", "line": 1096, "has": "address signer = ecrecover(hash, v, r, s);"}
    found: PalladiumV3.sol lines 1096-1096: address signer = ecrecover(hash, v, r, s);
- [ok] no-1271: the code holds no ERC-1271 isValidSignature selector
    {"bytecode": "0x396382f6048ceb0407e5b8f0b6fefeebd244c6f7", "has": "1626ba7e", "absent": true}
    found: absent in 6,552 bytes
- [ok] no-1271-legacy: the code holds no legacy isValidSignature selector
    {"bytecode": "0x396382f6048ceb0407e5b8f0b6fefeebd244c6f7", "has": "20c13b0b", "absent": true}
    found: absent in 6,552 bytes
- [ok] approve-body: approve sets the caller's own allowance with no signature
    {"source": "0x396382f6048ceb0407e5b8f0b6fefeebd244c6f7", "file": "PalladiumV3.sol", "lines": [433, 435], "has": "function approve(address spender, uint256 value) public virtual returns (bool) { address owner = _msgSender(); _approve(owner, spender, value);"}
    found: PalladiumV3.sol lines 433-435: function approve(address spender, uint256 value) public virtual returns (bool) { address owner = _msgSender(); _approve(
- [ok] supply: the token has a supply at this address, so it is in use here
    {"call": "0x396382f6048ceb0407e5b8f0b6fefeebd244c6f7", "fn": "totalSupply()(uint256)", "is": 52643000000000000000000000}
    found: 52643000000000000000000000
- [ok] symbol: the token's symbol is PLLDv3
    {"call": "0x396382f6048ceb0407e5b8f0b6fefeebd244c6f7", "fn": "symbol()(string)", "is": "PLLDv3"}
    found: PLLDv3
- [ok] paused: the token is not paused at the block
    {"call": "0x396382f6048ceb0407e5b8f0b6fefeebd244c6f7", "fn": "paused()(bool)", "is": false}
    found: False

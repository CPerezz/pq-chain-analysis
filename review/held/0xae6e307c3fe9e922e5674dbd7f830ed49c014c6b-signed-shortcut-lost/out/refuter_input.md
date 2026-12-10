# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
CREDI holders whose accounts take real code lose permit and signed transfers

Contract: CredefiToken 0xae6e307c3fe9e922e5674dbd7f830ed49c014c6b
Found by: eip-8151-impact · A signed shortcut (a permit, a signed order, a relayed call) stops working for an account with real code; the direct call still works.
Holds in ETH and priced tokens: $0, users' funds
Activity: 3,191 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0xae6e307c3fe9e922e5674dbd7f830ed49c014c6b#code)

Why this severity: Only the signed shortcut is lost: approve and transfer stay open to the holder's own account.

What happens: The CREDI token lets holders approve by signed permit and move tokens by a signed transfer authorization, both checked with ECDSA against the holder. A holder whose account takes real code loses both; an EIP-7702 delegation keeps working, and approve and transfer still work.

What the team can do: Before moving an account to real code, plan to call approve and transfer directly; signed permits stop counting.

Evidence:
- [_validateSignedData](https://etherscan.io/address/0xae6e307c3fe9e922e5674dbd7f830ed49c014c6b#code) recovers the signer with ecrecover and requires it to equal the holder; there is no ERC-1271 path.

# Sentences of What happens

- what-1: The CREDI token lets holders approve by signed permit and move tokens by a signed transfer authorization, both checked with ECDSA against the holder.  (checks: permit, twa, recover)
- what-2: A holder whose account takes real code loses both; an EIP-7702 delegation keeps working, and approve and transfer still work.  (checks: recover, approve, transfer)

# Other parts and their checks

- evidence-1: checks recover
- justification: checks recover, approve, transfer
- action: checks recover, approve, transfer
- whose (users): checks balances, transfer
- pattern PQ-19, severity INFORMATIONAL, impact liveness, evidence level source

# The author's checks, as run

- [ok] recover: the signature is recovered with ecrecover and must equal the named holder; no other scheme is tried
    {"source": "0xae6e307c3fe9e922e5674dbd7f830ed49c014c6b", "file": "CredefiToken.sol", "lines": [158, 160], "has": "recoveredAddress == signer"}
    found: CredefiToken.sol lines 158-160: address recoveredAddress = ecrecover(digest, v, r, s); // Explicitly disallow authorizations for address(0) as ecrecover
- [ok] permit: permit sets an allowance for the owner after checking the owner's signature
    {"source": "0xae6e307c3fe9e922e5674dbd7f830ed49c014c6b", "file": "CredefiToken.sol", "lines": [101, 105], "has": "_validateSignedData(owner, encodeData, v, r, s);"}
    found: CredefiToken.sol lines 101-105: bytes32 encodeData = keccak256(abi.encode(PERMIT_TYPEHASH, owner, spender, value, nonces[owner], deadline)); nonces[owne
- [ok] twa: transferWithAuthorization moves the holder's tokens after checking the holder's signature
    {"source": "0xae6e307c3fe9e922e5674dbd7f830ed49c014c6b", "file": "CredefiToken.sol", "lines": [126, 131], "has": "_validateSignedData(from, encodeData, v, r, s);"}
    found: CredefiToken.sol lines 126-131: _validateSignedData(from, encodeData, v, r, s); authorizationState[from][nonce] = true; emit AuthorizationUsed(from, non
- [ok] approve: approve sets an allowance for the caller with no signature
    {"source": "0xae6e307c3fe9e922e5674dbd7f830ed49c014c6b", "file": "CredefiToken.sol", "lines": [66, 69], "has": "_approve(msg.sender, spender, value);"}
    found: CredefiToken.sol lines 66-69: function approve(address spender, uint256 value) external override returns (bool) { _approve(msg.sender, spender, value)
- [ok] transfer: transfer moves the caller's own tokens with no signature
    {"source": "0xae6e307c3fe9e922e5674dbd7f830ed49c014c6b", "file": "CredefiToken.sol", "lines": [71, 74], "has": "_transfer(msg.sender, to, value);"}
    found: CredefiToken.sol lines 71-74: function transfer(address to, uint256 value) external override returns (bool) { _transfer(msg.sender, to, value); return
- [ok] balances: about 940 million CREDI are held by holders at the block
    {"call": "0xae6e307c3fe9e922e5674dbd7f830ed49c014c6b", "fn": "totalSupply()(uint256)", "is": "939978336000000000000000000"}
    found: 939978336000000000000000000

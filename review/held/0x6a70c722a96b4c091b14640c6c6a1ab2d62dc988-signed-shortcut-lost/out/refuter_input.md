# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
TOLL holders whose accounts take real code lose permit, keep approve

Contract: toll 0x6a70c722a96b4c091b14640c6c6a1ab2d62dc988
Found by: eip-8151-impact · A signed shortcut (a permit, a signed order, a relayed call) stops working for an account with real code; the direct call still works.
Holds in ETH and priced tokens: $0, users' funds
Activity: 26 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0x6a70c722a96b4c091b14640c6c6a1ab2d62dc988#code)

Why this severity: Only a holder that moves its account to real code loses permit; it can still approve by a direct call.

What happens: TOLL is a fixed-supply token whose permit sets an allowance from the holder's ECDSA signature, checked against the holder named in the call. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working, and approve by a direct call still works.

What the team can do: Holders: before moving your account to real code, plan to call approve directly; signed permits stop counting for you.

Evidence:
- [permit](https://etherscan.io/address/0x6a70c722a96b4c091b14640c6c6a1ab2d62dc988#code) recovers the signer with plain ecrecover and requires it to equal the named owner; approve does the same act without a signature.

# Sentences of What happens

- what-1: TOLL is a fixed-supply token whose permit sets an allowance from the holder's ECDSA signature, checked against the holder named in the call.  (checks: recover, match, supply)
- what-2: A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working, and approve by a direct call still works.  (checks: recover, match, approve)

# Other parts and their checks

- evidence-1: checks recover, match, approve
- justification: checks recover, match, approve
- action: checks match, approve
- whose (users): checks match, supply
- pattern PQ-19, severity INFORMATIONAL, impact liveness, evidence level source

# The author's checks, as run

- [ok] recover: the signature is recovered with plain ecrecover, with no ERC-1271 branch
    {"source": "0x6a70c722a96b4c091b14640c6c6a1ab2d62dc988", "file": "Toll.sol", "line": 86, "has": "return ecrecover(digest, v, r, s);"}
    found: Toll.sol lines 86-86: return ecrecover(digest, v, r, s);
- [ok] match: permit requires the recovered address to equal the owner named in the call, then sets that owner's allowance
    {"source": "0x6a70c722a96b4c091b14640c6c6a1ab2d62dc988", "file": "Toll.sol", "lines": [231, 236], "has": "if (signer == address(0) || signer != owner) revert signature();"}
    found: Toll.sol lines 231-236: address signer = sig.recover(digest, v, r, s); if (signer == address(0) || signer != owner) revert signature(); unchecke
- [ok] approve: approve sets the caller's allowance by a direct call, without a signature
    {"source": "0x6a70c722a96b4c091b14640c6c6a1ab2d62dc988", "file": "Toll.sol", "lines": [149, 152], "has": "_approve(_sender(), spender, value, true);"}
    found: Toll.sol lines 149-152: function approve(address spender, uint256 value) public virtual override returns (bool) { _approve(_sender(), spender, v
- [ok] supply: the token has 970,900,000 TOLL issued, held by its holders
    {"call": "0x6a70c722a96b4c091b14640c6c6a1ab2d62dc988", "fn": "totalSupply()(uint256)", "args": [], "is": "970900000000000000000000000"}
    found: 970900000000000000000000000

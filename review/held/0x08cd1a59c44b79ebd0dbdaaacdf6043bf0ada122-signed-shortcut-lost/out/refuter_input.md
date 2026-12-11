# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
Staked RSR holders whose accounts take real code lose delegateBySig

Contract: StRSRP1Votes 0x08cd1a59c44b79ebd0dbdaaacdf6043bf0ada122
Found by: eip-8151-impact · A signed shortcut (a permit, a signed order, a relayed call) stops working for an account with real code; the direct call still works.
Holds in ETH and priced tokens: $0, users' funds (this address)
Activity: 7 transactions in 90 days
Upgradeable: yes
Code: verified (https://etherscan.io/address/0xe433673648c94fec0706e5ac95d4f4097f58b5fb#code)

Why this severity: Only signed vote delegation stops for holders whose accounts take real code; delegate() still works.

What happens: This staked RSR token lets a holder delegate its votes by an ECDSA signature (delegateBySig) or by calling delegate() itself. A holder whose account takes real code loses the signed path and keeps the direct call; an EIP-7702 delegation keeps working. Nothing pauses the signed path.

What the team can do: Tell stakers whose accounts take real code to call delegate() directly; delegateBySig accepts only ECDSA signatures.

Evidence:
- [delegateBySig](https://etherscan.io/address/0xe433673648c94fec0706e5ac95d4f4097f58b5fb#code) recovers the signer with ECDSA and delegates that signer's votes; delegate() does the same for the caller.

# Sentences of What happens

- what-1: This staked RSR token lets a holder delegate its votes by an ECDSA signature (delegateBySig) or by calling delegate() itself.  (checks: ecdsa, direct, in-use)
- what-2: A holder whose account takes real code loses the signed path and keeps the direct call; an EIP-7702 delegation keeps working. Nothing pauses the signed path.  (checks: ecdsa, applies, direct, no-guard)

# Other parts and their checks

- evidence-1: checks ecdsa, applies, direct
- justification: checks ecdsa, direct
- action: checks ecdsa, direct
- whose (users): checks stake
- pattern PQ-19, severity INFORMATIONAL, impact liveness, evidence level source

# The author's checks, as run

- [ok] ecdsa: delegateBySig recovers the signer with ECDSA only
    {"source": "0xe433673648c94fec0706e5ac95d4f4097f58b5fb", "file": "contracts/p1/StRSRVotes.sol", "line": 175, "has": "address signer = ECDSAUpgradeable.recover("}
    found: contracts/p1/StRSRVotes.sol lines 175-175: address signer = ECDSAUpgradeable.recover(
- [ok] applies: the recovered address is the delegator whose votes move, checked only against its own delegation nonce
    {"source": "0xe433673648c94fec0706e5ac95d4f4097f58b5fb", "file": "contracts/p1/StRSRVotes.sol", "lines": [181, 182], "has": "_delegate(signer, delegatee);"}
    found: contracts/p1/StRSRVotes.sol lines 181-182: require(nonce == _useDelegationNonce(signer), "invalid nonce"); _delegate(signer, delegatee);
- [ok] direct: delegate() performs the same delegation for the caller without a signature
    {"source": "0xe433673648c94fec0706e5ac95d4f4097f58b5fb", "file": "contracts/p1/StRSRVotes.sol", "lines": [162, 164], "has": "_delegate(_msgSender(), delegatee);"}
    found: contracts/p1/StRSRVotes.sol lines 162-164: function delegate(address delegatee) public { _delegate(_msgSender(), delegatee); }
- [ok] no-guard: delegateBySig carries no pause or freeze modifier
    {"source": "0xe433673648c94fec0706e5ac95d4f4097f58b5fb", "file": "contracts/p1/StRSRVotes.sol", "lines": [166, 173], "has": ") public {"}
    found: contracts/p1/StRSRVotes.sol lines 166-173: function delegateBySig( address delegatee, uint256 nonce, uint256 expiry, uint8 v, bytes32 r, bytes32 s ) public {
- [ok] stake: stakes are the stakers' own RSR, credited to the caller
    {"source": "0xe433673648c94fec0706e5ac95d4f4097f58b5fb", "file": "contracts/p1/StRSR.sol", "lines": [233, 237], "has": "safeTransferFrom(caller, address(this), rsrAmount)"}
    found: contracts/p1/StRSR.sol lines 233-237: address caller = _msgSender(); mintStakes(caller, rsrAmount); // == Interactions == IERC20Upgradeable(address(rsr)).safe
- [ok] in-use: the proxy has stakers at the block
    {"call": "0x08cd1a59c44b79ebd0dbdaaacdf6043bf0ada122", "fn": "totalSupply()(uint256)", "is": "4316960700811459753168"}
    found: 4316960700811459753168
- [ok] init: the proxy is initialized and registered with its Main
    {"call": "0x08cd1a59c44b79ebd0dbdaaacdf6043bf0ada122", "fn": "main()(address)", "is": "0x0c909cbeefd2eea9c78584b76de6800c426f795d"}
    found: 0x0c909cbeefd2eea9c78584b76de6800c426f795d

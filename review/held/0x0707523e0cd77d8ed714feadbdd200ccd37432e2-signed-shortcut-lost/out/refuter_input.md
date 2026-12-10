# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
SY reUSDe holders whose accounts take real code lose permit approvals

Contract: PendleREUSDESY 0x0707523e0cd77d8ed714feadbdd200ccd37432e2
Found by: eip-8151-impact · A signed shortcut (a permit, a signed order, a relayed call) stops working for an account with real code; the direct call still works.
Holds in ETH and priced tokens: $0, users' funds (this address)
Activity: 24 transactions in 90 days
Upgradeable: yes
Code: verified (https://etherscan.io/address/0x34c0134ece32793ffdf88c5d43f9688cb35c9b4a#code)

Why this severity: Permit fails only for a holder whose account moves to real code; approve by direct call still works.

What happens: This Pendle SY reUSDe token lets a holder approve a spender with an ECDSA-signed permit. A holder whose account moves to real code can no longer use permit; an EIP-7702 delegation keeps working, and a direct approve call still works.

What the team can do: Approve spenders with a direct approve call instead of permit before moving a holder account to real code.

Evidence:
- [permit](https://etherscan.io/address/0x34c0134ece32793ffdf88c5d43f9688cb35c9b4a#code) recovers the signer with ECDSA and requires it to equal the owner; approve sets the caller's allowance directly.

# Sentences of What happens

- what-1: This Pendle SY reUSDe token lets a holder approve a spender with an ECDSA-signed permit.  (checks: recover, match, name)
- what-2: A holder whose account moves to real code can no longer use permit; an EIP-7702 delegation keeps working, and a direct approve call still works.  (checks: recover, ecrecover, approve)

# Other parts and their checks

- evidence-1: checks recover, match, approve
- justification: checks recover, match, approve
- action: checks approve
- whose (users): checks supply, held
- pattern PQ-19, severity INFORMATIONAL, impact liveness, evidence level source

# The author's checks, as run

- [ok] recover: permit recovers the signer of the EIP-712 permit with ECDSA
    {"source": "0x34c0134ece32793ffdf88c5d43f9688cb35c9b4a", "file": "flattened/PendleREUSDESY_flattened.sol", "line": 4907, "has": "address signer = ECDSA.recover(hash, v, r, s);"}
    found: flattened/PendleREUSDESY_flattened.sol lines 4907-4907: address signer = ECDSA.recover(hash, v, r, s);
- [ok] match: the recovered address must equal the token owner named in the permit
    {"source": "0x34c0134ece32793ffdf88c5d43f9688cb35c9b4a", "file": "flattened/PendleREUSDESY_flattened.sol", "line": 4908, "has": "require(signer == owner, \"ERC20Permit: invalid signature\");"}
    found: flattened/PendleREUSDESY_flattened.sol lines 4908-4908: require(signer == owner, "ERC20Permit: invalid signature");
- [ok] ecrecover: ECDSA.recover calls the ecrecover precompile
    {"source": "0x34c0134ece32793ffdf88c5d43f9688cb35c9b4a", "file": "flattened/PendleREUSDESY_flattened.sol", "line": 3737, "has": "address signer = ecrecover(hash, v, r, s);"}
    found: flattened/PendleREUSDESY_flattened.sol lines 3737-3737: address signer = ecrecover(hash, v, r, s);
- [ok] approve: approve sets the caller's own allowance by a direct call, with no signature
    {"source": "0x34c0134ece32793ffdf88c5d43f9688cb35c9b4a", "file": "flattened/PendleREUSDESY_flattened.sol", "lines": [4169, 4171], "has": "_approve(owner, spender, amount);"}
    found: flattened/PendleREUSDESY_flattened.sol lines 4169-4171: function approve(address spender, uint256 amount) external virtual override returns (bool) { address owner = _msgSender(
- [ok] name: the proxy is initialized as the SY reUSDe token
    {"call": "0x0707523e0cd77d8ed714feadbdd200ccd37432e2", "fn": "name()(string)", "is": "SY reUSDe"}
    found: SY reUSDe
- [ok] supply: holders hold 2,631 SY reUSDe at the block
    {"call": "0x0707523e0cd77d8ed714feadbdd200ccd37432e2", "fn": "totalSupply()(uint256)", "is": "2631113265956778388400"}
    found: 2631113265956778388400
- [ok] held: the token holds reUSDe equal to its supply, backing the holders' shares
    {"call": "0xddc0f880ff6e4e22e4b74632fbb43ce4df6ccc5a", "fn": "balanceOf(address)(uint256)", "args": ["0x0707523e0cd77d8ed714feadbdd200ccd37432e2"], "is": "2631113265956778388400"}
    found: 2631113265956778388400

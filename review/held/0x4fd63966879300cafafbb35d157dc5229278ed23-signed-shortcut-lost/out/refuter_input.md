# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
Pool token holders whose accounts take real code lose permit, not approve

Contract: StablePhantomPool 0x4fd63966879300cafafbb35d157dc5229278ed23
Found by: eip-8151-impact · A signed shortcut (a permit, a signed order, a relayed call) stops working for an account with real code; the direct call still works.
Holds in ETH and priced tokens: $0, users' funds (this address)
Activity: 0 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0x4fd63966879300cafafbb35d157dc5229278ed23#code)

Why this severity: Only a holder that moves its account to real code loses permit; it can still call approve itself.

What happens: This Balancer stable pool's token lets a holder grant an allowance by an ECDSA signature (permit) or by calling approve. A holder whose account takes real code loses permit and keeps approve; an EIP-7702 delegation keeps working. Joins and exits through the Vault need no allowance.

What the team can do: Tell pool token holders to call approve directly, not permit, once their accounts take real code.

Evidence:
- [permit](https://etherscan.io/address/0x4fd63966879300cafafbb35d157dc5229278ed23#code) recovers the signer with ecrecover and requires it to equal the named owner, with no ERC-1271 branch.
- [approve](https://etherscan.io/address/0x4fd63966879300cafafbb35d157dc5229278ed23#code) sets the same allowance for the caller with no signature.

# Sentences of What happens

- what-1: This Balancer stable pool's token lets a holder grant an allowance by an ECDSA signature (permit) or by calling approve.  (checks: ecdsa, setallow, approve)
- what-2: A holder whose account takes real code loses permit and keeps approve; an EIP-7702 delegation keeps working.  (checks: match, approve)
- what-3: Joins and exits through the Vault need no allowance.  (checks: vault)

# Other parts and their checks

- evidence-1: checks ecdsa, match
- evidence-2: checks approve
- justification: checks ecdsa, match, approve
- action: checks approve, match
- whose (users): checks setallow, supply
- pattern PQ-19, severity INFORMATIONAL, impact liveness, evidence level source

# The author's checks, as run

- [ok] ecdsa: permit recovers the signer with a bare ecrecover
    {"source": "0x4fd63966879300cafafbb35d157dc5229278ed23", "file": "@balancer-labs/v2-solidity-utils/contracts/openzeppelin/ERC20Permit.sol", "line": 53, "has": "address signer = ecrecover(hash, v, r, s);"}
    found: @balancer-labs/v2-solidity-utils/contracts/openzeppelin/ERC20Permit.sol lines 53-53: address signer = ecrecover(hash, v, r, s);
- [ok] match: the recovered address must equal the owner named in the call; there is no other branch
    {"source": "0x4fd63966879300cafafbb35d157dc5229278ed23", "file": "@balancer-labs/v2-solidity-utils/contracts/openzeppelin/ERC20Permit.sol", "line": 54, "has": "_require((signer != address(0)) && (signer == owner), Errors.INVALID_SIGNATURE);"}
    found: @balancer-labs/v2-solidity-utils/contracts/openzeppelin/ERC20Permit.sol lines 54-54: _require((signer != address(0)) && (signer == owner), Errors.INVALID_SIGNATURE);
- [ok] setallow: a valid permit sets an allowance over the holder's own pool tokens
    {"source": "0x4fd63966879300cafafbb35d157dc5229278ed23", "file": "@balancer-labs/v2-solidity-utils/contracts/openzeppelin/ERC20Permit.sol", "line": 57, "has": "_approve(owner, spender, value);"}
    found: @balancer-labs/v2-solidity-utils/contracts/openzeppelin/ERC20Permit.sol lines 57-57: _approve(owner, spender, value);
- [ok] approve: approve sets the same allowance for the caller without a signature
    {"source": "0x4fd63966879300cafafbb35d157dc5229278ed23", "file": "@balancer-labs/v2-solidity-utils/contracts/openzeppelin/ERC20.sol", "lines": [135, 138], "has": "_approve(msg.sender, spender, amount);"}
    found: @balancer-labs/v2-solidity-utils/contracts/openzeppelin/ERC20.sol lines 135-138: function approve(address spender, uint256 amount) public virtual override returns (bool) { _approve(msg.sender, spender,
- [ok] vault: the Vault always has the maximum allowance, so joins and exits need no permit
    {"source": "0x4fd63966879300cafafbb35d157dc5229278ed23", "file": "@balancer-labs/v2-pool-utils/contracts/BalancerPoolToken.sol", "lines": [57, 59], "has": "return uint256(-1);"}
    found: @balancer-labs/v2-pool-utils/contracts/BalancerPoolToken.sol lines 57-59: function allowance(address owner, address spender) public view override returns (uint256) { if (spender == address(getVa
- [ok] supply: 300 pool tokens are in circulation outside the Vault at the block
    {"call": "0x4fd63966879300cafafbb35d157dc5229278ed23", "fn": "getVirtualSupply()(uint256)", "is": "300000000000000000000"}
    found: 300000000000000000000

# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
Sixpence USDC stable debt token: signed credit delegation lost for real code

Contract: StableDebtToken 0xb80af10082c304ea2f0591647a532fb94f6d8842 · project sixpence
Found by: eip-8151-impact · A signed shortcut (a permit, a signed order, a relayed call) stops working for an account with real code; the direct call still works.
Holds in ETH and priced tokens: $0 (this address)
Activity: 0 transactions in 90 days
Upgradeable: not established
Code: verified (https://etherscan.io/address/0xa9034ef591acfab9b92aa7ac8ed3286eddf489ea#code)

Why this severity: A delegator whose account takes real code loses only the signed path; approveDelegation still works.

What happens: This token records stable-rate USDC debt in the Sixpence pool and lets a user allow another address to borrow for it. delegationWithSig needs the user's ECDSA signature, which fails once the account takes real code; approveDelegation still works. It holds no debt at the block.

What the team can do: Tell delegators who move their accounts to real code to set borrow allowances by calling approveDelegation.

Evidence:
- [delegationWithSig](https://etherscan.io/address/0xa9034ef591acfab9b92aa7ac8ed3286eddf489ea#code) requires the recovered address to equal the delegator; approveDelegation sets the same allowance for the caller.

# Sentences of What happens

- what-1: This token records stable-rate USDC debt in the Sixpence pool and lets a user allow another address to borrow for it.  (checks: name, pool, reserve, spend)
- what-2: delegationWithSig needs the user's ECDSA signature, which fails once the account takes real code; approveDelegation still works.  (checks: ecrecover, direct)
- what-3: It holds no debt at the block.  (checks: supply)

# Other parts and their checks

- evidence-1: checks ecrecover, direct
- justification: checks ecrecover, direct
- action: checks direct
- pattern PQ-19, severity INFORMATIONAL, impact liveness, evidence level source
- facts the author states beside the tool's: {"project": "sixpence"}

# The author's checks, as run

- [ok] ecrecover: delegationWithSig accepts only a signature whose ECDSA recovery equals the delegator
    {"source": "0xa9034ef591acfab9b92aa7ac8ed3286eddf489ea", "file": "@aave/core-v3/contracts/protocol/tokenization/base/DebtTokenBase.sol", "line": 65, "has": "require(delegator == ecrecover(digest, v, r, s), Errors.INVALID_SIGNATURE);"}
    found: @aave/core-v3/contracts/protocol/tokenization/base/DebtTokenBase.sol lines 65-65: require(delegator == ecrecover(digest, v, r, s), Errors.INVALID_SIGNATURE);
- [ok] direct: approveDelegation sets the same borrow allowance for the caller without a signature
    {"source": "0xa9034ef591acfab9b92aa7ac8ed3286eddf489ea", "file": "@aave/core-v3/contracts/protocol/tokenization/base/DebtTokenBase.sol", "lines": [38, 40], "has": "_approveDelegation(_msgSender(), delegatee, amount);"}
    found: @aave/core-v3/contracts/protocol/tokenization/base/DebtTokenBase.sol lines 38-40: function approveDelegation(address delegatee, uint256 amount) external override { _approveDelegation(_msgSender(), deleg
- [ok] spend: a stable-rate borrow on behalf of another user spends that user's borrow allowance
    {"source": "0xa9034ef591acfab9b92aa7ac8ed3286eddf489ea", "file": "@aave/core-v3/contracts/protocol/tokenization/StableDebtToken.sol", "lines": [132, 134], "has": "_decreaseBorrowAllowance(onBehalfOf, user, amount);"}
    found: @aave/core-v3/contracts/protocol/tokenization/StableDebtToken.sol lines 132-134: if (user != onBehalfOf) { _decreaseBorrowAllowance(onBehalfOf, user, amount); }
- [ok] name: the token names itself as Sixpence's stable debt USDC
    {"call": "0xb80af10082c304ea2f0591647a532fb94f6d8842", "fn": "name()(string)", "is": "Sixpence Sixpence Stable Debt USDC"}
    found: Sixpence Sixpence Stable Debt USDC
- [ok] pool: the token belongs to pool 0xCE47...B306
    {"call": "0xb80af10082c304ea2f0591647a532fb94f6d8842", "fn": "POOL()(address)", "is": "0xCE476872AEAd3b5F4A9e712065F3f1deDfDbB306"}
    found: 0xce476872aead3b5f4a9e712065f3f1dedfdbb306
- [ok] reserve: the USDC reserve is active, not paused, with borrowing and stable borrowing enabled (bits 56, 58, 59 set; 60 clear)
    {"call": "0xce476872aead3b5f4a9e712065f3f1dedfdbb306", "fn": "getConfiguration(address)(uint256)", "args": ["0xA0b86991c6218b36c1d19D4a2e9Eb0cE3606eB48"], "is": "379853410758302483952366733275734316373503116582720"}
    found: 379853410758302483952366733275734316373503116582720
- [ok] supply: no stable debt is outstanding at the block
    {"call": "0xb80af10082c304ea2f0591647a532fb94f6d8842", "fn": "totalSupply()(uint256)", "is": "0"}
    found: 0

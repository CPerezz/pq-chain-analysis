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

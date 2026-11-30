[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
PaymentChannels stakers must unstake before their accounts take real code

Contract: PaymentChannels 0xa0fb83ad673bb6f0c8ce0a0024451888dddb0e83
Found by: eip-8151-impact · Only the account's own signature releases its funds or rights; if the account moves to real code first, they stay locked.
Holds in ETH and priced tokens: $902, users' funds (this address)
Activity: 0 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0xa0fb83ad673bb6f0c8ce0a0024451888dddb0e83#code)

Why this severity: Breaks only if a staker moves its own account to real code; both ways out need that staker's own ECDSA signature.

What happens: It holds stakers' WETH (0.5 WETH at the block). A staker gets it back only by sending the call itself with its own ECDSA signature on a commitment. A staker whose account takes real code no longer passes that check, so its stake stays here; an EIP-7702 delegation keeps working.

What the team can do: Tell stakers to unstake their WETH before moving their accounts to real code.

Evidence:
- [unstake and startTimelockedUnstake](https://etherscan.io/address/0xa0fb83ad673bb6f0c8ce0a0024451888dddb0e83#code) require the staker as caller and its recovered ECDSA signature.

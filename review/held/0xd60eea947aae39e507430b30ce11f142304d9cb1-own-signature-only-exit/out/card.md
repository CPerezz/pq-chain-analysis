[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
PaymentChannels ETH stakers must unstake before their accounts take real code

Contract: PaymentChannels 0xd60eea947aae39e507430b30ce11f142304d9cb1
Found by: eip-8151-impact · Only the account's own signature releases its funds or rights; if the account moves to real code first, they stay locked.
Holds in ETH and priced tokens: $6,594, users' funds
Activity: 5,589 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0xd60eea947aae39e507430b30ce11f142304d9cb1#code)

Why this severity: Breaks only if a staker moves its own account to real code; both ways out need that staker's own ECDSA signature.

What happens: It holds 3.65 ETH of stakers and claimers. A staker gets its stake back only by sending the call itself with its own ECDSA signature on a commitment. A staker whose account takes real code no longer passes that check, so its stake stays here; an EIP-7702 delegation keeps working.

What the team can do: Tell stakers to unstake their ETH before moving their accounts to real code.

Evidence:
- [unstake and startTimelockedUnstake](https://etherscan.io/address/0xd60eea947aae39e507430b30ce11f142304d9cb1#code) require the staker as caller and its recovered ECDSA signature.

[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
PaymentChannels stakers must unstake before their accounts take real code

Contract: PaymentChannels 0xaffa8300d0e0ae1fbe140e1a74de31a64c78f6c1
Found by: eip-8151-impact · Only the account's own signature releases its funds or rights; if the account moves to real code first, they stay locked.
Holds in ETH and priced tokens: $100,463, users' funds (this address)
Activity: 1 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0xaffa8300d0e0ae1fbe140e1a74de31a64c78f6c1#code)

Why this severity: Breaks only if a staker moves its own account to real code; both ways out need that staker's own ECDSA signature.

What happens: It holds 55.67 WETH of stakers and claimers. A staker gets its stake back only by sending the call itself with its own ECDSA signature on a commitment. A staker whose account takes real code no longer passes that check, so its stake stays here; an EIP-7702 delegation keeps working.

What the team can do: Tell stakers to unstake their WETH before moving their accounts to real code.

Evidence:
- [unstake and startTimelockedUnstake](https://etherscan.io/address/0xaffa8300d0e0ae1fbe140e1a74de31a64c78f6c1#code) require the staker as caller and its recovered ECDSA signature.

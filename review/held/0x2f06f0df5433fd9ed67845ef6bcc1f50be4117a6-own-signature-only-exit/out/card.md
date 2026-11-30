[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
CoordinationPaymentChannels: withdraw before moving to real code

Contract: CoordinationPaymentChannels 0x2f06f0df5433fd9ed67845ef6bcc1f50be4117a6
Found by: eip-8151-impact · Only the account's own signature releases its funds or rights; if the account moves to real code first, they stay locked.
Holds in ETH and priced tokens: $15,511, users' and the operator's (this address)
Activity: 0 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0x2f06f0df5433fd9ed67845ef6bcc1f50be4117a6#code)

Why this severity: Breaks only if a keeper moves its own account to real code; the keeper can withdraw first.

What happens: Keepers stake WETH here and leave only by a withdrawal that the keeper starts with its own ECDSA signature on a commitment. A keeper whose account takes real code can no longer start one, and the operator cannot move WETH out. An EIP-7702 delegation keeps working.

What the team can do: Withdraw each keeper's stake, or start its timelocked withdrawal, before that keeper's account takes real code.

Evidence:
- [initiateTimelockedWithdrawal](https://etherscan.io/address/0x2f06f0df5433fd9ed67845ef6bcc1f50be4117a6#code) is started by the keeper and recovers its signature with ECDSA.
- [recoverTokens](https://etherscan.io/address/0x2f06f0df5433fd9ed67845ef6bcc1f50be4117a6#code) refuses WETH, which the constructor blacklists.
- A [keeper](https://etherscan.io/address/0x766648e039e663eea55463782a5f0543dce7fe17) without code has 10.7 WETH staked here, 5.55 WETH of it settled as spent, and no withdrawal started.

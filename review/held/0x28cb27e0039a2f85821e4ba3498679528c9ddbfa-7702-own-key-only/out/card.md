[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
LuckyElephantDAO members lose their vote once their accounts take real code

Contract: LuckyElephantDAO 0x28cb27e0039a2f85821e4ba3498679528c9ddbfa
Found by: eip-8151-impact · Only the account's own signature releases its funds or rights; if the account moves to real code first, they stay locked.
Holds in ETH and priced tokens: $7, the operator's own
Activity: 0 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0x28cb27e0039a2f85821e4ba3498679528c9ddbfa#code)

Why this severity: A vote counts only with the voter's own ECDSA signature; a member that moves to real code loses it.

What happens: LuckyElephantDAO lets Lucky Elephant Club NFT holders vote, and a vote counts only with an ECDSA signature that recovers to the voter. A member whose account takes real code cannot vote; an EIP-7702 delegation keeps working. No proposal is open; the last closed in October 2024.

What the team can do: Warn members that an account moved to real code cannot vote here; an EIP-7702 delegation still votes.

Evidence:
- [submitSignedVote](https://etherscan.io/address/0x28cb27e0039a2f85821e4ba3498679528c9ddbfa#code) hashes the vote with the caller's address and requires the recovered signer to be the caller.

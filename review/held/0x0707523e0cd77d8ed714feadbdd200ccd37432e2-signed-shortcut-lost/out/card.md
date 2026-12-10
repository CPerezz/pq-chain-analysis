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

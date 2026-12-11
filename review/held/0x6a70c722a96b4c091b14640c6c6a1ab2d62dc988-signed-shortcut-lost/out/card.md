[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
TOLL holders whose accounts take real code lose permit, keep approve

Contract: toll 0x6a70c722a96b4c091b14640c6c6a1ab2d62dc988
Found by: eip-8151-impact · A signed shortcut (a permit, a signed order, a relayed call) stops working for an account with real code; the direct call still works.
Holds in ETH and priced tokens: $0, users' funds
Activity: 26 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0x6a70c722a96b4c091b14640c6c6a1ab2d62dc988#code)

Why this severity: Only a holder that moves its account to real code loses permit; it can still approve by a direct call.

What happens: TOLL is a fixed-supply token whose permit sets an allowance from the holder's ECDSA signature, checked against the holder named in the call. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working, and approve by a direct call still works.

What the team can do: Holders: before moving your account to real code, plan to call approve directly; signed permits stop counting for you.

Evidence:
- [permit](https://etherscan.io/address/0x6a70c722a96b4c091b14640c6c6a1ab2d62dc988#code) recovers the signer with plain ecrecover and requires it to equal the named owner; approve does the same act without a signature.

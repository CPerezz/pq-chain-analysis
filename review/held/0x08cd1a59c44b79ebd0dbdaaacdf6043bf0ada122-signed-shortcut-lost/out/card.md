[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
Staked RSR holders whose accounts take real code lose delegateBySig

Contract: StRSRP1Votes 0x08cd1a59c44b79ebd0dbdaaacdf6043bf0ada122
Found by: eip-8151-impact · A signed shortcut (a permit, a signed order, a relayed call) stops working for an account with real code; the direct call still works.
Holds in ETH and priced tokens: $0, users' funds (this address)
Activity: 7 transactions in 90 days
Upgradeable: yes
Code: verified (https://etherscan.io/address/0xe433673648c94fec0706e5ac95d4f4097f58b5fb#code)

Why this severity: Only signed vote delegation stops for holders whose accounts take real code; delegate() still works.

What happens: This staked RSR token lets a holder delegate its votes by an ECDSA signature (delegateBySig) or by calling delegate() itself. A holder whose account takes real code loses the signed path and keeps the direct call; an EIP-7702 delegation keeps working. Nothing pauses the signed path.

What the team can do: Tell stakers whose accounts take real code to call delegate() directly; delegateBySig accepts only ECDSA signatures.

Evidence:
- [delegateBySig](https://etherscan.io/address/0xe433673648c94fec0706e5ac95d4f4097f58b5fb#code) recovers the signer with ECDSA and delegates that signer's votes; delegate() does the same for the caller.

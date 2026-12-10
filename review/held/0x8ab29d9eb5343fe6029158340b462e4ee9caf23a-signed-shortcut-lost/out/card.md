[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
dEURO holders whose accounts take real code lose permit and signed transfers

Contract: DecentralizedEURO 0x8ab29d9eb5343fe6029158340b462e4ee9caf23a
Found by: eip-8151-impact · A signed shortcut (a permit, a signed order, a relayed call) stops working for an account with real code; the direct call still works.
Holds in ETH and priced tokens: $0, users' funds (this address)
Activity: 0 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0x8ab29d9eb5343fe6029158340b462e4ee9caf23a#code)

Why this severity: Breaks only if a holder moves to real code, and that holder can still approve and transfer directly.

What happens: This euro token's permit and signed transfers accept a holder's ECDSA signature only. A holder whose account takes real code loses them; an EIP-7702 delegation keeps working, and direct approve and transfer still work. At the block this deployment has no tokens in circulation.

What the team can do: Tell holders whose accounts take real code to approve and transfer directly; their permits and signed transfers stop working.

Evidence:
- [permit](https://etherscan.io/address/0x8ab29d9eb5343fe6029158340b462e4ee9caf23a#code) recovers the signer with ECDSA and requires the owner; transferWithAuthorization does the same for the payer.
- [totalSupply](https://etherscan.io/address/0x8ab29d9eb5343fe6029158340b462e4ee9caf23a#readContract) is zero at the block.

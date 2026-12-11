[INFORMATIONAL] Check before you migrate · candidate  (as of 2026-11-18)
BOND holders moving to real code lose permit and delegateBySig

Contract: unnamed 0x4670c8e0e7d845f274977ff663c79c81ffe41290
Found by: eip-8151-impact · A signed shortcut (a permit, a signed order, a relayed call) stops working for an account with real code; the direct call still works.
Holds in ETH and priced tokens: $0
Activity: 33 transactions in 90 days
Upgradeable: no
Code: bytecode (https://etherscan.io/address/0x4670c8e0e7d845f274977ff663c79c81ffe41290#code)

Why this severity: Only a signed shortcut is lost: approve and delegate stay open by a direct call, so nothing is locked.

What happens: The BOND governance token lets holders approve spending and delegate votes by an ECDSA signature (permit, delegateBySig) or by a direct call. A holder whose account takes real code loses the signed way; approve and delegate still work, and an EIP-7702 delegation keeps signing.

What the team can do: Tell holders whose accounts take real code to call approve and delegate directly; permit and delegateBySig stop working for them.

Evidence:
- [permit](https://etherscan.io/address/0x4670c8e0e7d845f274977ff663c79c81ffe41290#code) rejects a signature whose recovered address is not the owner; approve and delegate take direct calls.

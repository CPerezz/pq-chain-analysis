[INFORMATIONAL] Check before you migrate · candidate  (as of 2026-11-18)
Signed permit approvals fail for holders whose accounts take real code

Contract: unnamed 0x0a9b9624ec97b0ba050e51edc366a8395b2365b5
Found by: eip-8151-impact · A signed shortcut (a permit, a signed order, a relayed call) stops working for an account with real code; the direct call still works.
Holds in ETH and priced tokens: $0 (this address)
Activity: 0 transactions in 90 days
Upgradeable: no
Code: bytecode (https://etherscan.io/address/0x0a9b9624ec97b0ba050e51edc366a8395b2365b5#code)

Why this severity: A holder whose account takes real code loses the signed permit; approve still works.

What happens: Permit accepts a signature only when it recovers to the owner's own address. It never asks an owner that has code, so such an owner cannot sign a permit, but approve still works. The signed path is live, since a valid signature passes.

What the team can do: Approve spenders on chain with approve, not permit, before moving an account to real code.

Evidence:
- [Permit](https://etherscan.io/address/0x0a9b9624ec97b0ba050e51edc366a8395b2365b5#code) runs for a valid signature and reverts for another owner.

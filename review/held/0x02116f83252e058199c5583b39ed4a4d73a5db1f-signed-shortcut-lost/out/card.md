[INFORMATIONAL] Check before you migrate · candidate  (as of 2026-11-18)
Share token holders lose permit once their account takes real code

Contract: unnamed 0x02116f83252e058199c5583b39ed4a4d73a5db1f
Found by: eip-8151-impact · A signed shortcut (a permit, a signed order, a relayed call) stops working for an account with real code; the direct call still works.
Holds in ETH and priced tokens: $0 (this address)
Activity: 0 transactions in 90 days
Upgradeable: no
Code: bytecode (https://etherscan.io/address/0x02116f83252e058199c5583b39ed4a4d73a5db1f#code)

Why this severity: A holder who moves to real code loses permit; approve by direct call sets the same allowance.

What happens: This clone is a pool's share token, LP-TSC-USDC, with supply outstanding. Its permit takes only an ECDSA signature that recovers to the owner; no flag or pause guards it, so it is live. A holder whose account takes real code loses permit and keeps approve; an EIP-7702 delegation still works.

What the team can do: Tell holders that permit stops once their account takes real code and that approve by direct call still works.

Evidence:
- The [implementation's code](https://etherscan.io/address/0x36b8a09751085d1a669fda1bf08d17e61ad490c9#code) recovers the permit signer with ecrecover, requires it to equal the owner and has no ERC-1271 call.
- The [token](https://etherscan.io/address/0x02116f83252e058199c5583b39ed4a4d73a5db1f#code) is a 45-byte clone of that code with supply outstanding; a holder with no code holds part of it.
- approve in the [same code](https://etherscan.io/address/0x36b8a09751085d1a669fda1bf08d17e61ad490c9#code) sets the caller's own allowance by a direct call, with no signature.

[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
SY Sierra permit stops working for holders whose accounts take real code

Contract: PendleLytPoolSY 0x9845bbb51d326fe4d5e7cbd47ce157a33d7936ef
Found by: eip-8151-impact · A signed shortcut (a permit, a signed order, a relayed call) stops working for an account with real code; the direct call still works.
Holds in ETH and priced tokens: $0, users' funds (this address)
Activity: 3,817 transactions in 90 days
Upgradeable: yes
Code: verified (https://etherscan.io/address/0xd3fef749e256289998b2afd03ab512b1dcdac1ff#code)

Why this severity: Only a holder that moves its account to real code loses permit; it can still call approve itself.

What happens: SY Sierra, a Pendle yield token wrapper, lets a holder grant an allowance with an ECDSA-signed permit. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working, and approve by a direct call still works.

What the team can do: Tell holders to use approve directly, not permit, once their account takes real code.

Evidence:
- [permit](https://etherscan.io/address/0xd3fef749e256289998b2afd03ab512b1dcdac1ff#code) recovers the signer with ECDSA and requires it to equal the owner; approve sets the caller's allowance with no signature.

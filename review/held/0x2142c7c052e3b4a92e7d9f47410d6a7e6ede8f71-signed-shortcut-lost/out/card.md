[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
sDola holders lose signed permits once their accounts take real code

Contract: sDola 0x2142c7c052e3b4a92e7d9f47410d6a7e6ede8f71
Found by: eip-8151-impact · A signed shortcut (a permit, a signed order, a relayed call) stops working for an account with real code; the direct call still works.
Holds in ETH and priced tokens: $0, users' funds (this address)
Activity: 0 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0x2142c7c052e3b4a92e7d9f47410d6a7e6ede8f71#code)

Why this severity: Permit takes only the holder's ECDSA signature; a holder can still approve directly, and none exists yet.

What happens: This sDola vault lets a holder grant an allowance by an ECDSA-signed permit or by a direct approve call. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working. At the block it has no shares and holds nothing, but anyone can still deposit.

What the team can do: Holders: approve spenders with a direct approve call instead of a signed permit once your account takes real code.

Evidence:
- [permit](https://etherscan.io/address/0x2142c7c052e3b4a92e7d9f47410d6a7e6ede8f71#code) requires the ECDSA-recovered address to equal the owner; approve sets the same allowance without a signature.

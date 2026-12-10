[INFORMATIONAL] Check before you migrate · candidate  (as of 2026-11-18)
Pool share holders whose accounts take real code lose permit approvals

Contract: unnamed 0x01b68cf962e06e3353a28e7923cd522b0b961cac
Found by: eip-8151-impact · A signed shortcut (a permit, a signed order, a relayed call) stops working for an account with real code; the direct call still works.
Holds in ETH and priced tokens: $0 (this address)
Activity: 552 transactions in 90 days
Upgradeable: no
Code: decompiled (code/0x3b24a1e0d35d010f0f2e475790950eb777d030278d3f2387f831bdfa6731b6ee.sol)

Why this severity: Only holders who move their accounts to real code lose permit; a direct approve still works.

What happens: This pool share token (RWA #0, PI-RANGE) lets a holder approve a spender by an ECDSA permit signature; the recovered signer must be the owner named in the call. A holder whose account takes real code loses permit; an EIP-7702 delegation keeps working, and approve called directly still works.

What the team can do: Tell holders to approve spenders directly, not by permit, once their accounts take real code.

Evidence:
- The [contract's code](https://etherscan.io/address/0x01b68cf962e06e3353a28e7923cd522b0b961cac#code) reverts a permit whose recovered signer differs from the owner, and has no ERC-1271 path.

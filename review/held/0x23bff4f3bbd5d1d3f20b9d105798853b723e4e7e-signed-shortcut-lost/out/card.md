[INFORMATIONAL] Check before you migrate · candidate  (as of 2026-11-18)
CharterSwap UNI/WETH LP permit fails for holders with real code

Contract: unnamed 0x23bff4f3bbd5d1d3f20b9d105798853b723e4e7e
Found by: eip-8151-impact · A signed shortcut (a permit, a signed order, a relayed call) stops working for an account with real code; the direct call still works.
Holds in ETH and priced tokens: $0, users' funds (this address)
Activity: 7 transactions in 90 days
Upgradeable: no
Code: bytecode (https://etherscan.io/address/0x23bff4f3bbd5d1d3f20b9d105798853b723e4e7e#code)

Why this severity: Only signed approval is lost: holders can still call approve, and no one holds LP tokens today.

What happens: This CharterSwap UNI/WETH pair's LP token accepts an ECDSA permit and reverts unless the signer recovers to the owner named in the call. A holder whose account takes real code loses permit but can still call approve; an EIP-7702 delegation keeps working. Only the 1,000 locked units exist.

What the team can do: Tell liquidity providers to approve spenders with a direct approve call once their accounts take real code.

Evidence:
- [permit](https://etherscan.io/address/0x23bff4f3bbd5d1d3f20b9d105798853b723e4e7e#code) with a signature that does not recover to the owner reverts with INVALID_SIGNATURE; a direct approve from the owner succeeds.

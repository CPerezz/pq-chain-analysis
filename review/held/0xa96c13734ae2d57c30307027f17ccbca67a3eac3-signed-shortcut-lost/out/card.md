[INFORMATIONAL] Check before you migrate · candidate  (as of 2026-11-18)
Gyroscope USDC/USDT pool token permit stops for holders with real code

Contract: unnamed 0xa96c13734ae2d57c30307027f17ccbca67a3eac3
Found by: eip-8151-impact · A signed shortcut (a permit, a signed order, a relayed call) stops working for an account with real code; the direct call still works.
Holds in ETH and priced tokens: $0 (this address)
Activity: 3,301 transactions in 90 days
Upgradeable: not established
Code: decompiled (code/0xb48a8a076ef948722e6ce9f9b0942392c3cfe74ce0dc2c3cd827eaaa397fd9f1.sol)

Why this severity: Only a holder whose account takes real code loses permit; approve by direct call stays open.

What happens: This Balancer pool token for USDC and USDT accepts a signed permit, checked with ECDSA against the holder. A holder whose account takes real code loses permit but can still call approve itself. At the block, nobody holds its tokens beyond the minimum locked at the zero address.

What the team can do: Tell holders to call approve directly once their accounts take real code; an EIP-7702 delegation keeps permit working.

Evidence:
- The [contract code](https://etherscan.io/address/0xa96c13734ae2d57c30307027f17ccbca67a3eac3#code) has permit; it recovers the signer with ecrecover and requires it to equal the owner.
- The same [code](https://etherscan.io/address/0xa96c13734ae2d57c30307027f17ccbca67a3eac3#code) has approve, which a holder calls without a signature.

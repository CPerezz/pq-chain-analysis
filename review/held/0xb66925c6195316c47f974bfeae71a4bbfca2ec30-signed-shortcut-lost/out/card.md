[INFORMATIONAL] Check before you migrate · candidate  (as of 2026-11-18)
Pebble holders whose accounts take real code lose gasless permit

Contract: Pebble 0xb66925c6195316c47f974bfeae71a4bbfca2ec30
Found by: eip-8151-impact · A signed shortcut (a permit, a signed order, a relayed call) stops working for an account with real code; the direct call still works.
Holds in ETH and priced tokens: $0
Activity: 25 transactions in 90 days
Upgradeable: no
Code: bytecode (https://etherscan.io/address/0xb66925c6195316c47f974bfeae71a4bbfca2ec30#code)

Why this severity: Only a holder that moves its account to real code loses permit; it can still call approve itself.

What happens: Pebble is a token whose holders set a spender's allowance by a signed permit or by calling approve. Permit accepts only an ECDSA signature that recovers to the holder, and it is live. A holder whose account takes real code loses permit and keeps approve; an EIP-7702 delegation keeps permit.

What the team can do: Tell holders to call approve instead of permit once their accounts take real code; an EIP-7702 delegation keeps permit working.

Evidence:
- The [contract's unverified code](https://etherscan.io/address/0xb66925c6195316c47f974bfeae71a4bbfca2ec30#code) recovers the permit signer with ecrecover and reverts with INVALID_SIGNER unless it is the holder named in the call.
- The [code](https://etherscan.io/address/0xb66925c6195316c47f974bfeae71a4bbfca2ec30#code) holds no ERC-1271 selector in either compiled form, and its approve sets the caller's allowance with no signature.

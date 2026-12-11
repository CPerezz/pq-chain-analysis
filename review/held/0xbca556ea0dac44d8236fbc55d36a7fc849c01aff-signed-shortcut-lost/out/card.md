[INFORMATIONAL] Check before you migrate · candidate  (as of 2026-11-18)
CALL holders whose accounts take real code lose permit

Contract: unnamed 0xbca556ea0dac44d8236fbc55d36a7fc849c01aff
Found by: eip-8151-impact · A signed shortcut (a permit, a signed order, a relayed call) stops working for an account with real code; the direct call still works.
Holds in ETH and priced tokens: $0 (this address)
Activity: 0 transactions in 90 days
Upgradeable: no
Code: bytecode (https://etherscan.io/address/0xbca556ea0dac44d8236fbc55d36a7fc849c01aff#code)

Why this severity: A holder loses only the signed way, and only by moving its account to real code; the direct approve still works.

What happens: The CALL token lets a holder approve a spender with an ECDSA-signed permit or by calling approve itself. A holder whose account takes real code loses permit; approve stays open to that account, and an EIP-7702 delegation keeps working. Its supply is 1,000,000,000 CALL at the block.

What the team can do: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.

Evidence:
- [The deployed code](https://etherscan.io/address/0xbca556ea0dac44d8236fbc55d36a7fc849c01aff#code) (unverified) has permit and approve, and no ERC-1271 selector.
- [permit](https://etherscan.io/address/0xbca556ea0dac44d8236fbc55d36a7fc849c01aff#code) recovers the signer and reverts with ERC20Permit: invalid signature unless it is the owner; [approve](https://etherscan.io/address/0xbca556ea0dac44d8236fbc55d36a7fc849c01aff#code) sets the caller's own allowance without a signature.
- [The token](https://etherscan.io/token/0xbca556ea0dac44d8236fbc55d36a7fc849c01aff#balances) has a supply of 1,000,000,000 CALL at the block.

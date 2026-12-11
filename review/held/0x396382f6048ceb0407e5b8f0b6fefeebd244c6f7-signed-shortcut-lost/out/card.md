[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
PalladiumV3 holders whose accounts take real code lose permit

Contract: PalladiumV3 0x396382f6048ceb0407e5b8f0b6fefeebd244c6f7
Found by: eip-8151-impact · A signed shortcut (a permit, a signed order, a relayed call) stops working for an account with real code; the direct call still works.
Holds in ETH and priced tokens: $0 (this address)
Activity: 68 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0x396382f6048ceb0407e5b8f0b6fefeebd244c6f7#code)

Why this severity: A holder loses only the signed way, and only by moving its account to real code; the direct call still works.

What happens: The PalladiumV3 token lets a holder approve a spender with an ECDSA-signed permit or a direct approve call. A holder whose account takes real code loses permit; an EIP-7702 delegation keeps working. The token is not paused, has a supply, and permit has no pause check, so the path is live.

What the team can do: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.

Evidence:
- [permit](https://etherscan.io/address/0x396382f6048ceb0407e5b8f0b6fefeebd244c6f7#code) recovers the signer with ECDSA and reverts unless it is the holder; permit never asks the holder's account.
- [approve](https://etherscan.io/address/0x396382f6048ceb0407e5b8f0b6fefeebd244c6f7#code) sets the caller's own allowance without a signature.

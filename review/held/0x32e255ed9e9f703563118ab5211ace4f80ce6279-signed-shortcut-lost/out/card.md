[INFORMATIONAL] Check before you migrate · candidate  (as of 2026-11-18)
RAI-named token with no supply: permit stops for accounts with real code

Contract: Coin 0x32e255ed9e9f703563118ab5211ace4f80ce6279
Found by: eip-8151-impact · A signed shortcut (a permit, a signed order, a relayed call) stops working for an account with real code; the direct call still works.
Holds in ETH and priced tokens: $0 (this address)
Activity: 0 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0x32e255ed9e9f703563118ab5211ace4f80ce6279#code)

Why this severity: A holder loses only the signed way, and only by moving its account to real code; approve still works.

What happens: This token, named Rai Reflex Index (RAI), has no supply at this block: nobody holds any. A holder can approve a spender with an ECDSA-signed permit or with a direct approve call. An account that takes real code can no longer use permit; an EIP-7702 delegation keeps working.

What the team can do: Tell any future holders that permit stops once their account takes real code; a direct approve call keeps working.

Evidence:
- [permit](https://etherscan.io/address/0x32e255ed9e9f703563118ab5211ace4f80ce6279#code) recovers the signer with ECDSA and requires it to equal the holder; the code never asks the holder's account.
- [approve](https://etherscan.io/address/0x32e255ed9e9f703563118ab5211ace4f80ce6279#code) sets the caller's own allowance without a signature.
- [totalSupply](https://etherscan.io/address/0x32e255ed9e9f703563118ab5211ace4f80ce6279#readContract) is zero at this block.

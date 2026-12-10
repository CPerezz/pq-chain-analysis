[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
TriOGN holders whose accounts take real code lose permit

Contract: CurveTricryptoOptimizedWETH 0xb8ac7ce449ed72ff61de8043d67b507f9f523fa2
Found by: eip-8151-impact · A signed shortcut (a permit, a signed order, a relayed call) stops working for an account with real code; the direct call still works.
Holds in ETH and priced tokens: $0 (this address)
Activity: not established
Upgradeable: no
Code: verified (https://etherscan.io/address/0xb8ac7ce449ed72ff61de8043d67b507f9f523fa2#code)

Why this severity: A holder loses only the signed way, and only by moving its account to real code; the direct call still works.

What happens: The TriOGN token lets a holder approve a spender with an ECDSA-signed permit or a direct approve call. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working. Its supply moved between two blocks, so it is in use.

What the team can do: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.

Evidence:
- [permit](https://etherscan.io/address/0xb8ac7ce449ed72ff61de8043d67b507f9f523fa2#code) recovers the signer with ECDSA and requires it to equal the holder; the code never asks the holder's account.
- [approve](https://etherscan.io/address/0xb8ac7ce449ed72ff61de8043d67b507f9f523fa2#code) sets the caller's own allowance without a signature.

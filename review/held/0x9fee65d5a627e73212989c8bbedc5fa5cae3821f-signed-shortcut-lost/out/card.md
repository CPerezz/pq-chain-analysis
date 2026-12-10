[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
BobrCRV holders whose accounts take real code lose permit

Contract: CurveTricryptoOptimizedWETH 0x9fee65d5a627e73212989c8bbedc5fa5cae3821f
Found by: eip-8151-impact · A signed shortcut (a permit, a signed order, a relayed call) stops working for an account with real code; the direct call still works.
Holds in ETH and priced tokens: $1,680, whose funds not established (this address)
Activity: not established
Upgradeable: no
Code: verified (https://etherscan.io/address/0x9fee65d5a627e73212989c8bbedc5fa5cae3821f#code)

Why this severity: A holder loses only the signed way, and only by moving its account to real code; the direct call still works.

What happens: The BobrCRV token lets a holder approve a spender with an ECDSA-signed permit or with a direct approve call. Its supply moved in the months before the block, so it is in use. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working.

What the team can do: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.

Evidence:
- [permit](https://etherscan.io/address/0x9fee65d5a627e73212989c8bbedc5fa5cae3821f#code) recovers the signer with ECDSA and requires it to equal the holder; the code never asks the holder's account.
- [approve](https://etherscan.io/address/0x9fee65d5a627e73212989c8bbedc5fa5cae3821f#code) sets the caller's own allowance without a signature.

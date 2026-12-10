[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
GHOBTCwstE holders whose accounts take real code lose permit

Contract: CurveTricryptoOptimizedWETH 0x8cd52ee292313c4d851e71a7064f096504ab3ee9
Found by: eip-8151-impact · A signed shortcut (a permit, a signed order, a relayed call) stops working for an account with real code; the direct call still works.
Holds in ETH and priced tokens: $3,049, whose funds not established (this address)
Activity: not established
Upgradeable: no
Code: verified (https://etherscan.io/address/0x8cd52ee292313c4d851e71a7064f096504ab3ee9#code)

Why this severity: A holder loses only the signed way, and only by moving its account to real code; the direct call still works.

What happens: The GHOBTCwstE pool token lets a holder approve a spender with an ECDSA-signed permit or a direct approve call. A holder whose account takes real code loses permit; an EIP-7702 delegation keeps working. Its supply is the same at blocks 25,500,000 and 26,438,999.

What the team can do: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.

Evidence:
- [permit](https://etherscan.io/address/0x8cd52ee292313c4d851e71a7064f096504ab3ee9#code) recovers the signer with ECDSA and requires it to equal the holder; the code never asks the holder's account.
- [approve](https://etherscan.io/address/0x8cd52ee292313c4d851e71a7064f096504ab3ee9#code) sets the caller's own allowance without a signature.

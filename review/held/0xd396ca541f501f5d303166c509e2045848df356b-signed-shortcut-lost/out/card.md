[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
LandToken holders whose accounts take real code lose signed vote delegation

Contract: LandToken 0xd396ca541f501f5d303166c509e2045848df356b
Found by: eip-8151-impact · A signed shortcut (a permit, a signed order, a relayed call) stops working for an account with real code; the direct call still works.
Holds in ETH and priced tokens: $0, users' funds (this address)
Activity: 256 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0xd396ca541f501f5d303166c509e2045848df356b#code)

Why this severity: A holder loses only the signed way to delegate, and only by moving to real code; the direct call still works.

What happens: The land token is a 4,444-piece NFT collection held by third parties, one vote per token. A holder delegates votes by ECDSA signature or by a direct delegate call. Under EIP-8151 a holder whose account takes real code loses the signature; an EIP-7702 delegation still works, as does a direct call.

What the team can do: Tell holders to delegate before moving their account to real code, or to call delegate directly afterwards.

Evidence:
- [delegateBySig](https://etherscan.io/address/0xd396ca541f501f5d303166c509e2045848df356b#code) recovers the signer with ECDSA and delegates that signer's votes; the code never asks the signer's account.
- [delegate](https://etherscan.io/address/0xd396ca541f501f5d303166c509e2045848df356b#code) delegates the caller's own votes with no signature.
- The [Wilder Land: The Island](https://etherscan.io/address/0xd396ca541f501f5d303166c509e2045848df356b#readContract) collection has 4,444 voting units, minted against Merkle proofs; neither the contract nor its owner holds one.

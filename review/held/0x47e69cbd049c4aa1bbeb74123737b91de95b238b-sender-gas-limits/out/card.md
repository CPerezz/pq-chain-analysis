[LOW] Breaks when EIP-8151 goes live · candidate  (as of 2026-11-18)
Proof of XP mints sent with tight gas limits run out of gas under EIP-8151

Contract: ProofOfXP 0x47e69cbd049c4aa1bbeb74123737b91de95b238b
Found by: eip-8151-impact · A transaction or signed operation with a tight gas limit runs out of gas once each signature check costs more.
Holds in ETH and priced tokens: $0
Activity: 4,211 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0x47e69cbd049c4aa1bbeb74123737b91de95b238b#code)

Why this severity: A mint sent with today's tight gas limit runs out of gas; a higher limit set by its sender fixes it.

What happens: Proof of XP mints a token to its caller when the caller presents a claim signed by the issuer key the contract stores; at this block that key is set, so minting is open. Under EIP-8151 the signature check costs more, and a real mint sent with a tight gas limit runs out of gas.

What the team can do: Re-estimate the gas limit of mint calls under EIP-8151; a limit set with today's tight margin runs out of gas.

Evidence:
- [A real mint](https://etherscan.io/tx/0x76c4768d035527b8bd4ae864e76bdb5be5e07dee4e0ce46717356217376dec41) succeeds today and runs out of gas when replayed under EIP-8151 with the same gas limit.
- [mint](https://etherscan.io/address/0x47e69cbd049c4aa1bbeb74123737b91de95b238b#code) checks the issuer's signature with ECDSA, and the recovery gets all the remaining gas.

[CRITICAL] Breaks when another party migrates · candidate  (as of 2026-11-18)
Payment channel spends stop settling once a staker's account takes real code

Contract: unnamed 0xa10f931578b4e1107958c85619de683153741ed2
Found by: eip-8151-impact · Checks a signature again after others relied on it; if the signer moves its account to real code in between, whoever relied on it loses.
Holds in ETH and priced tokens: $0, users' funds
Activity: 0 transactions in 90 days
Upgradeable: no
Code: bytecode (https://etherscan.io/address/0xa10f931578b4e1107958c85619de683153741ed2#code)

Why this severity: A staker who moves to real code voids its co-signed spends; the contract has no upgrade path.

What happens: Dormant at the block: no stake is open, its 0.0001 ETH equals what is settled for claimers, and the reserve is empty; anyone can stake again. Settling rechecks the staker's ECDSA signature, so a staker whose account takes real code voids spends already served; an EIP-7702 delegation keeps working.

What the team can do: Settle every held staker commitment promptly, and deploy a version that asks stakers with real code through ERC-1271.

Evidence:
- [The runtime code](https://etherscan.io/address/0xa10f931578b4e1107958c85619de683153741ed2#code) carries the verified twin's revert for a staker signature that does not match, and no ERC-1271 call.

[MEDIUM] Breaks when another party migrates · confirmed  (as of 2026-11-18)
Payment channel spends stop settling once a staker's account takes real code

Contract: PaymentChannels 0xa0fb83ad673bb6f0c8ce0a0024451888dddb0e83
Found by: eip-8151-impact · Checks a signature again after others relied on it; if the signer moves its account to real code in between, whoever relied on it loses.
Holds in ETH and priced tokens: $902, whose funds not established
Activity: not established
Upgradeable: no
Code: verified (https://etherscan.io/address/0xa0fb83ad673bb6f0c8ce0a0024451888dddb0e83#code)

Why this severity: Only the operator, also both notaries, handles spends, and none of the one stake was ever spent; the code cannot change.

What happens: It holds 0.5 WETH, none claimable, and pays stakers' spends co-signed off chain by the staker and a notary. Settling rechecks the staker's ECDSA signature, so a staker whose account takes real code voids served spends; EIP-7702 delegation still works. Every exit needs its signature too.

What the team can do: Settle every held staker commitment promptly, and deploy a version that asks stakers with real code through ERC-1271.

Evidence:
- [settleStakeCommitments](https://etherscan.io/address/0xa0fb83ad673bb6f0c8ce0a0024451888dddb0e83#code) recovers the staker's signature and requires it to match the staker.
- [unstake and startTimelockedUnstake](https://etherscan.io/address/0xa0fb83ad673bb6f0c8ce0a0024451888dddb0e83#code) also require the staker's ECDSA signature; WETH is excluded from the operator's rescue.

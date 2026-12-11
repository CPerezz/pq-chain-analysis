[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
Pool token holders whose accounts take real code lose permit, not approve

Contract: StablePhantomPool 0x4fd63966879300cafafbb35d157dc5229278ed23
Found by: eip-8151-impact · A signed shortcut (a permit, a signed order, a relayed call) stops working for an account with real code; the direct call still works.
Holds in ETH and priced tokens: $0, users' funds (this address)
Activity: 0 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0x4fd63966879300cafafbb35d157dc5229278ed23#code)

Why this severity: Only a holder that moves its account to real code loses permit; it can still call approve itself.

What happens: This Balancer stable pool's token lets a holder grant an allowance by an ECDSA signature (permit) or by calling approve. A holder whose account takes real code loses permit and keeps approve; an EIP-7702 delegation keeps working. Joins and exits through the Vault need no allowance.

What the team can do: Tell pool token holders to call approve directly, not permit, once their accounts take real code.

Evidence:
- [permit](https://etherscan.io/address/0x4fd63966879300cafafbb35d157dc5229278ed23#code) recovers the signer with ecrecover and requires it to equal the named owner, with no ERC-1271 branch.
- [approve](https://etherscan.io/address/0x4fd63966879300cafafbb35d157dc5229278ed23#code) sets the same allowance for the caller with no signature.

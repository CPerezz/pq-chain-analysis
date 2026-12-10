[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
Holders whose accounts take real code lose permit on this idle share token

Contract: PendleInfinifiSIUSD 0x0a99b6f01284be43d798c03a8834a6363511ac04
Found by: eip-8151-impact · A signed shortcut (a permit, a signed order, a relayed call) stops working for an account with real code; the direct call still works.
Holds in ETH and priced tokens: $0, users' funds (this address)
Activity: 0 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0x0a99b6f01284be43d798c03a8834a6363511ac04#code)

Why this severity: Only a holder that moves its account to real code loses permit, and it can still call approve itself.

What happens: This share token has no supply, name or owner, but it is not paused and anyone can still deposit and receive its shares. Its permit accepts only an ECDSA signature, so a holder whose account takes real code cannot use it; an EIP-7702 delegation keeps working.

What the team can do: Approve spenders with approve from the holder's own address once the holder's account takes real code.

Evidence:
- [permit](https://etherscan.io/address/0x0a99b6f01284be43d798c03a8834a6363511ac04#code) recovers the signer with ECDSA and requires it to equal the owner, with no ERC-1271 path.
- [deposit](https://etherscan.io/address/0x0a99b6f01284be43d798c03a8834a6363511ac04#code) has no owner or initializer gate and mints shares to any receiver; the token is not paused.

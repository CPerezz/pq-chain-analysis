[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
Vetro BTC permit stops for holders whose accounts take real code

Contract: PeggedToken 0x00b7d5c938f5be54bbac796fe8615bc8ae11e960
Found by: eip-8151-impact · A signed shortcut (a permit, a signed order, a relayed call) stops working for an account with real code; the direct call still works.
Holds in ETH and priced tokens: $0 (this address)
Activity: 0 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0x00b7d5c938f5be54bbac796fe8615bc8ae11e960#code)

Why this severity: Only a holder that moves its account to real code loses permit; approve by direct call stays open.

What happens: Vetro BTC's permit lets a holder approve a spender with an ECDSA signature. A holder whose account takes real code loses permit; an EIP-7702 delegation keeps working, and approve by direct call stays open. No token exists yet and no minter is set; the owner can set one.

What the team can do: Approve spenders with a direct approve call, not permit, once a holder's account runs real code.

Evidence:
- [permit](https://etherscan.io/address/0x00b7d5c938f5be54bbac796fe8615bc8ae11e960#code) recovers the signer with ECDSA and requires it to equal the holder; approve takes a direct call.

[CRITICAL] Breaks when another party migrates · confirmed  (as of 2026-11-18)
ChannelHub users lose node-signed channel states if the node takes real code

Contract: ChannelHub 0x1a2f750170474d4c54f8d318d9d4343588b4c4d1
Found by: eip-8151-impact · Checks a signature again after others relied on it; if the signer moves its account to real code in between, whoever relied on it loses.
Holds in ETH and priced tokens: $200, users' funds
Activity: 3 transactions in 90 days
Upgradeable: not established
Code: verified (https://etherscan.io/address/0x1a2f750170474d4c54f8d318d9d4343588b4c4d1#code)

Why this severity: Users rely on node-signed states off chain; the fixed node's signature is checked only when they submit one.

What happens: Users of this hub hold channel states co-signed by its node and submit them on chain to deposit, withdraw, checkpoint or close. If the node account takes real code, those states stop verifying; a user can only challenge with the stored state and close on it. Three channels are open at the block.

What the team can do: Keep NODE 0xbffaa37e free of real code until its channels close and users move to a hub that can ask the node another way.

Evidence:
- [_validateSignatures](https://etherscan.io/address/0x1a2f750170474d4c54f8d318d9d4343588b4c4d1#code) checks the node's signature on every submitted state against the immutable NODE.
- Both [validators](https://etherscan.io/address/0x8c00e739b9d22103774cb32b21a203f6de31a2cc#code) the open channels approve accept a node signature only by ECDSA recovery: no state, no ERC-1271.

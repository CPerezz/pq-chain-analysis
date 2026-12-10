[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
Fautor token permits stop for holders whose accounts take real code

Contract: Fautor 0xd6c7bb8531295e88d364ea67d5d1acc7d3f87454
Found by: eip-8151-impact · A signed shortcut (a permit, a signed order, a relayed call) stops working for an account with real code; the direct call still works.
Holds in ETH and priced tokens: $66, users' funds
Activity: not established
Upgradeable: yes
Code: verified (https://etherscan.io/address/0x807f7d9e85c4171b43fc080a865be0cfe80391e0#code)

Why this severity: A holder that moves to real code loses permit and signed delegation but keeps approve and delegate; nothing locks.

What happens: The Fautor token lets a holder approve a spender by an ECDSA-signed permit or by calling approve, and delegate votes by signature or directly. A holder whose account takes real code loses both signed paths and keeps the direct calls; an EIP-7702 delegation keeps working.

What the team can do: Tell holders whose accounts take real code to call approve and delegate directly instead of signing permits.

Evidence:
- [permit](https://etherscan.io/address/0x807f7d9e85c4171b43fc080a865be0cfe80391e0#code) recovers the signer with ECDSA and sets the allowance only if it is the owner; approve takes no signature.
- [delegateBySig](https://etherscan.io/address/0x807f7d9e85c4171b43fc080a865be0cfe80391e0#code) delegates the recovered signer's votes; delegate does the same for the caller.
- [The token](https://etherscan.io/address/0xd6c7bb8531295e88d364ea67d5d1acc7d3f87454#readProxyContract) has a supply of 2,500,000,000 and is not paused at the block.

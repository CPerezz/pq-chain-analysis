[INFORMATIONAL] Check before you migrate · candidate  (as of 2026-11-18)
Contract stops approving signatures if its fixed key moves to real code

Contract: unnamed 0x78023ceec3e8a24fe9da106f71b04e46973e4456
Found by: eip-8151-impact · A signed shortcut (a permit, a signed order, a relayed call) stops working for an account with real code; the direct call still works.
Holds in ETH and priced tokens: $0, the operator's own
Activity: 0 transactions in 90 days
Upgradeable: not established
Code: bytecode (https://etherscan.io/address/0x78023ceec3e8a24fe9da106f71b04e46973e4456#code)

Why this severity: Works until the key's account takes real code; the key is written into the code, so only a new deployment replaces it.

What happens: This contract approves a hash (ERC-1271) only when an ECDSA signature recovers one key written into its code. If that key's account takes real code, approvals fail; the key can still act here by direct call, and its EIP-7702 delegation keeps working. It holds no ETH at the block.

What the team can do: Act through the key's direct call, or deploy a contract that asks it through ERC-1271, before the key's account takes real code.

Evidence:
- [isValidSignature](https://etherscan.io/address/0x78023ceec3e8a24fe9da106f71b04e46973e4456#code) recovers the signature with ecrecover and approves only for one key fixed in the code.
- [The key's account](https://etherscan.io/address/0xad7149152a65e6ec97add7b1b1f917dcafcf9b21) holds an EIP-7702 delegation, not real code, at the block.

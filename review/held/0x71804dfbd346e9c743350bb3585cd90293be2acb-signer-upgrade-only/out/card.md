[INFORMATIONAL] Check before you migrate · candidate  (as of 2026-11-18)
Bot contract's signatures stop if its key's account takes real code

Contract: unnamed 0x71804dfbd346e9c743350bb3585cd90293be2acb
Found by: eip-8151-impact · A signed shortcut (a permit, a signed order, a relayed call) stops working for an account with real code; the direct call still works.
Holds in ETH and priced tokens: $0, the operator's own (this address)
Activity: not established
Upgradeable: not established
Code: bytecode (https://etherscan.io/address/0x71804dfbd346e9c743350bb3585cd90293be2acb#code)

Why this severity: Breaks only if the signer key moves to real code; that key can still act by calling the contract directly.

What happens: This contract approves ERC-1271 signatures only when ECDSA recovers one address written into its code. It stores nothing, so the key cannot change. If its account takes real code, its signatures stop counting and its direct calls still work. It holds no ETH or priced tokens at this block.

What the team can do: Act through direct calls from the key instead of signatures before moving the key's account to real code.

Evidence:
- The [contract's bytecode](https://etherscan.io/address/0x71804dfbd346e9c743350bb3585cd90293be2acb#code) holds the signer address as a constant and the ERC-1271 selector.

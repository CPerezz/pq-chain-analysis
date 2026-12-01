[INFORMATIONAL] Check before you migrate · candidate  (as of 2026-11-18)
This wallet stops vouching for its owner once that account takes real code

Contract: unnamed 0x49bf3845f50d6ae4529d300516643e526ead262e
Found by: eip-8151-impact · A signed shortcut (a permit, a signed order, a relayed call) stops working for an account with real code; the direct call still works.
Holds in ETH and priced tokens: $0, the operator's own (this address)
Activity: 0 transactions in 90 days
Upgradeable: not established
Code: bytecode (https://etherscan.io/address/0x49bf3845f50d6ae4529d300516643e526ead262e#code)

Why this severity: Breaks only when the owner moves its account to real code; the owner still acts by calling the wallet directly.

What happens: This wallet answers ERC-1271 for one owner key fixed in its code, and lets that owner move its assets by calling it directly. If the owner's account takes real code, its signatures stop counting here; direct calls still work. Its EIP-7702 delegation keeps working.

What the team can do: Finish flows using this wallet's ERC-1271 signature before the owner's account takes real code; use direct calls after.

Evidence:
- [The wallet code](https://etherscan.io/address/0x00000000000068baaef630d6e269ec8d236a377a#code) answers 0x1626ba7e only for the fixed owner; its own calls skip any signature.
- [This address](https://etherscan.io/address/0x49bf3845f50d6ae4529d300516643e526ead262e#code) forwards every call to that code at a fixed address and holds 1 wei.

[INFORMATIONAL] Check before you migrate · candidate  (as of 2026-11-18)
Signed approvals stop if its fixed owner key's account takes real code

Contract: unnamed 0x9942e9b206184786cbe84812702d6350edac061d · deployed by 1inch: Deployer 5
Found by: eip-8151-impact · A signed shortcut (a permit, a signed order, a relayed call) stops working for an account with real code; the direct call still works.
Holds in ETH and priced tokens: $0, the operator's own
Activity: 0 transactions in 90 days
Upgradeable: no
Code: bytecode (https://etherscan.io/address/0x9942e9b206184786cbe84812702d6350edac061d#code)

Why this severity: Works until the owner's account takes real code; the key is fixed in the code, and the owner can still call directly.

What happens: It runs calls and transfers for one owner, and approves an ERC-1271 signature only when ECDSA recovers that owner, a key fixed in its code. If the owner's account takes real code, signatures stop counting (an EIP-7702 delegation still works); the owner can still call it directly. It holds no ETH.

What the team can do: Act through the owner's direct calls, or deploy a contract that asks the owner through ERC-1271, before its account takes real code.

Evidence:
- [isValidSignature](https://etherscan.io/address/0x9942e9b206184786cbe84812702d6350edac061d#code) returns the approval value only when the recovered address equals a constant owner address in the code.
- [makeCalls](https://etherscan.io/address/0x9942e9b206184786cbe84812702d6350edac061d#code) refuses a direct call from any address but that owner, and accepts the owner's.

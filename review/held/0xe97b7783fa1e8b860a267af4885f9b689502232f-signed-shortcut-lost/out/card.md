[INFORMATIONAL] Check before you migrate · candidate  (as of 2026-11-18)
XEBB holders whose accounts take real code lose permit and signed delegation

Contract: ERC1967Proxy 0xe97b7783fa1e8b860a267af4885f9b689502232f
Found by: eip-8151-impact · A signed shortcut (a permit, a signed order, a relayed call) stops working for an account with real code; the direct call still works.
Holds in ETH and priced tokens: $0
Activity: not established
Upgradeable: yes
Code: bytecode (https://etherscan.io/address/0xe97b7783fa1e8b860a267af4885f9b689502232f#code)

Why this severity: Only signed approvals and delegations stop for a holder who moves to real code; direct calls still work.

What happens: XEBB Token lets a holder approve a spender or delegate votes by an ECDSA signature, or by a direct call. The signed path is live. A holder whose account takes real code loses it; an EIP-7702 delegation keeps working. The owner can replace the code.

What the team can do: Tell holders to use approve and delegate by direct call once their accounts take real code; their signatures stop counting.

Evidence:
- [permit](https://etherscan.io/address/0x1069be3274e334b7b2a51dc8f50452c56f98f58f#code) recovers the signer with ECDSA and reverts when it is not the named owner; the code has no ERC-1271 check.
- Direct [approve and delegate](https://etherscan.io/address/0xe97b7783fa1e8b860a267af4885f9b689502232f) calls succeed for any holder without a signature.
- The [proxy](https://etherscan.io/address/0xe97b7783fa1e8b860a267af4885f9b689502232f#code) accepts an upgrade from its owner and refuses one from anyone else.

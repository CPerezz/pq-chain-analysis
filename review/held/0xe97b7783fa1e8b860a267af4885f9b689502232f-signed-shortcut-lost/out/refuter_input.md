# The card, as a reader sees it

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

# Sentences of What happens

- what-1: XEBB Token lets a holder approve a spender or delegate votes by an ECDSA signature, or by a direct call.  (checks: permit-ok, dbs-ok, ecrecover, approve, delegate)
- what-2: The signed path is live. A holder whose account takes real code loses it; an EIP-7702 delegation keeps working.  (checks: permit-ok, permit-bad, no-1271)
- what-3: The owner can replace the code.  (checks: owner, upgrade-owner, upgrade-other)

# Other parts and their checks

- evidence-1: checks permit-bad, ecrecover, no-1271
- evidence-2: checks approve, delegate
- evidence-3: checks owner, upgrade-owner, upgrade-other, owner-live
- justification: checks permit-bad, approve, delegate
- action: checks permit-bad, approve, delegate
- pattern PQ-19, severity INFORMATIONAL, impact liveness, evidence level bytecode
- facts the author states beside the tool's: {"name": "ERC1967Proxy"}

# The author's checks, as run

- [ok] permit-ok: a permit signed with ECDSA by a holder key (here a fresh key) is accepted at the block
    {"call": "0xe97b7783fa1e8b860a267af4885f9b689502232f", "data": "0xd505accf0000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf000000000000000000000000000000000000000000000000000000000000beef00000000000000000000000000000000000000000000000000000000000003e800000000000000000000000000000000000000000000000000000000f4865700000000000000000000000000000000000000000000000000000000000000001c6a27817a32a4005e557f82ccd3be56dbb363b8de8da1879c523c150c9584e1ce2c78830cd5e738056b46ae9ed0903f0a80029cead8a4d6f3427293d93e81fdaa", "is": "0x"}
    found: 0x
- [ok] permit-bad: the same signature for another owner reverts with ERC2612InvalidSigner: the recovered address must equal the owner
    {"call": "0xe97b7783fa1e8b860a267af4885f9b689502232f", "data": "0xd505accf000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000beef00000000000000000000000000000000000000000000000000000000000003e800000000000000000000000000000000000000000000000000000000f4865700000000000000000000000000000000000000000000000000000000000000001c6a27817a32a4005e557f82ccd3be56dbb363b8de8da1879c523c150c9584e1ce2c78830cd5e738056b46ae9ed0903f0a80029cead8a4d6f3427293d93e81fdaa", "reverts_with": "0x4b800e46"}
    found: reverted (eth_call: {'code': 3, 'message': 'execution reverted', 'data': '0x4b800e460000000000000000000000004c969c44311f697172b8c115b027676bb04a19eb0000000000000000000000)
- [ok] dbs-ok: delegateBySig with an ECDSA signature is accepted at the block
    {"call": "0xe97b7783fa1e8b860a267af4885f9b689502232f", "data": "0xc3cda520000000000000000000000000000000000000000000000000000000000000beef000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000f4865700000000000000000000000000000000000000000000000000000000000000001b476b899081ed057a6c2729ffd1e9d3094c94764ec3b5c0edf4db9a0f6347a1371bdb8fd3959db974a785f50c3c5d4f1d7560f8c44b507798591048405e8ddc6a", "is": "0x"}
    found: 0x
- [ok] ecrecover: the implementation calls the ecrecover precompile (address 1) with all remaining gas
    {"bytecode": "0x1069be3274e334b7b2a51dc8f50452c56f98f58f", "has": "60015afa"}
    found: present in 11,521 bytes
- [ok] no-1271: the implementation never asks a signer through ERC-1271
    {"selector": "0x1069be3274e334b7b2a51dc8f50452c56f98f58f", "fn": "isValidSignature(bytes32,bytes)", "absent": true}
    found: 0x1626ba7e absent
- [ok] approve: a holder approves a spender by a direct call, without a signature
    {"call": "0xe97b7783fa1e8b860a267af4885f9b689502232f", "fn": "approve(address,uint256)(bool)", "args": ["0x000000000000000000000000000000000000beef", 1000], "from": "0x7e5f4552091a69125d5dfcb7b8c2659029395bdf", "is": true}
    found: True
- [ok] delegate: a holder delegates its votes by a direct call, without a signature
    {"call": "0xe97b7783fa1e8b860a267af4885f9b689502232f", "fn": "delegate(address)()", "args": ["0x000000000000000000000000000000000000beef"], "from": "0x7e5f4552091a69125d5dfcb7b8c2659029395bdf", "is": []}
    found: 
- [ok] owner: the token's owner at the block
    {"call": "0xe97b7783fa1e8b860a267af4885f9b689502232f", "fn": "owner()(address)", "is": "0x40e8a78ed179be1b2302c5437f19f9d9be258223"}
    found: 0x40e8a78ed179be1b2302c5437f19f9d9be258223
- [ok] owner-live: the owner key has sent 454 transactions, so it is live
    {"nonce": "0x40e8a78ed179be1b2302c5437f19f9d9be258223", "min": 454}
    found: 454
- [ok] upgrade-owner: the owner can upgrade the proxy's code
    {"call": "0xe97b7783fa1e8b860a267af4885f9b689502232f", "fn": "upgradeToAndCall(address,bytes)()", "args": ["0x1069be3274e334b7b2a51dc8f50452c56f98f58f", "0x"], "from": "0x40e8a78ed179be1b2302c5437f19f9d9be258223", "is": []}
    found: 
- [ok] upgrade-other: anyone else gets OwnableUnauthorizedAccount
    {"call": "0xe97b7783fa1e8b860a267af4885f9b689502232f", "fn": "upgradeToAndCall(address,bytes)()", "args": ["0x1069be3274e334b7b2a51dc8f50452c56f98f58f", "0x"], "from": "0x000000000000000000000000000000000000beef", "reverts_with": "0x118cdaa7"}
    found: reverted (eth_call: {'data': '0x118cdaa7000000000000000000000000000000000000000000000000000000000000beef', 'code': 3, 'message': 'execution reverted'})
- [ok] proxy-name: the verified source at this address names the contract ERC1967Proxy
    {"source": "0xe97b7783fa1e8b860a267af4885f9b689502232f", "file": "ERC1967Proxy.sol", "line": 15, "has": "contract ERC1967Proxy is Proxy {"}
    found: @openzeppelin/contracts/proxy/ERC1967/ERC1967Proxy.sol lines 15-15: contract ERC1967Proxy is Proxy {

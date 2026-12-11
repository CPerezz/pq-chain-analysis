# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
Aave collateral swap orders stop for users whose accounts take real code

Contract: CollateralSwapExecutorV5 0x55166003fabbe07a97e66743e696f5e6cb9a300b
Found by: eip-8151-impact · Joining or registering needs the account's own signature; an account with real code can no longer join.
Holds in ETH and priced tokens: $0, users' funds
Activity: 32 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0x55166003fabbe07a97e66743e696f5e6cb9a300b#code)

Why this severity: Orders need the user's own ECDSA signature; only a user moving to real code loses them, and nothing is locked.

What happens: This executor swaps a user's Aave collateral between WETH and USDC, pulling the user's aTokens on a standing allowance. The operator fills an order only with the user's own ECDSA signature, so a user whose account takes real code cannot place orders; an EIP-7702 delegation keeps working.

What the team can do: Sign and fill any wanted orders before the user's account takes real code, or deploy a version that asks such accounts by ERC-1271.

Evidence:
- [_checkSigner](https://etherscan.io/address/0x55166003fabbe07a97e66743e696f5e6cb9a300b#code) recovers the order signature with ecrecover and reverts unless it equals the order's user.
- [A real fill](https://etherscan.io/tx/0xa5858a3a2fdb40c52c1a23ed8fc7dc8eb38de88bda06400d30e4ed150ba654bc) succeeds under the change as sent and reverts when the signing user's account has real code.

# Sentences of What happens

- what-1: This executor swaps a user's Aave collateral between WETH and USDC, pulling the user's aTokens on a standing allowance.  (checks: pull, allow-weth)
- what-2: The operator fills an order only with the user's own ECDSA signature, so a user whose account takes real code cannot place orders; an EIP-7702 delegation keeps working.  (checks: execute, batch, ecdsa, match, replay-code, replay-deleg)

# Other parts and their checks

- evidence-1: checks ecdsa, match
- evidence-2: checks tx, replay-8151, replay-code
- justification: checks ecdsa, match, replay-code, replay-8151
- action: checks ecdsa, match, fixed
- whose (users): checks pull, allow-weth
- pattern PQ-21, severity INFORMATIONAL, impact liveness, evidence level executed

# The author's checks, as run

- [ok] ecdsa: the order signature is recovered with ecrecover only
    {"source": "0x55166003fabbe07a97e66743e696f5e6cb9a300b", "file": "src/CollateralSwapExecutorV5.sol", "line": 247, "has": "address signer = ecrecover(digest, v, r, s);"}
    found: src/CollateralSwapExecutorV5.sol lines 247-247: address signer = ecrecover(digest, v, r, s);
- [ok] match: the recovered address must be the order's user
    {"source": "0x55166003fabbe07a97e66743e696f5e6cb9a300b", "file": "src/CollateralSwapExecutorV5.sol", "line": 248, "has": "if (signer == address(0) || signer != user) revert BadIntentSig(signer, user);"}
    found: src/CollateralSwapExecutorV5.sol lines 248-248: if (signer == address(0) || signer != user) revert BadIntentSig(signer, user);
- [ok] execute: execute checks the user's signature before filling
    {"source": "0x55166003fabbe07a97e66743e696f5e6cb9a300b", "file": "src/CollateralSwapExecutorV5.sol", "line": 292, "has": "_checkSigner(digest, params.intentV, params.intentR, params.intentS, params.intent.user);"}
    found: src/CollateralSwapExecutorV5.sol lines 292-292: _checkSigner(digest, params.intentV, params.intentR, params.intentS, params.intent.user);
- [ok] batch: executeBatch checks the user's signature over the list before filling
    {"source": "0x55166003fabbe07a97e66743e696f5e6cb9a300b", "file": "src/CollateralSwapExecutorV5.sol", "line": 305, "has": "_checkSigner(_digest(_batchHash(b.orders)), b.batchV, b.batchR, b.batchS, i.user);"}
    found: src/CollateralSwapExecutorV5.sol lines 305-305: _checkSigner(_digest(_batchHash(b.orders)), b.batchV, b.batchR, b.batchS, i.user);
- [ok] pull: a fill pulls the user's aToken on its allowance
    {"source": "0x55166003fabbe07a97e66743e696f5e6cb9a300b", "file": "src/CollateralSwapExecutorV5.sol", "line": 380, "has": "_safeTransferFrom(aAssetIn, i.user, address(this), s);"}
    found: src/CollateralSwapExecutorV5.sol lines 380-380: _safeTransferFrom(aAssetIn, i.user, address(this), s);
- [ok] fixed: the contract has no proxy, so a change needs a new deployment
    {"source": "0x55166003fabbe07a97e66743e696f5e6cb9a300b", "file": "src/CollateralSwapExecutorV5.sol", "line": 47, "has": "No proxy."}
    found: src/CollateralSwapExecutorV5.sol lines 47-47: /// ordering and the END `healthFactor >= minHf` assert are unchanged. No proxy.
- [ok] allow-weth: the signing user has approved 100 aWETH to this executor
    {"call": "0x4d5f47fa6a74757f35c14fd3a6ef8e3c9bc514e8", "fn": "allowance(address,address)(uint256)", "args": ["0x25d9bbb4eccbf3a5e6d6bbce9813302e508f321d", "0x55166003fabbe07a97e66743e696f5e6cb9a300b"], "is": "100000000000000000000"}
    found: 100000000000000000000
- [ok] tx: a real fill sent straight to this executor succeeded
    {"tx": "0xa5858a3a2fdb40c52c1a23ed8fc7dc8eb38de88bda06400d30e4ed150ba654bc", "to": "0x55166003fabbe07a97e66743e696f5e6cb9a300b", "ok": true}
    found: block 26,348,600, to 0x55166003fabbe07a97e66743e696f5e6cb9a300b, succeeded
- [ok] replay-8151: the fill succeeds under the change as sent
    {"replay": "0xa5858a3a2fdb40c52c1a23ed8fc7dc8eb38de88bda06400d30e4ed150ba654bc", "run": "eip8151", "ok": true}
    found: eip8151: succeeded
- [ok] replay-code: the fill reverts under the change when the signer has real code
    {"replay": "0xa5858a3a2fdb40c52c1a23ed8fc7dc8eb38de88bda06400d30e4ed150ba654bc", "run": "eip8151_signer_code", "ok": false}
    found: eip8151_signer_code: failed
- [ok] replay-deleg: the fill still succeeds when the signer holds an EIP-7702 delegation
    {"replay": "0xa5858a3a2fdb40c52c1a23ed8fc7dc8eb38de88bda06400d30e4ed150ba654bc", "run": "eip8151_signer_delegated", "ok": true}
    found: eip8151_signer_delegated: succeeded
- [ok] owner: the owner is the same account as the signer seen
    {"call": "0x55166003fabbe07a97e66743e696f5e6cb9a300b", "fn": "owner()(address)", "is": "0x25d9bbb4eccbf3a5e6d6bbce9813302e508f321d"}
    found: 0x25d9bbb4eccbf3a5e6d6bbce9813302e508f321d
- [ok] signer-code: the signer seen has no code at the block
    {"code": "0x25d9bbb4eccbf3a5e6d6bbce9813302e508f321d", "is": "empty"}
    found: empty, 0 bytes

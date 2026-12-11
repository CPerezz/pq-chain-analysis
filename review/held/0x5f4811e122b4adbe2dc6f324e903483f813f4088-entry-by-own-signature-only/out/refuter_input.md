# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
Debt swap orders stop filling once the signing account takes real code

Contract: DebtSwapExecutorV6 0x5f4811e122b4adbe2dc6f324e903483f813f4088
Found by: eip-8151-impact · Joining or registering needs the account's own signature; an account with real code can no longer join.
Holds in ETH and priced tokens: $0, users' funds
Activity: 36 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0x5f4811e122b4adbe2dc6f324e903483f813f4088#code)

Why this severity: Breaks only if a signing user moves to real code; the contract holds nothing, so only its relayed debt swaps stop.

What happens: This executor swaps a user's Aave debt between WETH and USDC when the operator relays an order that user signed with ECDSA. If the user's account takes real code, its signature stops counting and its orders no longer fill; an EIP-7702 delegation keeps working.

What the team can do: Add an ERC-1271 path in a new deployment before any signing user moves its account to real code.

Evidence:
- [_checkSigner](https://etherscan.io/address/0x5f4811e122b4adbe2dc6f324e903483f813f4088#code) requires the ECDSA-recovered address to equal the order's user, with no ERC-1271 path.
- [A real fill](https://etherscan.io/tx/0x5e9f81ff5554c971a77b62bea8468c60820a7835f06c70956d98dfd987511ec9) succeeds under the change and with a delegation at the signer, and reverts with real code there.

# Sentences of What happens

- what-1: This executor swaps a user's Aave debt between WETH and USDC when the operator relays an order that user signed with ECDSA.  (checks: sig, gate, execute, borrow, repay)
- what-2: If the user's account takes real code, its signature stops counting and its orders no longer fill; an EIP-7702 delegation keeps working.  (checks: sig, replay-code, replay-delegated)

# Other parts and their checks

- evidence-1: checks sig, recover
- evidence-2: checks fill, replay-8151, replay-delegated, replay-code
- justification: checks sig, replay-8151, replay-code, eth, weth, usdc
- action: checks sig, no-upgrade, no-proxy
- whose (users): checks borrow, repay, delegation
- pattern PQ-21, severity INFORMATIONAL, impact liveness, evidence level executed

# The author's checks, as run

- [ok] recover: the order signature is recovered with ecrecover
    {"source": "0x5f4811e122b4adbe2dc6f324e903483f813f4088", "file": "src/DebtSwapExecutorV6.sol", "line": 259, "has": "address signer = ecrecover(digest, v, r, s);"}
    found: src/DebtSwapExecutorV6.sol lines 259-259: address signer = ecrecover(digest, v, r, s);
- [ok] sig: _checkSigner accepts only an ECDSA signature that recovers to the order's user, with no ERC-1271 branch
    {"source": "0x5f4811e122b4adbe2dc6f324e903483f813f4088", "file": "src/DebtSwapExecutorV6.sol", "lines": [255, 261], "has": "if (signer == address(0) || signer != user) revert BadIntentSig(signer, user);"}
    found: src/DebtSwapExecutorV6.sol lines 255-261: function _checkSigner(bytes32 digest, uint8 v, bytes32 r, bytes32 s, address user) internal pure { address signer = ecre
- [ok] gate: only the operator or the owner relays orders
    {"source": "0x5f4811e122b4adbe2dc6f324e903483f813f4088", "file": "src/DebtSwapExecutorV6.sol", "lines": [176, 177], "has": "if (msg.sender != operator && msg.sender != owner) revert NotOperator();"}
    found: src/DebtSwapExecutorV6.sol lines 176-177: modifier onlyOperator() { if (msg.sender != operator && msg.sender != owner) revert NotOperator();
- [ok] execute: execute checks the user's signature before filling the order
    {"source": "0x5f4811e122b4adbe2dc6f324e903483f813f4088", "file": "src/DebtSwapExecutorV6.sol", "lines": [300, 307], "has": "_checkSigner(digest, params.intentV, params.intentR, params.intentS, params.intent.user);"}
    found: src/DebtSwapExecutorV6.sol lines 300-307: function execute(ExecuteParams calldata params) external onlyOperator { // Verify the user actually signed THESE terms (
- [ok] borrow: the new debt is borrowed on Aave onto the signing user
    {"source": "0x5f4811e122b4adbe2dc6f324e903483f813f4088", "file": "src/DebtSwapExecutorV6.sol", "line": 405, "has": "IAavePoolDebt(aavePool).borrow(borrowAsset, c.amt, VARIABLE_RATE, 0, i.user);"}
    found: src/DebtSwapExecutorV6.sol lines 405-405: IAavePoolDebt(aavePool).borrow(borrowAsset, c.amt, VARIABLE_RATE, 0, i.user);
- [ok] repay: the old debt repaid is the user's own Aave debt
    {"source": "0x5f4811e122b4adbe2dc6f324e903483f813f4088", "file": "src/DebtSwapExecutorV6.sol", "line": 436, "has": "IAavePoolDebt(aavePool).repay(asset, amount, VARIABLE_RATE, user);"}
    found: src/DebtSwapExecutorV6.sol lines 436-436: uint256 paid = IAavePoolDebt(aavePool).repay(asset, amount, VARIABLE_RATE, user);
- [ok] delegation: the signing user has a standing WETH credit delegation to this executor
    {"call": "0xea51d7853eefb32b6ee06b1c12e6dcca88be0ffe", "fn": "borrowAllowance(address,address)(uint256)", "args": ["0x25d9bbb4eccbf3a5e6d6bbce9813302e508f321d", "0x5f4811e122b4adbe2dc6f324e903483f813f4088"], "is": "926759999999999999996"}
    found: 926759999999999999996
- [ok] eth: the executor holds no ETH
    {"call": "0xca11bde05977b3631167028862be2a173976ca11", "fn": "getEthBalance(address)(uint256)", "args": ["0x5f4811e122b4adbe2dc6f324e903483f813f4088"], "is": "0"}
    found: 0
- [ok] weth: the executor holds no WETH
    {"call": "0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2", "fn": "balanceOf(address)(uint256)", "args": ["0x5f4811e122b4adbe2dc6f324e903483f813f4088"], "is": "0"}
    found: 0
- [ok] usdc: the executor holds no USDC
    {"call": "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48", "fn": "balanceOf(address)(uint256)", "args": ["0x5f4811e122b4adbe2dc6f324e903483f813f4088"], "is": "0"}
    found: 0
- [ok] no-upgrade: the code has no upgrade function
    {"selector": "0x5f4811e122b4adbe2dc6f324e903483f813f4088", "fn": "upgradeTo(address)", "absent": true}
    found: 0x3659cfe6 absent
- [ok] no-proxy: the EIP-1967 implementation slot is empty
    {"storage": "0x5f4811e122b4adbe2dc6f324e903483f813f4088", "slot": "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc", "is": 0}
    found: 0x0000000000000000000000000000000000000000000000000000000000000000
- [ok] fill: a real order fill sent to this executor succeeded
    {"tx": "0x5e9f81ff5554c971a77b62bea8468c60820a7835f06c70956d98dfd987511ec9", "to": "0x5f4811e122b4adbe2dc6f324e903483f813f4088", "ok": true}
    found: block 26,351,269, to 0x5f4811e122b4adbe2dc6f324e903483f813f4088, succeeded
- [ok] replay-8151: the fill still succeeds under EIP-8151 with nobody migrating
    {"replay": "0x5e9f81ff5554c971a77b62bea8468c60820a7835f06c70956d98dfd987511ec9", "run": "eip8151", "ok": true}
    found: eip8151: succeeded
- [ok] replay-delegated: the fill succeeds with an EIP-7702 delegation at the signer
    {"replay": "0x5e9f81ff5554c971a77b62bea8468c60820a7835f06c70956d98dfd987511ec9", "run": "eip8151_signer_delegated", "ok": true}
    found: eip8151_signer_delegated: succeeded
- [ok] replay-code: the fill reverts with real code at the signer
    {"replay": "0x5e9f81ff5554c971a77b62bea8468c60820a7835f06c70956d98dfd987511ec9", "run": "eip8151_signer_code", "ok": false}
    found: eip8151_signer_code: failed

# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
Trade parties whose accounts take real code lose relayed release and cancel

Contract: ERC20EscrowV2 0xccb2718d633ed28bdf0639134380e2f5b05162b5
Found by: eip-8151-impact · A signed shortcut (a permit, a signed order, a relayed call) stops working for an account with real code; the direct call still works.
Holds in ETH and priced tokens: $151,598, users' and the operator's
Activity: 16,254 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0xccb2718d633ed28bdf0639134380e2f5b05162b5#code)

Why this severity: Breaks only if a party moves its account to real code; it can still release or cancel by a direct call.

What happens: A relayer can release a trade on the seller's ECDSA signature, or cancel it on the buyer's. A party whose account takes real code loses that signed path; an EIP-7702 delegation keeps it. Each can still release or cancel by calling the escrow itself, so nothing locks.

What the team can do: Tell sellers and buyers whose accounts take real code to call release or buyerCancel directly instead of signing.

Evidence:
- [relay](https://etherscan.io/address/0xccb2718d633ed28bdf0639134380e2f5b05162b5#code) recovers one ECDSA signature and acts only when it is the buyer's cancel or the seller's release.
- [release and buyerCancel](https://etherscan.io/address/0xccb2718d633ed28bdf0639134380e2f5b05162b5#code) do the same acts when called by the seller or the buyer.

# Sentences of What happens

- what-1: A relayer can release a trade on the seller's ECDSA signature, or cancel it on the buyer's.  (checks: relay-recover, relay-cancel, relay-release, recover, no1271)
- what-2: A party whose account takes real code loses that signed path; an EIP-7702 delegation keeps it. Each can still release or cancel by calling the escrow itself, so nothing locks.  (checks: release-direct, cancel-direct, paused)

# Other parts and their checks

- evidence-1: checks relay-recover, relay-cancel, relay-release
- evidence-2: checks release-direct, cancel-direct
- justification: checks relay-recover, release-direct, cancel-direct
- action: checks release-direct, cancel-direct
- whose (mixed): checks reserved-usdt, fees-usdt, reserved-usdc, fees-usdc
- pattern PQ-19, severity INFORMATIONAL, impact liveness, evidence level source

# The author's checks, as run

- [ok] recover: each signature is recovered with ECDSA only
    {"source": "0xccb2718d633ed28bdf0639134380e2f5b05162b5", "file": "contracts/ERC20EscrowV2.sol", "line": 513, "has": "address recovered = ECDSA.recover(digest, v, r, s);"}
    found: contracts/ERC20EscrowV2.sol lines 513-513: address recovered = ECDSA.recover(digest, v, r, s);
- [ok] no1271: the code holds no ERC-1271 selector, so a signer with code is never asked
    {"bytecode": "0xccb2718d633ed28bdf0639134380e2f5b05162b5", "has": "1626ba7e", "absent": true}
    found: absent in 9,310 bytes
- [ok] release-direct: the seller releases a trade by calling release itself
    {"source": "0xccb2718d633ed28bdf0639134380e2f5b05162b5", "file": "contracts/ERC20EscrowV2.sol", "line": 227, "has": "if (msg.sender != seller) revert NotSeller();"}
    found: contracts/ERC20EscrowV2.sol lines 227-227: if (msg.sender != seller) revert NotSeller();
- [ok] cancel-direct: the buyer cancels a trade by calling buyerCancel itself
    {"source": "0xccb2718d633ed28bdf0639134380e2f5b05162b5", "file": "contracts/ERC20EscrowV2.sol", "line": 240, "has": "if (msg.sender != buyer) revert NotBuyer();"}
    found: contracts/ERC20EscrowV2.sol lines 240-240: if (msg.sender != buyer) revert NotBuyer();
- [ok] reserved-usdt: 81,438 USDT sit in open trades
    {"call": "0xccb2718d633ed28bdf0639134380e2f5b05162b5", "fn": "reserved(address)(uint256)", "args": ["0xdac17f958d2ee523a2206206994597c13d831ec7"], "is": "81438412422"}
    found: 81438412422
- [ok] fees-usdt: 37,896 USDT are accrued fees of the operator
    {"call": "0xccb2718d633ed28bdf0639134380e2f5b05162b5", "fn": "feesAvailableForWithdraw(address)(uint256)", "args": ["0xdac17f958d2ee523a2206206994597c13d831ec7"], "is": "37896025985"}
    found: 37896025985
- [ok] reserved-usdc: 17,022 USDC sit in open trades
    {"call": "0xccb2718d633ed28bdf0639134380e2f5b05162b5", "fn": "reserved(address)(uint256)", "args": ["0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"], "is": "17021837044"}
    found: 17021837044
- [ok] fees-usdc: 12,386 USDC are accrued fees of the operator
    {"call": "0xccb2718d633ed28bdf0639134380e2f5b05162b5", "fn": "feesAvailableForWithdraw(address)(uint256)", "args": ["0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"], "is": "12386039326"}
    found: 12386039326
- [ok] relay-recover: relay recovers one signature
    {"source": "0xccb2718d633ed28bdf0639134380e2f5b05162b5", "file": "contracts/ERC20EscrowV2.sol", "line": 265, "has": "address signer = _recoverInner(inner, v, r, s);"}
    found: contracts/ERC20EscrowV2.sol lines 265-265: address signer = _recoverInner(inner, v, r, s);
- [ok] relay-cancel: a buyer's signature cancels the trade
    {"source": "0xccb2718d633ed28bdf0639134380e2f5b05162b5", "file": "contracts/ERC20EscrowV2.sol", "line": 267, "has": "if (signer == buyer && instructionByte == BUYER_CANCELS) {"}
    found: contracts/ERC20EscrowV2.sol lines 267-267: if (signer == buyer && instructionByte == BUYER_CANCELS) {
- [ok] relay-release: a seller's signature releases the trade
    {"source": "0xccb2718d633ed28bdf0639134380e2f5b05162b5", "file": "contracts/ERC20EscrowV2.sol", "line": 272, "has": "if (signer == seller && instructionByte == RELEASE_ESCROW) {"}
    found: contracts/ERC20EscrowV2.sol lines 272-272: if (signer == seller && instructionByte == RELEASE_ESCROW) {
- [ok] paused: settlement is not paused
    {"call": "0xccb2718d633ed28bdf0639134380e2f5b05162b5", "fn": "pauseSettlement()(bool)", "is": "false"}
    found: False

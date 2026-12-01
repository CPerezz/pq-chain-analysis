# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
Trade parties whose accounts take real code can no longer open a dispute

Contract: ERC20EscrowV2 0xccb2718d633ed28bdf0639134380e2f5b05162b5
Found by: eip-8151-impact · Only the account's own signature releases its funds or rights; if the account moves to real code first, they stay locked.
Holds in ETH and priced tokens: $151,598, users' and the operator's
Activity: 16,254 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0xccb2718d633ed28bdf0639134380e2f5b05162b5#code)

Why this severity: Breaks only if a buyer or seller moves its account to real code; either party's signature still opens a dispute.

What happens: The arbitrator settles a disputed trade only with an ECDSA signature of its buyer or seller. A party with real code cannot sign; a 7702 delegation still can. Once both have, a contested trade ends only by a direct release or cancel, or the owner's sweep after a delay it sets (180 days now).

What the team can do: Tell buyers and sellers to finish open trades or sign any dispute before moving their accounts to real code.

Evidence:
- [resolveDispute](https://etherscan.io/address/0xccb2718d633ed28bdf0639134380e2f5b05162b5#code) is open to the arbitrator only and requires the recovered signer to be the trade's buyer or seller.
- [claimStuck](https://etherscan.io/address/0xccb2718d633ed28bdf0639134380e2f5b05162b5#code) lets the owner send a trade's tokens to its withdrawal address once the stuck delay, 180 days at the block, has passed.

# Sentences of What happens

- what-1: The arbitrator settles a disputed trade only with an ECDSA signature of its buyer or seller.  (checks: arb, dispute-signer, dispute-recover, recover, no1271)
- what-2: A party with real code cannot sign; a 7702 delegation still can. Once both have, a contested trade ends only by a direct release or cancel, or the owner's sweep after a delay it sets (180 days now).  (checks: recover, release-direct, cancel-direct, stuck-delay, stuck-to, delay, delay-setter)

# Other parts and their checks

- evidence-1: checks arb, dispute-signer
- evidence-2: checks stuck-delay, stuck-to, delay, owner
- justification: checks dispute-signer, recover
- action: checks dispute-signer, release-direct, cancel-direct
- whose (mixed): checks reserved-usdt, fees-usdt, reserved-usdc, fees-usdc, dai-res, dai-fee
- pattern PQ-16, severity INFORMATIONAL, impact liveness, evidence level source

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
- [ok] arb: only the arbitrator calls resolveDispute
    {"source": "0xccb2718d633ed28bdf0639134380e2f5b05162b5", "file": "contracts/ERC20EscrowV2.sol", "line": 333, "has": "if (msg.sender != arbitrator) revert NotArbitrator();"}
    found: contracts/ERC20EscrowV2.sol lines 333-333: if (msg.sender != arbitrator) revert NotArbitrator();
- [ok] dispute-signer: the recovered signer must be the trade's buyer or seller
    {"source": "0xccb2718d633ed28bdf0639134380e2f5b05162b5", "file": "contracts/ERC20EscrowV2.sol", "line": 341, "has": "if (signer != buyer && signer != seller) revert InvalidDisputeSigner();"}
    found: contracts/ERC20EscrowV2.sol lines 341-341: if (signer != buyer && signer != seller) revert InvalidDisputeSigner();
- [ok] dispute-recover: resolveDispute recovers one signature
    {"source": "0xccb2718d633ed28bdf0639134380e2f5b05162b5", "file": "contracts/ERC20EscrowV2.sol", "line": 340, "has": "address signer = _recoverInner(inner, v, r, s);"}
    found: contracts/ERC20EscrowV2.sol lines 340-340: address signer = _recoverInner(inner, v, r, s);
- [ok] stuck-delay: claimStuck waits the stuck delay after funding
    {"source": "0xccb2718d633ed28bdf0639134380e2f5b05162b5", "file": "contracts/ERC20EscrowV2.sol", "line": 383, "has": "if (block.timestamp < e.fundedAt + stuckDelaySeconds) revert StuckNotReady();"}
    found: contracts/ERC20EscrowV2.sol lines 383-383: if (block.timestamp < e.fundedAt + stuckDelaySeconds) revert StuckNotReady();
- [ok] stuck-to: claimStuck sends the trade's tokens to the withdrawal address
    {"source": "0xccb2718d633ed28bdf0639134380e2f5b05162b5", "file": "contracts/ERC20EscrowV2.sol", "line": 389, "has": "IERC20(token).safeTransfer(withdrawTo, amt);"}
    found: contracts/ERC20EscrowV2.sol lines 389-389: IERC20(token).safeTransfer(withdrawTo, amt);
- [ok] delay: the stuck delay is 180 days
    {"call": "0xccb2718d633ed28bdf0639134380e2f5b05162b5", "fn": "stuckDelaySeconds()(uint256)", "is": "15552000"}
    found: 15552000
- [ok] owner: the owner is 0x8e46
    {"call": "0xccb2718d633ed28bdf0639134380e2f5b05162b5", "fn": "owner()(address)", "is": "0x8e466cdd9508103c12731e9243e2926a829033c9"}
    found: 0x8e466cdd9508103c12731e9243e2926a829033c9
- [ok] arbitrator: the arbitrator is the same account as the owner
    {"call": "0xccb2718d633ed28bdf0639134380e2f5b05162b5", "fn": "arbitrator()(address)", "is": "0x8e466cdd9508103c12731e9243e2926a829033c9"}
    found: 0x8e466cdd9508103c12731e9243e2926a829033c9
- [ok] owner-live: the owner and arbitrator account has sent 22,647 transactions
    {"nonce": "0x8e466cdd9508103c12731e9243e2926a829033c9", "min": 22647}
    found: 22647
- [ok] dai-res: 2,265 DAI sit in open trades (users')
    {"call": "0xccb2718d633ed28bdf0639134380e2f5b05162b5", "fn": "reserved(address)(uint256)", "args": ["0x6b175474e89094c44da98b954eedeac495271d0f"], "is": "2265355004413369240000"}
    found: 2265355004413369240000
- [ok] dai-fee: 718 DAI are the operator's accrued fees
    {"call": "0xccb2718d633ed28bdf0639134380e2f5b05162b5", "fn": "feesAvailableForWithdraw(address)(uint256)", "args": ["0x6b175474e89094c44da98b954eedeac495271d0f"], "is": "717611771388129761355"}
    found: 717611771388129761355
- [ok] delay-setter: the owner sets the stuck delay
    {"source": "0xccb2718d633ed28bdf0639134380e2f5b05162b5", "file": "contracts/ERC20EscrowV2.sol", "lines": [433, 435], "has": "stuckDelaySeconds = s_;"}
    found: contracts/ERC20EscrowV2.sol lines 433-435: function setStuckDelaySeconds(uint256 s_) external onlyOwner { stuckDelaySeconds = s_; }

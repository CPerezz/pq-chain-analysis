# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · candidate  (as of 2026-11-18)
LocalEthereum escrow: raise a dispute before moving to real code

Contract: LocalEthereumEscrows 0x09678741bd50c3e74301f38fbd0136307099ae5d
Found by: eip-8151-impact · Only the account's own signature releases its funds or rights; if the account moves to real code first, they stay locked.
Holds in ETH and priced tokens: $8,761, users' funds (this address)
Activity: 0 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0x09678741bd50c3e74301f38fbd0136307099ae5d#code)

Why this severity: Breaks only if a buyer or seller moves its own account to real code; it can settle or sign a dispute first.

What happens: This escrow holds ETH for peer trades. A disputed trade is split only by the arbitrator, on an ECDSA request from the buyer or seller. A party with real code can no longer sign one; if the other side won't release, cancel or sign either, the ETH stays. A delegation still works.

What the team can do: Tell buyers and sellers with open trades to finish them, or sign their dispute request, before moving their accounts to real code.

Evidence:
- [resolveDispute](https://etherscan.io/address/0x09678741bd50c3e74301f38fbd0136307099ae5d#code) recovers the request with ECDSA and accepts only the buyer or the seller.
- The [contract](https://etherscan.io/address/0x09678741bd50c3e74301f38fbd0136307099ae5d#code) holds 4.85 ETH, of which 0.0015 ETH is fees.
- The [arbitrator](https://etherscan.io/address/0xa38f728c9431a4248753c63423518faf4de63e18) is an account without code.

# Sentences of What happens

- what-1: This escrow holds ETH for peer trades. A disputed trade is split only by the arbitrator, on an ECDSA request from the buyer or seller.  (checks: arbitrator-only, dispute, balance, fees)
- what-2: A party with real code can no longer sign one; if the other side won't release, cancel or sign either, the ETH stays. A delegation still works.  (checks: dispute, no-1271, no-1271-legacy, release, buyer-cancel)

# Other parts and their checks

- evidence-1: checks dispute, arbitrator-only
- evidence-2: checks balance, fees
- evidence-3: checks arbitrator, arbitrator-eoa
- justification: checks dispute, release, buyer-cancel
- action: checks dispute, release, buyer-cancel
- whose (users): checks balance, fees
- pattern PQ-16, severity INFORMATIONAL, impact funds-locked, evidence level source

# The author's checks, as run

- [ok] arbitrator-only: only the arbitrator calls resolveDispute
    {"source": "0x09678741bd50c3e74301f38fbd0136307099ae5d", "file": "LocalEthereumEscrows.sol", "line": 253, "has": ") external onlyArbitrator {"}
    found: LocalEthereumEscrows.sol lines 253-253: ) external onlyArbitrator {
- [ok] dispute: a dispute needs an ECDSA signature of the buyer or the seller
    {"source": "0x09678741bd50c3e74301f38fbd0136307099ae5d", "file": "LocalEthereumEscrows.sol", "lines": [254, 255], "has": "require(_signature == _buyer || _signature == _seller);"}
    found: LocalEthereumEscrows.sol lines 254-255: address _signature = ecrecover(keccak256(_tradeID, ACTION_DISPUTE), _v, _r, _s); require(_signature == _buyer || _signat
- [ok] release: the seller releases by a direct call
    {"source": "0x09678741bd50c3e74301f38fbd0136307099ae5d", "file": "LocalEthereumEscrows.sol", "lines": [271, 273], "has": "require(msg.sender == _seller);"}
    found: LocalEthereumEscrows.sol lines 271-273: function release(bytes16 _tradeID, address _seller, address _buyer, uint256 _value, uint16 _fee) external returns (bool)
- [ok] buyer-cancel: the buyer cancels by a direct call
    {"source": "0x09678741bd50c3e74301f38fbd0136307099ae5d", "file": "LocalEthereumEscrows.sol", "lines": [279, 281], "has": "require(msg.sender == _buyer);"}
    found: LocalEthereumEscrows.sol lines 279-281: function buyerCancel(bytes16 _tradeID, address _seller, address _buyer, uint256 _value, uint16 _fee) external returns (b
- [ok] no-1271: the code holds no ERC-1271 isValidSignature selector
    {"bytecode": "0x09678741bd50c3e74301f38fbd0136307099ae5d", "has": "1626ba7e", "absent": true}
    found: absent in 7,698 bytes
- [ok] no-1271-legacy: the code holds no legacy isValidSignature selector
    {"bytecode": "0x09678741bd50c3e74301f38fbd0136307099ae5d", "has": "20c13b0b", "absent": true}
    found: absent in 7,698 bytes
- [ok] balance: the contract holds 4.85 ETH
    {"call": "0xca11bde05977b3631167028862be2a173976ca11", "fn": "getEthBalance(address)(uint256)", "args": ["0x09678741bd50c3e74301f38fbd0136307099ae5d"], "is": "4854955895280000000"}
    found: 4854955895280000000
- [ok] fees: only 0.0015 ETH of it is fees; the rest is escrowed for trades
    {"call": "0x09678741bd50c3e74301f38fbd0136307099ae5d", "fn": "feesAvailableForWithdraw()(uint256)", "is": "1495895280000000"}
    found: 1495895280000000
- [ok] arbitrator: the arbitrator at the block
    {"call": "0x09678741bd50c3e74301f38fbd0136307099ae5d", "fn": "arbitrator()(address)", "is": "0xa38f728c9431a4248753c63423518faf4de63e18"}
    found: 0xa38f728c9431a4248753c63423518faf4de63e18
- [ok] arbitrator-eoa: the arbitrator's account has no code
    {"code": "0xa38f728c9431a4248753c63423518faf4de63e18", "is": "empty"}
    found: empty, 0 bytes

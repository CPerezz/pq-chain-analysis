# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
LocalEthereum escrow parties with real code cannot raise disputes

Contract: LocalEthereumEscrows 0x9f543912b88b98b7a2729ab9dc713217e52c3c75
Found by: eip-8151-impact · Only the account's own signature releases its funds or rights; if the account moves to real code first, they stay locked.
Holds in ETH and priced tokens: $290, users' and the operator's (this address)
Activity: 0 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0x9f543912b88b98b7a2729ab9dc713217e52c3c75#code)

Why this severity: Breaks only if a buyer or seller moves its own account to real code; until then disputes work as today.

What happens: This escrow holds ETH for open trades; the arbitrator settles a dispute only with an ECDSA signature by the buyer or seller. A party with real code can still call release or cancel but cannot ask for a dispute, and each payout is a 2,300-gas transfer its code may refuse.

What the team can do: Settle or dispute open trades before moving a buyer or seller account to real code.

Evidence:
- [resolveDispute](https://etherscan.io/address/0x9f543912b88b98b7a2729ab9dc713217e52c3c75#code) is arbitrator-only and requires a signature recovering to the buyer or the seller.

# Sentences of What happens

- what-1: This escrow holds ETH for open trades; the arbitrator settles a dispute only with an ECDSA signature by the buyer or seller.  (checks: resolve, party, arb, bal)
- what-2: A party with real code can still call release or cancel but cannot ask for a dispute, and each payout is a 2,300-gas transfer its code may refuse.  (checks: release, markpaid, party, xfer)

# Other parts and their checks

- evidence-1: checks resolve, party, arb
- justification: checks resolve, party
- action: checks resolve, party, arb
- whose (mixed): checks bal, fees
- pattern PQ-16, severity INFORMATIONAL, impact funds-locked, evidence level source

# The author's checks, as run

- [ok] resolve: signatures are recovered with ecrecover only
    {"source": "0x9f543912b88b98b7a2729ab9dc713217e52c3c75", "file": "867ffb5a3871b500f65bdfafe0136f9667deae06_LocalEthereumEscrows.sol", "line": 718, "has": "return ecrecover(_prefixedHash, _v, _r, _s);"}
    found: 867ffb5a3871b500f65bdfafe0136f9667deae06_LocalEthereumEscrows.sol lines 718-718: return ecrecover(_prefixedHash, _v, _r, _s);
- [ok] party: resolveDispute needs a signature by the buyer or the seller
    {"source": "0x9f543912b88b98b7a2729ab9dc713217e52c3c75", "file": "867ffb5a3871b500f65bdfafe0136f9667deae06_LocalEthereumEscrows.sol", "line": 166, "has": "require(_signature == _buyer || _signature == _seller"}
    found: 867ffb5a3871b500f65bdfafe0136f9667deae06_LocalEthereumEscrows.sol lines 166-166: require(_signature == _buyer || _signature == _seller, "Must be buyer or seller");
- [ok] arb: only the arbitrator resolves disputes
    {"source": "0x9f543912b88b98b7a2729ab9dc713217e52c3c75", "file": "867ffb5a3871b500f65bdfafe0136f9667deae06_LocalEthereumEscrows.sol", "line": 80, "has": "require(msg.sender == arbitrator"}
    found: 867ffb5a3871b500f65bdfafe0136f9667deae06_LocalEthereumEscrows.sol lines 80-80: require(msg.sender == arbitrator, "Must be arbitrator");
- [ok] release: the seller releases by direct call
    {"source": "0x9f543912b88b98b7a2729ab9dc713217e52c3c75", "file": "867ffb5a3871b500f65bdfafe0136f9667deae06_LocalEthereumEscrows.sol", "line": 200, "has": "require(msg.sender == _seller, \"Must be seller\");"}
    found: 867ffb5a3871b500f65bdfafe0136f9667deae06_LocalEthereumEscrows.sol lines 200-200: require(msg.sender == _seller, "Must be seller");
- [ok] markpaid: the buyer marks paid by direct call
    {"source": "0x9f543912b88b98b7a2729ab9dc713217e52c3c75", "file": "867ffb5a3871b500f65bdfafe0136f9667deae06_LocalEthereumEscrows.sol", "line": 218, "has": "require(msg.sender == _buyer, \"Must be buyer\");"}
    found: 867ffb5a3871b500f65bdfafe0136f9667deae06_LocalEthereumEscrows.sol lines 218-218: require(msg.sender == _buyer, "Must be buyer");
- [ok] bal: the escrow holds 0.1605 ETH
    {"call": "0xca11bde05977b3631167028862be2a173976ca11", "fn": "getEthBalance(address)(uint256)", "args": ["0x9f543912b88b98b7a2729ab9dc713217e52c3c75"], "is": "160458033904150176"}
    found: 160458033904150176
- [ok] fees: 0.0715 ETH of it is the owner's fees; the rest belongs to trades
    {"call": "0x9f543912b88b98b7a2729ab9dc713217e52c3c75", "fn": "feesAvailableForWithdraw()(uint256)", "is": "71453248795150176"}
    found: 71453248795150176
- [ok] xfer: a release or cancel pays out with transfer, which forwards 2,300 gas
    {"source": "0x9f543912b88b98b7a2729ab9dc713217e52c3c75", "file": "867ffb5a3871b500f65bdfafe0136f9667deae06_LocalEthereumEscrows.sol", "line": 480, "has": "_to.transfer(_value - _totalFees);"}
    found: 867ffb5a3871b500f65bdfafe0136f9667deae06_LocalEthereumEscrows.sol lines 480-480: _to.transfer(_value - _totalFees);

# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
OpenBazaar escrow parties must release open escrows before moving to real code

Contract: Escrow_v1_0 0xb221ac6622ae5348375d0048dcff0049ebb97d89
Found by: eip-8151-impact · Only the account's own signature releases its funds or rights; if the account moves to real code first, they stay locked.
Holds in ETH and priced tokens: $354, users' funds (this address)
Activity: 0 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0xb221ac6622ae5348375d0048dcff0049ebb97d89#code)

Why this severity: Breaks only if escrow parties move their own accounts to real code; enough of them can sign a release first.

What happens: This escrow holds 0.196 ETH that leaves only when enough of an escrow's own parties sign, or the seller alone after its timeout. A party whose account takes real code stops counting, so an escrow locks once too few of its signers remain without code.

What the team can do: Buyers, sellers and moderators with open escrows: sign their release before moving your account to real code.

Evidence:
- [_verifySignatures](https://etherscan.io/address/0xb221ac6622ae5348375d0048dcff0049ebb97d89#code) recovers each signature and requires an escrow party.

# Sentences of What happens

- what-1: This escrow holds 0.196 ETH that leaves only when enough of an escrow's own parties sign, or the seller alone after its timeout.  (checks: balance, recover, owner-check, threshold)
- what-2: A party whose account takes real code stops counting, so an escrow locks once too few of its signers remain without code.  (checks: recover, transfer)

# Other parts and their checks

- evidence-1: checks recover, owner-check
- justification: checks recover, owner-check
- action: checks recover, threshold
- whose (users): checks balance
- pattern PQ-16, severity INFORMATIONAL, impact funds-locked, evidence level source

# The author's checks, as run

- [ok] recover: each signature is recovered with ecrecover
    {"source": "0xb221ac6622ae5348375d0048dcff0049ebb97d89", "file": "Escrow_v1_0.sol", "line": 617, "has": "address recovered = ecrecover("}
    found: Escrow_v1_0.sol lines 617-617: address recovered = ecrecover(
- [ok] owner-check: the recovered address must be one of the escrow's parties
    {"source": "0xb221ac6622ae5348375d0048dcff0049ebb97d89", "file": "Escrow_v1_0.sol", "line": 625, "has": "transactions[scriptHash].isOwner[recovered]"}
    found: Escrow_v1_0.sol lines 625-625: transactions[scriptHash].isOwner[recovered],
- [ok] threshold: below the threshold, release needs the timeout and the seller's signature
    {"source": "0xb221ac6622ae5348375d0048dcff0049ebb97d89", "file": "Escrow_v1_0.sol", "lines": [494, 500], "has": "Min number of sigs not present and seller did not sign"}
    found: Escrow_v1_0.sol lines 494-500: if (sigV.length < transactions[scriptHash].threshold) { if (!timeLockExpired) { revert("Min number of sigs not present a
- [ok] transfer: ETH is sent with a 2,300-gas transfer
    {"source": "0xb221ac6622ae5348375d0048dcff0049ebb97d89", "file": "Escrow_v1_0.sol", "line": 542, "has": "destinations[i].transfer(amounts[i]);"}
    found: Escrow_v1_0.sol lines 542-542: destinations[i].transfer(amounts[i]);
- [ok] balance: the escrow holds 0.196 ETH
    {"call": "0xca11bde05977b3631167028862be2a173976ca11", "fn": "getEthBalance(address)(uint256)", "args": ["0xb221ac6622ae5348375d0048dcff0049ebb97d89"], "is": "196250688495948377"}
    found: 196250688495948377

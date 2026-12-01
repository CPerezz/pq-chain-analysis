# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
ZecSwap parties must sign shielded payouts before taking real code

Contract: ZecSwap 0xeb3a00bcb6c9ff626fe57a5dbbdcf01730e7898f
Found by: eip-8151-impact · Only the account's own signature releases its funds or rights; if the account moves to real code first, they stay locked.
Holds in ETH and priced tokens: $138, whose funds not established
Activity: 15 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0xeb3a00bcb6c9ff626fe57a5dbbdcf01730e7898f#code)

Why this severity: Nothing breaks until the user or maker named in a swap moves its own account to real code; that holder can act first.

What happens: A claimed swap that pays into a Railgun note leaves only through payout, signed by the swap's user with ECDSA. Refund payouts and rescues need the maker's or user's ECDSA signature too. If that account has real code, the tokens stay in the contract; an EIP-7702 delegation keeps working.

What the team can do: Tell users and makers to complete or sign pending payout, refundPayout and rescue steps before moving their accounts to real code.

Evidence:
- [payout](https://etherscan.io/address/0xeb3a00bcb6c9ff626fe57a5dbbdcf01730e7898f#code) checks the user's signature with ecrecover and accepts only an exact match; there is no ERC-1271 or direct-call path.

# Sentences of What happens

- what-1: A claimed swap that pays into a Railgun note leaves only through payout, signed by the swap's user with ECDSA.  (checks: held, payout, ecdsa)
- what-2: Refund payouts and rescues need the maker's or user's ECDSA signature too.  (checks: refundpay, rescue, ecdsa)
- what-3: If that account has real code, the tokens stay in the contract; an EIP-7702 delegation keeps working.  (checks: ecdsa, noadmin)

# Other parts and their checks

- evidence-1: checks payout, ecdsa
- justification: checks payout, ecdsa, refundpay
- action: checks payout, refundpay, rescue
- pattern PQ-16, severity INFORMATIONAL, impact funds-locked, evidence level source

# The author's checks, as run

- [ok] held: a claim with a payout note is not credited to a withdrawable balance
    {"source": "0xeb3a00bcb6c9ff626fe57a5dbbdcf01730e7898f", "file": "src/ZecSwap.sol", "has": "if (terms.payoutNote == 0) balanceOf[terms.user][terms.token] += terms.amount;", "lines": [366, 368]}
    found: src/ZecSwap.sol lines 366-368: if (terms.payoutNote == 0) balanceOf[terms.user][terms.token] += terms.amount; emit Claimed(id, userSecret); }
- [ok] payout: payout requires the user's signature
    {"source": "0xeb3a00bcb6c9ff626fe57a5dbbdcf01730e7898f", "file": "src/ZecSwap.sol", "line": 384, "has": "_checkSignature(terms.user, keccak256(abi.encode(PAYOUT_TYPEHASH, id, msg.sender, fee)), signature);"}
    found: src/ZecSwap.sol lines 384-384: _checkSignature(terms.user, keccak256(abi.encode(PAYOUT_TYPEHASH, id, msg.sender, fee)), signature);
- [ok] refundpay: refundPayout requires the maker's signature
    {"source": "0xeb3a00bcb6c9ff626fe57a5dbbdcf01730e7898f", "file": "src/ZecSwap.sol", "lines": [337, 338], "has": "terms.maker, keccak256(abi.encode(REFUND_PAYOUT_TYPEHASH, id, msg.sender, fee)), signature"}
    found: src/ZecSwap.sol lines 337-338: _checkSignature( terms.maker, keccak256(abi.encode(REFUND_PAYOUT_TYPEHASH, id, msg.sender, fee)), signature
- [ok] rescue: rescue requires the user's or maker's signature
    {"source": "0xeb3a00bcb6c9ff626fe57a5dbbdcf01730e7898f", "file": "src/ZecSwap.sol", "line": 425, "has": "reverseFunding[id].refundNote == 0 ? terms.user : terms.maker,"}
    found: src/ZecSwap.sol lines 425-425: reverseFunding[id].refundNote == 0 ? terms.user : terms.maker,
- [ok] ecdsa: the recovered ECDSA address must equal the signer
    {"source": "0xeb3a00bcb6c9ff626fe57a5dbbdcf01730e7898f", "file": "src/ZecSwap.sol", "has": "if (recovered == address(0) || recovered != signer) revert BadSignature();", "lines": [535, 537]}
    found: src/ZecSwap.sol lines 535-537: ecrecover(digest, uint8(signature[64]), bytes32(signature[:32]), bytes32(signature[32:64])); if (recovered == address(0)
- [ok] noadmin: no owner function
    {"selector": "0xeb3a00bcb6c9ff626fe57a5dbbdcf01730e7898f", "fn": "owner()", "absent": true}
    found: 0x8da5cb5b absent

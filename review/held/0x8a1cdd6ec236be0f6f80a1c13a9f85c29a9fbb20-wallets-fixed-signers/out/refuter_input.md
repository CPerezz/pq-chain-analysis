# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · candidate  (as of 2026-11-18)
Two-of-two fixed-owner wallet locks once one owner moves to real code

Contract: unnamed 0x8a1cdd6ec236be0f6f80a1c13a9f85c29a9fbb20
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $2, whose funds not established (this address)
Activity: 0 transactions in 90 days
Upgradeable: no
Code: decompiled (code/0x98362588c5f9ba5372d948f53753d634e96c0ea1a419897462a08f7654ece649.sol)

Why this severity: Breaks only if owners move their accounts to real code; before that, two owners can sign the funds out.

What happens: This wallet spends ETH or tokens on ECDSA signatures from two of its 2 owners, fixed in its code; anyone can relay them. An owner whose account takes real code can no longer sign; a delegation still works. Once one owner takes real code, its 0.0010139 ETH is locked.

What the team can do: Before either owner moves to real code, have two owners sign the ETH out to an account that accepts a 2,300-gas transfer.

Evidence:
- [The wallet's code](https://etherscan.io/address/0x8a1cdd6ec236be0f6f80a1c13a9f85c29a9fbb20#code) recovers each signature with ecrecover and requires each to be a stored owner.

# Sentences of What happens

- what-1: This wallet spends ETH or tokens on ECDSA signatures from two of its 2 owners, fixed in its code; anyone can relay them.  (checks: dispatch, owners, req, reqc, ecrec, isown)
- what-2: An owner whose account takes real code can no longer sign; a delegation still works. Once one owner takes real code, its 0.0010139 ETH is locked.  (checks: ecrec, isown, no1271a, no1271b, bal, req)

# Other parts and their checks

- evidence-1: checks ecrec, isown, reqc
- justification: checks owners, req, c0, c1, ecrec, isown
- action: checks owners, req, xfer2300, c0, c1
- pattern PQ-17, severity INFORMATIONAL, impact funds-locked, evidence level bytecode

# The author's checks, as run

- [ok] dispatch: the dispatcher starts with getRequired (0x1398a5f6)
    {"bytecode": "0x8a1cdd6ec236be0f6f80a1c13a9f85c29a9fbb20", "has": "608060405260043610610078576000357c0100000000000000000000000000000000000000000000000000000000900463ffffffff1680631398a5f6146100c857"}
    found: present in 3,271 bytes
- [ok] owners: the wallet has 2 owners
    {"call": "0x8a1cdd6ec236be0f6f80a1c13a9f85c29a9fbb20", "fn": "getOwners()(address[])", "is": ["0x234d65767f634234f0b3b94c75d5bab33f8041da", "0x02c63d0b7ef23407128ea7e7acd93377f0fd72b2"]}
    found: ('0x234d65767f634234f0b3b94c75d5bab33f8041da', '0x02c63d0b7ef23407128ea7e7acd93377f0fd72b2')
- [ok] req: two owner signatures are needed
    {"call": "0x8a1cdd6ec236be0f6f80a1c13a9f85c29a9fbb20", "fn": "getRequired()(uint256)", "is": 2}
    found: 2
- [ok] reqc: fewer signatures than the stored requirement (slot 2) revert
    {"bytecode": "0x8a1cdd6ec236be0f6f80a1c13a9f85c29a9fbb20", "has": "60025487511015151561091757600080fd5b"}
    found: present in 3,271 bytes
- [ok] ecrec: each signature is recovered by the precompile with all remaining gas
    {"bytecode": "0x8a1cdd6ec236be0f6f80a1c13a9f85c29a9fbb20", "has": "60206040516020810390808403906000865af1158015610a"}
    found: present in 3,271 bytes
- [ok] isown: each recovered address must be flagged as an owner
    {"bytecode": "0x8a1cdd6ec236be0f6f80a1c13a9f85c29a9fbb20", "has": "60002060009054906101000a900460ff161515610c0257600080fd5b"}
    found: present in 3,271 bytes
- [ok] xfer2300: the ETH payout CALL gets gas iszero(value)*2300: a 2,300-gas transfer
    {"bytecode": "0x8a1cdd6ec236be0f6f80a1c13a9f85c29a9fbb20", "has": "166108fc859081150290604051600060405180"}
    found: present in 3,271 bytes
- [ok] bal: the wallet's ETH balance
    {"call": "0xca11bde05977b3631167028862be2a173976ca11", "fn": "getEthBalance(address)(uint256)", "args": ["0x8a1cdd6ec236be0f6f80a1c13a9f85c29a9fbb20"], "is": "1013900000000000"}
    found: 1013900000000000
- [ok] no1271a: the code never asks an owner through ERC-1271
    {"bytecode": "0x8a1cdd6ec236be0f6f80a1c13a9f85c29a9fbb20", "has": "1626ba7e", "absent": true}
    found: absent in 3,271 bytes
- [ok] no1271b: nor through the legacy ERC-1271 selector
    {"bytecode": "0x8a1cdd6ec236be0f6f80a1c13a9f85c29a9fbb20", "has": "20c13b0b", "absent": true}
    found: absent in 3,271 bytes
- [ok] c0: owner 1 has no code
    {"code": "0x234d65767f634234f0b3b94c75d5bab33f8041da", "is": "empty"}
    found: empty, 0 bytes
- [ok] c1: owner 2 has no code
    {"code": "0x02c63d0b7ef23407128ea7e7acd93377f0fd72b2", "is": "empty"}
    found: empty, 0 bytes

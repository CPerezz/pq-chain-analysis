# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · candidate  (as of 2026-11-18)
Two-of-three fixed-owner wallet locks once two owners move to real code

Contract: unnamed 0x9f6f90d6553299512bdb187e44713e5bdefeb6ad
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $2, whose funds not established
Activity: 0 transactions in 90 days
Upgradeable: no
Code: decompiled (code/0x81d1ac4aa660edc6772e72342b6d8c097c6c7fd77d1511b0858bd91982afbb5c.sol)

Why this severity: Breaks only if owners move their accounts to real code; before that, two owners can sign the funds out.

What happens: This wallet spends ETH or tokens on ECDSA signatures from two of its 3 owners, fixed in its code; anyone can relay them. An owner whose account takes real code can no longer sign; a delegation still works. Once two owners take real code, its 0.0009 ETH is locked.

What the team can do: Before a second owner moves to real code, have two owners sign the ETH out to an account that accepts a 2,300-gas transfer.

Evidence:
- [The wallet's code](https://etherscan.io/address/0x9f6f90d6553299512bdb187e44713e5bdefeb6ad#code) recovers each signature with ecrecover and requires each to be a stored owner.

# Sentences of What happens

- what-1: This wallet spends ETH or tokens on ECDSA signatures from two of its 3 owners, fixed in its code; anyone can relay them.  (checks: dispatch, owners, req, reqc, ecrec, isown)
- what-2: An owner whose account takes real code can no longer sign; a delegation still works. Once two owners take real code, its 0.0009 ETH is locked.  (checks: ecrec, isown, no1271a, no1271b, bal, req)

# Other parts and their checks

- evidence-1: checks ecrec, isown, reqc
- justification: checks owners, req, c0, c1, c2, ecrec, isown
- action: checks owners, req, xfer2300, c0, c1, c2
- pattern PQ-17, severity INFORMATIONAL, impact funds-locked, evidence level bytecode

# The author's checks, as run

- [ok] dispatch: the dispatcher's first selector is 0x01173672
    {"bytecode": "0x9f6f90d6553299512bdb187e44713e5bdefeb6ad", "has": "60806040526004361061008e576000357c0100000000000000000000000000000000000000000000000000000000900463ffffffff16806301173672146100de57"}
    found: present in 4,815 bytes
- [ok] owners: the wallet has 3 owners
    {"call": "0x9f6f90d6553299512bdb187e44713e5bdefeb6ad", "fn": "getOwners()(address[])", "is": ["0x68c14b6839a9487d656d4af8a19b2c11c743ce62", "0x1478dfb64a74016d3bc63e726f68e4c0a45b83da", "0xb7f192ee414e3a66e1fb7a66cdd1d83ba7ab83f0"]}
    found: ('0x68c14b6839a9487d656d4af8a19b2c11c743ce62', '0x1478dfb64a74016d3bc63e726f68e4c0a45b83da', '0xb7f192ee414e3a66e1fb7a66cdd1d83ba7ab83f0')
- [ok] req: two owner signatures are needed
    {"call": "0x9f6f90d6553299512bdb187e44713e5bdefeb6ad", "fn": "getRequired()(uint256)", "is": 2}
    found: 2
- [ok] reqc: fewer signatures than the stored requirement (slot 2) revert
    {"bytecode": "0x9f6f90d6553299512bdb187e44713e5bdefeb6ad", "has": "600254875110151515610f1b576000"}
    found: present in 4,815 bytes
- [ok] ecrec: each signature is recovered by the precompile with all remaining gas
    {"bytecode": "0x9f6f90d6553299512bdb187e44713e5bdefeb6ad", "has": "60206040516020810390808403906000865af11580156110"}
    found: present in 4,815 bytes
- [ok] isown: each recovered address must be flagged as an owner
    {"bytecode": "0x9f6f90d6553299512bdb187e44713e5bdefeb6ad", "has": "60002060009054906101000a900460ff16151561120a57600080fd5b"}
    found: present in 4,815 bytes
- [ok] xfer2300: the ETH payout CALL gets gas iszero(value)*2300: a 2,300-gas transfer
    {"bytecode": "0x9f6f90d6553299512bdb187e44713e5bdefeb6ad", "has": "166108fc859081150290604051600060405180"}
    found: present in 4,815 bytes
- [ok] bal: the wallet's ETH balance
    {"call": "0xca11bde05977b3631167028862be2a173976ca11", "fn": "getEthBalance(address)(uint256)", "args": ["0x9f6f90d6553299512bdb187e44713e5bdefeb6ad"], "is": "900000000000000"}
    found: 900000000000000
- [ok] no1271a: the code never asks an owner through ERC-1271
    {"bytecode": "0x9f6f90d6553299512bdb187e44713e5bdefeb6ad", "has": "1626ba7e", "absent": true}
    found: absent in 4,815 bytes
- [ok] no1271b: nor through the legacy ERC-1271 selector
    {"bytecode": "0x9f6f90d6553299512bdb187e44713e5bdefeb6ad", "has": "20c13b0b", "absent": true}
    found: absent in 4,815 bytes
- [ok] c0: owner 1 has no code
    {"code": "0x68c14b6839a9487d656d4af8a19b2c11c743ce62", "is": "empty"}
    found: empty, 0 bytes
- [ok] c1: owner 2 has no code
    {"code": "0x1478dfb64a74016d3bc63e726f68e4c0a45b83da", "is": "empty"}
    found: empty, 0 bytes
- [ok] c2: owner 3 has no code
    {"code": "0xb7f192ee414e3a66e1fb7a66cdd1d83ba7ab83f0", "is": "empty"}
    found: empty, 0 bytes

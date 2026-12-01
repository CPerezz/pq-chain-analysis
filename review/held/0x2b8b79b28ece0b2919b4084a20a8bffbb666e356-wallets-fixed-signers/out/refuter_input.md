# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · candidate  (as of 2026-11-18)
Ownbit-style 2-of-3 wallet locks once two of three owners take real code

Contract: unnamed 0x2b8b79b28ece0b2919b4084a20a8bffbb666e356
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $1, whose funds not established
Activity: 0 transactions in 90 days
Upgradeable: not established
Code: decompiled (code/0x7de35163910f5bc402ca64dcbd068439c3438a50251c9e3b332bc04bc4ef65d9.sol)

Why this severity: Breaks only once two of the three owners move to real code; until then two owners can still sign the funds out.

What happens: This wallet spends only when two distinct owners of its three stored owners sign with ECDSA; the caller need not be an owner. An owner whose account takes real code can no longer sign; an EIP-7702 delegation keeps working. Its 0.0007754 ETH and tokens lock once two owners have real code.

What the team can do: Before a second owner takes real code, have two owners sign the funds out to a new wallet that accepts a 2,300-gas ETH transfer.

Evidence:
- [The wallet's code](https://etherscan.io/address/0x2b8b79b28ece0b2919b4084a20a8bffbb666e356#code) recovers each signature with ecrecover and requires distinct owners from its stored mapping.

# Sentences of What happens

- what-1: This wallet spends only when two distinct owners of its three stored owners sign with ECDSA; the caller need not be an owner.  (checks: dispatch, gate, count, precomp, ecrec, isown, distinct, owners, req)
- what-2: An owner whose account takes real code can no longer sign; an EIP-7702 delegation keeps working.  (checks: ecrec, no1271a, no1271b)
- what-3: Its 0.0007754 ETH and tokens lock once two owners have real code.  (checks: bal, req, owners)

# Other parts and their checks

- evidence-1: checks ecrec, isown, distinct, count
- justification: checks owners, req, ecrec, isown, count
- action: checks owners, req, send, c0, c1, c2
- pattern PQ-17, severity INFORMATIONAL, impact funds-locked, evidence level bytecode

# The author's checks, as run

- [ok] dispatch: the dispatcher lists the owner/required getters and the spend selectors; none replaces an owner
    {"bytecode": "0x2b8b79b28ece0b2919b4084a20a8bffbb666e356", "has": "6301173672146100de5780631398a5f61461021457806385b2566a1461023f578063a0e67e2b14610355578063c26e69ca146103c1578063c6a2a9f1146104f7578063d74f8edd14610522578063da1a35d5"}
    found: present in 5,385 bytes
- [ok] gate: spend paths call the signature-check routine and revert unless it passes
    {"bytecode": "0x2b8b79b28ece0b2919b4084a20a8bffbb666e356", "has": "611107565b151561"}
    found: present in 5,385 bytes
- [ok] count: the signature count must not exceed the owner count (slot 1) and must reach the required count (slot 2)
    {"bytecode": "0x2b8b79b28ece0b2919b4084a20a8bffbb666e356", "has": "5b60018054905087511115151561114357600080fd5b60025487511015151561115557600080fd"}
    found: present in 5,385 bytes
- [ok] precomp: the recovery targets precompile 1 (ecrecover) with v = 27 + offset
    {"bytecode": "0x2b8b79b28ece0b2919b4084a20a8bffbb666e356", "has": "600183601b89"}
    found: present in 5,385 bytes
- [ok] ecrec: each signature is recovered by a call forwarding all remaining gas
    {"bytecode": "0x2b8b79b28ece0b2919b4084a20a8bffbb666e356", "has": "206040516020810390808403906000865af115801561126257"}
    found: present in 5,385 bytes
- [ok] isown: each recovered address must be flagged in the owner mapping
    {"bytecode": "0x2b8b79b28ece0b2919b4084a20a8bffbb666e356", "has": "60009054906101000a900460ff16151561144457"}
    found: present in 5,385 bytes
- [ok] distinct: the recovered owners must be distinct
    {"bytecode": "0x2b8b79b28ece0b2919b4084a20a8bffbb666e356", "has": "73ffffffffffffffffffffffffffffffffffffffff1614156114b857"}
    found: present in 5,385 bytes
- [ok] send: the ETH payout is a transfer with a 2,300-gas stipend
    {"bytecode": "0x2b8b79b28ece0b2919b4084a20a8bffbb666e356", "has": "6108fc859081150290604051600060405180830381858888f1"}
    found: present in 5,385 bytes
- [ok] no1271a: the code never asks an owner through ERC-1271
    {"bytecode": "0x2b8b79b28ece0b2919b4084a20a8bffbb666e356", "has": "1626ba7e", "absent": true}
    found: absent in 5,385 bytes
- [ok] no1271b: nor through the legacy ERC-1271 selector
    {"bytecode": "0x2b8b79b28ece0b2919b4084a20a8bffbb666e356", "has": "20c13b0b", "absent": true}
    found: absent in 5,385 bytes
- [ok] owners: the wallet has three stored owners
    {"call": "0x2b8b79b28ece0b2919b4084a20a8bffbb666e356", "fn": "getOwners()(address[])", "is": ["0x68c14b6839a9487d656d4af8a19b2c11c743ce62", "0x1478dfb64a74016d3bc63e726f68e4c0a45b83da", "0xb7f192ee414e3a66e1fb7a66cdd1d83ba7ab83f0"]}
    found: ('0x68c14b6839a9487d656d4af8a19b2c11c743ce62', '0x1478dfb64a74016d3bc63e726f68e4c0a45b83da', '0xb7f192ee414e3a66e1fb7a66cdd1d83ba7ab83f0')
- [ok] req: two owner signatures are needed
    {"call": "0x2b8b79b28ece0b2919b4084a20a8bffbb666e356", "fn": "getRequired()(uint256)", "is": 2}
    found: 2
- [ok] bal: the wallet holds 0.0007754 ETH
    {"call": "0xca11bde05977b3631167028862be2a173976ca11", "fn": "getEthBalance(address)(uint256)", "args": ["0x2b8b79b28ece0b2919b4084a20a8bffbb666e356"], "is": "775400000000000"}
    found: 775400000000000
- [ok] c0: owner 0 has no code
    {"code": "0x68c14b6839a9487d656d4af8a19b2c11c743ce62", "is": "empty"}
    found: empty, 0 bytes
- [ok] c1: owner 1 has no code
    {"code": "0x1478dfb64a74016d3bc63e726f68e4c0a45b83da", "is": "empty"}
    found: empty, 0 bytes
- [ok] c2: owner 2 has no code
    {"code": "0xb7f192ee414e3a66e1fb7a66cdd1d83ba7ab83f0", "is": "empty"}
    found: empty, 0 bytes

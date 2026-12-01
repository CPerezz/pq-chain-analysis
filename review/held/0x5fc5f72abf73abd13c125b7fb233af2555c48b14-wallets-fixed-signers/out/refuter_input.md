# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · candidate  (as of 2026-11-18)
Two-of-two fixed-owner wallet locks once one owner moves to real code

Contract: unnamed 0x5fc5f72abf73abd13c125b7fb233af2555c48b14
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0 (this address)
Activity: 0 transactions in 90 days
Upgradeable: no
Code: decompiled (code/0xef15435eebe47dcd943061ebb421b13489318b982050136e3a3e1b8e1ad29165.sol)

Why this severity: Breaks only if an owner moves its account to real code; before that, both owners can sign the dust out.

What happens: This wallet spends ETH or tokens, or runs mint/redeem actions, only when both its two fixed owners sign with ECDSA; nothing changes them. An owner whose account takes real code can no longer sign; a 7702 delegation still works. Neither owner has sent a transaction, and no spend has gone through.

What the team can do: Before either owner moves its account to real code, have both owners sign a transfer of the held USDT to an account whose key can change.

Evidence:
- [The wallet's code](https://etherscan.io/address/0x5fc5f72abf73abd13c125b7fb233af2555c48b14#code) recovers each signature with ecrecover and checks the recovered addresses against the two stored owners.

# Sentences of What happens

- what-1: This wallet spends ETH or tokens, or runs mint/redeem actions, only when both its two fixed owners sign with ECDSA; nothing changes them.  (checks: dispatch, ecrec, validate, owners, required, nowrite)
- what-2: An owner whose account takes real code can no longer sign; a 7702 delegation still works. Neither owner has sent a transaction, and no spend has gone through.  (checks: c0, c1, n0, n1, spendnonce)

# Other parts and their checks

- evidence-1: checks ecrec, validate, owners, required
- justification: checks ecrec, validate, owners, required, nowrite, no1271a, no1271b, c0, c1
- action: checks owners, required, usdt
- pattern PQ-17, severity INFORMATIONAL, impact funds-locked, evidence level bytecode

# The author's checks, as run

- [ok] dispatch: the dispatcher's selectors never include an owners or required setter
    {"bytecode": "0x5fc5f72abf73abd13c125b7fb233af2555c48b14", "has": "806301173672146100de5780631398a5f61461021457806385b2566a1461023f578063a0e67e2b14610355578063c26e69ca146103c1578063c6a2a9f1146104f7578063d74f8edd14610522578063da1a35d51461054d"}
    found: present in 5,460 bytes
- [ok] ecrec: a signature is recovered by a call to the precompile forwarding all remaining gas
    {"bytecode": "0x5fc5f72abf73abd13c125b7fb233af2555c48b14", "has": "6020810390808403906000865af11580156112a0573d"}
    found: present in 5,460 bytes
- [ok] validate: each recovered address must be flagged as a stored owner, and a later loop rejects any two recovered addresses that are equal
    {"bytecode": "0x5fc5f72abf73abd13c125b7fb233af2555c48b14", "has": "600080858481518110151561142957fe5b9060200190602002015173ffffffffffffffffffffffffffffffffffffffff1673ffffffffffffffffffffffffffffffffffffffff16815260200190815260200160002060009054906101000a900460ff161515"}
    found: present in 5,460 bytes
- [ok] nowrite: every storage write in the runtime increments the same nonce slot (3); none writes the owners or required count
    {"bytecode": "0x5fc5f72abf73abd13c125b7fb233af2555c48b14", "has": "6001600354016003819055"}
    found: present in 5,460 bytes
- [ok] no1271a: the code never asks an owner through ERC-1271
    {"bytecode": "0x5fc5f72abf73abd13c125b7fb233af2555c48b14", "has": "1626ba7e", "absent": true}
    found: absent in 5,460 bytes
- [ok] no1271b: nor through the legacy ERC-1271 selector
    {"bytecode": "0x5fc5f72abf73abd13c125b7fb233af2555c48b14", "has": "20c13b0b", "absent": true}
    found: absent in 5,460 bytes
- [ok] owners: the wallet has exactly two owners
    {"call": "0x5fc5f72abf73abd13c125b7fb233af2555c48b14", "fn": "getOwners()(address[])", "is": ["0x68c14b6839a9487d656d4af8a19b2c11c743ce62", "0x1478dfb64a74016d3bc63e726f68e4c0a45b83da"]}
    found: ('0x68c14b6839a9487d656d4af8a19b2c11c743ce62', '0x1478dfb64a74016d3bc63e726f68e4c0a45b83da')
- [ok] required: both owners must sign
    {"call": "0x5fc5f72abf73abd13c125b7fb233af2555c48b14", "fn": "getRequired()(uint256)", "is": 2}
    found: 2
- [ok] spendnonce: the spend nonce is 0: no spend from this wallet has ever gone through
    {"call": "0x5fc5f72abf73abd13c125b7fb233af2555c48b14", "data": "0xc6a2a9f1", "is": "0x0000000000000000000000000000000000000000000000000000000000000000"}
    found: 0x0000000000000000000000000000000000000000000000000000000000000000
- [ok] c0: owner 0 has no code
    {"code": "0x68c14b6839a9487d656d4af8a19b2c11c743ce62", "is": "empty"}
    found: empty, 0 bytes
- [ok] c1: owner 1 has no code
    {"code": "0x1478dfb64a74016d3bc63e726f68e4c0a45b83da", "is": "empty"}
    found: empty, 0 bytes
- [ok] n0: owner 0 has never sent a transaction
    {"nonce": "0x68c14b6839a9487d656d4af8a19b2c11c743ce62", "is": 0}
    found: 0
- [ok] n1: owner 1 has never sent a transaction
    {"nonce": "0x1478dfb64a74016d3bc63e726f68e4c0a45b83da", "is": 0}
    found: 0
- [ok] usdt: the wallet holds 0.01 USDT
    {"call": "0xdac17f958d2ee523a2206206994597c13d831ec7", "fn": "balanceOf(address)(uint256)", "args": ["0x5fc5f72abf73abd13c125b7fb233af2555c48b14"], "is": 10000}
    found: 10000

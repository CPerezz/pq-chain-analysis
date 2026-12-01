# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · candidate  (as of 2026-11-18)
Two-of-three fixed-owner wallet locks its ETH once two owners move to real code

Contract: unnamed 0x604650973221dc9f0da94fbf5fdbdfaa70e08f4c
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $18, whose funds not established
Activity: 0 transactions in 90 days
Upgradeable: no
Code: decompiled (code/0x6bcade7cd4954af7df6cc86273d3119f8930a03a7af9198bf0d67df53c807a26.sol)

Why this severity: Breaks only if owners move their accounts to real code; before that, two owners can sign the ETH out.

What happens: This wallet pays out ETH only on ECDSA signatures of two of its three stored owners, with a 2,300-gas transfer; no function changes the owners. An owner whose account takes real code can no longer sign; an EIP-7702 delegation still works. Once two owners take real code, its 0.01 ETH is locked.

What the team can do: Before a second owner takes real code, have two owners sign the 0.01 ETH out to an account with no code (it accepts 2,300 gas).

Evidence:
- [The wallet's code](https://etherscan.io/address/0x604650973221dc9f0da94fbf5fdbdfaa70e08f4c#code) recovers each signature with ecrecover and requires two distinct stored owners.
- [A signed spend](https://etherscan.io/tx/0x89e7fb3c76e99e005e85b84804ab4d8f592bc9d009cc89b8336ec1a41da15b70) on this wallet succeeded.

# Sentences of What happens

- what-1: This wallet pays out ETH only on ECDSA signatures of two of its three stored owners, with a 2,300-gas transfer; no function changes the owners.  (checks: dispatch, owners, cnt, req, reqc, ecrec, isown, distinct, xfer, ecrec2)
- what-2: An owner whose account takes real code can no longer sign; an EIP-7702 delegation still works. Once two owners take real code, its 0.01 ETH is locked.  (checks: ecrec, isown, no1271a, no1271b, eth, req)

# Other parts and their checks

- evidence-1: checks ecrec, isown, distinct, reqc
- evidence-2: checks payout
- justification: checks owners, req, cnt, reqc, c0, c1, c2
- action: checks owners, req, eth, xfer
- pattern PQ-17, severity INFORMATIONAL, impact funds-locked, evidence level bytecode

# The author's checks, as run

- [ok] dispatch: the dispatcher lists five functions; 0x85b2566a is the only one that spends
    {"bytecode": "0x604650973221dc9f0da94fbf5fdbdfaa70e08f4c", "has": "00000000000000000000000000000000000060003504166385b2566a81146100a2578063a0e67e2b1461017d578063c6a2a9f1146101e2578063d0590bad14610209578063d74f8edd1461022d57"}
    found: present in 1,800 bytes
- [ok] ecrec: the signature's v, r and s are laid out for the recovery call
    {"bytecode": "0x604650973221dc9f0da94fbf5fdbdfaa70e08f4c", "has": "60ff9095168582015260608501939093526080840152"}
    found: present in 1,800 bytes
- [ok] ecrec2: the recovery precompile is called with all remaining gas
    {"bytecode": "0x604650973221dc9f0da94fbf5fdbdfaa70e08f4c", "has": "865af11580"}
    found: present in 1,800 bytes
- [ok] reqc: fewer signatures than the threshold in slot 2 revert
    {"bytecode": "0x604650973221dc9f0da94fbf5fdbdfaa70e08f4c", "has": "02548751101561040757600080fd5b"}
    found: present in 1,800 bytes
- [ok] isown: each recovered address must be flagged as an owner
    {"bytecode": "0x604650973221dc9f0da94fbf5fdbdfaa70e08f4c", "has": "00205460ff16151561066657600080fd"}
    found: present in 1,800 bytes
- [ok] distinct: a recovered address equal to another one is rejected
    {"bytecode": "0x604650973221dc9f0da94fbf5fdbdfaa70e08f4c", "has": "1614156106bf57600080fd"}
    found: present in 1,800 bytes
- [ok] xfer: after the nonce increment the ETH is sent with a 2,300-gas stipend
    {"bytecode": "0x604650973221dc9f0da94fbf5fdbdfaa70e08f4c", "has": "600380546001019055604051600160a060020a0386169085156108fc029086906000818181858888f1"}
    found: present in 1,800 bytes
- [ok] owners: the wallet has three owners
    {"call": "0x604650973221dc9f0da94fbf5fdbdfaa70e08f4c", "fn": "getOwners()(address[])", "is": ["0x291785f92848580a7bb23458e2ba084fc120814a", "0x90368039fab760283768946674c3e6f0c641a851", "0x4db4504a834abc823bd6b1db010fd6e7f3c4ab85"]}
    found: ('0x291785f92848580a7bb23458e2ba084fc120814a', '0x90368039fab760283768946674c3e6f0c641a851', '0x4db4504a834abc823bd6b1db010fd6e7f3c4ab85')
- [ok] cnt: the stored owner count is three
    {"storage": "0x604650973221dc9f0da94fbf5fdbdfaa70e08f4c", "slot": 1, "is": "0x0000000000000000000000000000000000000000000000000000000000000003"}
    found: 0x0000000000000000000000000000000000000000000000000000000000000003
- [ok] req: two owner signatures are needed
    {"storage": "0x604650973221dc9f0da94fbf5fdbdfaa70e08f4c", "slot": 2, "is": "0x0000000000000000000000000000000000000000000000000000000000000002"}
    found: 0x0000000000000000000000000000000000000000000000000000000000000002
- [ok] c0: owner 1 has no code
    {"code": "0x291785f92848580a7bb23458e2ba084fc120814a", "is": "empty"}
    found: empty, 0 bytes
- [ok] c1: owner 2 has no code
    {"code": "0x90368039fab760283768946674c3e6f0c641a851", "is": "empty"}
    found: empty, 0 bytes
- [ok] c2: owner 3 has no code
    {"code": "0x4db4504a834abc823bd6b1db010fd6e7f3c4ab85", "is": "empty"}
    found: empty, 0 bytes
- [ok] eth: the wallet holds 0.01 ETH
    {"call": "0xca11bde05977b3631167028862be2a173976ca11", "fn": "getEthBalance(address)(uint256)", "args": ["0x604650973221dc9f0da94fbf5fdbdfaa70e08f4c"], "is": "10000000000000000"}
    found: 10000000000000000
- [ok] payout: a signed spend on this wallet succeeded
    {"tx": "0x89e7fb3c76e99e005e85b84804ab4d8f592bc9d009cc89b8336ec1a41da15b70", "to": "0x604650973221dc9f0da94fbf5fdbdfaa70e08f4c", "ok": true}
    found: block 6,232,869, to 0x604650973221dc9f0da94fbf5fdbdfaa70e08f4c, succeeded
- [ok] no1271a: the code never asks an owner through ERC-1271
    {"bytecode": "0x604650973221dc9f0da94fbf5fdbdfaa70e08f4c", "has": "1626ba7e", "absent": true}
    found: absent in 1,800 bytes
- [ok] no1271b: nor through the legacy ERC-1271 selector
    {"bytecode": "0x604650973221dc9f0da94fbf5fdbdfaa70e08f4c", "has": "20c13b0b", "absent": true}
    found: absent in 1,800 bytes

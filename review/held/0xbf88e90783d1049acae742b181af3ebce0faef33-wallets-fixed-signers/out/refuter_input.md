# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · candidate  (as of 2026-11-18)
Unused wallet with three fixed owners locks 0.58 ETH if two take real code

Contract: unnamed 0xbf88e90783d1049acae742b181af3ebce0faef33
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $1,047, users' funds (this address)
Activity: 0 transactions in 90 days
Upgradeable: no
Code: decompiled (code/0x68609bd5ca97e83c25cb8e373e632f1c9ba3c2a3daa9981e33c0d9dda873727c.sol)

Why this severity: Breaks only if owners move to real code; two owners can first sign the funds out to another wallet.

What happens: This wallet pays out only when two of its three fixed owners sign with ECDSA; the caller never counts as an owner. It holds 0.58 ETH and has never paid out. An owner whose account takes real code can no longer sign; a delegation still works. Once two owners take real code, the funds are locked.

What the team can do: Before a second owner moves its account to real code, have two owners sign a transfer of the funds to a wallet whose owners can change.

Evidence:
- [The wallet's code](https://etherscan.io/address/0xbf88e90783d1049acae742b181af3ebce0faef33#code) recovers each signature with ecrecover and requires owners in increasing order, two in all.
- [The wallet's state](https://etherscan.io/address/0xbf88e90783d1049acae742b181af3ebce0faef33): nonce zero; its three owners hold no code and have sent no transaction.

# Sentences of What happens

- what-1: This wallet pays out only when two of its three fixed owners sign with ECDSA; the caller never counts as an owner. It holds 0.58 ETH and has never paid out.  (checks: thr, thrloop, order, ecrec, executor, dispatch, s3, nonce, bal)
- what-2: An owner whose account takes real code can no longer sign; a delegation still works. Once two owners take real code, the funds are locked.  (checks: ecrec, order, no1271a, no1271b, thr)

# Other parts and their checks

- evidence-1: checks ecrec, order, thr, thrloop
- evidence-2: checks nonce, c0, c1, c2, n0, n1, n2
- justification: checks thr, order, thrloop, dispatch, c0, c1, c2
- action: checks thr, s0, s1, s2, s3, c0, c1, c2
- whose (users): checks bal, s0, s1, s2
- pattern PQ-17, severity INFORMATIONAL, impact funds-locked, evidence level bytecode

# The author's checks, as run

- [ok] dispatch: the dispatcher lists exactly four functions (threshold, execute, ownersArr, nonce); none sets owners
    {"bytecode": "0xbf88e90783d1049acae742b181af3ebce0faef33", "has": "60806040526004361061003f5760003560e01c806342cde4e814610099578063a0ab9653146100c4578063aa5df9e21461039d578063affed0e014610418575b"}
    found: present in 2,530 bytes
- [ok] execsel: execute is the only paying function
    {"selector": "0xbf88e90783d1049acae742b181af3ebce0faef33", "fn": "execute(uint8[],bytes32[],bytes32[],address,uint256,bytes,address,uint256)"}
    found: 0xa0ab9653 present
- [ok] executor: execute compares msg.sender only with the executor argument (or accepts a zero executor)
    {"bytecode": "0xbf88e90783d1049acae742b181af3ebce0faef33", "has": "3373ffffffffffffffffffffffffffffffffffffffff168273ffffffffffffffffffffffffffffffffffffffff1614806104d95750600073ffffffffffffffffffffffffffffffffffffffff168273ffffffffffffffffffffffffffffffffffffffff16145b61"}
    found: present in 2,530 bytes
- [ok] thrloop: execute loops over threshold (slot 1) signatures
    {"bytecode": "0xbf88e90783d1049acae742b181af3ebce0faef33", "has": "60015481101561087157"}
    found: present in 2,530 bytes
- [ok] ecrec: each signature is recovered by a STATICCALL to the precompile forwarding all remaining gas
    {"bytecode": "0xbf88e90783d1049acae742b181af3ebce0faef33", "has": "6020604051602081039080840390855afa15801561"}
    found: present in 2,530 bytes
- [ok] order: each recovered address must exceed the previous one and be flagged in the isOwner mapping (slot 2)
    {"bytecode": "0xbf88e90783d1049acae742b181af3ebce0faef33", "has": "8273ffffffffffffffffffffffffffffffffffffffff168173ffffffffffffffffffffffffffffffffffffffff161180156108575750600260008273ffffffffffffffffffffffffffffffffffffffff1673ffffffffffffffffffffffffffffffffffffffff16815260200190815260200160002060009054906101000a900460ff165b61086057600080fd"}
    found: present in 2,530 bytes
- [ok] noncew: execute increments the nonce in slot 0
    {"bytecode": "0xbf88e90783d1049acae742b181af3ebce0faef33", "has": "600160005401600081905550"}
    found: present in 2,530 bytes
- [ok] thr: two owner signatures are needed
    {"call": "0xbf88e90783d1049acae742b181af3ebce0faef33", "fn": "threshold()(uint256)", "is": 2}
    found: 2
- [ok] nonce: no signed payout has ever run
    {"call": "0xbf88e90783d1049acae742b181af3ebce0faef33", "fn": "nonce()(uint256)", "is": 0}
    found: 0
- [ok] s3: there is no fourth owner: the wallet has three
    {"call": "0xbf88e90783d1049acae742b181af3ebce0faef33", "fn": "ownersArr(uint256)(address)", "args": [3], "reverts": true}
    found: reverted (eth_call: {'code': -32003, 'message': 'EVM error: InvalidFEOpcode'})
- [ok] no1271a: the code never asks an owner through ERC-1271
    {"selector": "0xbf88e90783d1049acae742b181af3ebce0faef33", "fn": "isValidSignature(bytes32,bytes)", "absent": true}
    found: 0x1626ba7e absent
- [ok] no1271b: nor through the legacy ERC-1271 selector
    {"selector": "0xbf88e90783d1049acae742b181af3ebce0faef33", "fn": "isValidSignature(bytes,bytes)", "absent": true}
    found: 0x20c13b0b absent
- [ok] bal: the wallet holds 0.58 ETH
    {"call": "0xca11bde05977b3631167028862be2a173976ca11", "fn": "getEthBalance(address)(uint256)", "args": ["0xbf88e90783d1049acae742b181af3ebce0faef33"], "is": "580000000000000000"}
    found: 580000000000000000
- [ok] s0: owner 0 at the block
    {"call": "0xbf88e90783d1049acae742b181af3ebce0faef33", "fn": "ownersArr(uint256)(address)", "args": [0], "is": "0x219657cd8bc7afab3e4306a21fb4768c0d9e54b5"}
    found: 0x219657cd8bc7afab3e4306a21fb4768c0d9e54b5
- [ok] c0: owner 0 has no code
    {"code": "0x219657cd8bc7afab3e4306a21fb4768c0d9e54b5", "is": "empty"}
    found: empty, 0 bytes
- [ok] n0: owner 0 has sent no transaction
    {"nonce": "0x219657cd8bc7afab3e4306a21fb4768c0d9e54b5", "is": 0}
    found: 0
- [ok] s1: owner 1 at the block
    {"call": "0xbf88e90783d1049acae742b181af3ebce0faef33", "fn": "ownersArr(uint256)(address)", "args": [1], "is": "0x229a1a7ea0f2c3389fde59f4b6ca0cf11a1f6be4"}
    found: 0x229a1a7ea0f2c3389fde59f4b6ca0cf11a1f6be4
- [ok] c1: owner 1 has no code
    {"code": "0x229a1a7ea0f2c3389fde59f4b6ca0cf11a1f6be4", "is": "empty"}
    found: empty, 0 bytes
- [ok] n1: owner 1 has sent no transaction
    {"nonce": "0x229a1a7ea0f2c3389fde59f4b6ca0cf11a1f6be4", "is": 0}
    found: 0
- [ok] s2: owner 2 at the block
    {"call": "0xbf88e90783d1049acae742b181af3ebce0faef33", "fn": "ownersArr(uint256)(address)", "args": [2], "is": "0x8a229863f89f0e2813c71bd78d7b588823957481"}
    found: 0x8a229863f89f0e2813c71bd78d7b588823957481
- [ok] c2: owner 2 has no code
    {"code": "0x8a229863f89f0e2813c71bd78d7b588823957481", "is": "empty"}
    found: empty, 0 bytes
- [ok] n2: owner 2 has sent no transaction
    {"nonce": "0x8a229863f89f0e2813c71bd78d7b588823957481", "is": 0}
    found: 0

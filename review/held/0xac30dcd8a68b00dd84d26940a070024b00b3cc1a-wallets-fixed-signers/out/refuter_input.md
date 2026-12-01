# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · candidate  (as of 2026-11-18)
2-of-3 wallet with fixed owners locks its ETH if two move to real code

Contract: unnamed 0xac30dcd8a68b00dd84d26940a070024b00b3cc1a
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $384, users' funds (this address)
Activity: 0 transactions in 90 days
Upgradeable: no
Code: decompiled (code/0xbd6166e0cd2ee396b397ab25b798403773d0d1c639855945c1f2140dc1ece724.sol)

Why this severity: Breaks only if owners move their accounts to real code; two owners can first sign the funds out.

What happens: This wallet pays out only when two of its three fixed owners sign with ECDSA; anyone may submit, and the caller never counts as an owner. An owner whose account takes real code can no longer sign; an EIP-7702 delegation still works. Once two owners take real code, the 0.2129 ETH is locked.

What the team can do: Before a second owner moves its account to real code, have two owners sign a transfer of the ETH to a wallet whose owners can change.

Evidence:
- [The wallet's code](https://etherscan.io/address/0xac30dcd8a68b00dd84d26940a070024b00b3cc1a#code) recovers each signature with ecrecover and requires owners in increasing order, two in all.
- [The wallet](https://etherscan.io/address/0xac30dcd8a68b00dd84d26940a070024b00b3cc1a) holds 0.2129 ETH after 4 signed executions; none of its three owners holds code.

# Sentences of What happens

- what-1: This wallet pays out only when two of its three fixed owners sign with ECDSA; anyone may submit, and the caller never counts as an owner.  (checks: thr, len, ecrec, executor, probe, store, dispatch, s0, s1, s2, s3)
- what-2: An owner whose account takes real code can no longer sign; an EIP-7702 delegation still works. Once two owners take real code, the 0.2129 ETH is locked.  (checks: ecrec, no1271a, no1271b, thr, len, bal)

# Other parts and their checks

- evidence-1: checks ecrec, thr, probe
- evidence-2: checks bal, nonce, c0, c1, c2, n0, n1, n2
- justification: checks thr, len, ecrec, store, dispatch, c0, c1, c2
- action: checks thr, len, exec, s0, s1, s2, s3, c0, c1, c2
- whose (users): checks bal, len, s0, s1, s2, s3, c0, c1, c2
- pattern PQ-17, severity INFORMATIONAL, impact funds-locked, evidence level bytecode

# The author's checks, as run

- [ok] exec: execute is the wallet's spending function
    {"selector": "0xac30dcd8a68b00dd84d26940a070024b00b3cc1a", "fn": "execute(uint8[],bytes32[],bytes32[],address,uint256,bytes,address,uint256)"}
    found: 0xa0ab9653 present
- [ok] ecrec: each signature is recovered with all remaining gas and must exceed the last and be flagged in isOwner (slot 2)
    {"bytecode": "0xac30dcd8a68b00dd84d26940a070024b00b3cc1a", "has": "5afa1580156106cb573d6000803e3d6000fd5b5050506020604051035190508273ffffffffffffffffffffffffffffffffffffffff168173ffffffffffffffffffffffffffffffffffffffff1611801561075b575060026000"}
    found: present in 2,154 bytes
- [ok] executor: the only caller check compares msg.sender with the executor argument
    {"bytecode": "0xac30dcd8a68b00dd84d26940a070024b00b3cc1a", "has": "3373ffffffffffffffffffffffffffffffffffffffff168273ffffffffffffffffffffffffffffffffffffffff1614"}
    found: present in 2,154 bytes
- [ok] store: execute increments the nonce in slot 0
    {"bytecode": "0xac30dcd8a68b00dd84d26940a070024b00b3cc1a", "has": "600160005401600081905550"}
    found: present in 2,154 bytes
- [ok] no1271a: the code never asks a signer through ERC-1271
    {"selector": "0xac30dcd8a68b00dd84d26940a070024b00b3cc1a", "fn": "isValidSignature(bytes32,bytes)", "absent": true}
    found: 0x1626ba7e absent
- [ok] no1271b: nor through the legacy ERC-1271 selector
    {"selector": "0xac30dcd8a68b00dd84d26940a070024b00b3cc1a", "fn": "isValidSignature(bytes,bytes)", "absent": true}
    found: 0x20c13b0b absent
- [ok] thr: 2 owner signatures are needed
    {"call": "0xac30dcd8a68b00dd84d26940a070024b00b3cc1a", "fn": "threshold()(uint256)", "is": 2}
    found: 2
- [ok] nonce: 4 signed executions have run
    {"call": "0xac30dcd8a68b00dd84d26940a070024b00b3cc1a", "fn": "nonce()(uint256)", "is": 4}
    found: 4
- [ok] len: the owner array holds 3 addresses
    {"storage": "0xac30dcd8a68b00dd84d26940a070024b00b3cc1a", "slot": "0x3", "is": "0x0000000000000000000000000000000000000000000000000000000000000003"}
    found: 0x0000000000000000000000000000000000000000000000000000000000000003
- [ok] probe: a call with signatures that recover to no owner is refused, whoever sends it
    {"call": "0xac30dcd8a68b00dd84d26940a070024b00b3cc1a", "data": "0xa0ab96530000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000016000000000000000000000000000000000000000000000000000000000000001c0000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000220000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000186a00000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000001b000000000000000000000000000000000000000000000000000000000000001b0000000000000000000000000000000000000000000000000000000000000002111111111111111111111111111111111111111111111111111111111111111122222222222222222222222222222222222222222222222222222222222222220000000000000000000000000000000000000000000000000000000000000002111111111111111111111111111111111111111111111111111111111111111122222222222222222222222222222222222222222222222222222222222222220000000000000000000000000000000000000000000000000000000000000000", "reverts": true}
    found: reverted (eth_call: {'code': 3, 'message': 'execution reverted', 'data': '0x'})
- [ok] bal: the wallet holds 0.2129 ETH
    {"call": "0xca11bde05977b3631167028862be2a173976ca11", "fn": "getEthBalance(address)(uint256)", "args": ["0xac30dcd8a68b00dd84d26940a070024b00b3cc1a"], "is": "212900000000000000"}
    found: 212900000000000000
- [ok] s0: owner 0 at the block
    {"call": "0xac30dcd8a68b00dd84d26940a070024b00b3cc1a", "fn": "ownersArr(uint256)(address)", "args": [0], "is": "0x1951a09eafd91f32534692532bb6332512d59bc5"}
    found: 0x1951a09eafd91f32534692532bb6332512d59bc5
- [ok] s1: owner 1 at the block
    {"call": "0xac30dcd8a68b00dd84d26940a070024b00b3cc1a", "fn": "ownersArr(uint256)(address)", "args": [1], "is": "0x3a563346d1ac485a3ec065f6b08504cc59c7cef0"}
    found: 0x3a563346d1ac485a3ec065f6b08504cc59c7cef0
- [ok] s2: owner 2 at the block
    {"call": "0xac30dcd8a68b00dd84d26940a070024b00b3cc1a", "fn": "ownersArr(uint256)(address)", "args": [2], "is": "0xb55f7af6e2e85d9515d6455d5e02b5290dd2c67c"}
    found: 0xb55f7af6e2e85d9515d6455d5e02b5290dd2c67c
- [ok] s3: there is no fourth owner
    {"call": "0xac30dcd8a68b00dd84d26940a070024b00b3cc1a", "fn": "ownersArr(uint256)(address)", "args": [3], "reverts": true}
    found: reverted (eth_call: {'code': -32003, 'message': 'EVM error: InvalidFEOpcode'})
- [ok] dispatch: the dispatcher lists exactly four functions (threshold, execute, ownersArr, nonce); none sets owners
    {"bytecode": "0xac30dcd8a68b00dd84d26940a070024b00b3cc1a", "has": "60806040526004361061003f5760003560e01c806342cde4e814610099578063a0ab9653146100c4578063aa5df9e21461039d578063affed0e014610418575b"}
    found: present in 2,154 bytes
- [ok] c0: owner 0 holds no code
    {"code": "0x1951a09eafd91f32534692532bb6332512d59bc5", "is": "empty"}
    found: empty, 0 bytes
- [ok] n0: owner 0 has sent 0 transactions
    {"nonce": "0x1951a09eafd91f32534692532bb6332512d59bc5", "is": 0}
    found: 0
- [ok] c1: owner 1 holds no code
    {"code": "0x3a563346d1ac485a3ec065f6b08504cc59c7cef0", "is": "empty"}
    found: empty, 0 bytes
- [ok] n1: owner 1 has sent 0 transactions
    {"nonce": "0x3a563346d1ac485a3ec065f6b08504cc59c7cef0", "is": 0}
    found: 0
- [ok] c2: owner 2 holds no code
    {"code": "0xb55f7af6e2e85d9515d6455d5e02b5290dd2c67c", "is": "empty"}
    found: empty, 0 bytes
- [ok] n2: owner 2 has sent 466 transactions
    {"nonce": "0xb55f7af6e2e85d9515d6455d5e02b5290dd2c67c", "is": 466}
    found: 466

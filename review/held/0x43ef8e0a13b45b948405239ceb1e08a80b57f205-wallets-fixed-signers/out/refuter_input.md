# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · candidate  (as of 2026-11-18)
Wallet with seven fixed owners locks its ETH if five move to real code

Contract: unnamed 0x43ef8e0a13b45b948405239ceb1e08a80b57f205
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $436, users' funds (this address)
Activity: 0 transactions in 90 days
Upgradeable: no
Code: decompiled (code/0x10c8ad8a6cfa5b3a4315336a43abda1584e4021c41df767baa36848d3aec970c.sol)

Why this severity: Breaks only if owners move their accounts to real code; three owners can first sign the funds out.

What happens: This wallet pays out only when three of its seven fixed owners sign with ECDSA; anyone may submit, and the caller never counts as an owner. An owner whose account takes real code can no longer sign; an EIP-7702 delegation still works. Once five owners take real code, the 0.2418 ETH is locked.

What the team can do: Before a fifth owner moves its account to real code, have three owners sign a transfer of the ETH to a wallet whose owners can change.

Evidence:
- [The wallet's code](https://etherscan.io/address/0x43ef8e0a13b45b948405239ceb1e08a80b57f205#code) recovers each signature with ecrecover and requires owners in increasing order, three in all.
- [The wallet](https://etherscan.io/address/0x43ef8e0a13b45b948405239ceb1e08a80b57f205) holds 0.2418 ETH after 2 signed executions; none of its seven owners holds code.

# Sentences of What happens

- what-1: This wallet pays out only when three of its seven fixed owners sign with ECDSA; anyone may submit, and the caller never counts as an owner.  (checks: thr, len, ecrec, executor, probe, store, s0, s1, s2, s3, s4, s5, s6)
- what-2: An owner whose account takes real code can no longer sign; an EIP-7702 delegation still works. Once five owners take real code, the 0.2418 ETH is locked.  (checks: ecrec, no1271a, no1271b, thr, len, bal)

# Other parts and their checks

- evidence-1: checks ecrec, thr, probe
- evidence-2: checks bal, nonce, c0, c1, c2, c3, c4, c5, c6, n0, n1, n2, n3, n4, n5, n6
- justification: checks thr, len, ecrec, store, c0, c1, c2, c3, c4, c5, c6
- action: checks thr, len, exec, s0, s1, s2, s3, s4, s5, s6, c0, c1, c2, c3, c4, c5, c6
- whose (users): checks bal, len, s0, s1, s2, s3, s4, s5, s6, c0, c1, c2, c3, c4, c5, c6
- pattern PQ-17, severity INFORMATIONAL, impact funds-locked, evidence level bytecode

# The author's checks, as run

- [ok] exec: execute is the wallet's spending function
    {"selector": "0x43ef8e0a13b45b948405239ceb1e08a80b57f205", "fn": "execute(uint8[],bytes32[],bytes32[],address,uint256,bytes,address,uint256)"}
    found: 0xa0ab9653 present
- [ok] ecrec: each signature is recovered with all remaining gas and must exceed the last and be flagged in isOwner (slot 2)
    {"bytecode": "0x43ef8e0a13b45b948405239ceb1e08a80b57f205", "has": "5afa1580156110da573d6000803e3d6000fd5b5050506020604051035190508273ffffffffffffffffffffffffffffffffffffffff168173ffffffffffffffffffffffffffffffffffffffff1611801561116a575060026000"}
    found: present in 6,180 bytes
- [ok] executor: the only caller check compares msg.sender with the executor argument
    {"bytecode": "0x43ef8e0a13b45b948405239ceb1e08a80b57f205", "has": "3373ffffffffffffffffffffffffffffffffffffffff168273ffffffffffffffffffffffffffffffffffffffff1614"}
    found: present in 6,180 bytes
- [ok] store: execute increments the nonce in slot 0
    {"bytecode": "0x43ef8e0a13b45b948405239ceb1e08a80b57f205", "has": "600160005401600081905550"}
    found: present in 6,180 bytes
- [ok] no1271a: the code never asks a signer through ERC-1271
    {"selector": "0x43ef8e0a13b45b948405239ceb1e08a80b57f205", "fn": "isValidSignature(bytes32,bytes)", "absent": true}
    found: 0x1626ba7e absent
- [ok] no1271b: nor through the legacy ERC-1271 selector
    {"selector": "0x43ef8e0a13b45b948405239ceb1e08a80b57f205", "fn": "isValidSignature(bytes,bytes)", "absent": true}
    found: 0x20c13b0b absent
- [ok] thr: 3 owner signatures are needed
    {"call": "0x43ef8e0a13b45b948405239ceb1e08a80b57f205", "fn": "threshold()(uint256)", "is": 3}
    found: 3
- [ok] nonce: 2 signed executions have run
    {"call": "0x43ef8e0a13b45b948405239ceb1e08a80b57f205", "fn": "nonce()(uint256)", "is": 2}
    found: 2
- [ok] len: the owner array holds 7 addresses
    {"storage": "0x43ef8e0a13b45b948405239ceb1e08a80b57f205", "slot": "0x3", "is": "0x0000000000000000000000000000000000000000000000000000000000000007"}
    found: 0x0000000000000000000000000000000000000000000000000000000000000007
- [ok] probe: a call with signatures that recover to no owner is refused, whoever sends it
    {"call": "0x43ef8e0a13b45b948405239ceb1e08a80b57f205", "data": "0xa0ab9653000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001800000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000280000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000186a00000000000000000000000000000000000000000000000000000000000000003000000000000000000000000000000000000000000000000000000000000001b000000000000000000000000000000000000000000000000000000000000001b000000000000000000000000000000000000000000000000000000000000001b000000000000000000000000000000000000000000000000000000000000000311111111111111111111111111111111111111111111111111111111111111112222222222222222222222222222222222222222222222222222222222222222333333333333333333333333333333333333333333333333333333333333333300000000000000000000000000000000000000000000000000000000000000031111111111111111111111111111111111111111111111111111111111111111222222222222222222222222222222222222222222222222222222222222222233333333333333333333333333333333333333333333333333333333333333330000000000000000000000000000000000000000000000000000000000000000", "reverts_with": "FAILED TO RECOVER SIGNATURES"}
    found: reverted (eth_call: {'code': 3, 'message': 'execution reverted: FAILED TO RECOVER SIGNATURES', 'data': '0x08c379a000000000000000000000000000000000000000000000000000000000)
- [ok] bal: the wallet holds 0.2418 ETH
    {"call": "0xca11bde05977b3631167028862be2a173976ca11", "fn": "getEthBalance(address)(uint256)", "args": ["0x43ef8e0a13b45b948405239ceb1e08a80b57f205"], "is": "241783359969361000"}
    found: 241783359969361000
- [ok] s0: owner 0 is flagged as an owner
    {"call": "0x43ef8e0a13b45b948405239ceb1e08a80b57f205", "fn": "isOwner(address)(bool)", "args": ["0x155c34f979873d0f0feec5e1a136506441cf10b7"], "is": true}
    found: True
- [ok] s1: owner 1 is flagged as an owner
    {"call": "0x43ef8e0a13b45b948405239ceb1e08a80b57f205", "fn": "isOwner(address)(bool)", "args": ["0x1d30357954869d175ec67908413074bb48817b0e"], "is": true}
    found: True
- [ok] s2: owner 2 is flagged as an owner
    {"call": "0x43ef8e0a13b45b948405239ceb1e08a80b57f205", "fn": "isOwner(address)(bool)", "args": ["0x2b13be715c06b0f898fa8a37e7ac3ddd70e299a8"], "is": true}
    found: True
- [ok] s3: owner 3 is flagged as an owner
    {"call": "0x43ef8e0a13b45b948405239ceb1e08a80b57f205", "fn": "isOwner(address)(bool)", "args": ["0x56a6894a3deb51b1eac08c885483a88b9d959334"], "is": true}
    found: True
- [ok] s4: owner 4 is flagged as an owner
    {"call": "0x43ef8e0a13b45b948405239ceb1e08a80b57f205", "fn": "isOwner(address)(bool)", "args": ["0xb77bb1589cc457b03d8812f2d67f95b4faf49556"], "is": true}
    found: True
- [ok] s5: owner 5 is flagged as an owner
    {"call": "0x43ef8e0a13b45b948405239ceb1e08a80b57f205", "fn": "isOwner(address)(bool)", "args": ["0xcce99ccf6f085414363c2288a198cfeaa14a6414"], "is": true}
    found: True
- [ok] s6: owner 6 is flagged as an owner
    {"call": "0x43ef8e0a13b45b948405239ceb1e08a80b57f205", "fn": "isOwner(address)(bool)", "args": ["0xe13af7bc73a049768617dd45d4f1ed64f1526d1b"], "is": true}
    found: True
- [ok] c0: owner 0 holds no code
    {"code": "0x155c34f979873d0f0feec5e1a136506441cf10b7", "is": "empty"}
    found: empty, 0 bytes
- [ok] n0: owner 0 has sent 0 transactions
    {"nonce": "0x155c34f979873d0f0feec5e1a136506441cf10b7", "is": 0}
    found: 0
- [ok] c1: owner 1 holds no code
    {"code": "0x1d30357954869d175ec67908413074bb48817b0e", "is": "empty"}
    found: empty, 0 bytes
- [ok] n1: owner 1 has sent 0 transactions
    {"nonce": "0x1d30357954869d175ec67908413074bb48817b0e", "is": 0}
    found: 0
- [ok] c2: owner 2 holds no code
    {"code": "0x2b13be715c06b0f898fa8a37e7ac3ddd70e299a8", "is": "empty"}
    found: empty, 0 bytes
- [ok] n2: owner 2 has sent 0 transactions
    {"nonce": "0x2b13be715c06b0f898fa8a37e7ac3ddd70e299a8", "is": 0}
    found: 0
- [ok] c3: owner 3 holds no code
    {"code": "0x56a6894a3deb51b1eac08c885483a88b9d959334", "is": "empty"}
    found: empty, 0 bytes
- [ok] n3: owner 3 has sent 0 transactions
    {"nonce": "0x56a6894a3deb51b1eac08c885483a88b9d959334", "is": 0}
    found: 0
- [ok] c4: owner 4 holds no code
    {"code": "0xb77bb1589cc457b03d8812f2d67f95b4faf49556", "is": "empty"}
    found: empty, 0 bytes
- [ok] n4: owner 4 has sent 0 transactions
    {"nonce": "0xb77bb1589cc457b03d8812f2d67f95b4faf49556", "is": 0}
    found: 0
- [ok] c5: owner 5 holds no code
    {"code": "0xcce99ccf6f085414363c2288a198cfeaa14a6414", "is": "empty"}
    found: empty, 0 bytes
- [ok] n5: owner 5 has sent 0 transactions
    {"nonce": "0xcce99ccf6f085414363c2288a198cfeaa14a6414", "is": 0}
    found: 0
- [ok] c6: owner 6 holds no code
    {"code": "0xe13af7bc73a049768617dd45d4f1ed64f1526d1b", "is": "empty"}
    found: empty, 0 bytes
- [ok] n6: owner 6 has sent 0 transactions
    {"nonce": "0xe13af7bc73a049768617dd45d4f1ed64f1526d1b", "is": 0}
    found: 0

# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
Wallet holding 19 ETH locks once four of its five fixed owners take real code

Contract: unnamed 0x06a4ef39e077471214e4a8bfa0cbbe34e88849a2
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $34,884, whose funds not established (this address)
Activity: 1,378 transactions in 90 days
Upgradeable: no
Code: decompiled (code/0x2743f758e8212287c1af08447957bee1d5fcd567005b986a307678c0fb73ef25.sol)

Why this severity: Nothing breaks unless owners move to real code; nobody can replace them, so funds must move first.

What happens: This wallet pays out on ECDSA signatures from two of its five fixed owners, recovered from a relayed spend; owners are set once, at init. An owner with real code stops counting (a delegation still counts); once four of five have real code, only one remains and two signatures are unreachable.

What the team can do: Move the funds to a wallet with changeable signers before a fourth of its five owners moves to real code.

Evidence:
- [A real spend](https://etherscan.io/tx/0x4a4361e437f29415f9f4cacda52dca5452169605da473d2c5f18164fef05096d) on a copy of this wallet's code reverts when its signer has real code, and passes with a delegation.
- [The wallet](https://etherscan.io/address/0x06a4ef39e077471214e4a8bfa0cbbe34e88849a2) holds 19.33 ETH and needs 2 of its 5 owners; all five hold no code.

# Sentences of What happens

- what-1: This wallet pays out on ECDSA signatures from two of its five fixed owners, recovered from a relayed spend; owners are set once, at init.  (checks: req, owner, distinct, init, num, own1, own2, own3, own4, own5, inittx)
- what-2: An owner with real code stops counting (a delegation still counts); once four of five have real code, only one remains and two signatures are unreachable.  (checks: replay-code, replay-deleg, num, own1, own2, own3, own4, own5)

# Other parts and their checks

- evidence-1: checks copy-code, replay-code, replay-deleg, replay-today
- evidence-2: checks bal, num, code1, code2, code3, code4, code5
- justification: checks req, init, num
- action: checks num, own1, own2, own3, own4, own5
- pattern PQ-17, severity INFORMATIONAL, impact funds-locked, evidence level executed

# The author's checks, as run

- [ok] dispatch: the dispatcher lists nine functions; none replaces an owner after initialisation
    {"bytecode": "0x06a4ef39e077471214e4a8bfa0cbbe34e88849a2", "has": "6080604052600436106100c75760003560e01c8063843b1a0911610074578063c0ee0b8a1161004e578063c0ee0b8a1461077e578063c1278cc514610846578063f0b9e5ba1461088d576100c7565b8063843b1a091461054857806398ad68a71461055d578063bba85f2814610735576100c7565b8063158ef93e116100a5578063158ef93e1461044657806360b5bb3f1461046f5780637db218b714610521576100c7565b806308405166146101505780630adcf4641461019a578063150b7a0214610373575b"}
    found: present in 6,450 bytes
- [ok] req: the relayed spend reverts unless signerNum signatures are given
    {"bytecode": "0x06a4ef39e077471214e4a8bfa0cbbe34e88849a2", "has": "4d65737361676520776173206e6f74207369676e656420627920656e6f756768206e756d626572206f66207369676e6572732e"}
    found: present in 6,450 bytes
- [ok] owner: every recovered signature must belong to a stored owner
    {"bytecode": "0x06a4ef39e077471214e4a8bfa0cbbe34e88849a2", "has": "5369676e6572206d75737420626520746865206f776e65722e"}
    found: present in 6,450 bytes
- [ok] distinct: a repeat signer is refused
    {"bytecode": "0x06a4ef39e077471214e4a8bfa0cbbe34e88849a2", "has": "5369676e696e67206f776e657273206d75737420626520646966666572656e742e"}
    found: present in 6,450 bytes
- [ok] init: initialize refuses a second call, so owners are set only once
    {"bytecode": "0x06a4ef39e077471214e4a8bfa0cbbe34e88849a2", "has": "5468697320636f6e74726163742068617320616c7265616479206265656e20696e697469616c697a65642e"}
    found: present in 6,450 bytes
- [ok] num: two owner signatures are needed per spend
    {"call": "0x06a4ef39e077471214e4a8bfa0cbbe34e88849a2", "fn": "signerNum()(uint256)", "is": "2"}
    found: 2
- [ok] initcall: the wallet is initialised
    {"call": "0x06a4ef39e077471214e4a8bfa0cbbe34e88849a2", "fn": "initialized()(bool)", "is": true}
    found: True
- [ok] inittx: the factory call that initialised this wallet with five owners and signerNum 2
    {"tx": "0x1d3c4cb83bfc806ea00cf5459f899ddbdd13ed220dca8ef097105ed0b6f52456", "to": "0x1d88a8d54785d0e36e2ec1d2635c1203da836c37", "ok": true}
    found: block 9,070,236, to 0x1d88a8d54785d0e36e2ec1d2635c1203da836c37, succeeded
- [ok] own1: 0x8c3e51d25516b52bb782aaa4dfd9316bbe72450b is a stored owner (owners mapping, slot 1)
    {"storage": "0x06a4ef39e077471214e4a8bfa0cbbe34e88849a2", "slot": "0xe209a6abc48eb343696a1a9279444d2947ea88ae14d55a04a919baedb2308ba1", "is": "0x0000000000000000000000000000000000000000000000000000000000000001"}
    found: 0x0000000000000000000000000000000000000000000000000000000000000001
- [ok] code1: owner 1 has no code
    {"code": "0x8c3e51d25516b52bb782aaa4dfd9316bbe72450b", "is": "empty"}
    found: empty, 0 bytes
- [ok] own2: 0xb523c33122234bc88b92e0035b6adc83db4e3f17 (a signer seen in a real call) is a stored owner
    {"storage": "0x06a4ef39e077471214e4a8bfa0cbbe34e88849a2", "slot": "0x4f3b3dc11fee302039781933c4cdcf6956354aa3b13474cec3a16070fd0f612c", "is": "0x0000000000000000000000000000000000000000000000000000000000000001"}
    found: 0x0000000000000000000000000000000000000000000000000000000000000001
- [ok] code2: owner 2 has no code
    {"code": "0xb523c33122234bc88b92e0035b6adc83db4e3f17", "is": "empty"}
    found: empty, 0 bytes
- [ok] own3: 0x2f44fe97cf756e89dfb97d3dd6e02fa7fc9a7be1 (the other signer seen) is a stored owner
    {"storage": "0x06a4ef39e077471214e4a8bfa0cbbe34e88849a2", "slot": "0xb0bb5edeffcf1ee412335eea4f8306539460bc9b2f6837a3147d948274f68113", "is": "0x0000000000000000000000000000000000000000000000000000000000000001"}
    found: 0x0000000000000000000000000000000000000000000000000000000000000001
- [ok] code3: owner 3 has no code
    {"code": "0x2f44fe97cf756e89dfb97d3dd6e02fa7fc9a7be1", "is": "empty"}
    found: empty, 0 bytes
- [ok] own4: 0x0a3305eb193f61376a80d042013caa301d03e1c0 is a stored owner (owners mapping, slot 1)
    {"storage": "0x06a4ef39e077471214e4a8bfa0cbbe34e88849a2", "slot": "0x307da0439ef9db439cd449c9e9cac300b78c68e4079972c3078c5301a14e91ac", "is": "0x0000000000000000000000000000000000000000000000000000000000000001"}
    found: 0x0000000000000000000000000000000000000000000000000000000000000001
- [ok] code4: owner 4 has no code
    {"code": "0x0a3305eb193f61376a80d042013caa301d03e1c0", "is": "empty"}
    found: empty, 0 bytes
- [ok] own5: 0x9f355762f20125bb7a2fad4931d9983d8a52d62d is a stored owner (owners mapping, slot 1)
    {"storage": "0x06a4ef39e077471214e4a8bfa0cbbe34e88849a2", "slot": "0xc270479959d09e996f2802566a9107d8c4d93e9d6c4c8daf75a5bc110b842bfb", "is": "0x0000000000000000000000000000000000000000000000000000000000000001"}
    found: 0x0000000000000000000000000000000000000000000000000000000000000001
- [ok] code5: owner 5 has no code
    {"code": "0x9f355762f20125bb7a2fad4931d9983d8a52d62d", "is": "empty"}
    found: empty, 0 bytes
- [ok] bal: the wallet holds 19.33 ETH
    {"call": "0xca11bde05977b3631167028862be2a173976ca11", "fn": "getEthBalance(address)(uint256)", "args": ["0x06a4ef39e077471214e4a8bfa0cbbe34e88849a2"], "is": "19330835785892992002"}
    found: 19330835785892992002
- [ok] tx1: a real spend on this address succeeded, recovering two of the five owners
    {"tx": "0x8d8b8d81b20dee8c2ed268cd81d50fff5b1288219a6f26c12ca0e45d4c2c9159", "to": "0x06a4ef39e077471214e4a8bfa0cbbe34e88849a2", "ok": true}
    found: block 26,390,586, to 0x06a4ef39e077471214e4a8bfa0cbbe34e88849a2, succeeded
- [ok] copy-code: the copy that was replayed runs byte-identical code
    {"bytecode": "0xffb78b2d039dfa18edabbf93a987fc3d9094afdd", "has": "6080604052600436106100c75760003560e01c8063843b1a0911610074578063c0ee0b8a1161004e578063c0ee0b8a1461077e578063c1278cc514610846578063f0b9e5ba1461088d576100c7565b8063843b1a091461054857806398ad68a71461055d578063bba85f2814610735576100c7565b8063158ef93e116100a5578063158ef93e1461044657806360b5bb3f1461046f5780637db218b714610521576100c7565b806308405166146101505780630adcf4641461019a578063150b7a0214610373575b"}
    found: present in 6,450 bytes
- [ok] replay-tx: the replayed spend is a direct call to a copy of this wallet
    {"tx": "0x4a4361e437f29415f9f4cacda52dca5452169605da473d2c5f18164fef05096d", "to": "0xffb78b2d039dfa18edabbf93a987fc3d9094afdd", "ok": true}
    found: block 26,424,643, to 0xffb78b2d039dfa18edabbf93a987fc3d9094afdd, succeeded
- [ok] replay-today: the same spend passes under EIP-8151 when nobody migrates
    {"replay": "0x4a4361e437f29415f9f4cacda52dca5452169605da473d2c5f18164fef05096d", "run": "eip8151", "ok": true}
    found: eip8151: succeeded
- [ok] replay-code: the same spend reverts under EIP-8151 once the signer has real code
    {"replay": "0x4a4361e437f29415f9f4cacda52dca5452169605da473d2c5f18164fef05096d", "run": "eip8151_signer_code", "ok": false}
    found: eip8151_signer_code: failed
- [ok] replay-deleg: it still passes when that signer only has an EIP-7702 delegation
    {"replay": "0x4a4361e437f29415f9f4cacda52dca5452169605da473d2c5f18164fef05096d", "run": "eip8151_signer_delegated", "ok": true}
    found: eip8151_signer_delegated: succeeded
- [ok] no1271a: the code never asks a signer through ERC-1271
    {"selector": "0x06a4ef39e077471214e4a8bfa0cbbe34e88849a2", "fn": "isValidSignature(bytes32,bytes)", "absent": true}
    found: 0x1626ba7e absent
- [ok] no1271b: nor through the legacy ERC-1271 selector
    {"selector": "0x06a4ef39e077471214e4a8bfa0cbbe34e88849a2", "fn": "isValidSignature(bytes,bytes)", "absent": true}
    found: 0x20c13b0b absent

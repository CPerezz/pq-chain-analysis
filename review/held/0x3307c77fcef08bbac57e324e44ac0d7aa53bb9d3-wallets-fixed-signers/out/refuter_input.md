# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · candidate  (as of 2026-11-18)
Wallet with seven fixed owners locks its funds if five move to real code

Contract: unnamed 0x3307c77fcef08bbac57e324e44ac0d7aa53bb9d3
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $12, whose funds not established (this address)
Activity: 0 transactions in 90 days
Upgradeable: not established
Code: decompiled (code/0x2e530edc2730f6403dc2d7ddbaad5fc0bf9120d109e238521449f56ac8ba5865.sol)

Why this severity: Breaks only if owners move to real code; three owners can first sign the funds out to another wallet.

What happens: This wallet pays out only when three of its seven fixed owners sign with ECDSA, in increasing address order. An owner whose account takes real code can no longer sign; a delegation still works. Once five owners take real code, the 0.0066 ETH is locked.

What the team can do: Before a fifth owner moves its account to real code, have three owners sign a transfer of the funds to a wallet whose owners can change.

Evidence:
- [The wallet's code](https://etherscan.io/address/0x3307c77fcef08bbac57e324e44ac0d7aa53bb9d3#code) recovers each signature with ecrecover and requires owners in increasing order, three in all.
- [A signed payout](https://etherscan.io/tx/0x0786b809966f74b8f9e0ce45b9c88dbbf22741bc6d7ccf759f6ae43a46edc7d6) succeeded; the wallet has made five, and its seven owners hold no code.

# Sentences of What happens

- what-1: This wallet pays out only when three of its seven fixed owners sign with ECDSA, in increasing address order.  (checks: thr, cnt, order, ecrec, execsel, dispatch, o0, c0, o1, c1, o2, c2, o3, c3, o4, c4, o5, c5, o6, c6)
- what-2: An owner whose account takes real code can no longer sign; a delegation still works. Once five owners take real code, the 0.0066 ETH is locked.  (checks: ecrec, order, no1271a, no1271b, thr, cnt, bal)

# Other parts and their checks

- evidence-1: checks ecrec, order, thr
- evidence-2: checks payout, nonce, c0, c1, c2, c3, c4, c5, c6
- justification: checks thr, cnt, order, ecrec, o0, c0, o1, c1, o2, c2, o3, c3, o4, c4, o5, c5, o6, c6
- action: checks thr, cnt, dispatch, o0, c0, o1, c1, o2, c2, o3, c3, o4, c4, o5, c5, o6, c6
- pattern PQ-17, severity INFORMATIONAL, impact funds-locked, evidence level bytecode

# The author's checks, as run

- [ok] dispatch: the dispatcher lists eighteen selectors: execute, view functions and constants; none sets owners or threshold
    {"bytecode": "0x3307c77fcef08bbac57e324e44ac0d7aa53bb9d3", "has": "6080604052600436106101095760003560e01c80639babdd4011610095578063affed0e011610064578063affed0e0146105a7578063ba9a91a5146105bc578063cd2cc740146105d1578063d1af6462146105e6578063f698da25146105fb57610109565b80639babdd40146102bb5780639e4e7318146102d0578063a0ab9653146102e5578063a0e67e2b1461054257610109565b80632f54bf6e116100dc5780632f54bf6e1461022057806342cde4e8146102675780635b768ee91461027c578063619c129514610291578063877ba46a146102a657610109565b806304622c2e146101455780630c8bd6701461016c5780631279991b146101f65780631ed23c8c1461020b575b"}
    found: present in 4,008 bytes
- [ok] execsel: execute is the paying function
    {"selector": "0x3307c77fcef08bbac57e324e44ac0d7aa53bb9d3", "fn": "execute(uint8[],bytes32[],bytes32[],address,uint256,bytes,address,uint256)"}
    found: 0xa0ab9653 present
- [ok] ecrec: each signature is recovered by a static call to the precompile forwarding all remaining gas
    {"bytecode": "0x3307c77fcef08bbac57e324e44ac0d7aa53bb9d3", "has": "20604051602081039080840390855afa158015610af1573d6000803e3d6000fd5b5050"}
    found: present in 4,008 bytes
- [ok] order: each recovered address must exceed the previous one and be flagged in the owner mapping (slot 2)
    {"bytecode": "0x3307c77fcef08bbac57e324e44ac0d7aa53bb9d3", "has": "6001600160a01b0316816001600160a01b0316118015610b3657506001600160a01b03811660009081526002602052604090205460ff165b"}
    found: present in 4,008 bytes
- [ok] thr: three owner signatures are needed
    {"call": "0x3307c77fcef08bbac57e324e44ac0d7aa53bb9d3", "fn": "threshold()(uint256)", "is": 3}
    found: 3
- [ok] nonce: five signed executions have run
    {"call": "0x3307c77fcef08bbac57e324e44ac0d7aa53bb9d3", "fn": "nonce()(uint256)", "is": 5}
    found: 5
- [ok] cnt: the owner array holds seven owners
    {"storage": "0x3307c77fcef08bbac57e324e44ac0d7aa53bb9d3", "slot": 3, "is": "0x0000000000000000000000000000000000000000000000000000000000000007"}
    found: 0x0000000000000000000000000000000000000000000000000000000000000007
- [ok] no1271a: the code never asks a signer through ERC-1271
    {"selector": "0x3307c77fcef08bbac57e324e44ac0d7aa53bb9d3", "fn": "isValidSignature(bytes32,bytes)", "absent": true}
    found: 0x1626ba7e absent
- [ok] no1271b: nor through the legacy ERC-1271 selector
    {"selector": "0x3307c77fcef08bbac57e324e44ac0d7aa53bb9d3", "fn": "isValidSignature(bytes,bytes)", "absent": true}
    found: 0x20c13b0b absent
- [ok] bal: the wallet holds 0.0066 ETH
    {"call": "0xca11bde05977b3631167028862be2a173976ca11", "fn": "getEthBalance(address)(uint256)", "args": ["0x3307c77fcef08bbac57e324e44ac0d7aa53bb9d3"], "is": "6556695196653000"}
    found: 6556695196653000
- [ok] payout: a signed execute on this wallet succeeded
    {"tx": "0x0786b809966f74b8f9e0ce45b9c88dbbf22741bc6d7ccf759f6ae43a46edc7d6", "to": "0x3307c77fcef08bbac57e324e44ac0d7aa53bb9d3", "ok": true}
    found: block 10,912,613, to 0x3307c77fcef08bbac57e324e44ac0d7aa53bb9d3, succeeded
- [ok] o0: owner 1 of seven
    {"call": "0x3307c77fcef08bbac57e324e44ac0d7aa53bb9d3", "fn": "isOwner(address)(bool)", "args": ["0x04eee06b3ba32a8761bab9eac6c66feafadfdb33"], "is": true}
    found: True
- [ok] c0: owner 1 has no code
    {"code": "0x04eee06b3ba32a8761bab9eac6c66feafadfdb33", "is": "empty"}
    found: empty, 0 bytes
- [ok] o1: owner 2 of seven
    {"call": "0x3307c77fcef08bbac57e324e44ac0d7aa53bb9d3", "fn": "isOwner(address)(bool)", "args": ["0x1fa33f1dff64c18204aa069b08279c493f8decb7"], "is": true}
    found: True
- [ok] c1: owner 2 has no code
    {"code": "0x1fa33f1dff64c18204aa069b08279c493f8decb7", "is": "empty"}
    found: empty, 0 bytes
- [ok] o2: owner 3 of seven
    {"call": "0x3307c77fcef08bbac57e324e44ac0d7aa53bb9d3", "fn": "isOwner(address)(bool)", "args": ["0x39405231e8961ad671ad985ac7b6c654516c06c3"], "is": true}
    found: True
- [ok] c2: owner 3 has no code
    {"code": "0x39405231e8961ad671ad985ac7b6c654516c06c3", "is": "empty"}
    found: empty, 0 bytes
- [ok] o3: owner 4 of seven
    {"call": "0x3307c77fcef08bbac57e324e44ac0d7aa53bb9d3", "fn": "isOwner(address)(bool)", "args": ["0x739e28732768f0a0eadb92e20f684581c8c89b80"], "is": true}
    found: True
- [ok] c3: owner 4 has no code
    {"code": "0x739e28732768f0a0eadb92e20f684581c8c89b80", "is": "empty"}
    found: empty, 0 bytes
- [ok] o4: owner 5 of seven
    {"call": "0x3307c77fcef08bbac57e324e44ac0d7aa53bb9d3", "fn": "isOwner(address)(bool)", "args": ["0x95454b0ab530f7a3590f414f3f0429d48835af2f"], "is": true}
    found: True
- [ok] c4: owner 5 has no code
    {"code": "0x95454b0ab530f7a3590f414f3f0429d48835af2f", "is": "empty"}
    found: empty, 0 bytes
- [ok] o5: owner 6 of seven
    {"call": "0x3307c77fcef08bbac57e324e44ac0d7aa53bb9d3", "fn": "isOwner(address)(bool)", "args": ["0xafb58c125454ef980c110a2cd5979a71684db601"], "is": true}
    found: True
- [ok] c5: owner 6 has no code
    {"code": "0xafb58c125454ef980c110a2cd5979a71684db601", "is": "empty"}
    found: empty, 0 bytes
- [ok] o6: owner 7 of seven
    {"call": "0x3307c77fcef08bbac57e324e44ac0d7aa53bb9d3", "fn": "isOwner(address)(bool)", "args": ["0xdfbda4e1e357e332880407adf8cd463abfab69b2"], "is": true}
    found: True
- [ok] c6: owner 7 has no code
    {"code": "0xdfbda4e1e357e332880407adf8cd463abfab69b2", "is": "empty"}
    found: empty, 0 bytes

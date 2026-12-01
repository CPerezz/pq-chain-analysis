# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · candidate  (as of 2026-11-18)
Two-of-three fixed-owner wallet locks its ETH if two owners take real code

Contract: unnamed 0x6f26a9dae77e0a0bf1527ae4abafcb2c78287ac0
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $577, whose funds not established (this address)
Activity: 0 transactions in 90 days
Upgradeable: no
Code: decompiled (code/0x25f39d522c2fb7369c116c3e3ff1d72ac655973b3c8d5c9d04b08d21b0baa286.sol)

Why this severity: Breaks only if owners move to real code; two owners can first sign the funds out to another wallet.

What happens: This wallet pays out only when two of its three fixed owners sign with ECDSA; the caller never counts as an owner. An owner whose account takes real code can no longer sign; an EIP-7702 delegation still works. Once two owners take real code, the 0.32 ETH is locked.

What the team can do: Before a second owner moves its account to real code, have two owners sign a transfer of the funds to a wallet whose owners can change.

Evidence:
- [The wallet's code](https://etherscan.io/address/0x6f26a9dae77e0a0bf1527ae4abafcb2c78287ac0#code) recovers each signature with ecrecover and requires owners in increasing order, two in all.
- [A signed payout](https://etherscan.io/tx/0x331ef0c1d674ea3c662d3dcb60d1a529cf1fa37bb53d8930558d3aa47b38c771) succeeded; the three owners hold no code at the block.

# Sentences of What happens

- what-1: This wallet pays out only when two of its three fixed owners sign with ECDSA; the caller never counts as an owner.  (checks: thr, loop, order, ecrec, executor, dispatch, s0, s1, s2, s3, nown, f0, f1, f2)
- what-2: An owner whose account takes real code can no longer sign; an EIP-7702 delegation still works. Once two owners take real code, the 0.32 ETH is locked.  (checks: ecrec, order, no1271a, no1271b, thr, bal)

# Other parts and their checks

- evidence-1: checks ecrec, order, loop, thr
- evidence-2: checks payout, c0, c1, c2
- justification: checks thr, order, loop, payout, c0, c1, c2
- action: checks s0, s1, s2, s3, nown, f0, f1, f2, thr, c0, c1, c2, dispatch
- pattern PQ-17, severity INFORMATIONAL, impact funds-locked, evidence level bytecode

# The author's checks, as run

- [ok] dispatch: the dispatcher lists seven functions; none sets owners or threshold
    {"bytecode": "0x6f26a9dae77e0a0bf1527ae4abafcb2c78287ac0", "has": "6080604052600436106100705760003560e01c8063aa5df9e21161004e578063aa5df9e2146103c6578063c3142f4a1461040c578063c683a2db14610436578063ca7541ee1461046257610070565b80630d8e6e2c146100a8578063163947e51461013257806342cde4e81461039f"}
    found: present in 2,455 bytes
- [ok] executor: execute compares msg.sender only with the executor argument (or accepts a zero executor)
    {"bytecode": "0x6f26a9dae77e0a0bf1527ae4abafcb2c78287ac0", "has": "5b6001600160a01b03821633148061054a57506001600160a01b038216155b61058a57"}
    found: present in 2,455 bytes
- [ok] loop: the signature loop runs threshold (slot 1) times
    {"bytecode": "0x6f26a9dae77e0a0bf1527ae4abafcb2c78287ac0", "has": "5b60015481101561086657"}
    found: present in 2,455 bytes
- [ok] ecrec: each signature is recovered by a call to the precompile forwarding all remaining gas
    {"bytecode": "0x6f26a9dae77e0a0bf1527ae4abafcb2c78287ac0", "has": "602081039080840390855afa1580156107dc573d6000803e3d6000fd"}
    found: present in 2,455 bytes
- [ok] order: each recovered address must exceed the previous one and be flagged in the isOwner mapping (slot 2), else bad_sig
    {"bytecode": "0x6f26a9dae77e0a0bf1527ae4abafcb2c78287ac0", "has": "826001600160a01b0316816001600160a01b031611801561082157506001600160a01b03811660009081526002602052604090205460ff165b61085c57"}
    found: present in 2,455 bytes
- [ok] no1271a: the code never asks an owner through ERC-1271
    {"selector": "0x6f26a9dae77e0a0bf1527ae4abafcb2c78287ac0", "fn": "isValidSignature(bytes32,bytes)", "absent": true}
    found: 0x1626ba7e absent
- [ok] no1271b: nor through the legacy ERC-1271 selector
    {"selector": "0x6f26a9dae77e0a0bf1527ae4abafcb2c78287ac0", "fn": "isValidSignature(bytes,bytes)", "absent": true}
    found: 0x20c13b0b absent
- [ok] thr: two owner signatures are needed
    {"call": "0x6f26a9dae77e0a0bf1527ae4abafcb2c78287ac0", "fn": "threshold()(uint256)", "is": 2}
    found: 2
- [ok] nown: the owners array holds three entries
    {"storage": "0x6f26a9dae77e0a0bf1527ae4abafcb2c78287ac0", "slot": "0x0000000000000000000000000000000000000000000000000000000000000003", "is": "0x0000000000000000000000000000000000000000000000000000000000000003"}
    found: 0x0000000000000000000000000000000000000000000000000000000000000003
- [ok] s3: there is no fourth owner
    {"call": "0x6f26a9dae77e0a0bf1527ae4abafcb2c78287ac0", "fn": "ownersArr(uint256)(address)", "args": [3], "reverts": true}
    found: reverted (eth_call: {'code': -32003, 'message': 'EVM error: InvalidFEOpcode'})
- [ok] bal: the wallet holds 0.32 ETH
    {"call": "0xca11bde05977b3631167028862be2a173976ca11", "fn": "getEthBalance(address)(uint256)", "args": ["0x6f26a9dae77e0a0bf1527ae4abafcb2c78287ac0"], "is": "320000000000000000"}
    found: 320000000000000000
- [ok] payout: a signed execute on this wallet succeeded
    {"tx": "0x331ef0c1d674ea3c662d3dcb60d1a529cf1fa37bb53d8930558d3aa47b38c771", "to": "0x6f26a9dae77e0a0bf1527ae4abafcb2c78287ac0", "ok": true}
    found: block 11,020,146, to 0x6f26a9dae77e0a0bf1527ae4abafcb2c78287ac0, succeeded
- [ok] s0: owner 0 at the block
    {"call": "0x6f26a9dae77e0a0bf1527ae4abafcb2c78287ac0", "fn": "ownersArr(uint256)(address)", "args": [0], "is": "0x1ab13e18c2f1e9eb2e2005afd569d14f53f8a306"}
    found: 0x1ab13e18c2f1e9eb2e2005afd569d14f53f8a306
- [ok] f0: owner 0 is flagged in the isOwner mapping
    {"storage": "0x6f26a9dae77e0a0bf1527ae4abafcb2c78287ac0", "slot": "0x5cd69b12abbf352130a67a1430c8559cd242334b974bd82b5815cd81f97af2c5", "is": "0x0000000000000000000000000000000000000000000000000000000000000001"}
    found: 0x0000000000000000000000000000000000000000000000000000000000000001
- [ok] c0: owner 0 has no code
    {"code": "0x1ab13e18c2f1e9eb2e2005afd569d14f53f8a306", "is": "empty"}
    found: empty, 0 bytes
- [ok] s1: owner 1 at the block
    {"call": "0x6f26a9dae77e0a0bf1527ae4abafcb2c78287ac0", "fn": "ownersArr(uint256)(address)", "args": [1], "is": "0xea922439112147b1e9661361ac96725fad822f0a"}
    found: 0xea922439112147b1e9661361ac96725fad822f0a
- [ok] f1: owner 1 is flagged in the isOwner mapping
    {"storage": "0x6f26a9dae77e0a0bf1527ae4abafcb2c78287ac0", "slot": "0x8ecbd66bdca86ee8cba4c15a774951c8143152ce1a049f8dae3ec0b142ab94b8", "is": "0x0000000000000000000000000000000000000000000000000000000000000001"}
    found: 0x0000000000000000000000000000000000000000000000000000000000000001
- [ok] c1: owner 1 has no code
    {"code": "0xea922439112147b1e9661361ac96725fad822f0a", "is": "empty"}
    found: empty, 0 bytes
- [ok] s2: owner 2 at the block
    {"call": "0x6f26a9dae77e0a0bf1527ae4abafcb2c78287ac0", "fn": "ownersArr(uint256)(address)", "args": [2], "is": "0xf7e657d8f7f1ed9177cef8dae1bba5d82a8145f7"}
    found: 0xf7e657d8f7f1ed9177cef8dae1bba5d82a8145f7
- [ok] f2: owner 2 is flagged in the isOwner mapping
    {"storage": "0x6f26a9dae77e0a0bf1527ae4abafcb2c78287ac0", "slot": "0x36e78dc992f1544360dd8301e65eb24d6e8ad4cff79afc069cd547bcc92d390e", "is": "0x0000000000000000000000000000000000000000000000000000000000000001"}
    found: 0x0000000000000000000000000000000000000000000000000000000000000001
- [ok] c2: owner 2 has no code
    {"code": "0xf7e657d8f7f1ed9177cef8dae1bba5d82a8145f7", "is": "empty"}
    found: empty, 0 bytes

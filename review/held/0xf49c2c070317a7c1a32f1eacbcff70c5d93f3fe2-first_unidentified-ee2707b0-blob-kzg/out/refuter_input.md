# The card, as a reader sees it

[LOW] Forgeable by a quantum computer · candidate  (as of 2026-11-18)
Forged KZG blob openings add nothing: this validium's operator can skip blobs

Contract: unnamed 0xf49c2c070317a7c1a32f1eacbcff70c5d93f3fe2
Found by: top-callers-classification · Relies on blob data commitments (KZG) whose setup a quantum computer could break.
Holds in ETH and priced tokens: $1, the operator's own
Activity: 0 transactions in 90 days
Upgradeable: no
Code: decompiled (code/0x523eda304c4352d23ed2d2c49fb5be60c36149aa5ce801e92c60917949931c10.sol)

Why this severity: Only the operator posts batches, and it can already post one without blobs, so a forged opening adds nothing.

What happens: This validium, whose one batch was posted on 5 March 2026, holds 1 USDT deposited for its operator, its only registered user. Only the operator posts batches, and blob openings are checked only when a batch carries them, so a quantum-forged opening gains it nothing it lacks today.

What the team can do: Post batches without blob openings once the KZG setup can be forged; postBatch already accepts them.

Evidence:
- [postBatch](https://etherscan.io/address/0xf49c2c070317a7c1a32f1eacbcff70c5d93f3fe2#code) calls the point-evaluation precompile per blob and requires the BLS modulus back; it reverts for any caller but the operator.
- [postBatch](https://etherscan.io/address/0xf49c2c070317a7c1a32f1eacbcff70c5d93f3fe2#code) runs that opening check only when the batch's openings field is not empty.
- [addrOf](https://etherscan.io/address/0xf49c2c070317a7c1a32f1eacbcff70c5d93f3fe2#code) maps the only registered user to the operator, and the contract holds 1 USDT.

# Sentences of What happens

- what-1: This validium, whose one batch was posted on 5 March 2026, holds 1 USDT deposited for its operator, its only registered user.  (checks: posted, last, frozen, nuser, user1, user2, usdt)
- what-2: Only the operator posts batches, and blob openings are checked only when a batch carries them, so a quantum-forged opening gains it nothing it lacks today.  (checks: gate, gate-op, branch, kzg, mod, blob)

# Other parts and their checks

- evidence-1: checks sel-post, kzg, mod, blob, gate, operator
- evidence-2: checks branch, sel-post
- evidence-3: checks nuser, user1, user2, usdt
- justification: checks gate, gate-op, branch, kzg
- action: checks branch, gate-op, operator, op-nonce
- whose (operator): checks nuser, user1, user2, usdt
- pattern PQ-8, severity LOW, impact funds-locked, evidence level bytecode

# The author's checks, as run

- [ok] code: the address holds contract code
    {"code": "0xf49c2c070317a7c1a32f1eacbcff70c5d93f3fe2", "is": "contract", "bytes": 19511}
    found: contract, 19,511 bytes
- [ok] sel-post: postBatch is in the code
    {"selector": "0xf49c2c070317a7c1a32f1eacbcff70c5d93f3fe2", "fn": "postBatch((uint64,uint32,uint64,uint64,uint32,bytes32,bytes32,uint256,bytes),(uint64,uint64,uint32,uint64,uint64,uint32,bytes32,bytes32,uint256,bytes32))"}
    found: 0x75630730 present
- [ok] kzg: the code staticcalls the point-evaluation precompile (0x0a)
    {"bytecode": "0xf49c2c070317a7c1a32f1eacbcff70c5d93f3fe2", "has": "5f80600a6001600160a01b0316"}
    found: present in 19,511 bytes
- [ok] mod: the code compares the precompile's answer with the BLS12-381 modulus
    {"bytecode": "0xf49c2c070317a7c1a32f1eacbcff70c5d93f3fe2", "has": "7f73eda753299d7d483339d80809a1d80553bda402fffe5bfeffffffff00000001"}
    found: present in 19,511 bytes
- [ok] blob: the opening loop reads each blob's versioned hash and reverts when it is missing
    {"bytecode": "0xf49c2c070317a7c1a32f1eacbcff70c5d93f3fe2", "has": "804980613b9a57"}
    found: present in 19,511 bytes
- [ok] branch: postBatch jumps to the opening check only when the openings field is not empty, and skips it otherwise
    {"bytecode": "0xf49c2c070317a7c1a32f1eacbcff70c5d93f3fe2", "has": "5f8061220f610100860186614914565b905011156122305761222d612228610100860186614914565b613ab456"}
    found: present in 19,511 bytes
- [ok] gate: postBatch reverts Unauthorized for a caller that is not the operator
    {"call": "0xf49c2c070317a7c1a32f1eacbcff70c5d93f3fe2", "data": "0x75630730000000000000000000000000000000000000000000000000000000000000016000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000000", "from": "0x000000000000000000000000000000000000dead", "reverts_with": "0x82b42900"}
    found: reverted (eth_call: {'code': 3, 'message': 'execution reverted', 'data': '0x82b42900'})
- [ok] gate-op: from the operator the same call passes that gate and fails a later check
    {"call": "0xf49c2c070317a7c1a32f1eacbcff70c5d93f3fe2", "data": "0x75630730000000000000000000000000000000000000000000000000000000000000016000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000000", "from": "0xd5c648ba92b758220333f8cb5438f408efa86638", "reverts_with": "0x1ba86117"}
    found: reverted (eth_call: {'code': 3, 'message': 'execution reverted', 'data': '0x1ba86117'})
- [ok] operator: the operator is 0xd5c648ba
    {"call": "0xf49c2c070317a7c1a32f1eacbcff70c5d93f3fe2", "fn": "operator()(address)", "is": "0xd5c648ba92b758220333f8cb5438f408efa86638"}
    found: 0xd5c648ba92b758220333f8cb5438f408efa86638
- [ok] op-nonce: the operator account has sent 267 transactions
    {"nonce": "0xd5c648ba92b758220333f8cb5438f408efa86638", "is": 267}
    found: 267
- [ok] op-code: the operator account holds an EIP-7702 delegation, not real code
    {"code": "0xd5c648ba92b758220333f8cb5438f408efa86638", "is": "delegation", "target": "0x868f2d39449bdc83c9aa92620b182a8affc049f1"}
    found: delegation, 23 bytes, delegated to 0x868f2d39449bdc83c9aa92620b182a8affc049f1
- [ok] sv-gate: swapVerifier reverts for a caller that is not the operator
    {"call": "0xf49c2c070317a7c1a32f1eacbcff70c5d93f3fe2", "fn": "swapVerifier(address)", "args": ["0x000000000000000000000000000000000000dead"], "from": "0x000000000000000000000000000000000000dead", "reverts_with": "0x82b42900"}
    found: reverted (eth_call: {'code': 3, 'message': 'execution reverted', 'data': '0x82b42900'})
- [ok] sv-op: the operator can call swapVerifier
    {"call": "0xf49c2c070317a7c1a32f1eacbcff70c5d93f3fe2", "data": "0x9eac9d22000000000000000000000000000000000000000000000000000000000000dead", "from": "0xd5c648ba92b758220333f8cb5438f408efa86638", "is": "0x"}
    found: 0x
- [ok] usdt: the contract holds 1 USDT
    {"call": "0xdac17f958d2ee523a2206206994597c13d831ec7", "fn": "balanceOf(address)(uint256)", "args": ["0xf49c2c070317a7c1a32f1eacbcff70c5d93f3fe2"], "is": 1000000}
    found: 1000000
- [ok] nuser: user ids below 3 have been handed out
    {"call": "0xf49c2c070317a7c1a32f1eacbcff70c5d93f3fe2", "fn": "nextUserId()(uint32)", "is": 3}
    found: 3
- [ok] user1: user 1 is no address
    {"call": "0xf49c2c070317a7c1a32f1eacbcff70c5d93f3fe2", "fn": "addrOf(uint32)(address)", "args": [1], "is": "0x0000000000000000000000000000000000000000"}
    found: 0x0000000000000000000000000000000000000000
- [ok] user2: user 2 is the operator
    {"call": "0xf49c2c070317a7c1a32f1eacbcff70c5d93f3fe2", "fn": "addrOf(uint32)(address)", "args": [2], "is": "0xd5c648ba92b758220333f8cb5438f408efa86638"}
    found: 0xd5c648ba92b758220333f8cb5438f408efa86638
- [ok] posted: one batch has been posted
    {"call": "0xf49c2c070317a7c1a32f1eacbcff70c5d93f3fe2", "fn": "nPosted()(uint64)", "is": 1}
    found: 1
- [ok] proven: no batch has been proven
    {"call": "0xf49c2c070317a7c1a32f1eacbcff70c5d93f3fe2", "fn": "nProven()(uint64)", "is": 0}
    found: 0
- [ok] last: the last batch was posted on 5 March 2026
    {"call": "0xf49c2c070317a7c1a32f1eacbcff70c5d93f3fe2", "fn": "lastPostTime()(uint256)", "is": 1772700239}
    found: 1772700239
- [ok] frozen: the contract is not frozen
    {"call": "0xf49c2c070317a7c1a32f1eacbcff70c5d93f3fe2", "fn": "frozen()(bool)", "is": false}
    found: False

# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · candidate  (as of 2026-11-18)
ETH claim signer key loses signed claims if it takes real code

Contract: unnamed 0x2e42b3af52f6ffaff822e48411a7d7b7dbac38d3
Found by: eip-8151-impact · A signed shortcut (a permit, a signed order, a relayed call) stops working for an account with real code; the direct call still works.
Holds in ETH and priced tokens: $13,878, the operator's own
Activity: 0 transactions in 90 days
Upgradeable: no
Code: decompiled (code/0x758beddaa1ae2b764f11bcc9593ba1a86e6f1f56650f8c3c48dfe554de220322.sol)

Why this severity: Breaks only if key 0xd59ceaa6 takes real code; as owner it still credits claims directly.

What happens: This contract holds 7.69 ETH; users claim a share with a signature from 0xd59ceaa6, a signer fixed at deployment with no setter. If 0xd59ceaa6 takes real code its signatures stop counting (an EIP-7702 delegation keeps working); as owner it can still credit claims and withdraw directly.

What the team can do: Holder of 0xd59ceaa6: once on real code, credit claims with owner batch call 0x71ebd8f9.

Evidence:
- [Bytecode](https://etherscan.io/address/0x2e42b3af52f6ffaff822e48411a7d7b7dbac38d3#code): the signed claim 0x4c7a8554 rejects a bad signature with "checkSign: invalid signature".
- [Bytecode](https://etherscan.io/address/0x2e42b3af52f6ffaff822e48411a7d7b7dbac38d3#code): owner-only 0x71ebd8f9 takes address and amount lists and runs for the owner 0xd59ceaa6.

# Sentences of What happens

- what-1: This contract holds 7.69 ETH; users claim a share with a signature from 0xd59ceaa6, a signer fixed at deployment with no setter.  (checks: bal, signer, badsig, nosetter)
- what-2: If 0xd59ceaa6 takes real code its signatures stop counting (an EIP-7702 delegation keeps working); as owner it can still credit claims and withdraw directly.  (checks: owner, ownerbatch, batchopen, setdao, daoonly)

# Other parts and their checks

- evidence-1: checks badsig
- evidence-2: checks ownerbatch, batchopen, owner
- justification: checks signer, owner, ownerbatch, batchopen, nosetter
- action: checks owner, ownerbatch, batchopen
- whose (operator): checks owner, daoonly, setdao, bal
- pattern PQ-19, severity INFORMATIONAL, impact liveness, evidence level bytecode

# The author's checks, as run

- [ok] bal: the contract holds 7.69 ETH
    {"call": "0xca11bde05977b3631167028862be2a173976ca11", "fn": "getEthBalance(address)(uint256)", "args": ["0x2e42b3af52f6ffaff822e48411a7d7b7dbac38d3"], "is": "7690295577700000000"}
    found: 7690295577700000000
- [ok] signer: the signer is 0xd59ceaa6
    {"storage": "0x2e42b3af52f6ffaff822e48411a7d7b7dbac38d3", "slot": "0x5", "is": "0x000000000000000000000000d59ceaa667cea4cd742dd634892283d09eac99be"}
    found: 0x000000000000000000000000d59ceaa667cea4cd742dd634892283d09eac99be
- [ok] owner: the owner is the same key 0xd59ceaa6
    {"storage": "0x2e42b3af52f6ffaff822e48411a7d7b7dbac38d3", "slot": "0x0", "is": "0x000000000000000000000000d59ceaa667cea4cd742dd634892283d09eac99be"}
    found: 0x000000000000000000000000d59ceaa667cea4cd742dd634892283d09eac99be
- [ok] ownernonce: the owner key is a live EOA
    {"nonce": "0xd59ceaa667cea4cd742dd634892283d09eac99be", "min": 80}
    found: 80
- [ok] nosetter: slot 5 is read; no function writes it (runtime SSTOREs target slots 0, 1, 4 and mappings)
    {"bytecode": "0x2e42b3af52f6ffaff822e48411a7d7b7dbac38d3", "has": "6005"}
    found: present in 5,462 bytes
- [ok] badsig: a claim whose signature does not recover the signer is refused
    {"call": "0x2e42b3af52f6ffaff822e48411a7d7b7dbac38d3", "data": "0x4c7a85540000000000000000000000002222222222222222222222222222222222222222000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000041e5ddc160e4c8f92de507c7db9b982d4f9b7197bfa421864aeadc586bc96b09ae0ba0c5b131650ae4994cff1839341d00f3735ef5abc62ac8fe2cf50f65208e2a1b00000000000000000000000000000000000000000000000000000000000000", "from": "0x3333333333333333333333333333333333333333", "reverts_with": "checkSign: invalid signature"}
    found: reverted (eth_call: {'code': 3, 'message': 'execution reverted: checkSign: invalid signature', 'data': '0x08c379a000000000000000000000000000000000000000000000000000000000)
- [ok] ownerbatch: 0x71ebd8f9 is owner-only
    {"call": "0x2e42b3af52f6ffaff822e48411a7d7b7dbac38d3", "data": "0x71ebd8f9000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000800000000000000000000000000000000000000000000000000000000000000001000000000000000000000000111111111111111111111111111111111111111100000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001", "from": "0x3333333333333333333333333333333333333333", "reverts_with": "Ownable: caller is not the owner"}
    found: reverted (eth_call: {'code': 3, 'message': 'execution reverted: Ownable: caller is not the owner', 'data': '0x08c379a00000000000000000000000000000000000000000000000000000)
- [ok] batchopen: the owner's direct call of 0x71ebd8f9 with an address and amount list succeeds, with no signature
    {"call": "0x2e42b3af52f6ffaff822e48411a7d7b7dbac38d3", "data": "0x71ebd8f9000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000800000000000000000000000000000000000000000000000000000000000000001000000000000000000000000111111111111111111111111111111111111111100000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001", "from": "0xd59ceaa667cea4cd742dd634892283d09eac99be", "is": "0x"}
    found: 0x
- [ok] daoonly: withdraw is for the dao address alone
    {"call": "0x2e42b3af52f6ffaff822e48411a7d7b7dbac38d3", "data": "0x2e1a7d4d0000000000000000000000000000000000000000000000000000000000000001", "from": "0x3333333333333333333333333333333333333333", "reverts_with": "caller is not the daoAdr"}
    found: reverted (eth_call: {'code': 3, 'message': 'execution reverted: caller is not the daoAdr', 'data': '0x08c379a0000000000000000000000000000000000000000000000000000000000000)
- [ok] setdao: the owner sets the dao address directly
    {"call": "0x2e42b3af52f6ffaff822e48411a7d7b7dbac38d3", "fn": "setDaoAdr(address)()", "args": ["0x2222222222222222222222222222222222222222"], "from": "0xd59ceaa667cea4cd742dd634892283d09eac99be", "is": "0x"}
    found: 

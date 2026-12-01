# The card, as a reader sees it

[MEDIUM] Forgeable by a quantum computer · candidate  (as of 2026-11-18)
Wallet with seven fixed ECDSA owners: forging three of their keys moves its ETH

Contract: unnamed 0x40f9f920ece7cce223625c088a6c1281ef396cf2
Found by: eip-8151-impact · A wallet controlled by owner keys in today's scheme; a quantum computer could forge an owner's key.
Holds in ETH and priced tokens: $36,462,814, whose funds not established (this address)
Activity: 10 transactions in 90 days
Upgradeable: no
Code: bytecode (https://etherscan.io/address/0x40f9f920ece7cce223625c088a6c1281ef396cf2#code)

Why this severity: Forging three of seven fixed owner keys moves the funds; only the owners moving the funds to a new wallet fixes it.

What happens: This wallet makes any payment or call once three of its seven owners sign with ECDSA; it holds 20,205.93 ETH. No function changes the owners or the code, so forging three owner keys takes everything. An owner that upgrades its own account stays forgeable: the wallet never asks it.

What the team can do: Have three owners move the funds to a wallet whose owners can be replaced by post-quantum signers, then stop using this one.

Evidence:
- [Its code](https://etherscan.io/address/0x40f9f920ece7cce223625c088a6c1281ef396cf2#code) recovers each signature with ECDSA, accepts only stored owners, needs three of seven and never asks an owner's account.
- Of its eleven [functions](https://etherscan.io/address/0x40f9f920ece7cce223625c088a6c1281ef396cf2#code), only execute writes state, and only the nonce: nothing adds, removes or replaces an owner, and nothing upgrades it.
- [A payout](https://etherscan.io/tx/0xa5bca887d190eb57bb30e3a945255b44ae1f0cd12b5f3ba795706e60f22403df) in November 2026 carried three owner signatures; none of the seven owners has real code.

# Sentences of What happens

- what-1: This wallet makes any payment or call once three of its seven owners sign with ECDSA; it holds 20,205.93 ETH.  (checks: lencheck, loop, recover, callseg, threshold, owners, balance)
- what-2: No function changes the owners or the code, so forging three owner keys takes everything.  (checks: dispatch, fallback, sstore, executor)
- what-3: An owner that upgrades its own account stays forgeable: the wallet never asks it.  (checks: recover, no1271a, no1271b)

# Other parts and their checks

- evidence-1: checks recover, loop, lencheck, threshold, owners, no1271a, no1271b
- evidence-2: checks dispatch, sstore, selgetowners, selisowner, selthreshold
- evidence-3: checks exectx, lencheck, threshold, o1, o2, o3, o4, o5, o6, o7
- justification: checks threshold, owners, recover, sstore, dispatch
- action: checks threshold, callseg, exectx, sstore
- pattern PQ-12, severity MEDIUM, impact funds-loss, evidence level bytecode

# The author's checks, as run

- [ok] dispatch: the dispatcher routes eleven selectors and sends anything else to the fallback
    {"bytecode": "0x40f9f920ece7cce223625c088a6c1281ef396cf2", "has": "60806040526004361061009f575f3560e01c80639e4e7318116100635780639e4e731814610227578063a0ab965314610251578063a0e67e2b14610279578063affed0e0146102a3578063ba9a91a5146102cd578063f698da25146102f7576100df565b806304622c2e146101435780631279991b1461016d5780632f54bf6e1461019757806333330fe0146101d357806342cde4e8146101fd576100df56"}
    found: present in 5,201 bytes
- [ok] fallback: a call without data only logs a deposit; any other unknown call reverts
    {"bytecode": "0x40f9f920ece7cce223625c088a6c1281ef396cf2", "has": "5b366100df577fe1fffcc4923d04b559f4d29a8bfc6cda04eb5b0d3c460751c2402c5c5cc9109c33346040516100d59291906109b2565b60405180910390a1005b335f357fffffffff0000000000000000000000000000000000000000000000000000000016346040517fc46a58f800000000000000000000000000000000000000000000000000000000815260040161013a93929190610a13565b60405180910390fd"}
    found: present in 5,201 bytes
- [ok] executor: the only caller comparison: executor must be the caller or zero, else revert; the passing jump goes on to the recovery
    {"bytecode": "0x40f9f920ece7cce223625c088a6c1281ef396cf2", "has": "5b3373ffffffffffffffffffffffffffffffffffffffff168273ffffffffffffffffffffffffffffffffffffffff1614806104c557505f73ffffffffffffffffffffffffffffffffffffffff168273ffffffffffffffffffffffffffffffffffffffff16145b82906105075760"}
    found: present in 5,201 bytes
- [ok] lencheck: execute compares the number of signatures with the threshold in slot 1
    {"bytecode": "0x40f9f920ece7cce223625c088a6c1281ef396cf2", "has": "5b600154875114"}
    found: present in 5,201 bytes
- [ok] loop: the loop runs threshold times and calls precompile 0x01 (ecrecover)
    {"bytecode": "0x40f9f920ece7cce223625c088a6c1281ef396cf2", "has": "5b60015481101561073c575f6001"}
    found: present in 5,201 bytes
- [ok] recover: each signature is recovered with ECDSA; the address must exceed the previous one and be marked in the owner mapping at slot 2, else revert
    {"bytecode": "0x40f9f920ece7cce223625c088a6c1281ef396cf2", "has": "5afa15801561063a573d5f5f3e3d5ffd5b5050506020604051035190508273ffffffffffffffffffffffffffffffffffffffff168173ffffffffffffffffffffffffffffffffffffffff16116106ab576040517f39d43e8800000000000000000000000000000000000000000000000000000000815260040160405180910390fd5b60025f8273ffffffffffffffffffffffffffffffffffffffff1673ffffffffffffffffffffffffffffffffffffffff1681526020019081526020015f205f9054906101000a900460ff1661072b57"}
    found: present in 5,201 bytes
- [ok] sstore: after the signatures execute writes nonce + 1 to slot 0, the only storage write in the code
    {"bytecode": "0x40f9f920ece7cce223625c088a6c1281ef396cf2", "has": "5b5060015f5461074b9190611293565b5f81905550"}
    found: present in 5,201 bytes
- [ok] callseg: execute then calls the signed destination with the signed value and data
    {"bytecode": "0x40f9f920ece7cce223625c088a6c1281ef396cf2", "has": "5b5f8873ffffffffffffffffffffffffffffffffffffffff16888690896040516107c29190611318565b5f60405180830381858888f1"}
    found: present in 5,201 bytes
- [ok] selgetowners: one of the eleven selectors lists the owners
    {"selector": "0x40f9f920ece7cce223625c088a6c1281ef396cf2", "fn": "getOwners()"}
    found: 0xa0e67e2b present
- [ok] selisowner: one of the eleven selectors is the owner lookup
    {"selector": "0x40f9f920ece7cce223625c088a6c1281ef396cf2", "fn": "isOwner(address)"}
    found: 0x2f54bf6e present
- [ok] selthreshold: one of the eleven selectors is the threshold getter
    {"selector": "0x40f9f920ece7cce223625c088a6c1281ef396cf2", "fn": "threshold()"}
    found: 0x42cde4e8 present
- [ok] no1271a: the code never asks an owner's account through ERC-1271
    {"selector": "0x40f9f920ece7cce223625c088a6c1281ef396cf2", "fn": "isValidSignature(bytes32,bytes)", "absent": true}
    found: 0x1626ba7e absent
- [ok] no1271b: nor through the legacy ERC-1271 selector
    {"selector": "0x40f9f920ece7cce223625c088a6c1281ef396cf2", "fn": "isValidSignature(bytes,bytes)", "absent": true}
    found: 0x20c13b0b absent
- [ok] threshold: three owner signatures are needed
    {"call": "0x40f9f920ece7cce223625c088a6c1281ef396cf2", "fn": "threshold()(uint256)", "is": 3}
    found: 3
- [ok] owners: the wallet stores seven owners
    {"call": "0x40f9f920ece7cce223625c088a6c1281ef396cf2", "fn": "getOwners()(address[])", "is": ["0x07f08a83e8be14a51e283e293aef7b30b3e9f679", "0x166b4d6eb73d06ddeaef61f0fe3f4b1ac6c76a78", "0x23c42048ac9a3e0bef1e75cfff6c3f341824353a", "0xbe4ce2ca694f87c125aad17779ca70c93d1d75be", "0xd9c19e0a49f2f7fabb0f5a36bb5ab34762dbcfac", "0xed2be45f5819f873a8e6536ae365e0776c6a0adb", "0xfad043f5dc616af8cc5235445c4fa596a39a0678"]}
    found: ('0x07f08a83e8be14a51e283e293aef7b30b3e9f679', '0x166b4d6eb73d06ddeaef61f0fe3f4b1ac6c76a78', '0x23c42048ac9a3e0bef1e75cfff6c3f341824353a', '0xbe4ce2ca694f87c125aad17779ca70c93d1d75be', '0xd9c19e0a49f2
- [ok] nonce: sixteen signed executes have run
    {"call": "0x40f9f920ece7cce223625c088a6c1281ef396cf2", "fn": "nonce()(uint256)", "is": 16}
    found: 16
- [ok] balance: the wallet holds 20,205.93 ETH
    {"call": "0xca11bde05977b3631167028862be2a173976ca11", "fn": "getEthBalance(address)(uint256)", "args": ["0x40f9f920ece7cce223625c088a6c1281ef396cf2"], "is": "20205930730000000483328"}
    found: 20205930730000000483328
- [ok] exectx: a signed execute on this wallet succeeded in November 2026
    {"tx": "0xa5bca887d190eb57bb30e3a945255b44ae1f0cd12b5f3ba795706e60f22403df", "to": "0x40f9f920ece7cce223625c088a6c1281ef396cf2", "ok": true}
    found: block 26,385,921, to 0x40f9f920ece7cce223625c088a6c1281ef396cf2, succeeded
- [ok] o1: owner 1 has no code
    {"code": "0x07f08a83e8be14a51e283e293aef7b30b3e9f679", "is": "empty"}
    found: empty, 0 bytes
- [ok] n1: owner 1 has sent no transaction
    {"nonce": "0x07f08a83e8be14a51e283e293aef7b30b3e9f679", "is": 0}
    found: 0
- [ok] o2: owner 2 has no code
    {"code": "0x166b4d6eb73d06ddeaef61f0fe3f4b1ac6c76a78", "is": "empty"}
    found: empty, 0 bytes
- [ok] n2: owner 2 has sent no transaction
    {"nonce": "0x166b4d6eb73d06ddeaef61f0fe3f4b1ac6c76a78", "is": 0}
    found: 0
- [ok] o3: owner 3 has no code
    {"code": "0x23c42048ac9a3e0bef1e75cfff6c3f341824353a", "is": "empty"}
    found: empty, 0 bytes
- [ok] n3: owner 3 has sent no transaction
    {"nonce": "0x23c42048ac9a3e0bef1e75cfff6c3f341824353a", "is": 0}
    found: 0
- [ok] o4: owner 4 has no code
    {"code": "0xbe4ce2ca694f87c125aad17779ca70c93d1d75be", "is": "empty"}
    found: empty, 0 bytes
- [ok] n4: owner 4 has sent no transaction
    {"nonce": "0xbe4ce2ca694f87c125aad17779ca70c93d1d75be", "is": 0}
    found: 0
- [ok] o5: owner 5 has no code
    {"code": "0xd9c19e0a49f2f7fabb0f5a36bb5ab34762dbcfac", "is": "empty"}
    found: empty, 0 bytes
- [ok] n5: owner 5 has sent no transaction
    {"nonce": "0xd9c19e0a49f2f7fabb0f5a36bb5ab34762dbcfac", "is": 0}
    found: 0
- [ok] o6: owner 6 has no code
    {"code": "0xed2be45f5819f873a8e6536ae365e0776c6a0adb", "is": "empty"}
    found: empty, 0 bytes
- [ok] n6: owner 6 has sent no transaction
    {"nonce": "0xed2be45f5819f873a8e6536ae365e0776c6a0adb", "is": 0}
    found: 0
- [ok] o7: owner 7 has no code
    {"code": "0xfad043f5dc616af8cc5235445c4fa596a39a0678", "is": "empty"}
    found: empty, 0 bytes
- [ok] n7: owner 7 has sent no transaction
    {"nonce": "0xfad043f5dc616af8cc5235445c4fa596a39a0678", "is": 0}
    found: 0

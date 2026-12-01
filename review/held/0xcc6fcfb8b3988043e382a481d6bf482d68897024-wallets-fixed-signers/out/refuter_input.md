# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · candidate  (as of 2026-11-18)
Wallet with five fixed owners locks its funds if three move to real code

Contract: unnamed 0xcc6fcfb8b3988043e382a481d6bf482d68897024
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $1,827, whose funds not established (this address)
Activity: 1 transactions in 90 days
Upgradeable: no
Code: decompiled (code/0xae0d00dce9cf9c183d2482d07ddf5d2753fcdc2b2369faf73bc48912e9ab81dc.sol)

Why this severity: Breaks only if owners move to real code; three owners can first sign the funds out to another wallet.

What happens: This wallet pays out only when three of its five fixed owners sign with ECDSA; the caller never counts as an owner. An owner whose account takes real code can no longer sign; a delegation still works. Once three owners take real code, the 1.01 ETH is locked.

What the team can do: Before a third owner moves its account to real code, have three owners sign a transfer of the funds to a wallet whose owners can change.

Evidence:
- [The wallet's code](https://etherscan.io/address/0xcc6fcfb8b3988043e382a481d6bf482d68897024#code) recovers each signature with ecrecover and requires owners in increasing order, three in all.
- [The wallet](https://etherscan.io/address/0xcc6fcfb8b3988043e382a481d6bf482d68897024) has run 8,874 signed payouts; its five owners hold no code and have never sent a transaction.

# Sentences of What happens

- what-1: This wallet pays out only when three of its five fixed owners sign with ECDSA; the caller never counts as an owner.  (checks: thr, s4, s5, order, ecrec, executor, dispatch)
- what-2: An owner whose account takes real code can no longer sign; a delegation still works. Once three owners take real code, the 1.01 ETH is locked.  (checks: ecrec, order, no1271a, no1271b, thr, bal)

# Other parts and their checks

- evidence-1: checks ecrec, order, thr
- evidence-2: checks nonce, c0, c1, c2, c3, c4, n0, n1, n2, n3, n4
- justification: checks thr, order, c0, c1, c2, c3, c4
- action: checks thr, s0, s1, s2, s3, s4, c0, c1, c2, c3, c4
- pattern PQ-17, severity INFORMATIONAL, impact funds-locked, evidence level bytecode

# The author's checks, as run

- [ok] dispatch: the dispatcher lists exactly four functions (threshold, execute, ownersArr, nonce); none sets owners
    {"bytecode": "0xcc6fcfb8b3988043e382a481d6bf482d68897024", "has": "6080604052600436106100615763ffffffff7c010000000000000000000000000000000000000000000000000000000060003504166342cde4e88114610063578063a0ab96531461008a578063aa5df9e2146101b6578063affed0e0146101ea575b005b"}
    found: present in 1,506 bytes
- [ok] execsel: execute is the only paying function
    {"selector": "0xcc6fcfb8b3988043e382a481d6bf482d68897024", "fn": "execute(uint8[],bytes32[],bytes32[],address,uint256,bytes,address,uint256)"}
    found: 0xa0ab9653 present
- [ok] executor: execute compares msg.sender only with the executor argument (or accepts a zero executor)
    {"bytecode": "0xcc6fcfb8b3988043e382a481d6bf482d68897024", "has": "600160a060020a03881633148061025a5750600160a060020a038816155b151561026557600080fd5b"}
    found: present in 1,506 bytes
- [ok] ecrec: each signature is recovered by a call forwarding all remaining gas
    {"bytecode": "0xcc6fcfb8b3988043e382a481d6bf482d68897024", "has": "9190865af11580156104f2573d"}
    found: present in 1,506 bytes
- [ok] order: each recovered address must exceed the previous one and be flagged in the isOwner mapping (slot 2)
    {"bytecode": "0xcc6fcfb8b3988043e382a481d6bf482d68897024", "has": "83600160a060020a031682600160a060020a03161180156105375750600160a060020a03821660009081526002602052604090205460ff165b151561054257600080fd5b"}
    found: present in 1,506 bytes
- [ok] thr: three owner signatures are needed
    {"call": "0xcc6fcfb8b3988043e382a481d6bf482d68897024", "fn": "threshold()(uint256)", "is": 3}
    found: 3
- [ok] nonce: 8,874 signed payouts have run
    {"call": "0xcc6fcfb8b3988043e382a481d6bf482d68897024", "fn": "nonce()(uint256)", "is": 8874}
    found: 8874
- [ok] bal: the wallet holds 1.01 ETH
    {"call": "0xca11bde05977b3631167028862be2a173976ca11", "fn": "getEthBalance(address)(uint256)", "args": ["0xcc6fcfb8b3988043e382a481d6bf482d68897024"], "is": "1012500922093991099"}
    found: 1012500922093991099
- [ok] no1271a: the code never asks a signer through ERC-1271
    {"selector": "0xcc6fcfb8b3988043e382a481d6bf482d68897024", "fn": "isValidSignature(bytes32,bytes)", "absent": true}
    found: 0x1626ba7e absent
- [ok] no1271b: nor through the legacy ERC-1271 selector
    {"selector": "0xcc6fcfb8b3988043e382a481d6bf482d68897024", "fn": "isValidSignature(bytes,bytes)", "absent": true}
    found: 0x20c13b0b absent
- [ok] s0: owner 0 at the block
    {"call": "0xcc6fcfb8b3988043e382a481d6bf482d68897024", "fn": "ownersArr(uint256)(address)", "args": [0], "is": "0x055e33181cfbba8a2c90cb04bd19f20a1859d806"}
    found: 0x055e33181cfbba8a2c90cb04bd19f20a1859d806
- [ok] s1: owner 1 at the block
    {"call": "0xcc6fcfb8b3988043e382a481d6bf482d68897024", "fn": "ownersArr(uint256)(address)", "args": [1], "is": "0x0ec2a3488b76b382f31b54b9da0d21d46bd458b0"}
    found: 0x0ec2a3488b76b382f31b54b9da0d21d46bd458b0
- [ok] s2: owner 2 at the block
    {"call": "0xcc6fcfb8b3988043e382a481d6bf482d68897024", "fn": "ownersArr(uint256)(address)", "args": [2], "is": "0xbaaef19477bc7ff55bd3a0d83d19af6769e8c624"}
    found: 0xbaaef19477bc7ff55bd3a0d83d19af6769e8c624
- [ok] s3: owner 3 at the block
    {"call": "0xcc6fcfb8b3988043e382a481d6bf482d68897024", "fn": "ownersArr(uint256)(address)", "args": [3], "is": "0xbb10758ad3e6ec23c48ba43297d08786a4553c0e"}
    found: 0xbb10758ad3e6ec23c48ba43297d08786a4553c0e
- [ok] s4: owner 4 at the block
    {"call": "0xcc6fcfb8b3988043e382a481d6bf482d68897024", "fn": "ownersArr(uint256)(address)", "args": [4], "is": "0xce8739792e032d106d25c73f56b696d5d706093d"}
    found: 0xce8739792e032d106d25c73f56b696d5d706093d
- [ok] s5: there is no sixth owner: the wallet has five
    {"call": "0xcc6fcfb8b3988043e382a481d6bf482d68897024", "fn": "ownersArr(uint256)(address)", "args": [5], "reverts": true}
    found: reverted (eth_call: {'code': -32003, 'message': 'EVM error: InvalidFEOpcode'})
- [ok] c0: owner 0 has no code
    {"code": "0x055e33181cfbba8a2c90cb04bd19f20a1859d806", "is": "empty"}
    found: empty, 0 bytes
- [ok] c1: owner 1 has no code
    {"code": "0x0ec2a3488b76b382f31b54b9da0d21d46bd458b0", "is": "empty"}
    found: empty, 0 bytes
- [ok] c2: owner 2 has no code
    {"code": "0xbaaef19477bc7ff55bd3a0d83d19af6769e8c624", "is": "empty"}
    found: empty, 0 bytes
- [ok] c3: owner 3 has no code
    {"code": "0xbb10758ad3e6ec23c48ba43297d08786a4553c0e", "is": "empty"}
    found: empty, 0 bytes
- [ok] c4: owner 4 has no code
    {"code": "0xce8739792e032d106d25c73f56b696d5d706093d", "is": "empty"}
    found: empty, 0 bytes
- [ok] n0: owner 0 has never sent a transaction
    {"nonce": "0x055e33181cfbba8a2c90cb04bd19f20a1859d806", "is": 0}
    found: 0
- [ok] n1: owner 1 has never sent a transaction
    {"nonce": "0x0ec2a3488b76b382f31b54b9da0d21d46bd458b0", "is": 0}
    found: 0
- [ok] n2: owner 2 has never sent a transaction
    {"nonce": "0xbaaef19477bc7ff55bd3a0d83d19af6769e8c624", "is": 0}
    found: 0
- [ok] n3: owner 3 has never sent a transaction
    {"nonce": "0xbb10758ad3e6ec23c48ba43297d08786a4553c0e", "is": 0}
    found: 0
- [ok] n4: owner 4 has never sent a transaction
    {"nonce": "0xce8739792e032d106d25c73f56b696d5d706093d", "is": 0}
    found: 0

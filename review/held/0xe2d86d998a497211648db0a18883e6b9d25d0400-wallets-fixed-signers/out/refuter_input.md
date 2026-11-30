# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · candidate  (as of 2026-11-18)
Wallet with five fixed owners locks 105.7 ETH if three move to real code

Contract: unnamed 0xe2d86d998a497211648db0a18883e6b9d25d0400
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $190,702, whose funds not established (this address)
Activity: 37 transactions in 90 days
Upgradeable: no
Code: decompiled (code/0x0bb2ccffbd3e6c485baafcd3a683c54409aade43fb040f074509c594a346eb72.sol)

Why this severity: Breaks only if owners move to real code; three owners can first sign the funds out to another wallet.

What happens: This wallet pays out only when three of its five fixed owners sign with ECDSA; the caller never counts as an owner. An owner whose account takes real code can no longer sign; a delegation still works. Once three owners take real code, the 105.7 ETH is locked.

What the team can do: Before a third owner moves its account to real code, have three owners sign a transfer of the funds to a wallet whose owners can change.

Evidence:
- [The wallet's code](https://etherscan.io/address/0xe2d86d998a497211648db0a18883e6b9d25d0400#code) recovers each signature with ecrecover and requires owners in increasing order, three in all.
- [A signed payout](https://etherscan.io/tx/0xfb264d019fe8c0497222a0713490f7b87539bfb8eabc6c09c4a9f228074e98d4) succeeded; the wallet has made eight, and its five owners hold no code.

# Sentences of What happens

- what-1: This wallet pays out only when three of its five fixed owners sign with ECDSA; the caller never counts as an owner.  (checks: thr, owners, order, ecrec, executor, dispatch)
- what-2: An owner whose account takes real code can no longer sign; a delegation still works. Once three owners take real code, the 105.7 ETH is locked.  (checks: ecrec, order, no1271a, no1271b, thr, bal)

# Other parts and their checks

- evidence-1: checks ecrec, order, thr
- evidence-2: checks payout, nonce, c0, c1, c2, c3, c4
- justification: checks thr, order, payout, c0, c1, c2, c3, c4
- action: checks thr, s0, s1, s2, s3, s4, c0, c1, c2, c3, c4
- pattern PQ-17, severity INFORMATIONAL, impact funds-locked, evidence level bytecode

# The author's checks, as run

- [ok] dispatch: the dispatcher lists exactly five functions (owners, threshold, execute, getOwners, nonce); none sets owners
    {"bytecode": "0xe2d86d998a497211648db0a18883e6b9d25d0400", "has": "60806040526004361061004e5760003560e01c8063025e7c271461005757806342cde4e814610094578063a0ab9653146100bf578063a0e67e2b146100e8578063affed0e01461011357610055565b3661005557005b00"}
    found: present in 3,459 bytes
- [ok] execsel: execute is the only paying function
    {"selector": "0xe2d86d998a497211648db0a18883e6b9d25d0400", "fn": "execute(uint8[],bytes32[],bytes32[],address,uint256,bytes,address,uint256)"}
    found: 0xa0ab9653 present
- [ok] executor: execute compares msg.sender only with the executor argument
    {"bytecode": "0xe2d86d998a497211648db0a18883e6b9d25d0400", "has": "5b3373ffffffffffffffffffffffffffffffffffffffff168273ffffffffffffffffffffffffffffffffffffffff16148061021357"}
    found: present in 3,459 bytes
- [ok] ecrec: each signature is recovered by a STATICCALL forwarding all remaining gas
    {"bytecode": "0xe2d86d998a497211648db0a18883e6b9d25d0400", "has": "6020604051602081039080840390855afa15801561035057"}
    found: present in 3,459 bytes
- [ok] order: each recovered address must exceed the previous one and be flagged in the isOwner mapping (slot 3)
    {"bytecode": "0xe2d86d998a497211648db0a18883e6b9d25d0400", "has": "8273ffffffffffffffffffffffffffffffffffffffff168173ffffffffffffffffffffffffffffffffffffffff161180156103e057506003600082"}
    found: present in 3,459 bytes
- [ok] thr: three owner signatures are needed
    {"call": "0xe2d86d998a497211648db0a18883e6b9d25d0400", "fn": "threshold()(uint256)", "is": 3}
    found: 3
- [ok] owners: the wallet has five owners
    {"call": "0xe2d86d998a497211648db0a18883e6b9d25d0400", "fn": "getOwners()(address[])", "is": ["0x0659d84ed87a79ac9f9233d8c00e846c24fc8e87", "0x47b36bd35440bda74304dd6bb6055f64b7e415cc", "0x9d082b0a170a56a7389b60a7ceb7dcd349578fae", "0xef93db8abce8f46ad373d5a2a0f77219d8aa00b8", "0xf2fedf7205dd6980e69bfad19de491b6e3e0e0a4"]}
    found: ('0x0659d84ed87a79ac9f9233d8c00e846c24fc8e87', '0x47b36bd35440bda74304dd6bb6055f64b7e415cc', '0x9d082b0a170a56a7389b60a7ceb7dcd349578fae', '0xef93db8abce8f46ad373d5a2a0f77219d8aa00b8', '0xf2fedf7205dd
- [ok] nonce: eight signed payouts have run
    {"call": "0xe2d86d998a497211648db0a18883e6b9d25d0400", "fn": "nonce()(uint256)", "is": 8}
    found: 8
- [ok] payout: a signed execute on this wallet succeeded
    {"tx": "0xfb264d019fe8c0497222a0713490f7b87539bfb8eabc6c09c4a9f228074e98d4", "to": "0xe2d86d998a497211648db0a18883e6b9d25d0400", "ok": true}
    found: block 20,124,717, to 0xe2d86d998a497211648db0a18883e6b9d25d0400, succeeded
- [ok] bal: the wallet holds 105.68 ETH
    {"call": "0xca11bde05977b3631167028862be2a173976ca11", "fn": "getEthBalance(address)(uint256)", "args": ["0xe2d86d998a497211648db0a18883e6b9d25d0400"], "is": "105678083160000000000"}
    found: 105678083160000000000
- [ok] no1271a: the code never asks a signer through ERC-1271
    {"selector": "0xe2d86d998a497211648db0a18883e6b9d25d0400", "fn": "isValidSignature(bytes32,bytes)", "absent": true}
    found: 0x1626ba7e absent
- [ok] no1271b: nor through the legacy ERC-1271 selector
    {"selector": "0xe2d86d998a497211648db0a18883e6b9d25d0400", "fn": "isValidSignature(bytes,bytes)", "absent": true}
    found: 0x20c13b0b absent
- [ok] s0: stored signer 0 at the block
    {"call": "0xe2d86d998a497211648db0a18883e6b9d25d0400", "fn": "owners(uint256)(address)", "args": [0], "is": "0x0659d84ed87a79ac9f9233d8c00e846c24fc8e87"}
    found: 0x0659d84ed87a79ac9f9233d8c00e846c24fc8e87
- [ok] c0: signer 0 has no code
    {"code": "0x0659d84ed87a79ac9f9233d8c00e846c24fc8e87", "is": "empty"}
    found: empty, 0 bytes
- [ok] n0: signer 0 has sent 0 transactions
    {"nonce": "0x0659d84ed87a79ac9f9233d8c00e846c24fc8e87", "is": 0}
    found: 0
- [ok] s1: stored signer 1 at the block
    {"call": "0xe2d86d998a497211648db0a18883e6b9d25d0400", "fn": "owners(uint256)(address)", "args": [1], "is": "0x47b36bd35440bda74304dd6bb6055f64b7e415cc"}
    found: 0x47b36bd35440bda74304dd6bb6055f64b7e415cc
- [ok] c1: signer 1 has no code
    {"code": "0x47b36bd35440bda74304dd6bb6055f64b7e415cc", "is": "empty"}
    found: empty, 0 bytes
- [ok] n1: signer 1 has sent 8 transactions
    {"nonce": "0x47b36bd35440bda74304dd6bb6055f64b7e415cc", "is": 8}
    found: 8
- [ok] s2: stored signer 2 at the block
    {"call": "0xe2d86d998a497211648db0a18883e6b9d25d0400", "fn": "owners(uint256)(address)", "args": [2], "is": "0x9d082b0a170a56a7389b60a7ceb7dcd349578fae"}
    found: 0x9d082b0a170a56a7389b60a7ceb7dcd349578fae
- [ok] c2: signer 2 has no code
    {"code": "0x9d082b0a170a56a7389b60a7ceb7dcd349578fae", "is": "empty"}
    found: empty, 0 bytes
- [ok] n2: signer 2 has sent 0 transactions
    {"nonce": "0x9d082b0a170a56a7389b60a7ceb7dcd349578fae", "is": 0}
    found: 0
- [ok] s3: stored signer 3 at the block
    {"call": "0xe2d86d998a497211648db0a18883e6b9d25d0400", "fn": "owners(uint256)(address)", "args": [3], "is": "0xef93db8abce8f46ad373d5a2a0f77219d8aa00b8"}
    found: 0xef93db8abce8f46ad373d5a2a0f77219d8aa00b8
- [ok] c3: signer 3 has no code
    {"code": "0xef93db8abce8f46ad373d5a2a0f77219d8aa00b8", "is": "empty"}
    found: empty, 0 bytes
- [ok] n3: signer 3 has sent 0 transactions
    {"nonce": "0xef93db8abce8f46ad373d5a2a0f77219d8aa00b8", "is": 0}
    found: 0
- [ok] s4: stored signer 4 at the block
    {"call": "0xe2d86d998a497211648db0a18883e6b9d25d0400", "fn": "owners(uint256)(address)", "args": [4], "is": "0xf2fedf7205dd6980e69bfad19de491b6e3e0e0a4"}
    found: 0xf2fedf7205dd6980e69bfad19de491b6e3e0e0a4
- [ok] c4: signer 4 has no code
    {"code": "0xf2fedf7205dd6980e69bfad19de491b6e3e0e0a4", "is": "empty"}
    found: empty, 0 bytes
- [ok] n4: signer 4 has sent 3 transactions
    {"nonce": "0xf2fedf7205dd6980e69bfad19de491b6e3e0e0a4", "is": 3}
    found: 3

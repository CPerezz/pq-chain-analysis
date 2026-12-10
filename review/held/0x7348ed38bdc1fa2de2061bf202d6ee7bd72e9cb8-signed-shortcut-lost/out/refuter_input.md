# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
Signed token transfers stop for holders whose accounts take real code

Contract: unnamed 0x7348ed38bdc1fa2de2061bf202d6ee7bd72e9cb8
Found by: eip-8151-impact · A signed shortcut (a permit, a signed order, a relayed call) stops working for an account with real code; the direct call still works.
Holds in ETH and priced tokens: $0, users' funds
Activity: 1,713 transactions in 90 days
Upgradeable: no
Code: bytecode (https://etherscan.io/address/0x7348ed38bdc1fa2de2061bf202d6ee7bd72e9cb8#code)

Why this severity: Only the signed transfer is lost; holders keep their tokens and an EIP-7702 delegation keeps working.

What happens: It moves a holder's approved tokens when the holder signs the token, recipient, amount and next nonce with ECDSA. A holder whose account takes real code can no longer sign here; an EIP-7702 delegation keeps working, and the holder can still move its tokens with the token itself.

What the team can do: Tell holders who sign transfers here to send tokens with the token itself once their accounts take real code.

Evidence:
- The [contract's code](https://etherscan.io/address/0x7348ed38bdc1fa2de2061bf202d6ee7bd72e9cb8#code) recovers the signer with ECDSA, reverts with "bad signature" unless it is the holder, then calls transferFrom.
- A [real transfer](https://etherscan.io/tx/0xac86664643531ac0fef17671a724aded171315635c8f7739ef9b2e4743db7759) of USDT succeeds today and under the change, and reverts when the holder's account has real code.

# Sentences of What happens

- what-1: It moves a holder's approved tokens when the holder signs the token, recipient, amount and next nonce with ECDSA.  (checks: prefix, bad-nonce, bad-sig, transferfrom, replay-today)
- what-2: A holder whose account takes real code can no longer sign here; an EIP-7702 delegation keeps working, and the holder can still move its tokens with the token itself.  (checks: replay-code, replay-7702, transfer-log, eth-zero)

# Other parts and their checks

- evidence-1: checks prefix, bad-sig, transferfrom
- evidence-2: checks replay-today, replay-8151, replay-code, replay-7702
- justification: checks replay-code, replay-7702, transfer-log
- action: checks replay-code, transfer-log
- whose (users): checks transfer-log, eth-zero
- pattern PQ-19, severity INFORMATIONAL, impact liveness, evidence level executed

# The author's checks, as run

- [ok] dispatch: the code dispatches only two functions and reverts on any other call
    {"bytecode": "0x7348ed38bdc1fa2de2061bf202d6ee7bd72e9cb8", "has": "80639885ce7f1461003b5780639b66f40b14610057575b600080fd"}
    found: present in 3,616 bytes
- [ok] prefix: the signed hash is wrapped in the Ethereum Signed Message prefix before recovery
    {"bytecode": "0x7348ed38bdc1fa2de2061bf202d6ee7bd72e9cb8", "has": "19457468657265756d205369676e6564204d6573736167653a0a3332"}
    found: present in 3,616 bytes
- [ok] bad-sig: the code holds the revert reason 'GaslessTransfer: bad signature'
    {"bytecode": "0x7348ed38bdc1fa2de2061bf202d6ee7bd72e9cb8", "has": "4761736c6573735472616e736665723a20626164207369676e6174757265"}
    found: present in 3,616 bytes
- [ok] bad-nonce: the code holds the revert reason 'GaslessTransfer: bad nonce'
    {"bytecode": "0x7348ed38bdc1fa2de2061bf202d6ee7bd72e9cb8", "has": "4761736c6573735472616e736665723a20626164206e6f6e6365"}
    found: present in 3,616 bytes
- [ok] transferfrom: the code pushes the transferFrom selector to move the holder's tokens
    {"bytecode": "0x7348ed38bdc1fa2de2061bf202d6ee7bd72e9cb8", "has": "6323b872dd"}
    found: present in 3,616 bytes
- [ok] no-1271: the code never asks a signer through ERC-1271
    {"bytecode": "0x7348ed38bdc1fa2de2061bf202d6ee7bd72e9cb8", "has": "1626ba7e", "absent": true}
    found: absent in 3,616 bytes
- [ok] nonce-used: the replayed holder's USDT nonce here is 74, the nonce its signed transfer used
    {"call": "0x7348ed38bdc1fa2de2061bf202d6ee7bd72e9cb8", "data": "0x9b66f40b000000000000000000000000dac17f958d2ee523a2206206994597c13d831ec7000000000000000000000000258b2c53c2b93f111ab008a72a8c5111f4a12c05", "is": "0x000000000000000000000000000000000000000000000000000000000000004a"}
    found: 0x000000000000000000000000000000000000000000000000000000000000004a
- [ok] eth-zero: the contract holds no ETH
    {"call": "0xca11bde05977b3631167028862be2a173976ca11", "fn": "getEthBalance(address)(uint256)", "args": ["0x7348ed38bdc1fa2de2061bf202d6ee7bd72e9cb8"], "is": 0}
    found: 0
- [ok] transfer-log: the signed transfer moved USDT straight from the holder to the recipient
    {"logs": "0xdac17f958d2ee523a2206206994597c13d831ec7", "topic": "0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef", "topics": ["0x000000000000000000000000258b2c53c2b93f111ab008a72a8c5111f4a12c05", "0x000000000000000000000000ed1f81d5c57abcb707c7c7630a43520d54faba10"], "from": 26410821, "to": 26410821, "count": 1}
    found: 1 logs in blocks 26,410,821 to 26,410,821, the last in block 26,410,821
- [ok] replay-today: the real signed transfer succeeds as it ran
    {"replay": "0xac86664643531ac0fef17671a724aded171315635c8f7739ef9b2e4743db7759", "run": "today", "ok": true}
    found: today: succeeded
- [ok] replay-8151: it still succeeds under EIP-8151 with nobody migrating
    {"replay": "0xac86664643531ac0fef17671a724aded171315635c8f7739ef9b2e4743db7759", "run": "eip8151", "ok": true}
    found: eip8151: succeeded
- [ok] replay-code: it reverts under EIP-8151 when the holder's account has real code
    {"replay": "0xac86664643531ac0fef17671a724aded171315635c8f7739ef9b2e4743db7759", "run": "eip8151_signer_code", "ok": false}
    found: eip8151_signer_code: failed
- [ok] replay-7702: it succeeds when the holder's account holds an EIP-7702 delegation
    {"replay": "0xac86664643531ac0fef17671a724aded171315635c8f7739ef9b2e4743db7759", "run": "eip8151_signer_delegated", "ok": true}
    found: eip8151_signer_delegated: succeeded

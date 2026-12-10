# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · candidate  (as of 2026-11-18)
Four-signature wallet cannot replace a signer whose account takes real code

Contract: unnamed 0x01d5c5dd546f10af4c3199578a52c7141f6ea017
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0 (this address)
Activity: not established
Upgradeable: no
Code: bytecode (https://etherscan.io/address/0x01d5c5dd546f10af4c3199578a52c7141f6ea017#code)

Why this severity: Works until a signer moves to real code; the wallet has no function to replace that signer.

What happens: This wallet runs a call only when four different signers from its stored list sign it with ECDSA. Its one function cannot change the list, so a signer whose account takes real code stops counting for good. It holds no ETH and has run one call.

What the team can do: Signers: move anything sent to this wallet to one with replaceable signers before moving your accounts to real code.

Evidence:
- The [wallet's code](https://etherscan.io/address/0x01d5c5dd546f10af4c3199578a52c7141f6ea017#code) checks four ECDSA signatures against a stored signer list and has no function to change it.

# Sentences of What happens

- what-1: This wallet runs a call only when four different signers from its stored list sign it with ECDSA.  (checks: four, lookup, dup, recover)
- what-2: Its one function cannot change the list, so a signer whose account takes real code stops counting for good.  (checks: only-fn, recover)
- what-3: It holds no ETH and has run one call.  (checks: eth, nonce)

# Other parts and their checks

- evidence-1: checks four, lookup, only-fn
- justification: checks recover, lookup, only-fn
- action: checks only-fn, recover, lookup
- pattern PQ-17, severity INFORMATIONAL, impact funds-locked, evidence level bytecode

# The author's checks, as run

- [ok] only-fn: the dispatcher compares a single selector, 0x187a3b2d, and sends everything else to revert or stop
    {"bytecode": "0x01d5c5dd546f10af4c3199578a52c7141f6ea017", "has": "60003560e01c8063187a3b2d1461002e57610029565b"}
    found: present in 3,780 bytes
- [ok] four: the signature loop runs for i from 0 while i < 4
    {"bytecode": "0x01d5c5dd546f10af4c3199578a52c7141f6ea017", "has": "60005b600481101561"}
    found: present in 3,780 bytes
- [ok] lookup: the recovered address is looked up in the mapping at slot 0 and a zero entry reverts
    {"bytecode": "0x01d5c5dd546f10af4c3199578a52c7141f6ea017", "has": "6001600160a01b0381166000908152602081905260409020549091508061024957"}
    found: present in 3,780 bytes
- [ok] dup: the code carries the 'Duplicate signer' revert, so the four signers must differ
    {"bytecode": "0x01d5c5dd546f10af4c3199578a52c7141f6ea017", "has": "223ab83634b1b0ba329039b4b3b732b9"}
    found: present in 3,780 bytes
- [ok] recover: signatures are recovered with ECDSA and a zero result reverts 'ECDSA: invalid signature'
    {"bytecode": "0x01d5c5dd546f10af4c3199578a52c7141f6ea017", "has": "45434453413a20696e76616c6964207369676e6174757265"}
    found: present in 3,780 bytes
- [ok] nonce: the wallet's nonce is 1: it has run one signed call
    {"storage": "0x01d5c5dd546f10af4c3199578a52c7141f6ea017", "slot": "0x1", "is": "0x0000000000000000000000000000000000000000000000000000000000000001"}
    found: 0x0000000000000000000000000000000000000000000000000000000000000001
- [ok] eth: the wallet holds no ETH
    {"call": "0xca11bde05977b3631167028862be2a173976ca11", "fn": "getEthBalance(address)(uint256)", "args": ["0x01d5c5dd546f10af4c3199578a52c7141f6ea017"], "is": "0"}
    found: 0

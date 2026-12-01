# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · candidate  (as of 2026-11-18)
Two-of-two fixed-owner wallet locks once one owner moves to real code

Contract: unnamed 0x66ce2d00293ea0c3ed53254619a61d9192e564c0
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0 (this address)
Activity: 0 transactions in 90 days
Upgradeable: no
Code: decompiled (code/0xdc5c624699dda832e8efa2fdcfd4163caff8de5e2f4828c81e2bbb178b792046.sol)

Why this severity: Breaks only if an owner moves its account to real code; before that, both owners can sign the funds out.

What happens: This wallet spends only on ECDSA signatures of both its owners, which no function can change; the caller never counts as an owner. An owner whose account takes real code can no longer sign; an EIP-7702 delegation still works. Once one owner has real code, its ETH, USDT and LINK lock.

What the team can do: Before either owner moves its account to real code, have both owners sign its ETH, USDT and LINK out to a wallet whose owners can change.

Evidence:
- [The wallet's code](https://etherscan.io/address/0x66ce2d00293ea0c3ed53254619a61d9192e564c0#code) recovers each signature with ecrecover and requires getRequired (two) distinct stored owners.

# Sentences of What happens

- what-1: This wallet spends only on ECDSA signatures of both its owners, which no function can change; the caller never counts as an owner.  (checks: dispatch, owners, req, reqc, ecrec, isown, distinct, sstore)
- what-2: An owner whose account takes real code can no longer sign; an EIP-7702 delegation still works. Once one owner has real code, its ETH, USDT and LINK lock.  (checks: ecrec, isown, no1271a, no1271b, req, eth, usdt, link)

# Other parts and their checks

- evidence-1: checks ecrec, isown, distinct, reqc, req
- justification: checks owners, req, reqc, ecrec, c0, c1
- action: checks owners, req, eth, usdt, link, send, c0, c1
- pattern PQ-17, severity INFORMATIONAL, impact funds-locked, evidence level bytecode

# The author's checks, as run

- [ok] dispatch: the dispatcher lists six functions; none sets owners
    {"bytecode": "0x66ce2d00293ea0c3ed53254619a61d9192e564c0", "has": "80631398a5f6146100c857806398ad68a7146100f3578063a0e67e2b14610229578063c6a2a9f114610295578063d0590bad146102c0578063d74f8edd1461032957"}
    found: present in 2,960 bytes
- [ok] reqc: the signature count must be at least the required count (slot 2)
    {"bytecode": "0x66ce2d00293ea0c3ed53254619a61d9192e564c0", "has": "6002548751101515156107e057600080fd"}
    found: present in 2,960 bytes
- [ok] ecrec: each signature is recovered by the precompile with all remaining gas
    {"bytecode": "0x66ce2d00293ea0c3ed53254619a61d9192e564c0", "has": "5060206040516020810390808403906000865af1"}
    found: present in 2,960 bytes
- [ok] isown: each recovered address must be flagged as an owner
    {"bytecode": "0x66ce2d00293ea0c3ed53254619a61d9192e564c0", "has": "200190815260200160002060009054906101000a900460ff161515610acb57600080fd"}
    found: present in 2,960 bytes
- [ok] distinct: a recovered address equal to an earlier one is rejected
    {"bytecode": "0x66ce2d00293ea0c3ed53254619a61d9192e564c0", "has": "ffffffffffffffffffffffffffffff161415610b3f57600080"}
    found: present in 2,960 bytes
- [ok] sstore: the spend increments the nonce in slot 3
    {"bytecode": "0x66ce2d00293ea0c3ed53254619a61d9192e564c0", "has": "6001600354016003819055508573ffffffff"}
    found: present in 2,960 bytes
- [ok] send: the ETH spend pays with a 2,300-gas transfer
    {"bytecode": "0x66ce2d00293ea0c3ed53254619a61d9192e564c0", "has": "166108fc8590811502"}
    found: present in 2,960 bytes
- [ok] owners: the wallet has two owners
    {"call": "0x66ce2d00293ea0c3ed53254619a61d9192e564c0", "fn": "getOwners()(address[])", "is": ["0x02c63d0b7ef23407128ea7e7acd93377f0fd72b2", "0x234d65767f634234f0b3b94c75d5bab33f8041da"]}
    found: ('0x02c63d0b7ef23407128ea7e7acd93377f0fd72b2', '0x234d65767f634234f0b3b94c75d5bab33f8041da')
- [ok] req: two owner signatures are needed
    {"call": "0x66ce2d00293ea0c3ed53254619a61d9192e564c0", "fn": "getRequired()(uint256)", "is": 2}
    found: 2
- [ok] eth: the wallet holds 0.0000144 ETH
    {"call": "0xca11bde05977b3631167028862be2a173976ca11", "fn": "getEthBalance(address)(uint256)", "args": ["0x66ce2d00293ea0c3ed53254619a61d9192e564c0"], "is": 14400000000000}
    found: 14400000000000
- [ok] usdt: the wallet holds 0.05 USDT
    {"call": "0xdac17f958d2ee523a2206206994597c13d831ec7", "fn": "balanceOf(address)(uint256)", "args": ["0x66ce2d00293ea0c3ed53254619a61d9192e564c0"], "is": 51362}
    found: 51362
- [ok] no1271a: the code never asks an owner through ERC-1271
    {"bytecode": "0x66ce2d00293ea0c3ed53254619a61d9192e564c0", "has": "1626ba7e", "absent": true}
    found: absent in 2,960 bytes
- [ok] no1271b: nor through the legacy ERC-1271 selector
    {"bytecode": "0x66ce2d00293ea0c3ed53254619a61d9192e564c0", "has": "20c13b0b", "absent": true}
    found: absent in 2,960 bytes
- [ok] c0: owner 1 has no code
    {"code": "0x02c63d0b7ef23407128ea7e7acd93377f0fd72b2", "is": "empty"}
    found: empty, 0 bytes
- [ok] c1: owner 2 has no code
    {"code": "0x234d65767f634234f0b3b94c75d5bab33f8041da", "is": "empty"}
    found: empty, 0 bytes
- [ok] link: the wallet also holds 0.00101 LINK
    {"call": "0x514910771af9ca656af840dff83e8264ecf986ca", "fn": "balanceOf(address)(uint256)", "args": ["0x66ce2d00293ea0c3ed53254619a61d9192e564c0"], "is": "1010000000000000"}
    found: 1010000000000000

# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · candidate  (as of 2026-11-18)
Ownbit 2-of-2 wallet holding USDT locks once either owner takes real code

Contract: unnamed 0xf1078b96b5beb3284201fa34ac244577701cdeab
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0, users' funds (this address)
Activity: 0 transactions in 90 days
Upgradeable: no
Code: decompiled (code/0x411d0e7b7c1d4905d241ecef359a1be37f9ade217169a81101b825ee7fb25f5d.sol)

Why this severity: Every spend needs both owners' ECDSA signatures; nothing replaces one, so it locks once either takes real code.

What happens: This wallet holds 0.001 USDT and spends only when both of its two fixed owners sign with ECDSA. It locks as soon as either owner's account takes real code, since both signatures are always required and nothing replaces an owner. An EIP-7702 delegation keeps working.

What the team can do: Have both owners move the 0.001 USDT to a wallet with replaceable owners before either account takes real code.

Evidence:
- [The wallet's code](https://etherscan.io/address/0xf1078b96b5beb3284201fa34ac244577701cdeab#code) requires the signature count to be between its owner count and threshold, both 2, and recovers each one.
- [getOwners](https://etherscan.io/address/0xf1078b96b5beb3284201fa34ac244577701cdeab) returns the same two owner addresses stored on-chain.

# Sentences of What happens

- what-1: This wallet holds 0.001 USDT and spends only when both of its two fixed owners sign with ECDSA.  (checks: reqc, ecrec, isowner1, isowner2, owners, req, usdt)
- what-2: It locks as soon as either owner's account takes real code, since both signatures are always required and nothing replaces an owner. An EIP-7702 delegation keeps working.  (checks: isowner1, isowner2, c1, c2, no1271a, no1271b, dispatch)

# Other parts and their checks

- evidence-1: checks reqc, ecrec
- evidence-2: checks owners, isowner1, isowner2
- justification: checks reqc, ecrec, isowner1, isowner2, dispatch
- action: checks owners, req, usdt
- whose (users): checks owners, usdt
- pattern PQ-17, severity INFORMATIONAL, impact funds-locked, evidence level bytecode

# The author's checks, as run

- [ok] dispatch: the dispatcher lists six functions; none writes the owner mapping or owner count
    {"bytecode": "0xf1078b96b5beb3284201fa34ac244577701cdeab", "has": "80631398a5f6146100c857806398ad68a7146100f3578063a0e67e2b14610229578063c6a2a9f114610295578063d0590bad146102c0578063d74f8edd14610329575b"}
    found: present in 3,344 bytes
- [ok] reqc: the signature count must be at most the owner count (slot 1) and at least the required count (slot 2)
    {"bytecode": "0xf1078b96b5beb3284201fa34ac244577701cdeab", "has": "60018054905087511115151561094e57600080fd5b60025487511015151561096057600080fd5b"}
    found: present in 3,344 bytes
- [ok] ecrec: each signature is recovered by a call forwarding all remaining gas
    {"bytecode": "0xf1078b96b5beb3284201fa34ac244577701cdeab", "has": "90808403906000865af1158015610a6c573d6000"}
    found: present in 3,344 bytes
- [ok] owners: the wallet has two owners
    {"call": "0xf1078b96b5beb3284201fa34ac244577701cdeab", "fn": "getOwners()(address[])", "is": ["0x02c63d0b7ef23407128ea7e7acd93377f0fd72b2", "0xa8a0802224769a61d950ee70419fad07cba27ecd"]}
    found: ('0x02c63d0b7ef23407128ea7e7acd93377f0fd72b2', '0xa8a0802224769a61d950ee70419fad07cba27ecd')
- [ok] req: two owner signatures are needed
    {"call": "0xf1078b96b5beb3284201fa34ac244577701cdeab", "fn": "getRequired()(uint256)", "is": 2}
    found: 2
- [ok] isowner1: 0x02c63d0b7ef23407128ea7e7acd93377f0fd72b2 is flagged as an owner (owner mapping, slot 0)
    {"storage": "0xf1078b96b5beb3284201fa34ac244577701cdeab", "slot": "0x8cadd419363facf21d9e51462c063b82d7e55a443dc7694543a2d892559ca076", "is": "0x0000000000000000000000000000000000000000000000000000000000000001"}
    found: 0x0000000000000000000000000000000000000000000000000000000000000001
- [ok] isowner2: 0xa8a0802224769a61d950ee70419fad07cba27ecd is flagged as an owner (owner mapping, slot 0)
    {"storage": "0xf1078b96b5beb3284201fa34ac244577701cdeab", "slot": "0x5864f60902030fbde48eb2421cf3ed3996fddeb6e62aa9a6df2388dd8bdc9662", "is": "0x0000000000000000000000000000000000000000000000000000000000000001"}
    found: 0x0000000000000000000000000000000000000000000000000000000000000001
- [ok] c1: owner 1 has no code
    {"code": "0x02c63d0b7ef23407128ea7e7acd93377f0fd72b2", "is": "empty"}
    found: empty, 0 bytes
- [ok] c2: owner 2 has no code
    {"code": "0xa8a0802224769a61d950ee70419fad07cba27ecd", "is": "empty"}
    found: empty, 0 bytes
- [ok] no1271a: the code never asks an owner through ERC-1271
    {"selector": "0xf1078b96b5beb3284201fa34ac244577701cdeab", "fn": "isValidSignature(bytes32,bytes)", "absent": true}
    found: 0x1626ba7e absent
- [ok] no1271b: nor through the legacy ERC-1271 selector
    {"selector": "0xf1078b96b5beb3284201fa34ac244577701cdeab", "fn": "isValidSignature(bytes,bytes)", "absent": true}
    found: 0x20c13b0b absent
- [ok] usdt: the wallet holds 0.001 USDT
    {"call": "0xdac17f958d2ee523a2206206994597c13d831ec7", "fn": "balanceOf(address)(uint256)", "args": ["0xf1078b96b5beb3284201fa34ac244577701cdeab"], "is": 1000}
    found: 1000

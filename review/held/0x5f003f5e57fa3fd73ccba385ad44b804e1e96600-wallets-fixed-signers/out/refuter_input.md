# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · candidate  (as of 2026-11-18)
Ownbit 2-of-2 wallet locks once either fixed owner takes real code

Contract: unnamed 0x5f003f5e57fa3fd73ccba385ad44b804e1e96600
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0
Activity: 1 transactions in 90 days
Upgradeable: no
Code: decompiled (code/0xe8fc4134ccff2dec74205fa75641075bccf416a20dbd02055d1d20ff1c4a4c12.sol)

Why this severity: Every spend needs both owners' ECDSA signatures; nothing replaces one, so it locks once either takes real code.

What happens: This wallet spends only when both of its two fixed owners sign with ECDSA; it holds no ETH or tokens at the block. It locks as soon as either owner's account takes real code, since both signatures are always required and nothing replaces an owner. An EIP-7702 delegation keeps working.

What the team can do: Have both owners move any future deposit to a wallet with replaceable owners before either account takes real code.

Evidence:
- [The wallet's code](https://etherscan.io/address/0x5f003f5e57fa3fd73ccba385ad44b804e1e96600#code) requires the signature count to be between its owner count and threshold, both 2, and recovers each one.
- [getOwners](https://etherscan.io/address/0x5f003f5e57fa3fd73ccba385ad44b804e1e96600) returns the same two owner addresses stored on-chain.

# Sentences of What happens

- what-1: This wallet spends only when both of its two fixed owners sign with ECDSA; it holds no ETH or tokens at the block.  (checks: reqc, ecrec, isowner1, isowner2, owners, req, eth, usdt)
- what-2: It locks as soon as either owner's account takes real code, since both signatures are always required and nothing replaces an owner. An EIP-7702 delegation keeps working.  (checks: isowner1, isowner2, c1, c2, no1271a, no1271b, dispatch)

# Other parts and their checks

- evidence-1: checks reqc, ecrec
- evidence-2: checks owners, isowner1, isowner2
- justification: checks reqc, ecrec, isowner1, isowner2, dispatch
- action: checks owners, req, dispatch
- pattern PQ-17, severity INFORMATIONAL, impact funds-locked, evidence level bytecode

# The author's checks, as run

- [ok] dispatch: the dispatcher lists six functions; none writes the owner mapping or owner count
    {"bytecode": "0x5f003f5e57fa3fd73ccba385ad44b804e1e96600", "has": "80631398a5f6146100c857806398ad68a7146100f3578063a0e67e2b14610229578063c6a2a9f114610295578063d0590bad146102c0578063d74f8edd14610329575b"}
    found: present in 3,185 bytes
- [ok] reqc: the signature count must be at most the owner count (slot 1) and at least the required count (slot 2)
    {"bytecode": "0x5f003f5e57fa3fd73ccba385ad44b804e1e96600", "has": "6001805490508751111515156108af57600080fd5b6002548751101515156108c157600080fd5b"}
    found: present in 3,185 bytes
- [ok] ecrec: each signature is recovered by a call forwarding all remaining gas
    {"bytecode": "0x5f003f5e57fa3fd73ccba385ad44b804e1e96600", "has": "90808403906000865af11580156109cd573d6000"}
    found: present in 3,185 bytes
- [ok] owners: the wallet has two owners
    {"call": "0x5f003f5e57fa3fd73ccba385ad44b804e1e96600", "fn": "getOwners()(address[])", "is": ["0x02c63d0b7ef23407128ea7e7acd93377f0fd72b2", "0xa8a0802224769a61d950ee70419fad07cba27ecd"]}
    found: ('0x02c63d0b7ef23407128ea7e7acd93377f0fd72b2', '0xa8a0802224769a61d950ee70419fad07cba27ecd')
- [ok] req: two owner signatures are needed
    {"call": "0x5f003f5e57fa3fd73ccba385ad44b804e1e96600", "fn": "getRequired()(uint256)", "is": 2}
    found: 2
- [ok] isowner1: 0x02c63d0b7ef23407128ea7e7acd93377f0fd72b2 is flagged as an owner (owner mapping, slot 0)
    {"storage": "0x5f003f5e57fa3fd73ccba385ad44b804e1e96600", "slot": "0x8cadd419363facf21d9e51462c063b82d7e55a443dc7694543a2d892559ca076", "is": "0x0000000000000000000000000000000000000000000000000000000000000001"}
    found: 0x0000000000000000000000000000000000000000000000000000000000000001
- [ok] isowner2: 0xa8a0802224769a61d950ee70419fad07cba27ecd is flagged as an owner (owner mapping, slot 0)
    {"storage": "0x5f003f5e57fa3fd73ccba385ad44b804e1e96600", "slot": "0x5864f60902030fbde48eb2421cf3ed3996fddeb6e62aa9a6df2388dd8bdc9662", "is": "0x0000000000000000000000000000000000000000000000000000000000000001"}
    found: 0x0000000000000000000000000000000000000000000000000000000000000001
- [ok] c1: owner 1 has no code
    {"code": "0x02c63d0b7ef23407128ea7e7acd93377f0fd72b2", "is": "empty"}
    found: empty, 0 bytes
- [ok] c2: owner 2 has no code
    {"code": "0xa8a0802224769a61d950ee70419fad07cba27ecd", "is": "empty"}
    found: empty, 0 bytes
- [ok] no1271a: the code never asks an owner through ERC-1271
    {"selector": "0x5f003f5e57fa3fd73ccba385ad44b804e1e96600", "fn": "isValidSignature(bytes32,bytes)", "absent": true}
    found: 0x1626ba7e absent
- [ok] no1271b: nor through the legacy ERC-1271 selector
    {"selector": "0x5f003f5e57fa3fd73ccba385ad44b804e1e96600", "fn": "isValidSignature(bytes,bytes)", "absent": true}
    found: 0x20c13b0b absent
- [ok] eth: the wallet holds no ETH
    {"call": "0xca11bde05977b3631167028862be2a173976ca11", "fn": "getEthBalance(address)(uint256)", "args": ["0x5f003f5e57fa3fd73ccba385ad44b804e1e96600"], "is": "0"}
    found: 0
- [ok] usdt: the wallet holds no USDT
    {"call": "0xdac17f958d2ee523a2206206994597c13d831ec7", "fn": "balanceOf(address)(uint256)", "args": ["0x5f003f5e57fa3fd73ccba385ad44b804e1e96600"], "is": 0}
    found: 0

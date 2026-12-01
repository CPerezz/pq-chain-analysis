# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · candidate  (as of 2026-11-18)
Ownbit-style 1-of-1 wallet locks its USDT once its one owner takes real code

Contract: unnamed 0xb607160241819210ba61f71300d52d4b8f57951e
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $3, whose funds not established
Activity: 0 transactions in 90 days
Upgradeable: no
Code: decompiled (code/0xeef08840ae99246e3d587c603625a1f7e873ea100fc99b638f4c7a4757748cb6.sol)

Why this severity: Breaks only once the sole owner moves to real code; before that, the owner can still sign the USDT out.

What happens: This wallet moves out its token only when its one stored owner signs with ECDSA; the caller need not be the owner. Once the owner moves to real code it can no longer sign that approval; an EIP-7702 delegation still works. Its 3 USDT locks once the owner has real code.

What the team can do: Before its account takes real code, have the owner sign the USDT out to a wallet whose owner can change.

Evidence:
- [The wallet's code](https://etherscan.io/address/0xb607160241819210ba61f71300d52d4b8f57951e#code) recovers each signature with the precompile and checks it against the stored owner mapping.

# Sentences of What happens

- what-1: This wallet moves out its token only when its one stored owner signs with ECDSA; the caller need not be the owner.  (checks: dispatch, owners, req, ecrec, isown)
- what-2: Once the owner moves to real code it can no longer sign that approval; an EIP-7702 delegation still works.  (checks: ecrec, no1271a, no1271b)
- what-3: Its 3 USDT locks once the owner has real code.  (checks: bal, req, c0)

# Other parts and their checks

- evidence-1: checks ecrec, isown, req
- justification: checks req, owners, ecrec, isown
- action: checks owners, req, c0
- pattern PQ-17, severity INFORMATIONAL, impact funds-locked, evidence level bytecode

# The author's checks, as run

- [ok] dispatch: the dispatcher lists the owner/required getters and the token pull-in and spend selectors; none replaces an owner
    {"bytecode": "0xb607160241819210ba61f71300d52d4b8f57951e", "has": "63a38d190d1161004d578063a38d190d146101af578063a8fcc417146101d9578063c6a2a9f114610203578063d74f8edd1461022d576100c756"}
    found: present in 6,494 bytes
- [ok] ecrec: each signature is recovered by the precompile with all remaining gas
    {"bytecode": "0xb607160241819210ba61f71300d52d4b8f57951e", "has": "6020604051602081039080840390855afa"}
    found: present in 6,494 bytes
- [ok] isown: each recovered address must be flagged in the owner mapping
    {"bytecode": "0xb607160241819210ba61f71300d52d4b8f57951e", "has": "205f9054906101000a900460ff16610b7f57"}
    found: present in 6,494 bytes
- [ok] owners: the wallet has one stored owner
    {"call": "0xb607160241819210ba61f71300d52d4b8f57951e", "fn": "getOwners()(address[])", "is": ["0x9452b7a465234906b9bf1e978b47e6f33b5ac431"]}
    found: ('0x9452b7a465234906b9bf1e978b47e6f33b5ac431',)
- [ok] req: one owner signature is needed
    {"call": "0xb607160241819210ba61f71300d52d4b8f57951e", "fn": "getRequired()(uint256)", "is": 1}
    found: 1
- [ok] c0: the owner has no code
    {"code": "0x9452b7a465234906b9bf1e978b47e6f33b5ac431", "is": "empty"}
    found: empty, 0 bytes
- [ok] no1271a: the code never asks an owner through ERC-1271
    {"bytecode": "0xb607160241819210ba61f71300d52d4b8f57951e", "has": "1626ba7e", "absent": true}
    found: absent in 6,494 bytes
- [ok] no1271b: nor through the legacy ERC-1271 selector
    {"bytecode": "0xb607160241819210ba61f71300d52d4b8f57951e", "has": "20c13b0b", "absent": true}
    found: absent in 6,494 bytes
- [ok] bal: the wallet holds 3 USDT
    {"call": "0xdac17f958d2ee523a2206206994597c13d831ec7", "fn": "balanceOf(address)(uint256)", "args": ["0xb607160241819210ba61f71300d52d4b8f57951e"], "is": "2999999"}
    found: 2999999

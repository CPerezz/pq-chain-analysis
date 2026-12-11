# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · candidate  (as of 2026-11-18)
Holders whose accounts take real code lose permit on this token

Contract: unnamed 0xea54125a29a0d55d3c10fe6677a136e2ce664e8c
Found by: eip-8151-impact · A signed shortcut (a permit, a signed order, a relayed call) stops working for an account with real code; the direct call still works.
Holds in ETH and priced tokens: $2, whose funds not established
Activity: 0 transactions in 90 days
Upgradeable: not established
Code: bytecode (https://etherscan.io/address/0xea54125a29a0d55d3c10fe6677a136e2ce664e8c#code)

Why this severity: Breaks only if a holder moves its account to real code; that holder can still call approve directly.

What happens: This unverified token, named Tether USD on chain, lets a holder approve a spender by a signed permit or by calling approve. Permit accepts only a signature that recovers to the holder, and never asks an account with code. A holder whose account takes real code loses permit; approve still works.

What the team can do: Call approve directly, not permit, for any holder account that has moved to real code.

Evidence:
- The [bytecode](https://etherscan.io/address/0xea54125a29a0d55d3c10fe6677a136e2ce664e8c#code) reverts a permit whose signature does not recover to the owner, and has no ERC-1271 call.

# Sentences of What happens

- what-1: This unverified token, named Tether USD on chain, lets a holder approve a spender by a signed permit or by calling approve.  (checks: name, sel-permit, sel-approve)
- what-2: Permit accepts only a signature that recovers to the holder, and never asks an account with code.  (checks: permit-signer, recover, no-1271)
- what-3: A holder whose account takes real code loses permit; approve still works.  (checks: permit-signer, approve-direct)

# Other parts and their checks

- evidence-1: checks permit-signer, invalid-signer, no-1271
- justification: checks permit-signer, approve-direct
- action: checks approve-direct, permit-signer
- pattern PQ-19, severity INFORMATIONAL, impact liveness, evidence level bytecode

# The author's checks, as run

- [ok] name: the token names itself Tether USD on chain
    {"call": "0xea54125a29a0d55d3c10fe6677a136e2ce664e8c", "fn": "name()(string)", "is": "Tether USD"}
    found: Tether USD
- [ok] sel-permit: the code has a permit function
    {"selector": "0xea54125a29a0d55d3c10fe6677a136e2ce664e8c", "fn": "permit(address,address,uint256,uint256,uint8,bytes32,bytes32)"}
    found: 0xd505accf present
- [ok] sel-approve: the code has an approve function
    {"selector": "0xea54125a29a0d55d3c10fe6677a136e2ce664e8c", "fn": "approve(address,uint256)"}
    found: 0x095ea7b3 present
- [ok] recover: the recovery is a staticcall that forwards all remaining gas
    {"bytecode": "0xea54125a29a0d55d3c10fe6677a136e2ce664e8c", "has": "855afa15"}
    found: present in 21,011 bytes
- [ok] invalid-signer: the code builds the ERC2612InvalidSigner error (0x4b800e46) when the recovered signer is not the owner
    {"bytecode": "0xea54125a29a0d55d3c10fe6677a136e2ce664e8c", "has": "6325c0072360e11b"}
    found: present in 21,011 bytes
- [ok] no-1271: the code never asks an account through ERC-1271
    {"bytecode": "0xea54125a29a0d55d3c10fe6677a136e2ce664e8c", "has": "1626ba7e", "absent": true}
    found: absent in 21,011 bytes
- [ok] permit-signer: a permit whose signature recovers to another address than the owner reverts with ERC2612InvalidSigner
    {"call": "0xea54125a29a0d55d3c10fe6677a136e2ce664e8c", "fn": "permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()", "args": ["0x1111111111111111111111111111111111111111", "0x2222222222222222222222222222222222222222", "1", "99999999999", "27", "0x0000000000000000000000000000000000000000000000000000000000000001", "0x0000000000000000000000000000000000000000000000000000000000000001"], "reverts_with": "0x4b800e460000000000000000000000008f8aa84698162364c43ebb7d8f2d771df63feb370000000000000000000000001111111111111111111111111111111111111111"}
    found: reverted (eth_call: {'code': 3, 'message': 'execution reverted', 'data': '0x4b800e460000000000000000000000008f8aa84698162364c43ebb7d8f2d771df63feb370000000000000000000000)
- [ok] approve-direct: a holder can approve a spender by calling approve from its own address
    {"call": "0xea54125a29a0d55d3c10fe6677a136e2ce664e8c", "fn": "approve(address,uint256)(bool)", "args": ["0x2222222222222222222222222222222222222222", "1"], "from": "0x1111111111111111111111111111111111111111", "is": "true"}
    found: True
- [ok] paused: the token is not paused at the block
    {"call": "0xea54125a29a0d55d3c10fe6677a136e2ce664e8c", "fn": "paused()(bool)", "is": "false"}
    found: False

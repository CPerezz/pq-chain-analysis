# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · candidate  (as of 2026-11-18)
Permit signatures of holders whose accounts take real code stop working

Contract: unnamed 0x1c49fb3ee29c758fea23c7f75d0166f974358246
Found by: eip-8151-impact · A signed shortcut (a permit, a signed order, a relayed call) stops working for an account with real code; the direct call still works.
Holds in ETH and priced tokens: $0 (this address)
Activity: 2 transactions in 90 days
Upgradeable: no
Code: bytecode (https://etherscan.io/address/0x1c49fb3ee29c758fea23c7f75d0166f974358246#code)

Why this severity: Only the signed permit path is lost; the holder can still approve by a direct call.

What happens: This token accepts a permit signed by the owner it names, and never asks the owner's account. A holder whose account takes real code loses permit; approve by a direct call still works. No tokens exist at the block, so the path is dormant.

What the team can do: Approve spenders with a direct call, not a permit signature, once an account takes real code.

Evidence:
- [Permit call](https://etherscan.io/address/0x1c49fb3ee29c758fea23c7f75d0166f974358246#code) accepts a valid owner signature and refuses a wrong owner.

# Sentences of What happens

- what-1: This token accepts a permit signed by the owner it names, and never asks the owner's account.  (checks: valid, wrongowner, stubgarbage)
- what-2: A holder whose account takes real code loses permit; approve by a direct call still works.  (checks: approve)
- what-3: No tokens exist at the block, so the path is dormant.  (checks: supply)

# Other parts and their checks

- evidence-1: checks valid, wrongowner
- justification: checks valid, stubgarbage, approve
- action: checks approve
- pattern PQ-19, severity INFORMATIONAL, impact liveness, evidence level bytecode

# The author's checks, as run

- [ok] valid: permit runs and returns for a valid signature of the owner named in the call (a throwaway key)
    {"call": "0x1c49fb3ee29c758fea23c7f75d0166f974358246", "data": "0xd505accf00000000000000000000000070997970c51812dc3a010c7d01b50e0d17dc79c800000000000000000000000000000000000000000000000000000000000000b20000000000000000000000000000000000000000000000000000000000000005000000000000000000000000000000000000000000000000000000174876e7ff000000000000000000000000000000000000000000000000000000000000001cdee75465ea599ffa1258a8990ea60d1638980f332c4484176647d271ef012c4d1a42525280021302883a14e356bb7a9bf4c72a8ee3c397839ec8eff58f8acdaf", "is": "0x"}
    found: 0x
- [ok] wrongowner: the same signature with another owner named is refused, so the owner must equal the recovered signer
    {"call": "0x1c49fb3ee29c758fea23c7f75d0166f974358246", "fn": "permit(address,address,uint256,uint256,uint8,bytes32,bytes32)", "args": ["0x00000000000000000000000000000000000000c3", "0x00000000000000000000000000000000000000b2", 5, 99999999999, 28, "0xdee75465ea599ffa1258a8990ea60d1638980f332c4484176647d271ef012c4d", "0x1a42525280021302883a14e356bb7a9bf4c72a8ee3c397839ec8eff58f8acdaf"], "reverts_with": "ERC20Permit: invalid signature"}
    found: reverted (eth_call: {'code': 3, 'message': 'execution reverted: ERC20Permit: invalid signature', 'data': '0x08c379a0000000000000000000000000000000000000000000000000000000)
- [ok] stubgarbage: an owner with code answering the ERC-1271 magic still fails a bad signature: permit does not ask the owner
    {"call": "0x1c49fb3ee29c758fea23c7f75d0166f974358246", "fn": "permit(address,address,uint256,uint256,uint8,bytes32,bytes32)", "args": ["0x70997970C51812dc3A010C7d01b50e0d17dc79C8", "0x00000000000000000000000000000000000000b2", 5, 99999999999, 27, "0xdee75465ea599ffa1258a8990ea60d1638980f332c4484176647d271ef012c4d", "0x1a42525280021302883a14e356bb7a9bf4c72a8ee3c397839ec8eff58f8acdaf"], "override": {"0x70997970c51812dc3a010c7d01b50e0d17dc79c8": {"code": "0x7f1626ba7e000000000000000000000000000000000000000000000000000000005f5260205ff3"}}, "reverts_with": "ERC20Permit: invalid signature"}
    found: reverted (eth_call: {'code': 3, 'message': 'execution reverted: ERC20Permit: invalid signature', 'data': '0x08c379a0000000000000000000000000000000000000000000000000000000)
- [ok] approve: the holder can approve directly with a call
    {"call": "0x1c49fb3ee29c758fea23c7f75d0166f974358246", "fn": "approve(address,uint256)(bool)", "args": ["0x00000000000000000000000000000000000000b2", 5], "from": "0x70997970C51812dc3A010C7d01b50e0d17dc79C8", "is": true}
    found: True
- [ok] supply: no tokens exist at the block
    {"call": "0x1c49fb3ee29c758fea23c7f75d0166f974358246", "fn": "totalSupply()(uint256)", "is": 0}
    found: 0
- [ok] name: the contract's name
    {"call": "0x1c49fb3ee29c758fea23c7f75d0166f974358246", "fn": "name()(string)", "is": "PT Hyper SY Token 29JAN2027"}
    found: PT Hyper SY Token 29JAN2027

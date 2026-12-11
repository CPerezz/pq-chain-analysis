# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · candidate  (as of 2026-11-18)
BOND holders moving to real code lose permit and delegateBySig

Contract: unnamed 0x4670c8e0e7d845f274977ff663c79c81ffe41290
Found by: eip-8151-impact · A signed shortcut (a permit, a signed order, a relayed call) stops working for an account with real code; the direct call still works.
Holds in ETH and priced tokens: $0
Activity: 33 transactions in 90 days
Upgradeable: no
Code: bytecode (https://etherscan.io/address/0x4670c8e0e7d845f274977ff663c79c81ffe41290#code)

Why this severity: Only a signed shortcut is lost: approve and delegate stay open by a direct call, so nothing is locked.

What happens: The BOND governance token lets holders approve spending and delegate votes by an ECDSA signature (permit, delegateBySig) or by a direct call. A holder whose account takes real code loses the signed way; approve and delegate still work, and an EIP-7702 delegation keeps signing.

What the team can do: Tell holders whose accounts take real code to call approve and delegate directly; permit and delegateBySig stop working for them.

Evidence:
- [permit](https://etherscan.io/address/0x4670c8e0e7d845f274977ff663c79c81ffe41290#code) rejects a signature whose recovered address is not the owner; approve and delegate take direct calls.

# Sentences of What happens

- what-1: The BOND governance token lets holders approve spending and delegate votes by an ECDSA signature (permit, delegateBySig) or by a direct call.  (checks: name, permit-signer, dbs-signer, approve-direct, delegate-direct)
- what-2: A holder whose account takes real code loses the signed way; approve and delegate still work, and an EIP-7702 delegation keeps signing.  (checks: permit-signer, dbs-signer, approve-direct, delegate-direct)

# Other parts and their checks

- evidence-1: checks permit-signer, approve-direct, delegate-direct
- justification: checks permit-signer, approve-direct, delegate-direct
- action: checks permit-signer, dbs-signer, approve-direct, delegate-direct
- pattern PQ-19, severity INFORMATIONAL, impact liveness, evidence level bytecode

# The author's checks, as run

- [ok] name: the token's symbol is BOND
    {"call": "0x4670c8e0e7d845f274977ff663c79c81ffe41290", "fn": "symbol()(string)", "is": "BOND"}
    found: BOND
- [ok] permit-signer: permit recovers the signer with ECDSA and rejects it with ERC2612InvalidSigner(recovered, owner) when it is not the owner
    {"call": "0x4670c8e0e7d845f274977ff663c79c81ffe41290", "fn": "permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()", "args": ["0x1111111111111111111111111111111111111111", "0x2222222222222222222222222222222222222222", 1, 99999999999, 27, "0x79be667ef9dcbbac55a06295ce870b07029bfcdb2dce28d959f2815b16f81798", "0x0000000000000000000000000000000000000000000000000000000000000001"], "reverts_with": "0x4b800e460000000000000000000000004ae8bd4fcd8969e6b529e534b90f91dd51df0e500000000000000000000000001111111111111111111111111111111111111111"}
    found: reverted (eth_call: {'code': 3, 'message': 'execution reverted', 'data': '0x4b800e460000000000000000000000004ae8bd4fcd8969e6b529e534b90f91dd51df0e500000000000000000000000)
- [ok] dbs-signer: delegateBySig recovers the signer with ECDSA and checks that recovered address's nonce, so it delegates for the signer
    {"call": "0x4670c8e0e7d845f274977ff663c79c81ffe41290", "fn": "delegateBySig(address,uint256,uint256,uint8,bytes32,bytes32)()", "args": ["0x2222222222222222222222222222222222222222", 5, 99999999999, 27, "0x79be667ef9dcbbac55a06295ce870b07029bfcdb2dce28d959f2815b16f81798", "0x0000000000000000000000000000000000000000000000000000000000000001"], "reverts_with": "0x752d88c000000000000000000000000073e3372ac60444b9afbaabb183cc04684f11eebb"}
    found: reverted (eth_call: {'data': '0x752d88c000000000000000000000000073e3372ac60444b9afbaabb183cc04684f11eebb0000000000000000000000000000000000000000000000000000000000000000',)
- [ok] approve-direct: a holder can approve by a direct call
    {"call": "0x4670c8e0e7d845f274977ff663c79c81ffe41290", "fn": "approve(address,uint256)(bool)", "args": ["0x2222222222222222222222222222222222222222", 1], "from": "0x1111111111111111111111111111111111111111", "is": true}
    found: True
- [ok] delegate-direct: a holder can delegate its votes by a direct call to delegate(address)
    {"call": "0x4670c8e0e7d845f274977ff663c79c81ffe41290", "data": "0x5c19a95c0000000000000000000000002222222222222222222222222222222222222222", "from": "0x1111111111111111111111111111111111111111", "is": "0x"}
    found: 0x
- [ok] not-paused: the token is not paused at the block
    {"call": "0x4670c8e0e7d845f274977ff663c79c81ffe41290", "fn": "paused()(bool)", "is": false}
    found: False
- [ok] gas-all: the only STATICCALL forwards all remaining gas
    {"bytecode": "0x4670c8e0e7d845f274977ff663c79c81ffe41290", "has": "855afa"}
    found: present in 12,720 bytes
- [ok] no-1271: the ERC-1271 selector is not in the code
    {"bytecode": "0x4670c8e0e7d845f274977ff663c79c81ffe41290", "has": "1626ba7e", "absent": true}
    found: absent in 12,720 bytes
- [ok] no-1271-shifted: the shifted ERC-1271 magic value is not in the code
    {"bytecode": "0x4670c8e0e7d845f274977ff663c79c81ffe41290", "has": "0b135d3f", "absent": true}
    found: absent in 12,720 bytes

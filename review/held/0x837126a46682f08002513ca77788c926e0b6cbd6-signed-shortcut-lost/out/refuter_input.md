# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · candidate  (as of 2026-11-18)
Pool token permit stops working for holders whose accounts take real code

Contract: unnamed 0x837126a46682f08002513ca77788c926e0b6cbd6
Found by: eip-8151-impact · A signed shortcut (a permit, a signed order, a relayed call) stops working for an account with real code; the direct call still works.
Holds in ETH and priced tokens: $0 (this address)
Activity: 348 transactions in 90 days
Upgradeable: not established
Code: decompiled (code/0x7d35e6f44eabb852f6676f96d13a3cdea68bc9f58b278cebeecf8da994564467.sol)

Why this severity: Only the signed approval is lost for a holder that moves to real code; a direct approve still works.

What happens: This Gyroscope ECLP USDC/USDT pool token accepts permit approvals signed with ECDSA by the holder, and offers approve as a direct call. A holder whose account takes real code loses permit; an EIP-7702 delegation keeps working. No one but the zero address holds the token at this block.

What the team can do: Before moving an account to real code, approve spenders of this pool token with approve instead of permit.

Evidence:
- The [code](https://etherscan.io/address/0x837126a46682f08002513ca77788c926e0b6cbd6#code) recovers the permit signer with ecrecover and requires it to equal the owner, else it reverts BAL#504.
- The [code](https://etherscan.io/address/0x837126a46682f08002513ca77788c926e0b6cbd6#code) has no ERC-1271 call; a valid ECDSA permit succeeds and a direct approve returns true at this block.

# Sentences of What happens

- what-1: This Gyroscope ECLP USDC/USDT pool token accepts permit approvals signed with ECDSA by the holder, and offers approve as a direct call.  (checks: name, permit-sel, ecrecover, compare, permit-ok, approve-ok)
- what-2: A holder whose account takes real code loses permit; an EIP-7702 delegation keeps working. No one but the zero address holds the token at this block.  (checks: ecrecover, no-1271, supply, zero-bal)

# Other parts and their checks

- evidence-1: checks ecrecover, compare, permit-bad
- evidence-2: checks no-1271, permit-ok, approve-ok
- justification: checks ecrecover, compare, permit-ok, approve-ok
- action: checks permit-ok, approve-ok
- pattern PQ-19, severity INFORMATIONAL, impact liveness, evidence level bytecode

# The author's checks, as run

- [ok] name: the token's on-chain name is Gyroscope ECLP USDC/USDT
    {"call": "0x837126a46682f08002513ca77788c926e0b6cbd6", "fn": "name()(string)", "args": [], "is": "Gyroscope ECLP USDC/USDT"}
    found: Gyroscope ECLP USDC/USDT
- [ok] permit-sel: the code has a permit function
    {"selector": "0x837126a46682f08002513ca77788c926e0b6cbd6", "fn": "permit(address,address,uint256,uint256,uint8,bytes32,bytes32)"}
    found: 0xd505accf present
- [ok] ecrecover: the permit path calls precompile 1 (ecrecover) with the digest, v, r and s
    {"bytecode": "0x837126a46682f08002513ca77788c926e0b6cbd6", "has": "600060018288888860405160008152602001604052604051808581526020"}
    found: present in 19,536 bytes
- [ok] compare: the recovered address must be non-zero and equal to the owner argument
    {"bytecode": "0x837126a46682f08002513ca77788c926e0b6cbd6", "has": "6001600160a01b03821615801590611b2057508b6001600160a01b0316826001600160a01b031614"}
    found: present in 19,536 bytes
- [ok] no-1271: the code never asks a signer through ERC-1271
    {"bytecode": "0x837126a46682f08002513ca77788c926e0b6cbd6", "has": "1626ba7e", "absent": true}
    found: absent in 19,536 bytes
- [ok] permit-ok: a permit signed with ECDSA by the owner's key is accepted at the block
    {"call": "0x837126a46682f08002513ca77788c926e0b6cbd6", "data": "0xd505accf0000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf000000000000000000000000111111111111111111111111111111111111111100000000000000000000000000000000000000000000000000000000000003e8000000000000000000000000000000000000000000000000000000174876e7ff000000000000000000000000000000000000000000000000000000000000001b6d6c5c0dd52cff7aa5f58ca9a855ac89abd7e627ba45ba8e70d72a80c5f9a3740f7e3536813cc748f36625c6b40c563aae538006491561f087abe2ddef614b8d", "is": "0x"}
    found: 0x
- [ok] permit-bad: a signature that does not recover to the owner is refused with BAL#504
    {"call": "0x837126a46682f08002513ca77788c926e0b6cbd6", "data": "0xd505accf0000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf000000000000000000000000111111111111111111111111111111111111111100000000000000000000000000000000000000000000000000000000000003e9000000000000000000000000000000000000000000000000000000174876e7ff000000000000000000000000000000000000000000000000000000000000001b6d6c5c0dd52cff7aa5f58ca9a855ac89abd7e627ba45ba8e70d72a80c5f9a3740f7e3536813cc748f36625c6b40c563aae538006491561f087abe2ddef614b8d", "reverts_with": "BAL#504"}
    found: reverted (eth_call: {'code': 3, 'message': 'execution reverted: BAL#504', 'data': '0x08c379a000000000000000000000000000000000000000000000000000000000000000200000000000000)
- [ok] approve-ok: a holder can set an allowance by calling approve directly
    {"call": "0x837126a46682f08002513ca77788c926e0b6cbd6", "fn": "approve(address,uint256)(bool)", "args": ["0x1111111111111111111111111111111111111111", 1000], "from": "0x2222222222222222222222222222222222222222", "is": true}
    found: True
- [ok] supply: the total supply is 1,000,000 wei
    {"call": "0x837126a46682f08002513ca77788c926e0b6cbd6", "fn": "totalSupply()(uint256)", "args": [], "is": 1000000}
    found: 1000000
- [ok] zero-bal: the zero address holds the whole supply
    {"call": "0x837126a46682f08002513ca77788c926e0b6cbd6", "fn": "balanceOf(address)(uint256)", "args": ["0x0000000000000000000000000000000000000000"], "is": 1000000}
    found: 1000000

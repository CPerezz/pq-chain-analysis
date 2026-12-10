# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · candidate  (as of 2026-11-18)
CharterSwap UNI/WETH LP permit fails for holders with real code

Contract: unnamed 0x23bff4f3bbd5d1d3f20b9d105798853b723e4e7e
Found by: eip-8151-impact · A signed shortcut (a permit, a signed order, a relayed call) stops working for an account with real code; the direct call still works.
Holds in ETH and priced tokens: $0, users' funds (this address)
Activity: 7 transactions in 90 days
Upgradeable: no
Code: bytecode (https://etherscan.io/address/0x23bff4f3bbd5d1d3f20b9d105798853b723e4e7e#code)

Why this severity: Only signed approval is lost: holders can still call approve, and no one holds LP tokens today.

What happens: This CharterSwap UNI/WETH pair's LP token accepts an ECDSA permit and reverts unless the signer recovers to the owner named in the call. A holder whose account takes real code loses permit but can still call approve; an EIP-7702 delegation keeps working. Only the 1,000 locked units exist.

What the team can do: Tell liquidity providers to approve spenders with a direct approve call once their accounts take real code.

Evidence:
- [permit](https://etherscan.io/address/0x23bff4f3bbd5d1d3f20b9d105798853b723e4e7e#code) with a signature that does not recover to the owner reverts with INVALID_SIGNATURE; a direct approve from the owner succeeds.

# Sentences of What happens

- what-1: This CharterSwap UNI/WETH pair's LP token accepts an ECDSA permit and reverts unless the signer recovers to the owner named in the call.  (checks: permit, pair, selpermit)
- what-2: A holder whose account takes real code loses permit but can still call approve; an EIP-7702 delegation keeps working. Only the 1,000 locked units exist.  (checks: approve, supply, burned)

# Other parts and their checks

- evidence-1: checks permit, approve
- justification: checks permit, approve, supply, burned
- action: checks approve
- whose (users): checks permit, approve
- pattern PQ-19, severity INFORMATIONAL, impact liveness, evidence level bytecode

# The author's checks, as run

- [ok] permit: permit reverts when the signature does not recover to the named owner
    {"call": "0x23bff4f3bbd5d1d3f20b9d105798853b723e4e7e", "fn": "permit(address,address,uint256,uint256,uint8,bytes32,bytes32)", "args": ["0x1111111111111111111111111111111111111111", "0x2222222222222222222222222222222222222222", "1", "99999999999", "27", "0x1111111111111111111111111111111111111111111111111111111111111111", "0x2222222222222222222222222222222222222222222222222222222222222222"], "reverts_with": "CharterSwap: INVALID_SIGNATURE"}
    found: reverted (eth_call: {'code': 3, 'message': 'execution reverted: CharterSwap: INVALID_SIGNATURE', 'data': '0x08c379a0000000000000000000000000000000000000000000000000000000)
- [ok] approve: a holder can set an allowance by calling approve directly
    {"call": "0x23bff4f3bbd5d1d3f20b9d105798853b723e4e7e", "fn": "approve(address,uint256)(bool)", "args": ["0x2222222222222222222222222222222222222222", "1"], "from": "0x1111111111111111111111111111111111111111", "is": "true"}
    found: True
- [ok] selpermit: the code has a permit function
    {"selector": "0x23bff4f3bbd5d1d3f20b9d105798853b723e4e7e", "fn": "permit(address,address,uint256,uint256,uint8,bytes32,bytes32)"}
    found: 0xd505accf present
- [ok] nofl: the code never asks a signer through ERC-1271
    {"selector": "0x23bff4f3bbd5d1d3f20b9d105798853b723e4e7e", "fn": "isValidSignature(bytes32,bytes)", "absent": true}
    found: 0x1626ba7e absent
- [ok] pair: token0 is UNI
    {"call": "0x23bff4f3bbd5d1d3f20b9d105798853b723e4e7e", "fn": "token0()(address)", "is": "0x1f9840a85d5aF5bf1D1762F925BDADdC4201F984"}
    found: 0x1f9840a85d5af5bf1d1762f925bdaddc4201f984
- [ok] name: the token's name
    {"call": "0x23bff4f3bbd5d1d3f20b9d105798853b723e4e7e", "fn": "name()(string)", "is": "CharterSwap LP Token"}
    found: CharterSwap LP Token
- [ok] supply: only 1,000 LP units exist
    {"call": "0x23bff4f3bbd5d1d3f20b9d105798853b723e4e7e", "fn": "totalSupply()(uint256)", "is": "1000"}
    found: 1000
- [ok] burned: all of them are the minimum locked at the zero address
    {"call": "0x23bff4f3bbd5d1d3f20b9d105798853b723e4e7e", "fn": "balanceOf(address)(uint256)", "args": ["0x0000000000000000000000000000000000000000"], "is": "1000"}
    found: 1000

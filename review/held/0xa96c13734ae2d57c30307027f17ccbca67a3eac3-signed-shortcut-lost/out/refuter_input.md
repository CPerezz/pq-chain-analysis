# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · candidate  (as of 2026-11-18)
Gyroscope USDC/USDT pool token permit stops for holders with real code

Contract: unnamed 0xa96c13734ae2d57c30307027f17ccbca67a3eac3
Found by: eip-8151-impact · A signed shortcut (a permit, a signed order, a relayed call) stops working for an account with real code; the direct call still works.
Holds in ETH and priced tokens: $0 (this address)
Activity: 3,301 transactions in 90 days
Upgradeable: not established
Code: decompiled (code/0xb48a8a076ef948722e6ce9f9b0942392c3cfe74ce0dc2c3cd827eaaa397fd9f1.sol)

Why this severity: Only a holder whose account takes real code loses permit; approve by direct call stays open.

What happens: This Balancer pool token for USDC and USDT accepts a signed permit, checked with ECDSA against the holder. A holder whose account takes real code loses permit but can still call approve itself. At the block, nobody holds its tokens beyond the minimum locked at the zero address.

What the team can do: Tell holders to call approve directly once their accounts take real code; an EIP-7702 delegation keeps permit working.

Evidence:
- The [contract code](https://etherscan.io/address/0xa96c13734ae2d57c30307027f17ccbca67a3eac3#code) has permit; it recovers the signer with ecrecover and requires it to equal the owner.
- The same [code](https://etherscan.io/address/0xa96c13734ae2d57c30307027f17ccbca67a3eac3#code) has approve, which a holder calls without a signature.

# Sentences of What happens

- what-1: This Balancer pool token for USDC and USDT accepts a signed permit, checked with ECDSA against the holder.  (checks: name, vault, permit-sel, ecrecover-owner)
- what-2: A holder whose account takes real code loses permit but can still call approve itself.  (checks: ecrecover-owner, approve-sel)
- what-3: At the block, nobody holds its tokens beyond the minimum locked at the zero address.  (checks: supply, zero-bal)

# Other parts and their checks

- evidence-1: checks permit-sel, ecrecover-owner
- evidence-2: checks approve-sel
- justification: checks permit-sel, ecrecover-owner, approve-sel
- action: checks approve-sel, ecrecover-owner
- pattern PQ-19, severity INFORMATIONAL, impact liveness, evidence level bytecode

# The author's checks, as run

- [ok] name: the token's on-chain name is a Gyroscope E-CLP pool for USDC and USDT
    {"call": "0xa96c13734ae2d57c30307027f17ccbca67a3eac3", "fn": "name()(string)", "is": "Gyroscope ECLP USDC/USDT"}
    found: Gyroscope ECLP USDC/USDT
- [ok] vault: the pool belongs to the Balancer V2 Vault
    {"call": "0xa96c13734ae2d57c30307027f17ccbca67a3eac3", "fn": "getVault()(address)", "is": "0xBA12222222228d8Ba445958a75a0704d566BF2C8"}
    found: 0xba12222222228d8ba445958a75a0704d566bf2c8
- [ok] permit-sel: the code has permit
    {"selector": "0xa96c13734ae2d57c30307027f17ccbca67a3eac3", "fn": "permit(address,address,uint256,uint256,uint8,bytes32,bytes32)"}
    found: 0xd505accf present
- [ok] approve-sel: the code has approve, a direct call by the holder
    {"selector": "0xa96c13734ae2d57c30307027f17ccbca67a3eac3", "fn": "approve(address,uint256)"}
    found: 0x095ea7b3 present
- [ok] ecrecover-owner: the precompile call with all gas, then the recovered address must be nonzero and equal to the owner, else revert
    {"bytecode": "0xa96c13734ae2d57c30307027f17ccbca67a3eac3", "has": "5afa1580156115a3573d6000803e3d6000fd5b5050604051601f19015191506115e590506001600160a01b038216158015906115dd57508b6001600160a01b0316826001600160a01b0316145b6101f861192a56"}
    found: present in 16,803 bytes
- [ok] no-1271: the code never asks a holder through ERC-1271
    {"selector": "0xa96c13734ae2d57c30307027f17ccbca67a3eac3", "fn": "isValidSignature(bytes32,bytes)", "absent": true}
    found: 0x1626ba7e absent
- [ok] supply: the total supply is 1e6 wei
    {"call": "0xa96c13734ae2d57c30307027f17ccbca67a3eac3", "fn": "totalSupply()(uint256)", "is": "1000000"}
    found: 1000000
- [ok] zero-bal: the whole supply is the minimum held by the zero address
    {"call": "0xa96c13734ae2d57c30307027f17ccbca67a3eac3", "fn": "balanceOf(address)(uint256)", "args": ["0x0000000000000000000000000000000000000000"], "is": "1000000"}
    found: 1000000
- [ok] paused: the pool is not paused
    {"call": "0xa96c13734ae2d57c30307027f17ccbca67a3eac3", "fn": "getPausedState()(bool,uint256,uint256)", "is": ["false", "1790020583", "1790020583"]}
    found: False, 1790020583, 1790020583

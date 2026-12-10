# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · candidate  (as of 2026-11-18)
SynapX token holders lose permit once their accounts take real code

Contract: unnamed 0x3ba2dc13acdcc37ffc53fae08e5f09a1af349d1f
Found by: eip-8151-impact · A signed shortcut (a permit, a signed order, a relayed call) stops working for an account with real code; the direct call still works.
Holds in ETH and priced tokens: $0 (this address)
Activity: 0 transactions in 90 days
Upgradeable: no
Code: bytecode (https://etherscan.io/address/0x3ba2dc13acdcc37ffc53fae08e5f09a1af349d1f#code)

Why this severity: Permit stops working for a holder whose account takes real code; approve by direct call still works.

What happens: The SynapX token lets a holder approve a spender by a permit that must recover to the holder. A holder whose account takes real code loses permit and keeps approve by direct call; an EIP-7702 delegation keeps working. Its mining pool still holds the whole supply.

What the team can do: Tell holders to use approve, not permit, once their accounts take real code; an EIP-7702 delegation keeps permit working.

Evidence:
- The [token's code](https://etherscan.io/address/0x3ba2dc13acdcc37ffc53fae08e5f09a1af349d1f#code) recovers the permit signer with ecrecover and requires it to equal the owner; it has no ERC-1271 check.
- The [mining pool](https://etherscan.io/address/0xdf62d2f04f5b8d55d46817a7d91aa6ed8c51a28a) holds the whole supply and has distributed none of it.

# Sentences of What happens

- what-1: The SynapX token lets a holder approve a spender by a permit that must recover to the holder.  (checks: permit-sel, recover, match, name)
- what-2: A holder whose account takes real code loses permit and keeps approve by direct call; an EIP-7702 delegation keeps working.  (checks: approve-direct, no1271, approve-sel)
- what-3: Its mining pool still holds the whole supply.  (checks: supply, pool-bal, pool-token, pool-dist, pool-code)

# Other parts and their checks

- evidence-1: checks recover, match, no1271
- evidence-2: checks supply, pool-bal, pool-dist, pool-token
- justification: checks recover, match, approve-direct, no1271
- action: checks approve-direct, permit-sel, approve-sel
- pattern PQ-19, severity INFORMATIONAL, impact liveness, evidence level bytecode

# The author's checks, as run

- [ok] permit-sel: the token has permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
    {"selector": "0x3ba2dc13acdcc37ffc53fae08e5f09a1af349d1f", "fn": "permit(address,address,uint256,uint256,uint8,bytes32,bytes32)"}
    found: 0xd505accf present
- [ok] approve-sel: the token has approve(address,uint256)
    {"selector": "0x3ba2dc13acdcc37ffc53fae08e5f09a1af349d1f", "fn": "approve(address,uint256)"}
    found: 0x095ea7b3 present
- [ok] recover: permit calls the ecrecover precompile (address 1) forwarding all gas
    {"bytecode": "0x3ba2dc13acdcc37ffc53fae08e5f09a1af349d1f", "has": "60015afa"}
    found: present in 3,136 bytes
- [ok] match: permit reverts when the recovered address is zero or differs from the owner argument
    {"bytecode": "0x3ba2dc13acdcc37ffc53fae08e5f09a1af349d1f", "has": "5f5116801561034e570361034e57"}
    found: present in 3,136 bytes
- [ok] approve-direct: approve calls the same internal approve routine with the caller as owner
    {"bytecode": "0x3ba2dc13acdcc37ffc53fae08e5f09a1af349d1f", "has": "6024359033610aa456"}
    found: present in 3,136 bytes
- [ok] no1271: the code has no ERC-1271 isValidSignature selector
    {"bytecode": "0x3ba2dc13acdcc37ffc53fae08e5f09a1af349d1f", "has": "1626ba7e", "absent": true}
    found: absent in 3,136 bytes
- [ok] name: the token's name is SynapXToken
    {"call": "0x3ba2dc13acdcc37ffc53fae08e5f09a1af349d1f", "fn": "name()(string)", "is": "SynapXToken"}
    found: SynapXToken
- [ok] supply: the total supply is 1e27 units
    {"call": "0x3ba2dc13acdcc37ffc53fae08e5f09a1af349d1f", "fn": "totalSupply()(uint256)", "is": "1000000000000000000000000000"}
    found: 1000000000000000000000000000
- [ok] pool-bal: the mining pool holds the whole supply
    {"call": "0x3ba2dc13acdcc37ffc53fae08e5f09a1af349d1f", "fn": "balanceOf(address)(uint256)", "args": ["0xdf62d2f04f5b8d55d46817a7d91aa6ed8c51a28a"], "is": "1000000000000000000000000000"}
    found: 1000000000000000000000000000
- [ok] pool-token: the mining pool pays out this token
    {"call": "0xdf62d2f04f5b8d55d46817a7d91aa6ed8c51a28a", "fn": "token()(address)", "is": "0x3ba2dc13acdcc37ffc53fae08e5f09a1af349d1f"}
    found: 0x3ba2dc13acdcc37ffc53fae08e5f09a1af349d1f
- [ok] pool-dist: the mining pool has distributed no tokens
    {"call": "0xdf62d2f04f5b8d55d46817a7d91aa6ed8c51a28a", "fn": "tokensDistributed()(uint256)", "is": "0"}
    found: 0
- [ok] pool-code: the mining pool is a contract
    {"code": "0xdf62d2f04f5b8d55d46817a7d91aa6ed8c51a28a", "is": "contract"}
    found: contract, 8,553 bytes

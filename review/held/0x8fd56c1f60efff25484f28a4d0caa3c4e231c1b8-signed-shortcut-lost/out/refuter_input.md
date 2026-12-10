# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · candidate  (as of 2026-11-18)
UNICORN holders whose accounts take real code lose permit, keep approve

Contract: unnamed 0x8fd56c1f60efff25484f28a4d0caa3c4e231c1b8
Found by: eip-8151-impact · A signed shortcut (a permit, a signed order, a relayed call) stops working for an account with real code; the direct call still works.
Holds in ETH and priced tokens: $0 (this address)
Activity: 2 transactions in 90 days
Upgradeable: no
Code: bytecode (https://etherscan.io/address/0x8fd56c1f60efff25484f28a4d0caa3c4e231c1b8#code)

Why this severity: Only the signed shortcut is lost: a holder can still approve by a direct call, so nothing is locked.

What happens: This UNICORN token lets a holder approve a spender with an ECDSA-signed permit or by calling approve itself. A holder whose account takes real code no longer passes the permit check; an EIP-7702 delegation keeps working, and approve still works.

What the team can do: Tell holders that permit stops working once their accounts take real code, and that they can still call approve themselves.

Evidence:
- [The code](https://etherscan.io/address/0x8fd56c1f60efff25484f28a4d0caa3c4e231c1b8#code) accepts a permit only if the signature recovers to the holder, with no ERC-1271 path; approve sets the caller's allowance.

# Sentences of What happens

- what-1: This UNICORN token lets a holder approve a spender with an ECDSA-signed permit or by calling approve itself.  (checks: name, permit-sel, typehash, recover, approve-sel, approve-direct)
- what-2: A holder whose account takes real code no longer passes the permit check; an EIP-7702 delegation keeps working, and approve still works.  (checks: recover, invalid, no-1271, approve-direct)

# Other parts and their checks

- evidence-1: checks recover, invalid, no-1271, approve-direct
- justification: checks recover, approve-direct
- action: checks recover, no-1271, approve-direct
- pattern PQ-19, severity INFORMATIONAL, impact liveness, evidence level bytecode

# The author's checks, as run

- [ok] name: the token is named UNICORN
    {"call": "0x8fd56c1f60efff25484f28a4d0caa3c4e231c1b8", "fn": "name()(string)", "is": "UNICORN"}
    found: UNICORN
- [ok] permit-sel: the token has an EIP-2612 permit function
    {"selector": "0x8fd56c1f60efff25484f28a4d0caa3c4e231c1b8", "fn": "permit(address,address,uint256,uint256,uint8,bytes32,bytes32)"}
    found: 0xd505accf present
- [ok] approve-sel: the token has an approve function
    {"selector": "0x8fd56c1f60efff25484f28a4d0caa3c4e231c1b8", "fn": "approve(address,uint256)"}
    found: 0x095ea7b3 present
- [ok] typehash: permit hashes the EIP-2612 Permit typehash
    {"bytecode": "0x8fd56c1f60efff25484f28a4d0caa3c4e231c1b8", "has": "7f6e71edae12b1b97f4d1f60370fef10105fa2faae0126114a169c64845d6126c9"}
    found: present in 2,702 bytes
- [ok] recover: permit calls the recovery precompile with all remaining gas and requires the recovered address to be non-zero and equal to the owner
    {"bytecode": "0x8fd56c1f60efff25484f28a4d0caa3c4e231c1b8", "has": "5afa1580156106b8573d5f803e3d5ffd5b5050604051601f1901519150506001600160a01b038116158015906106ee5750876001600160a01b0316816001600160a01b0316145b61072b"}
    found: present in 2,702 bytes
- [ok] invalid: a failed signer check reverts with INVALID_SIGNER
    {"bytecode": "0x8fd56c1f60efff25484f28a4d0caa3c4e231c1b8", "has": "6d24a72b20a624a22fa9a4a3a722a960911b"}
    found: present in 2,702 bytes
- [ok] no-1271: the code never asks a holder through ERC-1271
    {"bytecode": "0x8fd56c1f60efff25484f28a4d0caa3c4e231c1b8", "has": "631626ba7e", "absent": true}
    found: absent in 2,702 bytes
- [ok] approve-direct: approve writes the caller's allowance for the spender with no other condition
    {"bytecode": "0x8fd56c1f60efff25484f28a4d0caa3c4e231c1b8", "has": "335f8181526004602090815260408083206001600160a01b0387168085529252808320859055"}
    found: present in 2,702 bytes
- [ok] no-proxy: the EIP-1967 implementation slot is empty
    {"storage": "0x8fd56c1f60efff25484f28a4d0caa3c4e231c1b8", "slot": "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc", "is": 0}
    found: 0x0000000000000000000000000000000000000000000000000000000000000000
- [ok] supply: one billion tokens are in supply
    {"call": "0x8fd56c1f60efff25484f28a4d0caa3c4e231c1b8", "fn": "totalSupply()(uint256)", "is": "1000000000000000000000000000"}
    found: 1000000000000000000000000000

# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · candidate  (as of 2026-11-18)
Account's signed operations stop if its fixed owner takes real code

Contract: unnamed 0xc2cb7bce682af8ad9e1e1c1dec183a0902456482
Found by: eip-8151-impact · A signed shortcut (a permit, a signed order, a relayed call) stops working for an account with real code; the direct call still works.
Holds in ETH and priced tokens: $0 (this address)
Activity: 14 transactions in 90 days
Upgradeable: no
Code: decompiled (code/0x4e3d20eda3dd734f24f27f4edc19de47c778b86e0789bf18f0ef3ce552f59d5f.sol)

Why this severity: Breaks only if the owner moves to real code, and the owner can still run the same calls by calling execute directly.

What happens: This ERC-4337 account accepts a user operation only when its ECDSA signature recovers to the owner fixed in its code. If the owner takes real code, signed operations stop (an EIP-7702 delegation keeps working); the owner can still call execute directly and reach the 0.0016 ETH deposit.

What the team can do: Before moving the owner to real code, make sure its new code can call execute here directly.

Evidence:
- [The account's code](https://etherscan.io/address/0xc2cb7bce682af8ad9e1e1c1dec183a0902456482#code) lets execute run when the caller is the EntryPoint or the owner, and recovers the signature in validateUserOp.

# Sentences of What happens

- what-1: This ERC-4337 account accepts a user operation only when its ECDSA signature recovers to the owner fixed in its code.  (checks: recover, owner)
- what-2: If the owner takes real code, signed operations stop (an EIP-7702 delegation keeps working); the owner can still call execute directly and reach the 0.0016 ETH deposit.  (checks: recover, exec, call, deposit)

# Other parts and their checks

- evidence-1: checks exec, recover
- justification: checks recover, exec, owner, ocode
- action: checks exec, execsel, owner
- pattern PQ-19, severity INFORMATIONAL, impact liveness, evidence level bytecode

# The author's checks, as run

- [ok] recover: the signature is recovered with the precompile and compared with the constant owner 0xb451...
    {"bytecode": "0xc2cb7bce682af8ad9e1e1c1dec183a0902456482", "has": "51602081039080840390855afa158015610280573d5f803e3d5ffd5b5050506020604051035190507f000000000000000000000000b451d93eb2d08c08cf75fc7add154d2e4347d78d73ffffffffffffffffffffffffffffffffffffffff168173ffffff"}
    found: present in 2,724 bytes
- [ok] exec: execute runs when the caller is EntryPoint v0.8 or the owner
    {"bytecode": "0xc2cb7bce682af8ad9e1e1c1dec183a0902456482", "has": "0000000000000000000000004337084d9e255ff0702461cf8895ce9e3b5ff10873ffffffffffffffffffffffffffffffffffffffff163373ffffffffffffffffffffffffffffffffffffffff16148061046157507f000000000000000000000000b451d93eb2d08c08cf75fc7add154d2e4347d78d73ffffffffffffffffffffffffffffffffffffffff163373ffffffffffffffffffffffffffffffffffffffff16145b6104a05760"}
    found: present in 2,724 bytes
- [ok] call: execute makes the call with value and data, forwarding all gas
    {"bytecode": "0xc2cb7bce682af8ad9e1e1c1dec183a0902456482", "has": "5f6040518083038185875af19250"}
    found: present in 2,724 bytes
- [ok] execsel: execute is in the dispatcher
    {"selector": "0xc2cb7bce682af8ad9e1e1c1dec183a0902456482", "fn": "execute(address,uint256,bytes)"}
    found: 0xb61d27f6 present
- [ok] owner: the owner is 0xb451...
    {"call": "0xc2cb7bce682af8ad9e1e1c1dec183a0902456482", "fn": "owner()(address)", "is": "0xb451d93eb2d08c08cf75fc7add154d2e4347d78d"}
    found: 0xb451d93eb2d08c08cf75fc7add154d2e4347d78d
- [ok] ocode: the owner has no code at the block
    {"code": "0xb451d93eb2d08c08cf75fc7add154d2e4347d78d", "is": "empty"}
    found: empty, 0 bytes
- [ok] deposit: the account has 0.0016 ETH deposited at EntryPoint v0.8
    {"call": "0x4337084d9e255ff0702461cf8895ce9e3b5ff108", "fn": "balanceOf(address)(uint256)", "args": ["0xc2cb7bce682af8ad9e1e1c1dec183a0902456482"], "is": "1593131600000000"}
    found: 1593131600000000

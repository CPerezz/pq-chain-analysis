# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · candidate  (as of 2026-11-18)
CALL holders whose accounts take real code lose permit

Contract: unnamed 0xbca556ea0dac44d8236fbc55d36a7fc849c01aff
Found by: eip-8151-impact · A signed shortcut (a permit, a signed order, a relayed call) stops working for an account with real code; the direct call still works.
Holds in ETH and priced tokens: $0 (this address)
Activity: 0 transactions in 90 days
Upgradeable: no
Code: bytecode (https://etherscan.io/address/0xbca556ea0dac44d8236fbc55d36a7fc849c01aff#code)

Why this severity: A holder loses only the signed way, and only by moving its account to real code; the direct approve still works.

What happens: The CALL token lets a holder approve a spender with an ECDSA-signed permit or by calling approve itself. A holder whose account takes real code loses permit; approve stays open to that account, and an EIP-7702 delegation keeps working. Its supply is 1,000,000,000 CALL at the block.

What the team can do: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.

Evidence:
- [The deployed code](https://etherscan.io/address/0xbca556ea0dac44d8236fbc55d36a7fc849c01aff#code) (unverified) has permit and approve, and no ERC-1271 selector.
- [permit](https://etherscan.io/address/0xbca556ea0dac44d8236fbc55d36a7fc849c01aff#code) recovers the signer and reverts with ERC20Permit: invalid signature unless it is the owner; [approve](https://etherscan.io/address/0xbca556ea0dac44d8236fbc55d36a7fc849c01aff#code) sets the caller's own allowance without a signature.
- [The token](https://etherscan.io/token/0xbca556ea0dac44d8236fbc55d36a7fc849c01aff#balances) has a supply of 1,000,000,000 CALL at the block.

# Sentences of What happens

- what-1: The CALL token lets a holder approve a spender with an ECDSA-signed permit or by calling approve itself.  (checks: symbol, permit-fn, approve-fn, permit-ok, permit-wrong-owner)
- what-2: A holder whose account takes real code loses permit; approve stays open to that account, and an EIP-7702 delegation keeps working.  (checks: no-1271, no-1271-legacy, approve-ok, permit-wrong-owner, eip)
- what-3: Its supply is 1,000,000,000 CALL at the block.  (checks: supply, symbol)

# Other parts and their checks

- evidence-1: checks code, permit-fn, approve-fn, no-1271, no-1271-legacy
- evidence-2: checks permit-ok, permit-wrong-owner, invalid-sig, approve-ok, typehash, precompile
- evidence-3: checks supply, symbol
- justification: checks permit-wrong-owner, approve-fn, no-1271
- action: checks permit-fn, approve-fn, no-1271, permit-ok
- pattern PQ-19, severity INFORMATIONAL, impact liveness, evidence level bytecode

# The author's checks, as run

- [ok] code: this address runs 9,293 bytes of code at the block
    {"code": "0xbca556ea0dac44d8236fbc55d36a7fc849c01aff", "is": "contract", "bytes": 9293}
    found: contract, 9,293 bytes
- [ok] permit-fn: the code has permit, which takes the holder's signature
    {"selector": "0xbca556ea0dac44d8236fbc55d36a7fc849c01aff", "fn": "permit(address,address,uint256,uint256,uint8,bytes32,bytes32)"}
    found: 0xd505accf present
- [ok] approve-fn: the code has a direct approve for the holder
    {"selector": "0xbca556ea0dac44d8236fbc55d36a7fc849c01aff", "fn": "approve(address,uint256)"}
    found: 0x095ea7b3 present
- [ok] no-1271: the code holds no ERC-1271 isValidSignature selector
    {"selector": "0xbca556ea0dac44d8236fbc55d36a7fc849c01aff", "fn": "isValidSignature(bytes32,bytes)", "absent": true}
    found: 0x1626ba7e absent
- [ok] no-1271-legacy: the code holds no legacy isValidSignature selector
    {"selector": "0xbca556ea0dac44d8236fbc55d36a7fc849c01aff", "fn": "isValidSignature(bytes,bytes)", "absent": true}
    found: 0x20c13b0b absent
- [ok] typehash: the code holds the EIP-2612 Permit typehash
    {"bytecode": "0xbca556ea0dac44d8236fbc55d36a7fc849c01aff", "has": "6e71edae12b1b97f4d1f60370fef10105fa2faae0126114a169c64845d6126c9"}
    found: present in 9,293 bytes
- [ok] precompile: the recovery calls address 1 with all remaining gas (GAS before STATICCALL)
    {"bytecode": "0xbca556ea0dac44d8236fbc55d36a7fc849c01aff", "has": "6000600187878787604051600081526020016040526040516112939493929190612239565b6020604051602081039080840390855afa"}
    found: present in 9,293 bytes
- [ok] invalid-sig: the code holds the reason permit reverts with when the signer is not the owner
    {"bytecode": "0xbca556ea0dac44d8236fbc55d36a7fc849c01aff", "has": "45524332305065726d69743a20696e76616c6964207369676e6174757265"}
    found: present in 9,293 bytes
- [ok] permit-ok: a valid permit for an EOA holder succeeds whoever sends it
    {"call": "0xbca556ea0dac44d8236fbc55d36a7fc849c01aff", "data": "0xd505accf0000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000003e80000000000000000000000000000000000000000000000000000000077359400000000000000000000000000000000000000000000000000000000000000001be8ed032327128f732148cd117da4f466c39d979fd4a5ff9283d24bff8c666b2219da58a36d7cc2ad390a0337644e824202ebbc59d660d6fc6759f4e3eee56c96", "from": "0x0000000000000000000000000000000000000002", "is": ""}
    found: 0x
- [ok] permit-wrong-owner: permit refuses a signature whose recovered address is not the owner
    {"call": "0xbca556ea0dac44d8236fbc55d36a7fc849c01aff", "data": "0xd505accf0000000000000000000000000000000000000000000000000000000000000003000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000003e80000000000000000000000000000000000000000000000000000000077359400000000000000000000000000000000000000000000000000000000000000001be8ed032327128f732148cd117da4f466c39d979fd4a5ff9283d24bff8c666b2219da58a36d7cc2ad390a0337644e824202ebbc59d660d6fc6759f4e3eee56c96", "from": "0x0000000000000000000000000000000000000002", "reverts_with": "ERC20Permit: invalid signature"}
    found: reverted (eth_call: {'data': '0x08c379a00000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000001e45)
- [ok] approve-ok: approve sets the caller's own allowance with no signature
    {"call": "0xbca556ea0dac44d8236fbc55d36a7fc849c01aff", "fn": "approve(address,uint256)(bool)", "args": ["0x000000000000000000000000000000000000dEaD", 1], "from": "0x7E5F4552091A69125d5DfCb7b8C2659029395Bdf", "is": true}
    found: True
- [ok] symbol: the token's symbol is CALL
    {"call": "0xbca556ea0dac44d8236fbc55d36a7fc849c01aff", "fn": "symbol()(string)", "is": "CALL"}
    found: CALL
- [ok] supply: the token's supply is non-zero at the block
    {"call": "0xbca556ea0dac44d8236fbc55d36a7fc849c01aff", "fn": "totalSupply()(uint256)", "is": "1000000000000000000000000000"}
    found: 1000000000000000000000000000
- [ok] zero-balance: no tokens sit at the zero address
    {"call": "0xbca556ea0dac44d8236fbc55d36a7fc849c01aff", "fn": "balanceOf(address)(uint256)", "args": ["0x0000000000000000000000000000000000000000"], "is": "0"}
    found: 0
- [ok] domain: permit's EIP-712 domain separator at the block
    {"call": "0xbca556ea0dac44d8236fbc55d36a7fc849c01aff", "fn": "DOMAIN_SEPARATOR()(bytes32)", "is": "0xffb8717cc9c4e02261d489c35ab1657a02c99ffa82da68e0d38dcc2588f39a1e"}
    found: 0xffb8717cc9c4e02261d489c35ab1657a02c99ffa82da68e0d38dcc2588f39a1e
- [ok] nonce: the signing account's permit nonce is 0 at the block
    {"call": "0xbca556ea0dac44d8236fbc55d36a7fc849c01aff", "fn": "nonces(address)(uint256)", "args": ["0x7E5F4552091A69125d5DfCb7b8C2659029395Bdf"], "is": "0"}
    found: 0
- [skip] eip: ecrecover returns nothing for an account with real code; a 7702 delegation still recovers
    {"ref": "https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md"}
    found: a written record, not re-run
- [ok] baked: the code carries this address as a constant
    {"bytecode": "0xbca556ea0dac44d8236fbc55d36a7fc849c01aff", "has": "bca556ea0dac44d8236fbc55d36a7fc849c01aff"}
    found: present in 9,293 bytes

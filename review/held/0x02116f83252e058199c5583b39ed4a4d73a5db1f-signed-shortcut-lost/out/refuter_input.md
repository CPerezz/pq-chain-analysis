# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · candidate  (as of 2026-11-18)
Share token holders lose permit once their account takes real code

Contract: unnamed 0x02116f83252e058199c5583b39ed4a4d73a5db1f
Found by: eip-8151-impact · A signed shortcut (a permit, a signed order, a relayed call) stops working for an account with real code; the direct call still works.
Holds in ETH and priced tokens: $0 (this address)
Activity: 0 transactions in 90 days
Upgradeable: no
Code: bytecode (https://etherscan.io/address/0x02116f83252e058199c5583b39ed4a4d73a5db1f#code)

Why this severity: A holder who moves to real code loses permit; approve by direct call sets the same allowance.

What happens: This clone is a pool's share token, LP-TSC-USDC, with supply outstanding. Its permit takes only an ECDSA signature that recovers to the owner; no flag or pause guards it, so it is live. A holder whose account takes real code loses permit and keeps approve; an EIP-7702 delegation still works.

What the team can do: Tell holders that permit stops once their account takes real code and that approve by direct call still works.

Evidence:
- The [implementation's code](https://etherscan.io/address/0x36b8a09751085d1a669fda1bf08d17e61ad490c9#code) recovers the permit signer with ecrecover, requires it to equal the owner and has no ERC-1271 call.
- The [token](https://etherscan.io/address/0x02116f83252e058199c5583b39ed4a4d73a5db1f#code) is a 45-byte clone of that code with supply outstanding; a holder with no code holds part of it.
- approve in the [same code](https://etherscan.io/address/0x36b8a09751085d1a669fda1bf08d17e61ad490c9#code) sets the caller's own allowance by a direct call, with no signature.

# Sentences of What happens

- what-1: This clone is a pool's share token, LP-TSC-USDC, with supply outstanding.  (checks: clone-code, clone-size, symbol, pool, pool-gate, supply, holder)
- what-2: Its permit takes only an ECDSA signature that recovers to the owner; no flag or pause guards it, so it is live.  (checks: permit-fn, permit-body, permit-owner, ecrecover, no-1271, no-1271-shifted, domain)
- what-3: A holder whose account takes real code loses permit and keeps approve; an EIP-7702 delegation still works.  (checks: permit-owner, no-1271, no-1271-shifted, approve-fn, approve-body)

# Other parts and their checks

- evidence-1: checks impl-size, permit-fn, permit-body, permit-owner, ecrecover, no-1271, no-1271-shifted
- evidence-2: checks clone-code, clone-size, supply, holder, holder-eoa
- evidence-3: checks approve-fn, approve-body, permit-approve
- justification: checks permit-owner, no-1271, no-1271-shifted, approve-body
- action: checks permit-owner, approve-fn, approve-body
- pattern PQ-19, severity INFORMATIONAL, impact liveness, evidence level bytecode

# The author's checks, as run

- [ok] clone-code: the token's code is the EIP-1167 clone pattern that forwards every call to 0x36b8a09751085d1a669fda1bf08d17e61ad490c9
    {"bytecode": "0x02116f83252e058199c5583b39ed4a4d73a5db1f", "has": "363d3d373d3d3d363d7336b8a09751085d1a669fda1bf08d17e61ad490c95af43d82803e903d91602b57fd5bf3"}
    found: present in 45 bytes
- [ok] clone-size: the token's code is 45 bytes, the clone pattern and nothing else
    {"code": "0x02116f83252e058199c5583b39ed4a4d73a5db1f", "is": "contract", "bytes": 45}
    found: contract, 45 bytes
- [ok] impl-size: the implementation holds 6,369 bytes of code at the block
    {"code": "0x36b8a09751085d1a669fda1bf08d17e61ad490c9", "is": "contract", "bytes": 6369}
    found: contract, 6,369 bytes
- [ok] permit-fn: the implementation's dispatcher has the EIP-2612 permit function
    {"selector": "0x36b8a09751085d1a669fda1bf08d17e61ad490c9", "fn": "permit(address,address,uint256,uint256,uint8,bytes32,bytes32)"}
    found: 0xd505accf present
- [ok] permit-body: permit's whole body: deadline, the owner's nonce, the stored domain separator, recovery, the owner match, the allowance write
    {"bytecode": "0x36b8a09751085d1a669fda1bf08d17e61ad490c9", "has": "5b834211156109bc5760405162461bcd60e51b815260206004820152601d60248201527f45524332305065726d69743a206578706972656420646561646c696e6500000060448201526064016105aa565b6001600160a01b038716600090815260096020526040812080547f6e71edae12b1b97f4d1f60370fef10105fa2faae0126114a169c64845d6126c9918a918a918a919086610a0983611865565b909155506040805160208101969096526001600160a01b0394851690860152929091166060840152608083015260a082015260c0810186905260e0016040516020818303038152906040528051906020012090506000610aa68260085460405161190160f01b6020820152602281019190915260428101829052600090606201604051602081830303815290604052805190602001209050919050565b90506000610ab682878787611192565b9050896001600160a01b0316816001600160a01b031614610b195760405162461bcd60e51b815260206004820152601e60248201527f45524332305065726d69743a20696e76616c6964207369676e6174757265000060448201526064016105aa565b610b248a8a8a610dee565b5050505050505050505056"}
    found: present in 6,369 bytes
- [ok] permit-owner: permit goes on only when the address recovered from (v, r, s) equals the owner argument
    {"bytecode": "0x36b8a09751085d1a669fda1bf08d17e61ad490c9", "has": "610ab682878787611192565b9050896001600160a01b0316816001600160a01b031614610b1957"}
    found: present in 6,369 bytes
- [ok] permit-approve: after the match permit calls the allowance writer at 0x0dee with the owner, the spender and the value
    {"bytecode": "0x36b8a09751085d1a669fda1bf08d17e61ad490c9", "has": "5b610b248a8a8a610dee56"}
    found: present in 6,369 bytes
- [ok] ecrecover: the recovery is a static call to precompile 1 (ecrecover) that forwards all gas
    {"bytecode": "0x36b8a09751085d1a669fda1bf08d17e61ad490c9", "has": "60019060a0016020604051602081039080840390855afa"}
    found: present in 6,369 bytes
- [ok] no-1271: the code does not hold the ERC-1271 selector, so it never asks a signer that is a contract
    {"bytecode": "0x36b8a09751085d1a669fda1bf08d17e61ad490c9", "has": "1626ba7e", "absent": true}
    found: absent in 6,369 bytes
- [ok] no-1271-shifted: nor the form some compilers emit, 0x0b135d3f shifted left one bit
    {"bytecode": "0x36b8a09751085d1a669fda1bf08d17e61ad490c9", "has": "0b135d3f", "absent": true}
    found: absent in 6,369 bytes
- [ok] approve-fn: the implementation's dispatcher has approve
    {"selector": "0x36b8a09751085d1a669fda1bf08d17e61ad490c9", "fn": "approve(address,uint256)"}
    found: 0x095ea7b3 present
- [ok] approve-body: approve calls the same allowance writer at 0x0dee with the caller as owner
    {"bytecode": "0x36b8a09751085d1a669fda1bf08d17e61ad490c9", "has": "5b6000336104bc818585610dee56"}
    found: present in 6,369 bytes
- [ok] pool-gate: mint and burn revert with 'HashflowERC20: Token can only be minted / burned by the pool' for other callers
    {"bytecode": "0x36b8a09751085d1a669fda1bf08d17e61ad490c9", "has": "48617368666c6f7745524332303a20546f6b656e2063616e206f6e6c79206265"}
    found: present in 6,369 bytes
- [ok] pool: the pool named in the clone's constructor is authorised to mint and burn this token
    {"call": "0x02116f83252e058199c5583b39ed4a4d73a5db1f", "fn": "_authorizedPools(address)(bool)", "args": ["0xd0cd2141774c2b0f86858a63e8b83b41bdc77a57"], "is": true}
    found: True
- [ok] symbol: the token's symbol on chain is LP-TSC-USDC
    {"call": "0x02116f83252e058199c5583b39ed4a4d73a5db1f", "fn": "symbol()(string)", "is": "LP-TSC-USDC"}
    found: LP-TSC-USDC
- [ok] domain: the stored domain separator is the EIP-712 one for this clone's name, version 1.0, chain 1 and this address: it was set up
    {"call": "0x02116f83252e058199c5583b39ed4a4d73a5db1f", "fn": "DOMAIN_SEPARATOR()(bytes32)", "is": "0xc03c1e85c4c8941522f1be302a7846c2e5f209dc00175290c9cd2b6c42b634b9"}
    found: 0xc03c1e85c4c8941522f1be302a7846c2e5f209dc00175290c9cd2b6c42b634b9
- [ok] supply: 8,447,639,195 units of the token are outstanding at the block
    {"call": "0x02116f83252e058199c5583b39ed4a4d73a5db1f", "fn": "totalSupply()(uint256)", "is": 8447639195}
    found: 8447639195
- [ok] holder: one holder has 3,999,999,999 units at the block
    {"call": "0x02116f83252e058199c5583b39ed4a4d73a5db1f", "fn": "balanceOf(address)(uint256)", "args": ["0x3abd9631eb7f097c546fcb12a0dbe143b8d80793"], "is": 3999999999}
    found: 3999999999
- [ok] holder-eoa: that holder is an account with no code, one whose key could sign a permit today
    {"code": "0x3abd9631eb7f097c546fcb12a0dbe143b8d80793", "is": "empty"}
    found: empty, 0 bytes

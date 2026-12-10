# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · candidate  (as of 2026-11-18)
Pool share holders whose accounts take real code lose permit approvals

Contract: unnamed 0x01b68cf962e06e3353a28e7923cd522b0b961cac
Found by: eip-8151-impact · A signed shortcut (a permit, a signed order, a relayed call) stops working for an account with real code; the direct call still works.
Holds in ETH and priced tokens: $0 (this address)
Activity: 552 transactions in 90 days
Upgradeable: no
Code: decompiled (code/0x3b24a1e0d35d010f0f2e475790950eb777d030278d3f2387f831bdfa6731b6ee.sol)

Why this severity: Only holders who move their accounts to real code lose permit; a direct approve still works.

What happens: This pool share token (RWA #0, PI-RANGE) lets a holder approve a spender by an ECDSA permit signature; the recovered signer must be the owner named in the call. A holder whose account takes real code loses permit; an EIP-7702 delegation keeps working, and approve called directly still works.

What the team can do: Tell holders to approve spenders directly, not by permit, once their accounts take real code.

Evidence:
- The [contract's code](https://etherscan.io/address/0x01b68cf962e06e3353a28e7923cd522b0b961cac#code) reverts a permit whose recovered signer differs from the owner, and has no ERC-1271 path.

# Sentences of What happens

- what-1: This pool share token (RWA #0, PI-RANGE) lets a holder approve a spender by an ECDSA permit signature; the recovered signer must be the owner named in the call.  (checks: name, symbol, ecrecover, permit-signer)
- what-2: A holder whose account takes real code loses permit; an EIP-7702 delegation keeps working, and approve called directly still works.  (checks: permit-signer, no-1271, approve-direct)

# Other parts and their checks

- evidence-1: checks permit-signer, no-1271
- justification: checks permit-signer, approve-direct
- action: checks approve-direct, permit-signer
- pattern PQ-19, severity INFORMATIONAL, impact liveness, evidence level bytecode

# The author's checks, as run

- [ok] name: the token's name on chain is RWA #0
    {"call": "0x01b68cf962e06e3353a28e7923cd522b0b961cac", "fn": "name()(string)", "is": "RWA #0"}
    found: RWA #0
- [ok] symbol: the token's symbol on chain is PI-RANGE
    {"call": "0x01b68cf962e06e3353a28e7923cd522b0b961cac", "fn": "symbol()(string)", "is": "PI-RANGE"}
    found: PI-RANGE
- [ok] ecrecover: the code calls the ecrecover precompile with all remaining gas
    {"bytecode": "0x01b68cf962e06e3353a28e7923cd522b0b961cac", "has": "60015afa"}
    found: present in 17,087 bytes
- [ok] typehash: the code holds the EIP-2612 Permit typehash
    {"bytecode": "0x01b68cf962e06e3353a28e7923cd522b0b961cac", "has": "6e71edae12b1b97f4d1f60370fef10105fa2faae0126114a169c64845d6126c9"}
    found: present in 17,087 bytes
- [ok] permit-signer: permit recovers the signer and reverts with ERC2612InvalidSigner when it is not the owner named in the call
    {"call": "0x01b68cf962e06e3353a28e7923cd522b0b961cac", "data": "0xd505accf00000000000000000000000011111111111111111111111111111111111111110000000000000000000000002222222222222222222222222222222222222222000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000713fb300000000000000000000000000000000000000000000000000000000000000001b00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001", "reverts_with": "0x4b800e46000000000000000000000000bb9558d843143de335f5f71c225d7faaa89df0c70000000000000000000000001111111111111111111111111111111111111111"}
    found: reverted (eth_call: {'code': 3, 'message': 'execution reverted', 'data': '0x4b800e46000000000000000000000000bb9558d843143de335f5f71c225d7faaa89df0c70000000000000000000000)
- [ok] no-1271: the code never asks a signer through ERC-1271
    {"selector": "0x01b68cf962e06e3353a28e7923cd522b0b961cac", "fn": "isValidSignature(bytes32,bytes)", "absent": true}
    found: 0x1626ba7e absent
- [ok] approve-direct: a holder can approve a spender directly, with no signature
    {"call": "0x01b68cf962e06e3353a28e7923cd522b0b961cac", "fn": "approve(address,uint256)(bool)", "args": ["0x2222222222222222222222222222222222222222", 1], "from": "0x1111111111111111111111111111111111111111", "is": true}
    found: True
- [ok] supply: the pool has about 0.118 shares outstanding
    {"call": "0x01b68cf962e06e3353a28e7923cd522b0b961cac", "fn": "totalSupply()(uint256)", "is": 118390642713415752}
    found: 118390642713415752

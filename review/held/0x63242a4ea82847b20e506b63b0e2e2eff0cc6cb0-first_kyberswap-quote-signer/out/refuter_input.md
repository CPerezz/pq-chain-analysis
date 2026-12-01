# The card, as a reader sees it

[LOW] Forgeable by a quantum computer · candidate  (as of 2026-11-18)
KyberSwap executor trusts ECDSA quote signers its admin can revoke

Contract: unnamed 0x63242a4ea82847b20e506b63b0e2e2eff0cc6cb0 · project kyberswap
Found by: top-callers-classification · Trusts one operator's signing key to move value; a quantum computer could forge that key.
Holds in ETH and priced tokens: $0
Activity: 100 transactions in 90 days
Upgradeable: not established
Code: decompiled (code/0xfc0f2df2614d0de542805849c0a1905dc417b15ff306a72c9656c4016a7da98d.sol)

Why this severity: LOW: the default admin, one live account, can revoke the signer role by a call; the executor holds only dust.

What happens: Anyone can call the executor's callBytes; before acting on a quote it checks a deadline, a rate bound and an ECDSA signature by a signer-role holder, with no ERC-1271 path. A quantum attacker who recovers a signer key can sign quotes it accepts, until the admin revokes that key's role.

What the team can do: Revoke SIGNER_ROLE from ECDSA keys and grant it only to a post-quantum signer, or retire this executor.

Evidence:
- The [runtime code](https://etherscan.io/address/0x63242a4ea82847b20e506b63b0e2e2eff0cc6cb0#code) calls the ecrecover precompile and has no isValidSignature.
- [revokeRole](https://etherscan.io/address/0x63242a4ea82847b20e506b63b0e2e2eff0cc6cb0#code) succeeds from the default admin and reverts from any other caller.

# Sentences of What happens

- what-1: Anyone can call the executor's callBytes; before acting on a quote it checks a deadline, a rate bound and an ECDSA signature by a signer-role holder, with no ERC-1271 path.  (checks: callbytes-open, ecrecover, no-1271, role)
- what-2: A quantum attacker who recovers a signer key can sign quotes it accepts, until the admin revokes that key's role.  (checks: ecrecover, revoke-admin)

# Other parts and their checks

- evidence-1: checks ecrecover, no-1271
- evidence-2: checks revoke-admin, revoke-other
- justification: checks admin, admin-eoa, admin-live, revoke-admin, revoke-other, eth
- action: checks revoke-admin, role
- pattern PQ-4, severity LOW, impact funds-loss, evidence level bytecode
- facts the author states beside the tool's: {"project": "kyberswap"}

# The author's checks, as run

- [ok] ecrecover: the runtime calls the ecrecover precompile
    {"bytecode": "0x63242a4ea82847b20e506b63b0e2e2eff0cc6cb0", "has": "60015afa"}
    found: present in 22,786 bytes
- [ok] no-1271: the executor has no ERC-1271 path
    {"selector": "0x63242a4ea82847b20e506b63b0e2e2eff0cc6cb0", "fn": "isValidSignature(bytes32,bytes)", "absent": true}
    found: 0x1626ba7e absent
- [ok] role: the executor defines SIGNER_ROLE
    {"call": "0x63242a4ea82847b20e506b63b0e2e2eff0cc6cb0", "fn": "SIGNER_ROLE()(bytes32)", "is": "0xe2f4eaae4a9751e85a3e4a7b9587827a877f29914755229b07a7b2da98285f70"}
    found: 0xe2f4eaae4a9751e85a3e4a7b9587827a877f29914755229b07a7b2da98285f70
- [ok] callbytes-open: a plain caller reaches callBytes' decoding, not an access-control error
    {"call": "0x63242a4ea82847b20e506b63b0e2e2eff0cc6cb0", "data": "0xd9c4535700000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000", "from": "0x0000000000000000000000000000000000000001", "reverts_with": "0x3b99b53d"}
    found: reverted (eth_call: {'code': 3, 'message': 'execution reverted', 'data': '0x3b99b53d'})
- [ok] admin: the default admin is 0x697161a9...
    {"call": "0x63242a4ea82847b20e506b63b0e2e2eff0cc6cb0", "fn": "defaultAdmin()(address)", "is": "0x697161a9ece8afd6ae30946d790077050f993cbc"}
    found: 0x697161a9ece8afd6ae30946d790077050f993cbc
- [ok] admin-eoa: the admin is a plain account
    {"code": "0x697161a9ece8afd6ae30946d790077050f993cbc", "is": "empty"}
    found: empty, 0 bytes
- [ok] admin-live: the admin is live
    {"nonce": "0x697161a9ece8afd6ae30946d790077050f993cbc", "min": 328}
    found: 328
- [ok] revoke-admin: the admin can revoke SIGNER_ROLE
    {"call": "0x63242a4ea82847b20e506b63b0e2e2eff0cc6cb0", "fn": "revokeRole(bytes32,address)()", "args": ["0xe2f4eaae4a9751e85a3e4a7b9587827a877f29914755229b07a7b2da98285f70", "0x0000000000000000000000000000000000000002"], "from": "0x697161a9ece8afd6ae30946d790077050f993cbc", "is": "0x"}
    found: 
- [ok] revoke-other: nobody else can
    {"call": "0x63242a4ea82847b20e506b63b0e2e2eff0cc6cb0", "fn": "revokeRole(bytes32,address)()", "args": ["0xe2f4eaae4a9751e85a3e4a7b9587827a877f29914755229b07a7b2da98285f70", "0x0000000000000000000000000000000000000002"], "from": "0x0000000000000000000000000000000000000001", "reverts": true}
    found: reverted (eth_call: {'code': 3, 'message': 'execution reverted', 'data': '0xe2517d3f000000)
- [ok] eth: the executor holds 1 wei
    {"call": "0xca11bde05977b3631167028862be2a173976ca11", "fn": "getEthBalance(address)(uint256)", "args": ["0x63242a4ea82847b20e506b63b0e2e2eff0cc6cb0"], "is": "1"}
    found: 1

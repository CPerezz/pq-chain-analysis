# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · candidate  (as of 2026-11-18)
Claim vault stops paying if the owner account takes real code

Contract: unnamed 0xad179dbba1fac6c839c6827d072672250bcbc991
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0, the operator's own
Activity: 14 transactions in 90 days
Upgradeable: no
Code: bytecode (https://etherscan.io/address/0xad179dbba1fac6c839c6827d072672250bcbc991#code)

Why this severity: Nothing breaks until the owner account takes real code; then claims stop until the key is replaced.

What happens: Users draw the vault's QBX with an ECDSA signature that must recover to the owner address it stores. The owner signs each claim: caller, amount, counter, deadline. If the owner's account takes real code, claims stop; an EIP-7702 delegation keeps signing, and the owner can rotate the key first.

What the team can do: Replace the owner key with transferOwnership, or move the balance out with withdraw, before that account takes real code.

Evidence:
- A [real claim](https://etherscan.io/tx/0xe2e3fa433acc8237033c4c20c252891fd2c925070b33e1246dcc396b58c874e2) paid the caller 254.918356164383124 QBX; the vault's balance fell by the same amount.
- The [vault's code](https://etherscan.io/address/0xad179dbba1fac6c839c6827d072672250bcbc991#code) recovers the signature and compares it with the owner it stores.

# Sentences of What happens

- what-1: Users draw the vault's QBX with an ECDSA signature that must recover to the owner address it stores.  (checks: symbol, recover, ownercmp, ownerkey, otherkey)
- what-2: The owner signs each claim: caller, amount, counter, deadline.  (checks: claimtx, sigreplay, sigamt, stalenonce, sigexpired)
- what-3: If the owner's account takes real code, claims stop; an EIP-7702 delegation keeps signing, and the owner can rotate the key first.  (checks: ownercode, recover, rotate)

# Other parts and their checks

- evidence-1: checks claimtx, paidbefore, paidafter, vaultbefore, vaultafter, symbol
- evidence-2: checks recover, ownercmp
- justification: checks ownerkey, recover, ownercode
- action: checks rotate, withdrawowner
- whose (operator): checks withdrawowner, withdrawother
- pattern PQ-17, severity INFORMATIONAL, impact liveness, evidence level bytecode
- facts the author states beside the tool's: {"upgradeable": "no"}

# The author's checks, as run

- [ok] ownerkey: the stored key the claim signature must recover to
    {"call": "0xad179dbba1fac6c839c6827d072672250bcbc991", "fn": "owner()(address)", "is": "0x5b8fd1a6216463be2bce90b68ecf38377faadcbe"}
    found: 0x5b8fd1a6216463be2bce90b68ecf38377faadcbe
- [ok] ownercode: the key holder's account has no code today
    {"code": "0x5b8fd1a6216463be2bce90b68ecf38377faadcbe", "is": "empty"}
    found: empty, 0 bytes
- [ok] tokenkey: the token the vault pays claims from
    {"call": "0xad179dbba1fac6c839c6827d072672250bcbc991", "fn": "token()(address)", "is": "0x72fdc31f4a9a1edf6b6132d3c1754f1cdcf5d9b1"}
    found: 0x72fdc31f4a9a1edf6b6132d3c1754f1cdcf5d9b1
- [ok] symbol: the token's symbol
    {"call": "0x72fdc31f4a9a1edf6b6132d3c1754f1cdcf5d9b1", "fn": "symbol()(string)", "is": "QBX"}
    found: QBX
- [ok] held: the vault holds 320,011.98 QBX, a token the study does not price
    {"call": "0x72fdc31f4a9a1edf6b6132d3c1754f1cdcf5d9b1", "fn": "balanceOf(address)(uint256)", "args": ["0xad179dbba1fac6c839c6827d072672250bcbc991"], "is": "320011982606303892697800"}
    found: 320011982606303892697800
- [ok] claimtx: a real claim: the vault paid the caller from its own balance
    {"tx": "0xe2e3fa433acc8237033c4c20c252891fd2c925070b33e1246dcc396b58c874e2", "to": "0xad179dbba1fac6c839c6827d072672250bcbc991", "ok": true}
    found: block 26,333,462, to 0xad179dbba1fac6c839c6827d072672250bcbc991, succeeded
- [ok] paidbefore: the sampled caller's token balance just before the claim
    {"call": "0x72fdc31f4a9a1edf6b6132d3c1754f1cdcf5d9b1", "fn": "balanceOf(address)(uint256)", "args": ["0x893b88f0eedeeba2c2b21a84b2b7cb5cf09fdfdc"], "at": 26333461, "is": "65167104885961603846158"}
    found: 65167104885961603846158
- [ok] paidafter: after the claim the caller holds exactly 254.918356164383124 QBX more
    {"call": "0x72fdc31f4a9a1edf6b6132d3c1754f1cdcf5d9b1", "fn": "balanceOf(address)(uint256)", "args": ["0x893b88f0eedeeba2c2b21a84b2b7cb5cf09fdfdc"], "at": 26333462, "is": "65422023242125986970158"}
    found: 65422023242125986970158
- [ok] sigamt: changing the amount breaks the signature: the signed message covers the amount
    {"call": "0xad179dbba1fac6c839c6827d072672250bcbc991", "data": "0x533f294200000000000000000000000000000000000000000000000dd1b3ee50f090aa210000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000006ae9bb3800000000000000000000000000000000000000000000000000000000000000800000000000000000000000000000000000000000000000000000000000000041093a2b2e449c471a8afac9ddd37f5e377c771c566683bff7cba1eed819dd678603f1b6395ceb65ce539966eb7dfabcc9c2e83b0e2aef960efe4f5f39d121ae651b", "from": "0x893b88f0eedeeba2c2b21a84b2b7cb5cf09fdfdc", "at": 26333461, "reverts_with": "Invalid signature"}
    found: reverted (eth_call: {'code': 3, 'message': 'execution reverted: Invalid signature', 'data': '0x08c379a00000000000000000000000000000000000000000000000000000000000000020000)
- [ok] sigreplay: the same signature from another account is refused: the message binds the caller
    {"call": "0xad179dbba1fac6c839c6827d072672250bcbc991", "data": "0x533f294200000000000000000000000000000000000000000000000dd1b3ee50f090aa200000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000006ae9bb3800000000000000000000000000000000000000000000000000000000000000800000000000000000000000000000000000000000000000000000000000000041093a2b2e449c471a8afac9ddd37f5e377c771c566683bff7cba1eed819dd678603f1b6395ceb65ce539966eb7dfabcc9c2e83b0e2aef960efe4f5f39d121ae651b", "from": "0x00000000000000000000000000000000dead21b4", "at": 26333461, "reverts_with": "Invalid signature"}
    found: reverted (eth_call: {'code': 3, 'message': 'execution reverted: Invalid signature', 'data': '0x08c379a00000000000000000000000000000000000000000000000000000000000000020000)
- [ok] otherkey: a valid signature from another key over the same message form is refused: only the stored owner's counts
    {"call": "0xad179dbba1fac6c839c6827d072672250bcbc991", "data": "0x533f29420000000000000000000000000000000000000000000000000de0b6b3a76400000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000006c7aff00000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000000000410f539859a7453ca232a26aeb000564f692e2fd94a21bcdaed5da2247e505288a30e8899ee8335a4d04896ceb79c7b572b8ab932bf35ef056721d8c12c6af58591b", "from": "0xbe56294278a9a794d3d9fc8e33dfbcea1b7f68b4", "reverts_with": "Invalid signature"}
    found: reverted (eth_call: {'message': 'execution reverted: Invalid signature', 'data': '0x08c379a0000000000000000000000000000000000000000000000000000000000000002000000000000000)
- [ok] sigexpired: the sampled claim's deadline has passed at the pinned block; claims need fresh signatures
    {"call": "0xad179dbba1fac6c839c6827d072672250bcbc991", "data": "0x533f294200000000000000000000000000000000000000000000000dd1b3ee50f090aa200000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000006ae9bb3800000000000000000000000000000000000000000000000000000000000000800000000000000000000000000000000000000000000000000000000000000041093a2b2e449c471a8afac9ddd37f5e377c771c566683bff7cba1eed819dd678603f1b6395ceb65ce539966eb7dfabcc9c2e83b0e2aef960efe4f5f39d121ae651b", "from": "0x893b88f0eedeeba2c2b21a84b2b7cb5cf09fdfdc", "reverts_with": "Signature expired"}
    found: reverted (eth_call: {'message': 'execution reverted: Signature expired', 'data': '0x08c379a0000000000000000000000000000000000000000000000000000000000000002000000000000000)
- [ok] stalenonce: the window's two failed calls reused a spent per-user counter; the signature path is fine
    {"call": "0xad179dbba1fac6c839c6827d072672250bcbc991", "data": "0x533f2942000000000000000000000000000000000000000000001f9f6de61feac40e30800000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000006ae9fd680000000000000000000000000000000000000000000000000000000000000080000000000000000000000000000000000000000000000000000000000000004144ea6aa0d02083d6ca58989c06b73717510e0f10ea1912362c19cc6e7e19efcf7d1cb7d79766393424a711f9f6257ace209e2e3a919e6120525a7e6ec28b804c1b00000000000000000000000000000000000000000000000000000000000000", "from": "0x8bf57ca9aafecca99591f36f667d94d027be96f4", "at": 26334870, "reverts_with": "Invalid nonce"}
    found: reverted (eth_call: {'code': 3, 'message': 'execution reverted: Invalid nonce', 'data': '0x08c379a000000000000000000000000000000000000000000000000000000000000000200000000)
- [ok] withdrawowner: the owner can move the whole token balance out without any signature
    {"call": "0xad179dbba1fac6c839c6827d072672250bcbc991", "fn": "withdraw()()", "from": "0x5b8fd1a6216463be2bce90b68ecf38377faadcbe", "is": ""}
    found: 
- [ok] withdrawother: no other account can move the balance out: the gate is the owner check
    {"call": "0xad179dbba1fac6c839c6827d072672250bcbc991", "fn": "withdraw()()", "from": "0x00000000000000000000000000000000dead21b4", "reverts_with": "0x118cdaa7"}
    found: reverted (eth_call: {'code': 3, 'message': 'execution reverted', 'data': '0x118cdaa700000000000000000000000000000000000000000000000000000000dead21b4'})
- [ok] rotate: the owner can hand the key to a fresh account before migrating
    {"call": "0xad179dbba1fac6c839c6827d072672250bcbc991", "fn": "transferOwnership(address)()", "args": ["0x0000000000000000000000000000000000001234"], "from": "0x5b8fd1a6216463be2bce90b68ecf38377faadcbe", "is": ""}
    found: 
- [ok] recover: the code recovers each claim signature with the standard ECDSA s-value check
    {"bytecode": "0xad179dbba1fac6c839c6827d072672250bcbc991", "has": "0x7fffffffffffffffffffffffffffffff5d576e7357a4501ddfe92f46681b20a0"}
    found: present in 7,079 bytes
- [ok] ownercmp: the claim path compares the recovered address with the value the owner getter reads from storage
    {"bytecode": "0xad179dbba1fac6c839c6827d072672250bcbc991", "has": "0x6104806106b3565b73ffffffffffffffffffffffffffffffffffffffff168173ffffffffffffffffffffffffffffffffffffffff1614"}
    found: present in 7,079 bytes
- [ok] no1271: no ERC-1271 selector in the code: a signer with code is never asked through its code
    {"bytecode": "0xad179dbba1fac6c839c6827d072672250bcbc991", "has": "0x1626ba7e", "absent": true}
    found: absent in 7,079 bytes
- [ok] codebytes: the vault's own 7,079-byte code, not a proxy stub
    {"code": "0xad179dbba1fac6c839c6827d072672250bcbc991", "is": "contract", "bytes": 7079}
    found: contract, 7,079 bytes
- [ok] no1967: the EIP-1967 implementation slot is empty: the code runs here
    {"storage": "0xad179dbba1fac6c839c6827d072672250bcbc991", "slot": "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc", "is": 0}
    found: 0x0000000000000000000000000000000000000000000000000000000000000000
- [ok] vaultbefore: the vault's token balance just before the claim
    {"call": "0x72fdc31f4a9a1edf6b6132d3c1754f1cdcf5d9b1", "fn": "balanceOf(address)(uint256)", "args": ["0xad179dbba1fac6c839c6827d072672250bcbc991"], "at": 26333461, "is": "320266900962468275821800"}
    found: 320266900962468275821800
- [ok] vaultafter: after the claim the vault is down by exactly what the caller gained
    {"call": "0x72fdc31f4a9a1edf6b6132d3c1754f1cdcf5d9b1", "fn": "balanceOf(address)(uint256)", "args": ["0xad179dbba1fac6c839c6827d072672250bcbc991"], "at": 26333462, "is": "320011982606303892697800"}
    found: 320011982606303892697800

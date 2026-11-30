# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · candidate  (as of 2026-11-18)
Wallet with fixed owners locks its funds if they move accounts to real code

Contract: unnamed 0x14a635549fc5d087d39a0cd1339345b8b8c6fdba
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $1,728,278, whose funds not established (this address)
Activity: 120 transactions in 90 days
Upgradeable: no
Code: decompiled (code/0x523d6772caa412f3549457cb2ab68d0959565cb1a130c39631077a87d99e7693.sol)

Why this severity: Breaks only if owners move to real code; two owners can first move the funds to a wallet with changeable owners.

What happens: This wallet pays out only when two of its owners sign with ECDSA. Owners are fixed at initialization; no function changes them. An owner whose account takes real code stops counting, so with too few owners left, the funds lock; an EIP-7702 delegation still works.

What the team can do: Before any owner moves its account to real code, have two owners sign a transfer of the funds to a wallet whose owners can change.

Evidence:
- [The wallet's code](https://etherscan.io/address/0x14a635549fc5d087d39a0cd1339345b8b8c6fdba#code) recovers each signature with ECDSA and requires it to come from an owner.
- [A payout in November 2026](https://etherscan.io/tx/0x90e3e098564c5302f7dcd58f10e686fab22a640d749dd357fd619122667132bf) succeeded; the three owners it has used have no code at the block.

# Sentences of What happens

- what-1: This wallet pays out only when two of its owners sign with ECDSA. Owners are fixed at initialization; no function changes them.  (checks: recover, ownerstr, sigcountstr, signernum, initstr, initwrite, initialized)
- what-2: An owner whose account takes real code stops counting, so with too few owners left, the funds lock; an EIP-7702 delegation still works.  (checks: recover, ownerstr, no1271a, no1271b)

# Other parts and their checks

- evidence-1: checks recover, ownerstr, sigcountstr
- evidence-2: checks spendtx, o1, o2, o3, own1, own2, own3
- justification: checks recover, ownerstr, signernum, spendtx
- action: checks signernum, spendtx, initstr, initialized
- pattern PQ-17, severity INFORMATIONAL, impact funds-locked, evidence level bytecode

# The author's checks, as run

- [ok] recover: each signature goes to the ecrecover precompile with all remaining gas
    {"bytecode": "0x14a635549fc5d087d39a0cd1339345b8b8c6fdba", "has": "8281526020019450505050506020604051602081039080840390855afa1580156111ed573d6000803e3d6000fd5b505050602060405103518282815181106112"}
    found: present in 6,505 bytes
- [ok] ownerstr: a recovered address that is not an owner reverts with 'Signer must be the owner.'
    {"bytecode": "0x14a635549fc5d087d39a0cd1339345b8b8c6fdba", "has": "5369676e6572206d75737420626520746865206f776e65722e"}
    found: present in 6,505 bytes
- [ok] sigcountstr: the spend function requires the number of signatures to equal signerNum, reverting 'Message was not signed by enough number of signers.'
    {"bytecode": "0x14a635549fc5d087d39a0cd1339345b8b8c6fdba", "has": "4d65737361676520776173206e6f74207369676e656420627920656e6f756768206e756d626572206f66207369676e6572732e"}
    found: present in 6,505 bytes
- [ok] initstr: initialize reverts once the wallet is initialized
    {"bytecode": "0x14a635549fc5d087d39a0cd1339345b8b8c6fdba", "has": "5468697320636f6e74726163742068617320616c7265616479206265656e20696e697469616c697a65642e"}
    found: present in 6,505 bytes
- [ok] initwrite: initialize writes the owner flags; it is the only write to the owner mapping
    {"bytecode": "0x14a635549fc5d087d39a0cd1339345b8b8c6fdba", "has": "0020805460ff191691151591909117905560"}
    found: present in 6,505 bytes
- [ok] initialized: the wallet is initialized, so initialize can no longer run
    {"call": "0x14a635549fc5d087d39a0cd1339345b8b8c6fdba", "data": "0x158ef93e", "is": "0x0000000000000000000000000000000000000000000000000000000000000001"}
    found: 0x0000000000000000000000000000000000000000000000000000000000000001
- [ok] signernum: two owner signatures are needed
    {"call": "0x14a635549fc5d087d39a0cd1339345b8b8c6fdba", "fn": "signerNum()(uint256)", "is": 2}
    found: 2
- [ok] no1271a: the code never asks a signer through ERC-1271
    {"selector": "0x14a635549fc5d087d39a0cd1339345b8b8c6fdba", "fn": "isValidSignature(bytes32,bytes)", "absent": true}
    found: 0x1626ba7e absent
- [ok] no1271b: nor through the legacy ERC-1271 selector
    {"selector": "0x14a635549fc5d087d39a0cd1339345b8b8c6fdba", "fn": "isValidSignature(bytes,bytes)", "absent": true}
    found: 0x20c13b0b absent
- [ok] spendtx: a signed payout on this wallet succeeded in November 2026
    {"tx": "0x90e3e098564c5302f7dcd58f10e686fab22a640d749dd357fd619122667132bf", "to": "0x14a635549fc5d087d39a0cd1339345b8b8c6fdba", "ok": true}
    found: block 26,346,921, to 0x14a635549fc5d087d39a0cd1339345b8b8c6fdba, succeeded
- [ok] own1: 0x7f57…c4a7 is an owner
    {"storage": "0x14a635549fc5d087d39a0cd1339345b8b8c6fdba", "slot": "0x83d46f4a1d92d7b61c1e55cc899e56ef89232ec96135462311e3af477c6d1b87", "is": "0x0000000000000000000000000000000000000000000000000000000000000001"}
    found: 0x0000000000000000000000000000000000000000000000000000000000000001
- [ok] own2: 0x5c17…31a1 is an owner
    {"storage": "0x14a635549fc5d087d39a0cd1339345b8b8c6fdba", "slot": "0x6defe5aa08b895eff4467beed5b42f05b2f6d5eb826b191c3affff6a01fd7c70", "is": "0x0000000000000000000000000000000000000000000000000000000000000001"}
    found: 0x0000000000000000000000000000000000000000000000000000000000000001
- [ok] own3: 0x94f9…7f72 is an owner
    {"storage": "0x14a635549fc5d087d39a0cd1339345b8b8c6fdba", "slot": "0x5e3fee5f3eaada7e9e83f4ee3383070d38d654ee5ea4dc1530b3ca8e233055e7", "is": "0x0000000000000000000000000000000000000000000000000000000000000001"}
    found: 0x0000000000000000000000000000000000000000000000000000000000000001
- [ok] o1: owner 0x7f57…c4a7 has no code
    {"code": "0x7f5705b73407e2413dd672ffc9be20c8464bc4a7", "is": "empty"}
    found: empty, 0 bytes
- [ok] o2: owner 0x5c17…31a1 has no code
    {"code": "0x5c173f993b20d37b5a88178c6ae32f72039d31a1", "is": "empty"}
    found: empty, 0 bytes
- [ok] o3: owner 0x94f9…7f72 has no code
    {"code": "0x94f91ec5be7a2a99ff0fbe0b605f381b96f19f72", "is": "empty"}
    found: empty, 0 bytes

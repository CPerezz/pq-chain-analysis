# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · candidate  (as of 2026-11-18)
Wallet with three fixed owners locks its ETH once two move to real code

Contract: unnamed 0x4dc04386fc6461ff16894d8e694ad50ccef4a7e6
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $36, whose funds not established
Activity: 0 transactions in 90 days
Upgradeable: no
Code: decompiled (code/0xb2bf69c3c39a8d7fd33a47e7f41ead698fb139771812c3ec54e1825b71e95c06.sol)

Why this severity: Breaks only if owners move their accounts to real code; before that, two owners can sign the funds out.

What happens: This wallet pays out on two ECDSA signatures from its three fixed owners; anyone may send the call. It has never paid out. An owner whose account takes real code can no longer sign; an EIP-7702 delegation still works. Once two owners take real code, the 0.02 ETH is locked.

What the team can do: Before a second owner takes real code, have two owners sign a transfer of the ETH to an account that accepts a 2,300-gas transfer.

Evidence:
- [The wallet's code](https://etherscan.io/address/0x4dc04386fc6461ff16894d8e694ad50ccef4a7e6#code) recovers each signature with ecrecover and requires a stored owner, two in all.

# Sentences of What happens

- what-1: This wallet pays out on two ECDSA signatures from its three fixed owners; anyone may send the call. It has never paid out.  (checks: dispatch, thr, olen, o0, o1, o2, o3, f0, f1, f2, ecrec, isown, nonce)
- what-2: An owner whose account takes real code can no longer sign; an EIP-7702 delegation still works. Once two owners take real code, the 0.02 ETH is locked.  (checks: ecrec, isown, no1271a, no1271b, thr, bal)

# Other parts and their checks

- evidence-1: checks ecrec, isown, thr
- justification: checks thr, olen, f0, f1, f2, c0, c1, c2, ecrec, isown
- action: checks thr, o0, o1, o2, c0, c1, c2, xfer2300
- pattern PQ-17, severity INFORMATIONAL, impact funds-locked, evidence level bytecode

# The author's checks, as run

- [ok] dispatch: the dispatcher lists four functions: owners, threshold, nonce, execute
    {"bytecode": "0x4dc04386fc6461ff16894d8e694ad50ccef4a7e6", "has": "60806040526004361061003f5760003560e01c8063025e7c271461004157806342cde4e814610087578063affed0e0146100ae578063f12d394f146100c3575b"}
    found: present in 1,385 bytes
- [ok] ecrec: each signature is recovered by the precompile with all remaining gas
    {"bytecode": "0x4dc04386fc6461ff16894d8e694ad50ccef4a7e6", "has": "602081039080840390855afa15801561"}
    found: present in 1,385 bytes
- [ok] isown: each recovered address must be flagged in the isOwner mapping (slot 2)
    {"bytecode": "0x4dc04386fc6461ff16894d8e694ad50ccef4a7e6", "has": "6001600160a01b03811660009081526002602052604090205460ff16155b15"}
    found: present in 1,385 bytes
- [ok] xfer2300: the payout CALL gets gas iszero(value)*2300: a 2,300-gas transfer
    {"bytecode": "0x4dc04386fc6461ff16894d8e694ad50ccef4a7e6", "has": "87156108fc02918891818181858888f1"}
    found: present in 1,385 bytes
- [ok] thr: two owner signatures are needed
    {"call": "0x4dc04386fc6461ff16894d8e694ad50ccef4a7e6", "fn": "threshold()(uint256)", "is": 2}
    found: 2
- [ok] nonce: no payout has run from this wallet
    {"call": "0x4dc04386fc6461ff16894d8e694ad50ccef4a7e6", "fn": "nonce()(uint256)", "is": 0}
    found: 0
- [ok] olen: the owner array holds three owners
    {"storage": "0x4dc04386fc6461ff16894d8e694ad50ccef4a7e6", "slot": "0x3", "is": "0x0000000000000000000000000000000000000000000000000000000000000003"}
    found: 0x0000000000000000000000000000000000000000000000000000000000000003
- [ok] o0: owner 0
    {"call": "0x4dc04386fc6461ff16894d8e694ad50ccef4a7e6", "fn": "owners(uint256)(address)", "args": [0], "is": "0xe70df3d93410c662014bda80706f48fe714b76b4"}
    found: 0xe70df3d93410c662014bda80706f48fe714b76b4
- [ok] o1: owner 1
    {"call": "0x4dc04386fc6461ff16894d8e694ad50ccef4a7e6", "fn": "owners(uint256)(address)", "args": [1], "is": "0x0ae5c01e5ef595906416038089471066667fde2b"}
    found: 0x0ae5c01e5ef595906416038089471066667fde2b
- [ok] o2: owner 2
    {"call": "0x4dc04386fc6461ff16894d8e694ad50ccef4a7e6", "fn": "owners(uint256)(address)", "args": [2], "is": "0x4e94ea3e321a1191bcb3da144bfed9469a1fb852"}
    found: 0x4e94ea3e321a1191bcb3da144bfed9469a1fb852
- [ok] o3: there is no fourth owner
    {"call": "0x4dc04386fc6461ff16894d8e694ad50ccef4a7e6", "fn": "owners(uint256)(address)", "args": [3], "reverts": true}
    found: reverted (eth_call: {'code': -32003, 'message': 'EVM error: InvalidFEOpcode'})
- [ok] f0: owner 0 is flagged in isOwner
    {"storage": "0x4dc04386fc6461ff16894d8e694ad50ccef4a7e6", "slot": "0xb8c60a307758367573cd55f8006580fb8db35107275b476571c3e4595bad1a26", "is": "0x0000000000000000000000000000000000000000000000000000000000000001"}
    found: 0x0000000000000000000000000000000000000000000000000000000000000001
- [ok] f1: owner 1 is flagged in isOwner
    {"storage": "0x4dc04386fc6461ff16894d8e694ad50ccef4a7e6", "slot": "0x8ab8b1fdca78692080017768e38361e8beba57e9ba1272108dbb163f6bbb178f", "is": "0x0000000000000000000000000000000000000000000000000000000000000001"}
    found: 0x0000000000000000000000000000000000000000000000000000000000000001
- [ok] f2: owner 2 is flagged in isOwner
    {"storage": "0x4dc04386fc6461ff16894d8e694ad50ccef4a7e6", "slot": "0x2286d9862933e535cff4b81123a141e0394c951bea9153dd8e7c0df3b2ddeecf", "is": "0x0000000000000000000000000000000000000000000000000000000000000001"}
    found: 0x0000000000000000000000000000000000000000000000000000000000000001
- [ok] c0: owner 0 has no code
    {"code": "0xe70df3d93410c662014bda80706f48fe714b76b4", "is": "empty"}
    found: empty, 0 bytes
- [ok] c1: owner 1 has no code
    {"code": "0x0ae5c01e5ef595906416038089471066667fde2b", "is": "empty"}
    found: empty, 0 bytes
- [ok] c2: owner 2 has no code
    {"code": "0x4e94ea3e321a1191bcb3da144bfed9469a1fb852", "is": "empty"}
    found: empty, 0 bytes
- [ok] bal: the wallet holds 0.02 ETH
    {"call": "0xca11bde05977b3631167028862be2a173976ca11", "fn": "getEthBalance(address)(uint256)", "args": ["0x4dc04386fc6461ff16894d8e694ad50ccef4a7e6"], "is": "20000000000000000"}
    found: 20000000000000000
- [ok] no1271a: the code never asks an owner through ERC-1271
    {"bytecode": "0x4dc04386fc6461ff16894d8e694ad50ccef4a7e6", "has": "1626ba7e", "absent": true}
    found: absent in 1,385 bytes
- [ok] no1271b: nor through the legacy ERC-1271 selector
    {"bytecode": "0x4dc04386fc6461ff16894d8e694ad50ccef4a7e6", "has": "20c13b0b", "absent": true}
    found: absent in 1,385 bytes

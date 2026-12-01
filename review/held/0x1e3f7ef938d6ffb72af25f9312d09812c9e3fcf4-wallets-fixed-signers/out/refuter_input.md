# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · candidate  (as of 2026-11-18)
Wallet with two fixed owners locks its ETH once both move to real code

Contract: unnamed 0x1e3f7ef938d6ffb72af25f9312d09812c9e3fcf4
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $90, whose funds not established (this address)
Activity: 0 transactions in 90 days
Upgradeable: no
Code: decompiled (code/0xbf2d7bf6282cc27ff07e14d857405ecbf88d157b7a1cd083a5d9010c34eba6ee.sol)

Why this severity: Breaks only if owners move their accounts to real code; before that, one owner can sign the funds out.

What happens: This wallet pays out when its fixed executor calls with one ECDSA signature from either of its two fixed owners. It has never paid out. An owner whose account takes real code can no longer sign; a delegation still works. Once both owners take real code, the 0.05 ETH is locked.

What the team can do: Before both owners take real code, have one owner sign and the executor send the ETH to an account that accepts a 2,300-gas transfer.

Evidence:
- [The wallet's code](https://etherscan.io/address/0x1e3f7ef938d6ffb72af25f9312d09812c9e3fcf4#code) recovers each signature with ecrecover and requires a stored owner.

# Sentences of What happens

- what-1: This wallet pays out when its fixed executor calls with one ECDSA signature from either of its two fixed owners. It has never paid out.  (checks: dispatch, execchk, exec, thr, o0, o1, o2, ecrec, isown, nonce)
- what-2: An owner whose account takes real code can no longer sign; a delegation still works. Once both owners take real code, the 0.05 ETH is locked.  (checks: ecrec, isown, no1271a, no1271b, bal)

# Other parts and their checks

- evidence-1: checks ecrec, isown
- justification: checks thr, o0, o1, o2, c0, c1, ecrec, isown
- action: checks xfer2300, thr, o0, o1, exec, execcode, execnonce, execchk
- pattern PQ-17, severity INFORMATIONAL, impact funds-locked, evidence level bytecode

# The author's checks, as run

- [ok] dispatch: the dispatcher lists five functions: owners, threshold, nonce, executor, execute
    {"bytecode": "0x1e3f7ef938d6ffb72af25f9312d09812c9e3fcf4", "has": "60806040526004361061004a5760003560e01c8063025e7c271461004c57806342cde4e814610092578063affed0e0146100b9578063c34c08e5146100ce578063f12d394f146100e3575b"}
    found: present in 1,671 bytes
- [ok] execchk: execute requires msg.sender to equal the stored executor (slot 4)
    {"bytecode": "0x1e3f7ef938d6ffb72af25f9312d09812c9e3fcf4", "has": "6004546001600160a01b031633146102f4"}
    found: present in 1,671 bytes
- [ok] ecrec: each signature is recovered by the precompile with all remaining gas
    {"bytecode": "0x1e3f7ef938d6ffb72af25f9312d09812c9e3fcf4", "has": "602081039080840390855afa15801561"}
    found: present in 1,671 bytes
- [ok] isown: each recovered address must be flagged in the isOwner mapping (slot 2)
    {"bytecode": "0x1e3f7ef938d6ffb72af25f9312d09812c9e3fcf4", "has": "6001600160a01b03811660009081526002602052604090205460ff16155b15"}
    found: present in 1,671 bytes
- [ok] thr: one owner signature is needed
    {"storage": "0x1e3f7ef938d6ffb72af25f9312d09812c9e3fcf4", "slot": "0x1", "is": "0x0000000000000000000000000000000000000000000000000000000000000001"}
    found: 0x0000000000000000000000000000000000000000000000000000000000000001
- [ok] o2: the owner array holds two owners
    {"storage": "0x1e3f7ef938d6ffb72af25f9312d09812c9e3fcf4", "slot": "0x3", "is": "0x0000000000000000000000000000000000000000000000000000000000000002"}
    found: 0x0000000000000000000000000000000000000000000000000000000000000002
- [ok] o0: 0x0ae5c01e5ef595906416038089471066667fde2b is a stored owner
    {"storage": "0x1e3f7ef938d6ffb72af25f9312d09812c9e3fcf4", "slot": "0x8ab8b1fdca78692080017768e38361e8beba57e9ba1272108dbb163f6bbb178f", "is": "0x0000000000000000000000000000000000000000000000000000000000000001"}
    found: 0x0000000000000000000000000000000000000000000000000000000000000001
- [ok] o1: 0x4e94ea3e321a1191bcb3da144bfed9469a1fb852 is a stored owner
    {"storage": "0x1e3f7ef938d6ffb72af25f9312d09812c9e3fcf4", "slot": "0x2286d9862933e535cff4b81123a141e0394c951bea9153dd8e7c0df3b2ddeecf", "is": "0x0000000000000000000000000000000000000000000000000000000000000001"}
    found: 0x0000000000000000000000000000000000000000000000000000000000000001
- [ok] c0: owner 0 has no code
    {"code": "0x0ae5c01e5ef595906416038089471066667fde2b", "is": "empty"}
    found: empty, 0 bytes
- [ok] c1: owner 1 has no code
    {"code": "0x4e94ea3e321a1191bcb3da144bfed9469a1fb852", "is": "empty"}
    found: empty, 0 bytes
- [ok] exec: the executor is 0xe70df3d93410c662014bda80706f48fe714b76b4
    {"storage": "0x1e3f7ef938d6ffb72af25f9312d09812c9e3fcf4", "slot": "0x4", "is": "0x000000000000000000000000e70df3d93410c662014bda80706f48fe714b76b4"}
    found: 0x000000000000000000000000e70df3d93410c662014bda80706f48fe714b76b4
- [ok] execcode: the executor is an account without code
    {"code": "0xe70df3d93410c662014bda80706f48fe714b76b4", "is": "empty"}
    found: empty, 0 bytes
- [ok] execnonce: the executor key has sent 584 transactions
    {"nonce": "0xe70df3d93410c662014bda80706f48fe714b76b4", "is": 584}
    found: 584
- [ok] nonce: no payout has run from this wallet
    {"storage": "0x1e3f7ef938d6ffb72af25f9312d09812c9e3fcf4", "slot": "0x0", "is": "0x0000000000000000000000000000000000000000000000000000000000000000"}
    found: 0x0000000000000000000000000000000000000000000000000000000000000000
- [ok] bal: the wallet holds 0.05 ETH
    {"call": "0xca11bde05977b3631167028862be2a173976ca11", "fn": "getEthBalance(address)(uint256)", "args": ["0x1e3f7ef938d6ffb72af25f9312d09812c9e3fcf4"], "is": "50000000000000000"}
    found: 50000000000000000
- [ok] no1271a: the code never asks an owner through ERC-1271
    {"bytecode": "0x1e3f7ef938d6ffb72af25f9312d09812c9e3fcf4", "has": "1626ba7e", "absent": true}
    found: absent in 1,671 bytes
- [ok] no1271b: nor through the legacy ERC-1271 selector
    {"bytecode": "0x1e3f7ef938d6ffb72af25f9312d09812c9e3fcf4", "has": "20c13b0b", "absent": true}
    found: absent in 1,671 bytes
- [ok] xfer2300: the payout CALL gets gas iszero(value)*2300 and no calldata: a 2,300-gas transfer
    {"bytecode": "0x1e3f7ef938d6ffb72af25f9312d09812c9e3fcf4", "has": "87156108fc02918891818181858888f1"}
    found: present in 1,671 bytes

# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · candidate  (as of 2026-11-18)
Two-of-three multisig with fixed owners locks once two owners move to real code

Contract: unnamed 0x7b36869ca50b6a90655890199b5fe0998028cd6c
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $52, whose funds not established (this address)
Activity: 0 transactions in 90 days
Upgradeable: not established
Code: decompiled (code/0xfbe98beb124cbdf1da832d38e008428e716157232b7c33f185b44aa6e033feb9.sol)

Why this severity: Breaks only if owners move their accounts to real code; before that, two owners can sign the ETH out.

What happens: This wallet moves funds only on ECDSA signatures of two of its three owners, stored at setup with no function to change them; anyone can relay them. An owner whose account takes real code can no longer sign; a delegation still works. Once two owners take real code, its 0.029 ETH is locked.

What the team can do: Before a second owner moves to real code, have two owners sign a transfer of the ETH to a wallet whose owners can change.

Evidence:
- [The wallet's logic](https://etherscan.io/address/0xdbb60b8ae494bd4976ab36a601250e48cdb1bcb0#code) recovers each signature with ecrecover and requires distinct stored owners.
- [A signed execute](https://etherscan.io/tx/0xe7905469f017c76aea8d408e8487929c8b770fad11d760c9013c8a2f53aebb32) on this wallet succeeded.

# Sentences of What happens

- what-1: This wallet moves funds only on ECDSA signatures of two of its three owners, stored at setup with no function to change them; anyone can relay them.  (checks: impl, dcall, nosetup, thr, n, o0, o1, o2, ecrec, isown, distinct)
- what-2: An owner whose account takes real code can no longer sign; a delegation still works. Once two owners take real code, its 0.029 ETH is locked.  (checks: ecrec, isown, thr, eth)

# Other parts and their checks

- evidence-1: checks ecrec, isown, distinct
- evidence-2: checks tx
- justification: checks o0, o1, o2, c0, c1, c2, n, thr, ecrec, isown
- action: checks o0, o1, o2, c0, c1, c2, n, thr
- pattern PQ-17, severity INFORMATIONAL, impact funds-locked, evidence level bytecode
- facts the author states beside the tool's: {"proxy_of": "0xdbb60b8ae494bd4976ab36a601250e48cdb1bcb0"}

# The author's checks, as run

- [ok] impl: the wallet's execute delegates to the logic at 0xdbb60b8a stored in slot 4
    {"storage": "0x7b36869ca50b6a90655890199b5fe0998028cd6c", "slot": "0x4", "is": "0x000000000000000000000000dbb60b8ae494bd4976ab36a601250e48cdb1bcb0"}
    found: 0x000000000000000000000000dbb60b8ae494bd4976ab36a601250e48cdb1bcb0
- [ok] dcall: the wallet forwards execute to the logic's execute (0x56b16cd5)
    {"bytecode": "0x7b36869ca50b6a90655890199b5fe0998028cd6c", "has": "6356b16cd5"}
    found: present in 1,072 bytes
- [ok] nosetup: the logic's setup function is not reachable through the wallet
    {"bytecode": "0x7b36869ca50b6a90655890199b5fe0998028cd6c", "has": "63abb12634", "absent": true}
    found: absent in 1,072 bytes
- [ok] thr: the threshold is 2
    {"storage": "0x7b36869ca50b6a90655890199b5fe0998028cd6c", "slot": "0x1", "is": "0x0000000000000000000000000000000000000000000000000000000000000002"}
    found: 0x0000000000000000000000000000000000000000000000000000000000000002
- [ok] n: three owners are stored
    {"storage": "0x7b36869ca50b6a90655890199b5fe0998028cd6c", "slot": "0x3", "is": "0x0000000000000000000000000000000000000000000000000000000000000003"}
    found: 0x0000000000000000000000000000000000000000000000000000000000000003
- [ok] o0: owner 0 is 0x004f1f6b…
    {"call": "0x7b36869ca50b6a90655890199b5fe0998028cd6c", "data": "0xaa5df9e20000000000000000000000000000000000000000000000000000000000000000", "is": "0x000000000000000000000000004f1f6bb5735b6d17268a752a181d66c2dc82ac"}
    found: 0x000000000000000000000000004f1f6bb5735b6d17268a752a181d66c2dc82ac
- [ok] c0: owner 0 has no code
    {"code": "0x004f1f6bb5735b6d17268a752a181d66c2dc82ac", "is": "empty"}
    found: empty, 0 bytes
- [ok] o1: owner 1 is 0x3f5286b0…
    {"call": "0x7b36869ca50b6a90655890199b5fe0998028cd6c", "data": "0xaa5df9e20000000000000000000000000000000000000000000000000000000000000001", "is": "0x0000000000000000000000003f5286b00986b63623c91c07fab291c4af242841"}
    found: 0x0000000000000000000000003f5286b00986b63623c91c07fab291c4af242841
- [ok] c1: owner 1 has no code
    {"code": "0x3f5286b00986b63623c91c07fab291c4af242841", "is": "empty"}
    found: empty, 0 bytes
- [ok] o2: owner 2 is 0x5bd1a833…
    {"call": "0x7b36869ca50b6a90655890199b5fe0998028cd6c", "data": "0xaa5df9e20000000000000000000000000000000000000000000000000000000000000002", "is": "0x0000000000000000000000005bd1a8336f2b8079e48359444adfb585c5fe8811"}
    found: 0x0000000000000000000000005bd1a8336f2b8079e48359444adfb585c5fe8811
- [ok] c2: owner 2 has no code
    {"code": "0x5bd1a8336f2b8079e48359444adfb585c5fe8811", "is": "empty"}
    found: empty, 0 bytes
- [ok] ecrec: each signature is recovered with the precompile, forwarding all remaining gas
    {"bytecode": "0xdbb60b8ae494bd4976ab36a601250e48cdb1bcb0", "has": "9091019190865af1"}
    found: present in 2,109 bytes
- [ok] isown: each recovered address must be flagged as an owner (mapping in slot 2)
    {"bytecode": "0xdbb60b8ae494bd4976ab36a601250e48cdb1bcb0", "has": "6002602052604090205460ff16151561059557"}
    found: present in 2,109 bytes
- [ok] distinct: recovered addresses must be strictly increasing, so distinct
    {"bytecode": "0xdbb60b8ae494bd4976ab36a601250e48cdb1bcb0", "has": "600160a060020a038084169082161161056e57"}
    found: present in 2,109 bytes
- [ok] eth: the wallet holds 0.029 ETH
    {"call": "0xca11bde05977b3631167028862be2a173976ca11", "fn": "getEthBalance(address)(uint256)", "args": ["0x7b36869ca50b6a90655890199b5fe0998028cd6c"], "is": 29060872577719852}
    found: 29060872577719852
- [ok] tx: a signed execute on this wallet succeeded
    {"tx": "0xe7905469f017c76aea8d408e8487929c8b770fad11d760c9013c8a2f53aebb32", "to": "0x7b36869ca50b6a90655890199b5fe0998028cd6c", "ok": true}
    found: block 6,858,836, to 0x7b36869ca50b6a90655890199b5fe0998028cd6c, succeeded

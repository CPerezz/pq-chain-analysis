# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · candidate  (as of 2026-11-18)
Wallet holding 19 ETH locks once five of its 15 fixed owners take real code

Contract: unnamed 0xfdffb38544dc145795e9ea2b82fc3dcb3c72e59c
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $34,597, whose funds not established (this address)
Activity: 0 transactions in 90 days
Upgradeable: no
Code: decompiled (code/0x27a689bdb0a2b6bae609b945e090ac1c4dc96555d12d78ba7dcee59a7ee79a75.sol)

Why this severity: Breaks only if owners move their accounts to real code; five such owners lock it, as no function replaces them.

What happens: This wallet pays out when one of its 15 fixed owners calls it with ECDSA signatures from at least 11 owners. An owner whose account takes real code no longer counts, and calling does not replace its signature; a delegation still works. Funds lock once five owners take real code.

What the team can do: Before five owners take real code, have 11 owners sign a transfer of the funds to a wallet whose owners can be replaced.

Evidence:
- [The wallet](https://etherscan.io/address/0xfdffb38544dc145795e9ea2b82fc3dcb3c72e59c#code) needs 11 of 15 owner signatures and holds 19.17 ETH; none of its owners has code.
- [A 2022 payout](https://etherscan.io/tx/0xd6931777b73cdf1d1506b3983e69094c6f2f635a101824b4d6683d16dc4ff1b4) is a direct call to this wallet from its owner 0x4266905e.

# Sentences of What happens

- what-1: This wallet pays out when one of its 15 fixed owners calls it with ECDSA signatures from at least 11 owners.  (checks: gate, thr, req, num, disp)
- what-2: An owner whose account takes real code no longer counts, and calling does not replace its signature; a delegation still works. Funds lock once five owners take real code.  (checks: thr, gate, req, num, no1271a, no1271b)

# Other parts and their checks

- evidence-1: checks req, num, thr, bal, c0, c1, c2, c3, c4, c5, c6, c7, c8, c9, c10, c11, c12, c13, c14
- evidence-2: checks tx1, o10
- justification: checks req, num, thr, disp
- action: checks req, num, gate, thr
- pattern PQ-17, severity INFORMATIONAL, impact funds-locked, evidence level bytecode

# The author's checks, as run

- [ok] disp: the dispatcher lists eight functions; none replaces an owner or the threshold
    {"bytecode": "0xfdffb38544dc145795e9ea2b82fc3dcb3c72e59c", "has": "6000357c0100000000000000000000000000000000000000000000000000000000900463ffffffff168063313ce567146101055780634123cb6b14610136578063472d71d114610161578063746c91711461021a578063864353541461024557806388671ad4146102fe578063aaf5eb681461044a578063bfe370d91461047557"}
    found: present in 5,053 bytes
- [ok] gate: the signed execute first passes the caller to the owner check and reverts if it is not an owner
    {"bytecode": "0xfdffb38544dc145795e9ea2b82fc3dcb3c72e59c", "has": "6060600061067833610865565b151561068357600080fd"}
    found: present in 5,053 bytes
- [ok] thr: it reverts unless the signature arrays match in length and hold at least m_required (slot 0) signatures
    {"bytecode": "0xfdffb38544dc145795e9ea2b82fc3dcb3c72e59c", "has": "8551885114155b80610a9b57506000548851105b15610aa557600080fd"}
    found: present in 5,053 bytes
- [ok] req: 11 owner signatures are required
    {"call": "0xfdffb38544dc145795e9ea2b82fc3dcb3c72e59c", "fn": "m_required()(uint256)", "is": "11"}
    found: 11
- [ok] num: the wallet has 15 owners
    {"call": "0xfdffb38544dc145795e9ea2b82fc3dcb3c72e59c", "fn": "m_numOwners()(uint256)", "is": "15"}
    found: 15
- [ok] bal: the wallet holds 19.17 ETH
    {"call": "0xca11bde05977b3631167028862be2a173976ca11", "fn": "getEthBalance(address)(uint256)", "args": ["0xfdffb38544dc145795e9ea2b82fc3dcb3c72e59c"], "is": "19172260500000000000"}
    found: 19172260500000000000
- [ok] no1271a: the code never asks an owner through ERC-1271
    {"selector": "0xfdffb38544dc145795e9ea2b82fc3dcb3c72e59c", "fn": "isValidSignature(bytes32,bytes)", "absent": true}
    found: 0x1626ba7e absent
- [ok] no1271b: nor through the legacy ERC-1271 selector
    {"selector": "0xfdffb38544dc145795e9ea2b82fc3dcb3c72e59c", "fn": "isValidSignature(bytes,bytes)", "absent": true}
    found: 0x20c13b0b absent
- [ok] tx1: a 2022 call to the signed execute succeeded
    {"tx": "0xd6931777b73cdf1d1506b3983e69094c6f2f635a101824b4d6683d16dc4ff1b4", "to": "0xfdffb38544dc145795e9ea2b82fc3dcb3c72e59c", "ok": true}
    found: block 13,945,207, to 0xfdffb38544dc145795e9ea2b82fc3dcb3c72e59c, succeeded
- [ok] o0: owner 1 of 15 (slot 3) is 0x422657ad4222eb2f3edfd8d4c96b5928de146f67
    {"storage": "0xfdffb38544dc145795e9ea2b82fc3dcb3c72e59c", "slot": "0x3", "is": "0x000000000000000000000000422657ad4222eb2f3edfd8d4c96b5928de146f67"}
    found: 0x000000000000000000000000422657ad4222eb2f3edfd8d4c96b5928de146f67
- [ok] c0: owner 1 has no code
    {"code": "0x422657ad4222eb2f3edfd8d4c96b5928de146f67", "is": "empty"}
    found: empty, 0 bytes
- [ok] o1: owner 2 of 15 (slot 4) is 0x067c94c00588f53fc24b34cd3760b669691ff430
    {"storage": "0xfdffb38544dc145795e9ea2b82fc3dcb3c72e59c", "slot": "0x4", "is": "0x000000000000000000000000067c94c00588f53fc24b34cd3760b669691ff430"}
    found: 0x000000000000000000000000067c94c00588f53fc24b34cd3760b669691ff430
- [ok] c1: owner 2 has no code
    {"code": "0x067c94c00588f53fc24b34cd3760b669691ff430", "is": "empty"}
    found: empty, 0 bytes
- [ok] o2: owner 3 of 15 (slot 5) is 0x4f44c4f2a66c2c1efce4a20f45c99cd7b7f92085
    {"storage": "0xfdffb38544dc145795e9ea2b82fc3dcb3c72e59c", "slot": "0x5", "is": "0x0000000000000000000000004f44c4f2a66c2c1efce4a20f45c99cd7b7f92085"}
    found: 0x0000000000000000000000004f44c4f2a66c2c1efce4a20f45c99cd7b7f92085
- [ok] c2: owner 3 has no code
    {"code": "0x4f44c4f2a66c2c1efce4a20f45c99cd7b7f92085", "is": "empty"}
    found: empty, 0 bytes
- [ok] o3: owner 4 of 15 (slot 6) is 0xd5e7888bd7ddfe08b600c4671e3c967aadc0e973
    {"storage": "0xfdffb38544dc145795e9ea2b82fc3dcb3c72e59c", "slot": "0x6", "is": "0x000000000000000000000000d5e7888bd7ddfe08b600c4671e3c967aadc0e973"}
    found: 0x000000000000000000000000d5e7888bd7ddfe08b600c4671e3c967aadc0e973
- [ok] c3: owner 4 has no code
    {"code": "0xd5e7888bd7ddfe08b600c4671e3c967aadc0e973", "is": "empty"}
    found: empty, 0 bytes
- [ok] o4: owner 5 of 15 (slot 7) is 0x2b1903ebec623d1b3dd3db35598c60256f36d500
    {"storage": "0xfdffb38544dc145795e9ea2b82fc3dcb3c72e59c", "slot": "0x7", "is": "0x0000000000000000000000002b1903ebec623d1b3dd3db35598c60256f36d500"}
    found: 0x0000000000000000000000002b1903ebec623d1b3dd3db35598c60256f36d500
- [ok] c4: owner 5 has no code
    {"code": "0x2b1903ebec623d1b3dd3db35598c60256f36d500", "is": "empty"}
    found: empty, 0 bytes
- [ok] o5: owner 6 of 15 (slot 8) is 0xfb9b4e8e9da6ee1aaefe87da81fb2f019dabd3cc
    {"storage": "0xfdffb38544dc145795e9ea2b82fc3dcb3c72e59c", "slot": "0x8", "is": "0x000000000000000000000000fb9b4e8e9da6ee1aaefe87da81fb2f019dabd3cc"}
    found: 0x000000000000000000000000fb9b4e8e9da6ee1aaefe87da81fb2f019dabd3cc
- [ok] c5: owner 6 has no code
    {"code": "0xfb9b4e8e9da6ee1aaefe87da81fb2f019dabd3cc", "is": "empty"}
    found: empty, 0 bytes
- [ok] o6: owner 7 of 15 (slot 9) is 0x2166f18612550321724862d7a8e85a556833d26b
    {"storage": "0xfdffb38544dc145795e9ea2b82fc3dcb3c72e59c", "slot": "0x9", "is": "0x0000000000000000000000002166f18612550321724862d7a8e85a556833d26b"}
    found: 0x0000000000000000000000002166f18612550321724862d7a8e85a556833d26b
- [ok] c6: owner 7 has no code
    {"code": "0x2166f18612550321724862d7a8e85a556833d26b", "is": "empty"}
    found: empty, 0 bytes
- [ok] o7: owner 8 of 15 (slot 10) is 0xc5b725f0e56d457a8003b115aedd99a2e86695c2
    {"storage": "0xfdffb38544dc145795e9ea2b82fc3dcb3c72e59c", "slot": "0xa", "is": "0x000000000000000000000000c5b725f0e56d457a8003b115aedd99a2e86695c2"}
    found: 0x000000000000000000000000c5b725f0e56d457a8003b115aedd99a2e86695c2
- [ok] c7: owner 8 has no code
    {"code": "0xc5b725f0e56d457a8003b115aedd99a2e86695c2", "is": "empty"}
    found: empty, 0 bytes
- [ok] o8: owner 9 of 15 (slot 11) is 0x20acc97e9b9a073dfd7526c83e5ccc7e8fbacd2d
    {"storage": "0xfdffb38544dc145795e9ea2b82fc3dcb3c72e59c", "slot": "0xb", "is": "0x00000000000000000000000020acc97e9b9a073dfd7526c83e5ccc7e8fbacd2d"}
    found: 0x00000000000000000000000020acc97e9b9a073dfd7526c83e5ccc7e8fbacd2d
- [ok] c8: owner 9 has no code
    {"code": "0x20acc97e9b9a073dfd7526c83e5ccc7e8fbacd2d", "is": "empty"}
    found: empty, 0 bytes
- [ok] o9: owner 10 of 15 (slot 12) is 0x37f20789d94582cd44aa933332c2d0bb36dea7e1
    {"storage": "0xfdffb38544dc145795e9ea2b82fc3dcb3c72e59c", "slot": "0xc", "is": "0x00000000000000000000000037f20789d94582cd44aa933332c2d0bb36dea7e1"}
    found: 0x00000000000000000000000037f20789d94582cd44aa933332c2d0bb36dea7e1
- [ok] c9: owner 10 has no code
    {"code": "0x37f20789d94582cd44aa933332c2d0bb36dea7e1", "is": "empty"}
    found: empty, 0 bytes
- [ok] o10: owner 11 of 15 (slot 13) is 0x4266905e48a31c40a682891fdd8c3284c019a377
    {"storage": "0xfdffb38544dc145795e9ea2b82fc3dcb3c72e59c", "slot": "0xd", "is": "0x0000000000000000000000004266905e48a31c40a682891fdd8c3284c019a377"}
    found: 0x0000000000000000000000004266905e48a31c40a682891fdd8c3284c019a377
- [ok] c10: owner 11 has no code
    {"code": "0x4266905e48a31c40a682891fdd8c3284c019a377", "is": "empty"}
    found: empty, 0 bytes
- [ok] o11: owner 12 of 15 (slot 14) is 0xbe12270858780c741f06e4aeb628f19b7b8056a3
    {"storage": "0xfdffb38544dc145795e9ea2b82fc3dcb3c72e59c", "slot": "0xe", "is": "0x000000000000000000000000be12270858780c741f06e4aeb628f19b7b8056a3"}
    found: 0x000000000000000000000000be12270858780c741f06e4aeb628f19b7b8056a3
- [ok] c11: owner 12 has no code
    {"code": "0xbe12270858780c741f06e4aeb628f19b7b8056a3", "is": "empty"}
    found: empty, 0 bytes
- [ok] o12: owner 13 of 15 (slot 15) is 0x8bb2472485b8b112cc166728d719d38b210c781e
    {"storage": "0xfdffb38544dc145795e9ea2b82fc3dcb3c72e59c", "slot": "0xf", "is": "0x0000000000000000000000008bb2472485b8b112cc166728d719d38b210c781e"}
    found: 0x0000000000000000000000008bb2472485b8b112cc166728d719d38b210c781e
- [ok] c12: owner 13 has no code
    {"code": "0x8bb2472485b8b112cc166728d719d38b210c781e", "is": "empty"}
    found: empty, 0 bytes
- [ok] o13: owner 14 of 15 (slot 16) is 0x4559fdc761d9f75542a16b0aace85efe5085eb04
    {"storage": "0xfdffb38544dc145795e9ea2b82fc3dcb3c72e59c", "slot": "0x10", "is": "0x0000000000000000000000004559fdc761d9f75542a16b0aace85efe5085eb04"}
    found: 0x0000000000000000000000004559fdc761d9f75542a16b0aace85efe5085eb04
- [ok] c13: owner 14 has no code
    {"code": "0x4559fdc761d9f75542a16b0aace85efe5085eb04", "is": "empty"}
    found: empty, 0 bytes
- [ok] o14: owner 15 of 15 (slot 17) is 0x819e5b3e5fa2a573880f28b341d9cb8fc2093460
    {"storage": "0xfdffb38544dc145795e9ea2b82fc3dcb3c72e59c", "slot": "0x11", "is": "0x000000000000000000000000819e5b3e5fa2a573880f28b341d9cb8fc2093460"}
    found: 0x000000000000000000000000819e5b3e5fa2a573880f28b341d9cb8fc2093460
- [ok] c14: owner 15 has no code
    {"code": "0x819e5b3e5fa2a573880f28b341d9cb8fc2093460", "is": "empty"}
    found: empty, 0 bytes

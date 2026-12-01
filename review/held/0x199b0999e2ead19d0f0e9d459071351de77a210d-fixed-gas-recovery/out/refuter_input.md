# The card, as a reader sees it

[CRITICAL] Breaks when EIP-8151 goes live · candidate  (as of 2026-11-18)
A relayed-call wallet's fixed 3,000-gas owner check locks its tokens for good

Contract: unnamed 0x199b0999e2ead19d0f0e9d459071351de77a210d
Found by: eip-8151-impact · Gives the signature check a fixed amount of gas; once the check costs more, every signature fails.
Holds in ETH and priced tokens: $0, users' funds
Activity: 0 transactions in 90 days
Upgradeable: no
Code: decompiled (code/0x7ba8390bfb56a852e29e348e39800ac09a09329fcb068293316f1a269fbd9798.sol)

Why this severity: The 3,000 gas is a constant; the wallet is no proxy, and changeOwner replaces the key, not the gas.

What happens: This wallet moves tokens only on its owner's signature, checked with a 3,000-gas ecrecover; it holds 0.4786 DAI. EIP-8151 raises the cost above 3,000, so every relayed call reverts with "Signer does not match owner" and the DAI stays stuck.

What the team can do: Owner 0x236e...781a: move the DAI out with a signed relayed transfer before EIP-8151; the wallet cannot be fixed.

Evidence:
- The [runtime code](https://etherscan.io/address/0x199b0999e2ead19d0f0e9d459071351de77a210d#code) calls address 1 with a constant 3,000 gas and compares the result with the stored owner.
- A [relayed call](https://etherscan.io/tx/0x12868c2ddd3ba65f77a5a12fc5cb1de1bec937d9a5be531b5dd41f9aff2be22c) recovered the owner and succeeded.

# Sentences of What happens

- what-1: This wallet moves tokens only on its owner's signature, checked with a 3,000-gas ecrecover; it holds 0.4786 DAI.  (checks: gascall, ownercmp, dai, relayed)
- what-2: EIP-8151 raises the cost above 3,000, so every relayed call reverts with "Signer does not match owner" and the DAI stays stuck.  (checks: gascall, ownercmp, msg)

# Other parts and their checks

- evidence-1: checks gascall, ownercmp
- evidence-2: checks usetx
- justification: checks gascall, changeowner
- action: checks owner, gascall, dai, relayed
- whose (users): checks owner, ownercmp, dai
- pattern PQ-14, severity CRITICAL, impact funds-locked, evidence level bytecode

# The author's checks, as run

- [ok] gascall: the code CALLs the ecrecover precompile with a constant 3,000 gas, ignores the success flag and reads the output word at 0xc0
    {"bytecode": "0x199b0999e2ead19d0f0e9d459071351de77a210d", "has": "61062060006001610bb8f15060c05161"}
    found: present in 9,899 bytes
- [ok] ownercmp: the recovered address is compared with the owner in storage slot 0
    {"bytecode": "0x199b0999e2ead19d0f0e9d459071351de77a210d", "has": "6000546105a05114"}
    found: present in 9,899 bytes
- [ok] msg: a mismatch reverts with "Signer does not match owner"
    {"bytecode": "0x199b0999e2ead19d0f0e9d459071351de77a210d", "has": "5369676e657220646f6573206e6f74206d61746368206f776e6572"}
    found: present in 9,899 bytes
- [ok] changeowner: changeOwner(address) is in the dispatcher; it checks CALLER against slot 0 and writes slot 0
    {"bytecode": "0x199b0999e2ead19d0f0e9d459071351de77a210d", "has": "63a6f9dae1600051141561010b57"}
    found: present in 9,899 bytes
- [ok] relayed: the relayed token-transfer function 0x1c54e580 is in the dispatcher
    {"bytecode": "0x199b0999e2ead19d0f0e9d459071351de77a210d", "has": "631c54e580"}
    found: present in 9,899 bytes
- [ok] owner: the owner is 0x236e...781a
    {"storage": "0x199b0999e2ead19d0f0e9d459071351de77a210d", "slot": "0x0", "is": "0x000000000000000000000000236ebd377a44925a3428ed2d322014e4c0dc781a"}
    found: 0x000000000000000000000000236ebd377a44925a3428ed2d322014e4c0dc781a
- [ok] ownercode: the owner is an account with no code, so it can sign today
    {"code": "0x236ebd377a44925a3428ed2d322014e4c0dc781a", "is": "empty"}
    found: empty, 0 bytes
- [ok] dai: the wallet holds 0.4786 DAI
    {"call": "0x6b175474e89094c44da98b954eedeac495271d0f", "fn": "balanceOf(address)(uint256)", "args": ["0x199b0999e2ead19d0f0e9d459071351de77a210d"], "is": "478637138779179502"}
    found: 478637138779179502
- [ok] usetx: a relayed call to the wallet succeeded
    {"tx": "0x12868c2ddd3ba65f77a5a12fc5cb1de1bec937d9a5be531b5dd41f9aff2be22c", "to": "0x199b0999e2ead19d0f0e9d459071351de77a210d", "ok": true}
    found: block 9,505,137, to 0x199b0999e2ead19d0f0e9d459071351de77a210d, succeeded

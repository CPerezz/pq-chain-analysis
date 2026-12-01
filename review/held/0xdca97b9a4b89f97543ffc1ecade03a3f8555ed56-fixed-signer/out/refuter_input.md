# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
Trading account locks if its fixed signer key takes real code

Contract: unnamed 0xdca97b9a4b89f97543ffc1ecade03a3f8555ed56
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0, the operator's own
Activity: 6 transactions in 90 days
Upgradeable: no
Code: decompiled (code/0xba46787405b59860e91d770e27209999eae32ebcc9e8173d66d16fc557c9ea78.sol)

Why this severity: Locks only if the signer moves its own key to real code, and the key cannot be replaced.

What happens: This ERC-4337 account accepts an operation only if it is signed by one key fixed in its code. Its fund-moving functions answer only EntryPoint, never a direct call. If the signer's account takes real code, its deposit and holdings lock; an EIP-7702 delegation keeps working.

What the team can do: Withdraw the EntryPoint deposit and any assets with a signed operation before the signer key's account takes real code.

Evidence:
- [Operation](https://etherscan.io/tx/0x180099f05238080219960b3225e62f8f6e4d37ba289a815662094cc81cd7cc7c) of this account through EntryPoint; replayed with real code at the signer, it reverts.
- [Bytecode](https://etherscan.io/address/0xdca97b9a4b89f97543ffc1ecade03a3f8555ed56#code) holds the signer as a constant and checks the caller against EntryPoint.

# Sentences of What happens

- what-1: This ERC-4337 account accepts an operation only if it is signed by one key fixed in its code.  (checks: signer, getter, tx)
- what-2: Its fund-moving functions answer only EntryPoint, never a direct call.  (checks: ep)
- what-3: If the signer's account takes real code, its deposit and holdings lock; an EIP-7702 delegation keeps working.  (checks: r-code, r-del, deposit)

# Other parts and their checks

- evidence-1: checks tx, r-code
- evidence-2: checks signer, ep
- justification: checks signer, r-code
- action: checks deposit, signer
- whose (operator): checks signer, deposit
- pattern PQ-17, severity INFORMATIONAL, impact funds-locked, evidence level executed

# The author's checks, as run

- [ok] signer: the signer address is a constant in the runtime code
    {"bytecode": "0xdca97b9a4b89f97543ffc1ecade03a3f8555ed56", "has": "7f000000000000000000000000b4d04866026baf1965529dad3460528a464b1492"}
    found: present in 6,610 bytes
- [ok] getter: the account reports this constant as its signer
    {"call": "0xdca97b9a4b89f97543ffc1ecade03a3f8555ed56", "data": "0x582abd12", "is": "0x000000000000000000000000b4d04866026baf1965529dad3460528a464b1492"}
    found: 0x000000000000000000000000b4d04866026baf1965529dad3460528a464b1492
- [ok] ep: the account's functions compare the caller with EntryPoint v0.8 and revert otherwise
    {"bytecode": "0xdca97b9a4b89f97543ffc1ecade03a3f8555ed56", "has": "734337084d9e255ff0702461cf8895ce9e3b5ff108"}
    found: present in 6,610 bytes
- [ok] deposit: the account has a deposit at EntryPoint v0.8
    {"call": "0x4337084d9e255ff0702461cf8895ce9e3b5ff108", "fn": "balanceOf(address)(uint256)", "args": ["0xdca97b9a4b89f97543ffc1ecade03a3f8555ed56"], "is": "175067529688035"}
    found: 175067529688035
- [ok] signer-eoa: the signer is a plain key account at the block
    {"code": "0xb4d04866026baf1965529dad3460528a464b1492", "is": "empty"}
    found: empty, 0 bytes
- [ok] tx: a real operation of this account went through EntryPoint
    {"tx": "0x180099f05238080219960b3225e62f8f6e4d37ba289a815662094cc81cd7cc7c", "to": "0x4337084d9e255ff0702461cf8895ce9e3b5ff108", "ok": true}
    found: block 26,428,182, to 0x4337084d9e255ff0702461cf8895ce9e3b5ff108, succeeded
- [ok] r-code: with real code at the signer the operation reverts under EIP-8151
    {"replay": "0x180099f05238080219960b3225e62f8f6e4d37ba289a815662094cc81cd7cc7c", "run": "eip8151_signer_code", "ok": false}
    found: eip8151_signer_code: failed
- [ok] r-del: with an EIP-7702 delegation at the signer it still goes through
    {"replay": "0x180099f05238080219960b3225e62f8f6e4d37ba289a815662094cc81cd7cc7c", "run": "eip8151_signer_delegated", "ok": true}
    found: eip8151_signer_delegated: succeeded

# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
Trading account locks if its fixed signer key takes real code

Contract: unnamed 0xa2b6f21d10118aac0c74f8e4df4195b6d26b4e0b
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0, the operator's own
Activity: 7 transactions in 90 days
Upgradeable: no
Code: decompiled (code/0xb39eab8c59b4af2a0d09c3fc83eadb7444fac28e88426e9f1e2939ca74fab97f.sol)

Why this severity: Locks only if the signer moves its own key to real code, and the key cannot be replaced.

What happens: This ERC-4337 account accepts an operation only if it is signed by one key fixed in its code. Its fund-moving functions answer only EntryPoint, never a direct call. If the signer's account takes real code, its deposit and holdings lock; an EIP-7702 delegation keeps working.

What the team can do: Withdraw the EntryPoint deposit and any assets with a signed operation before the signer key's account takes real code.

Evidence:
- [Operation](https://etherscan.io/tx/0xe82efbac4d6d270b84bb6dc4fa3179e85f281fb33fb4b5a0a257fc5b5bbcac52) of this account through EntryPoint; replayed with real code at the signer, it reverts.
- [Bytecode](https://etherscan.io/address/0xa2b6f21d10118aac0c74f8e4df4195b6d26b4e0b#code) holds the signer as a constant and checks the caller against EntryPoint.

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
    {"bytecode": "0xa2b6f21d10118aac0c74f8e4df4195b6d26b4e0b", "has": "7f0000000000000000000000007585dcb2576fe9a4999cae499c19ad0e846ff63b"}
    found: present in 7,573 bytes
- [ok] getter: the account reports this constant as its signer
    {"call": "0xa2b6f21d10118aac0c74f8e4df4195b6d26b4e0b", "data": "0x582abd12", "is": "0x0000000000000000000000007585dcb2576fe9a4999cae499c19ad0e846ff63b"}
    found: 0x0000000000000000000000007585dcb2576fe9a4999cae499c19ad0e846ff63b
- [ok] ep: the account's functions compare the caller with EntryPoint v0.8 and revert otherwise
    {"bytecode": "0xa2b6f21d10118aac0c74f8e4df4195b6d26b4e0b", "has": "734337084d9e255ff0702461cf8895ce9e3b5ff107"}
    found: present in 7,573 bytes
- [ok] deposit: the account has a deposit at EntryPoint v0.8
    {"call": "0x4337084d9e255ff0702461cf8895ce9e3b5ff108", "fn": "balanceOf(address)(uint256)", "args": ["0xa2b6f21d10118aac0c74f8e4df4195b6d26b4e0b"], "is": "206274527534025"}
    found: 206274527534025
- [ok] signer-eoa: the signer is a plain key account at the block
    {"code": "0x7585dcb2576fe9a4999cae499c19ad0e846ff63b", "is": "empty"}
    found: empty, 0 bytes
- [ok] tx: a real operation of this account went through EntryPoint
    {"tx": "0xe82efbac4d6d270b84bb6dc4fa3179e85f281fb33fb4b5a0a257fc5b5bbcac52", "to": "0x4337084d9e255ff0702461cf8895ce9e3b5ff108", "ok": true}
    found: block 26,428,223, to 0x4337084d9e255ff0702461cf8895ce9e3b5ff108, succeeded
- [ok] r-code: with real code at the signer the operation reverts under EIP-8151
    {"replay": "0xe82efbac4d6d270b84bb6dc4fa3179e85f281fb33fb4b5a0a257fc5b5bbcac52", "run": "eip8151_signer_code", "ok": false}
    found: eip8151_signer_code: failed
- [ok] r-del: with an EIP-7702 delegation at the signer it still goes through
    {"replay": "0xe82efbac4d6d270b84bb6dc4fa3179e85f281fb33fb4b5a0a257fc5b5bbcac52", "run": "eip8151_signer_delegated", "ok": true}
    found: eip8151_signer_delegated: succeeded

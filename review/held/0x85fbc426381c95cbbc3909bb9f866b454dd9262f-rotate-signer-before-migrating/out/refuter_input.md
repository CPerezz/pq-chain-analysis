# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · candidate  (as of 2026-11-18)
Payment quote signer must rotate its key before its account takes real code

Contract: unnamed 0x85fbc426381c95cbbc3909bb9f866b454dd9262f
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0, the operator's own
Activity: 8 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0x85fbc426381c95cbbc3909bb9f866b454dd9262f#code)

Why this severity: Quotes work until the signer's account takes real code; the owner can replace the key first.

What happens: A payment function accepts a quote only if it is signed by the stored quote-signer key. The signer has no code and has sent nothing. The owner can replace the key; if the signer's account takes real code, quotes stop counting. An EIP-7702 delegation keeps working.

What the team can do: Call the quote-signer setter with a new key before the current signer's account takes real code.

Evidence:
- [Contract bytecode](https://etherscan.io/address/0x85fbc426381c95cbbc3909bb9f866b454dd9262f#code): a quote signed by the stored key passes the check; the same quote by another key reverts.

# Sentences of What happens

- what-1: A payment function accepts a quote only if it is signed by the stored quote-signer key.  (checks: refuse, accept)
- what-2: The signer has no code and has sent nothing.  (checks: scode, snonce)
- what-3: The owner can replace the key; if the signer's account takes real code, quotes stop counting. An EIP-7702 delegation keeps working.  (checks: setter, setter-other, owner)

# Other parts and their checks

- evidence-1: checks refuse, accept
- justification: checks stored, setter, setter-other
- action: checks setter, setter-other, owner
- whose (operator): checks owner, setter
- pattern PQ-17, severity INFORMATIONAL, impact liveness, evidence level bytecode

# The author's checks, as run

- [ok] stored: the stored quote signer
    {"call": "0x85fbc426381c95cbbc3909bb9f866b454dd9262f", "fn": "quoteSigner()(address)", "is": "0xd1c46c402b2e0ba07cc33057ae8115ed14dbd7f2"}
    found: 0xd1c46c402b2e0ba07cc33057ae8115ed14dbd7f2
- [ok] stslot: slot 5 holds the quote signer
    {"storage": "0x85fbc426381c95cbbc3909bb9f866b454dd9262f", "slot": 5, "is": "0xd1c46c402b2e0ba07cc33057ae8115ed14dbd7f2"}
    found: 0x000000000000000000000000d1c46c402b2e0ba07cc33057ae8115ed14dbd7f2
- [ok] refuse: a quote signed by another key is refused with this revert data
    {"call": "0x85fbc426381c95cbbc3909bb9f866b454dd9262f", "fn": "pay(bytes32,address,uint256,uint256,bytes)", "args": ["0x1111111111111111111111111111111111111111111111111111111111111111", "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48", 1000000, 4000000000, "0xcc07fc707552f0d7a487d5980d04b5c804b45019456ac0c6b921680eb50825ae5f008f8d0145fd75f52937e0f82efcf46c2bc88bb828d9312ab72f0c7dd7109f1b"], "from": "0x1111111111111111111111111111111111111111", "reverts_with": "0xf8618030"}
    found: reverted (eth_call: {'code': 3, 'message': 'execution reverted', 'data': '0xf8618030'})
- [ok] accept: with the signer slot set to the quote's key, the call gets past the signature check and fails later at the token transfer
    {"call": "0x85fbc426381c95cbbc3909bb9f866b454dd9262f", "fn": "pay(bytes32,address,uint256,uint256,bytes)", "args": ["0x1111111111111111111111111111111111111111111111111111111111111111", "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48", 1000000, 4000000000, "0xcc07fc707552f0d7a487d5980d04b5c804b45019456ac0c6b921680eb50825ae5f008f8d0145fd75f52937e0f82efcf46c2bc88bb828d9312ab72f0c7dd7109f1b"], "from": "0x1111111111111111111111111111111111111111", "reverts_with": "ERC20: transfer amount exceeds allowance", "override": {"0x85fbc426381c95cbbc3909bb9f866b454dd9262f": {"stateDiff": {"0x0000000000000000000000000000000000000000000000000000000000000005": "0x0000000000000000000000009017918fdcb0b7e4261dfd6f8f4c3bc37e47fdee"}}}}
    found: reverted (eth_call: {'code': 3, 'message': 'execution reverted: ERC20: transfer amount exceeds allowance', 'data': '0x08c379a000000000000000000000000000000000000000000000)
- [ok] scode: the signer account has no code
    {"code": "0xd1c46c402b2e0ba07cc33057ae8115ed14dbd7f2", "is": "empty"}
    found: empty, 0 bytes
- [ok] snonce: the signer has sent no transaction
    {"nonce": "0xd1c46c402b2e0ba07cc33057ae8115ed14dbd7f2", "is": 0}
    found: 0
- [ok] owner: the owner
    {"call": "0x85fbc426381c95cbbc3909bb9f866b454dd9262f", "fn": "owner()(address)", "is": "0x469d827f979833c993f68d80ad8fe8d7bb29273e"}
    found: 0x469d827f979833c993f68d80ad8fe8d7bb29273e
- [ok] ocode: the owner account has no code
    {"code": "0x469d827f979833c993f68d80ad8fe8d7bb29273e", "is": "empty"}
    found: empty, 0 bytes
- [ok] setter: the owner can call the setter
    {"call": "0x85fbc426381c95cbbc3909bb9f866b454dd9262f", "fn": "setQuoteSigner(address)()", "args": ["0x2222222222222222222222222222222222222222"], "from": "0x469d827f979833c993f68d80ad8fe8d7bb29273e", "is": []}
    found: 
- [ok] setter-other: another address is refused
    {"call": "0x85fbc426381c95cbbc3909bb9f866b454dd9262f", "fn": "setQuoteSigner(address)()", "args": ["0x2222222222222222222222222222222222222222"], "from": "0x2222222222222222222222222222222222222222", "reverts_with": "0x118cdaa7"}
    found: reverted (eth_call: {'code': 3, 'message': 'execution reverted', 'data': '0x118cdaa70000000000000000000000002222222222222222222222222222222222222222'})
- [ok] nopause: no paused() function
    {"selector": "0x85fbc426381c95cbbc3909bb9f866b454dd9262f", "fn": "paused()", "absent": true}
    found: 0x5c975abb absent

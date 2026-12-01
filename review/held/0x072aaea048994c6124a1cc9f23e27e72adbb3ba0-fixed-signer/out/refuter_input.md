# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · candidate  (as of 2026-11-18)
Trading account locks if its fixed signer key moves to real code

Contract: unnamed 0x072aaea048994c6124a1cc9f23e27e72adbb3ba0
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0
Activity: 7 transactions in 90 days
Upgradeable: no
Code: decompiled (code/0xf0110817de62e745f992f402b801e557a97ad9432f31ac6ce4a5271ecfa0458c.sol)

Why this severity: Breaks only if the signer moves its own account to real code.

What happens: This ERC-4337 account accepts an operation only when its ECDSA signature recovers to a signer fixed in its code; fund-moving functions accept only EntryPoint v0.8. If that signer takes real code, its 0.0002 ETH EntryPoint deposit locks; an EIP-7702 delegation keeps working.

What the team can do: Before moving key 0x208d1e45... to real code, move this account's assets and its EntryPoint deposit out with a signed user operation.

Evidence:
- [The account's code](https://etherscan.io/address/0x072aaea048994c6124a1cc9f23e27e72adbb3ba0#code) compares the recovered address with the constant signer and checks the EntryPoint as caller.

# Sentences of What happens

- what-1: This ERC-4337 account accepts an operation only when its ECDSA signature recovers to a signer fixed in its code; fund-moving functions accept only EntryPoint v0.8.  (checks: recover, gate, epconst)
- what-2: If that signer takes real code, its 0.0002 ETH EntryPoint deposit locks; an EIP-7702 delegation keeps working.  (checks: recover, gate, deposit)

# Other parts and their checks

- evidence-1: checks recover, gate
- justification: checks recover, gate, scode, snonce
- action: checks recover, gate, deposit
- pattern PQ-17, severity INFORMATIONAL, impact funds-locked, evidence level bytecode

# The author's checks, as run

- [ok] recover: the recovered address is compared with the constant signer 0x208d1e45...
    {"bytecode": "0x072aaea048994c6124a1cc9f23e27e72adbb3ba0", "has": "91602435611965565b6001600160a01b039081167f000000000000000000000000208d1e45657bb2e4c7f2e05aa4949253f49e438e909116036102f6575f905b80"}
    found: present in 6,868 bytes
- [ok] gate: functions compare the caller with the word stored at code offset 0x1a7f
    {"bytecode": "0x072aaea048994c6124a1cc9f23e27e72adbb3ba0", "has": "5f80516020611a7f8339815191523303"}
    found: present in 6,868 bytes
- [ok] epconst: that word is EntryPoint v0.8
    {"bytecode": "0x072aaea048994c6124a1cc9f23e27e72adbb3ba0", "has": "0000000000000000000000004337084d9e255ff0702461cf8895ce9e3b5ff108"}
    found: present in 6,868 bytes
- [ok] scode: the signer has no code at the block
    {"code": "0x208d1e45657bb2e4c7f2e05aa4949253f49e438e", "is": "empty"}
    found: empty, 0 bytes
- [ok] snonce: the signer has sent no transaction itself
    {"nonce": "0x208d1e45657bb2e4c7f2e05aa4949253f49e438e", "is": 0}
    found: 0
- [ok] deposit: the account has 0.0002 ETH deposited at EntryPoint v0.8
    {"call": "0x4337084d9e255ff0702461cf8895ce9e3b5ff108", "fn": "balanceOf(address)(uint256)", "args": ["0x072aaea048994c6124a1cc9f23e27e72adbb3ba0"], "is": "209230383655359"}
    found: 209230383655359

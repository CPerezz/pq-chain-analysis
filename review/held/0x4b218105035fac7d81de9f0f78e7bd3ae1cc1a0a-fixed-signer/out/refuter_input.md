# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · candidate  (as of 2026-11-18)
Single-key wallet: its fixed key must move the ETH out before taking real code

Contract: unnamed 0x4b218105035fac7d81de9f0f78e7bd3ae1cc1a0a
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $45, users' funds (this address)
Activity: 0 transactions in 90 days
Upgradeable: no
Code: decompiled (code/0x637a92fd500150baf961ebf4de916ceaf3aaf010423e9262db5fa003f3706808.sol)

Why this severity: Breaks only if the key's own account takes real code; the key can move the ETH out first.

What happens: This wallet pays out ETH only when a signature recovers to one key written into its code; no function replaces that key. If that key's account takes real code, nothing gets the 0.025 ETH out; an EIP-7702 delegation keeps working.

What the team can do: Before the holder of key 0x557f…02c7 moves that account to real code, sign a transfer of this wallet's ETH to another address.

Evidence:
- The [runtime code](https://etherscan.io/address/0x4b218105035fac7d81de9f0f78e7bd3ae1cc1a0a#code) holds the key 0x557f…02c7 as a constant next to its recovery and value transfer.

# Sentences of What happens

- what-1: This wallet pays out ETH only when a signature recovers to one key written into its code; no function replaces that key.  (checks: keysel, keyconst, recover)
- what-2: If that key's account takes real code, nothing gets the 0.025 ETH out; an EIP-7702 delegation keeps working.  (checks: keyconst, bal, keyeoa)

# Other parts and their checks

- evidence-1: checks keyconst, recover, pay
- justification: checks keysel, keyconst, recover, pay
- action: checks keyconst, keyeoa, pay, keynonce
- whose (users): checks keyconst, bal
- pattern PQ-17, severity INFORMATIONAL, impact funds-locked, evidence level bytecode

# The author's checks, as run

- [ok] keysel: the paying function exists
    {"bytecode": "0x4b218105035fac7d81de9f0f78e7bd3ae1cc1a0a", "has": "636de725a3"}
    found: present in 1,719 bytes
- [ok] keyconst: the key is a constant pushed by the code
    {"bytecode": "0x4b218105035fac7d81de9f0f78e7bd3ae1cc1a0a", "has": "73557fa19371f9786704e9767f25839047da1602c7"}
    found: present in 1,719 bytes
- [ok] recover: the recovery is a static call forwarding all gas
    {"bytecode": "0x4b218105035fac7d81de9f0f78e7bd3ae1cc1a0a", "has": "5afa"}
    found: present in 1,719 bytes
- [ok] pay: the payout CALL forwards all gas minus 34,710
    {"bytecode": "0x4b218105035fac7d81de9f0f78e7bd3ae1cc1a0a", "has": "6187965a03f1"}
    found: present in 1,719 bytes
- [ok] keyeoa: the key's account has no code at the block
    {"code": "0x557fa19371f9786704e9767f25839047da1602c7", "is": "empty"}
    found: empty, 0 bytes
- [ok] keynonce: the key's account is live (1,030 transactions)
    {"nonce": "0x557fa19371f9786704e9767f25839047da1602c7", "is": 1030}
    found: 1030
- [ok] bal: the wallet holds 0.025 ETH
    {"call": "0xca11bde05977b3631167028862be2a173976ca11", "fn": "getEthBalance(address)(uint256)", "args": ["0x4b218105035fac7d81de9f0f78e7bd3ae1cc1a0a"], "is": 25000000000000000}
    found: 25000000000000000

# The card, as a reader sees it

[MEDIUM] Forgeable by a quantum computer · candidate  (as of 2026-11-18)
Wallet with five fixed ECDSA signers: forging three of their keys moves its ETH

Contract: unnamed 0x2cc81b80a293408a89084c77a0983de0730f731a
Found by: eip-8151-impact · A wallet controlled by owner keys in today's scheme; a quantum computer could forge an owner's key.
Holds in ETH and priced tokens: $47,979,732, whose funds not established (this address)
Activity: 14 transactions in 90 days
Upgradeable: no
Code: bytecode (https://etherscan.io/address/0x2cc81b80a293408a89084c77a0983de0730f731a#code)

Why this severity: Forging three of five fixed signer keys moves the funds; only the signers moving the funds to a new wallet fixes it.

What happens: This wallet sends ETH or tokens when a signer calls it with ECDSA signatures of three of its five signers; it holds 26,588 ETH. Nothing replaces the signers, and only signers may send, so forging three signer keys takes everything. A signer that upgrades its own account stays forgeable.

What the team can do: Have three signers move the funds to a wallet whose signers can be replaced by post-quantum ones, then stop using this one.

Evidence:
- [Its code](https://etherscan.io/address/0x2cc81b80a293408a89084c77a0983de0730f731a#code) recovers each signature with ECDSA, needs three different stored signers and never asks a signer's account.
- Its [nine functions](https://etherscan.io/address/0x2cc81b80a293408a89084c77a0983de0730f731a#code) write only a safe-mode flag and sequence ids: no signer change, no upgrade; every allowed sender is one of the five signers.
- It still takes deposits ([2,590 ETH](https://etherscan.io/tx/0x0ea1a66a9efdf88e1a38c124946c989f77ea33dc576bc232587ad4bef51dbb37)), and none of its five signers has real code.

# Sentences of What happens

- what-1: This wallet sends ETH or tokens when a signer calls it with ECDSA signatures of three of its five signers; it holds 26,588 ETH.  (checks: recover, threshold, loop, signer-check, sender-check, n-needed, n-signers, balance)
- what-2: Nothing replaces the signers, and only signers may send, so forging three signer keys takes everything.  (checks: safe-store, seq-store, dispatch, n-senders, sender-0, sender-1, sender-2, sender-3, sender-4, sender-5, sender-6, sender-7, sender-8, sender-9, sender-10)
- what-3: A signer that upgrades its own account stays forgeable.  (checks: recover, no1271a, no1271b)

# Other parts and their checks

- evidence-1: checks recover, threshold, loop, signer-check, signer-list, n-needed, no1271a, no1271b
- evidence-2: checks dispatch, safe-store, seq-store, no-proxy, sel-signers, sel-senders, sel-setsafe, n-senders, sender-0, sender-1, sender-2, sender-3, sender-4, sender-5, sender-6, sender-7, sender-8, sender-9, sender-10, signer-0, signer-1, signer-2, signer-3, signer-4
- evidence-3: checks deposit, signer-0, signer-1, signer-2, signer-3, signer-4, plain-0, plain-1, plain-2, plain-3, plain-4
- justification: checks n-needed, n-signers, recover, signer-check, safe-store, seq-store, no-proxy
- action: checks n-needed, sender-check, safe-store, seq-store
- pattern PQ-12, severity MEDIUM, impact funds-loss, evidence level bytecode

# The author's checks, as run

- [ok] recover: each signature is recovered by a call to precompile 1 with all remaining gas
    {"bytecode": "0x2cc81b80a293408a89084c77a0983de0730f731a", "has": "600186828585604051600081526020016040526040518085600019166000191681526020018460ff1660ff1681526020018360001916600019168152602001826000191660001916815260200194505050505060206040516020810390808403906000865af1"}
    found: present in 4,635 bytes
- [ok] threshold: the signatures must be exactly the number in slot 3 times 65 bytes
    {"bytecode": "0x2cc81b80a293408a89084c77a0983de0730f731a", "has": "6041955085600354028a51141515610cd357600080fd5b"}
    found: present in 4,635 bytes
- [ok] loop: one signature is recovered per unit of the number in slot 3
    {"bytecode": "0x2cc81b80a293408a89084c77a0983de0730f731a", "has": "600354841015610e8e57"}
    found: present in 4,635 bytes
- [ok] signer-check: each recovered address must pass isSigner and must not repeat, or the call reverts
    {"bytecode": "0x2cc81b80a293408a89084c77a0983de0730f731a", "has": "610e0c8b846110a4565b9050610e1781610519565b1515610e2257600080fd5b610e2c8186611171565b15610e3657600080fd5b"}
    found: present in 4,635 bytes
- [ok] signer-list: isSigner walks the address array in slot 0
    {"bytecode": "0x2cc81b80a293408a89084c77a0983de0730f731a", "has": "600080600090505b6000805490508110156105b157"}
    found: present in 4,635 bytes
- [ok] sender-check: a send requires its caller to pass isSender, else it reverts; it skips nothing
    {"bytecode": "0x2cc81b80a293408a89084c77a0983de0730f731a", "has": "600061098533610bca565b151561099057600080fd5b"}
    found: present in 4,635 bytes
- [ok] dispatch: the code dispatches nine functions and otherwise falls to its fallback
    {"bytecode": "0x2cc81b80a293408a89084c77a0983de0730f731a", "has": "80632079fb9a146101335780637df73e27146101a0578063959f9114146101fb57806397f6c4481461021257806398f44b9a146102f25780639977c78a146103b9578063a0b7967b14610426578063abe3219c14610451578063e384346314610480575b"}
    found: present in 4,635 bytes
- [ok] safe-store: the safe-mode switch only sets the flag byte of slot 4 to one
    {"bytecode": "0x2cc81b80a293408a89084c77a0983de0730f731a", "has": "6001600460006101000a81548160ff021916908315150217905550"}
    found: present in 4,635 bytes
- [ok] seq-store: the other write stores a sequence id in one of slots 5 to 14
    {"bytecode": "0x2cc81b80a293408a89084c77a0983de0730f731a", "has": "82600583600a8110151561109a57fe5b0181905550"}
    found: present in 4,635 bytes
- [ok] sel-signers: a read of the signer list
    {"selector": "0x2cc81b80a293408a89084c77a0983de0730f731a", "fn": "signers(uint256)"}
    found: 0x2079fb9a present
- [ok] sel-senders: a read of the sender list
    {"selector": "0x2cc81b80a293408a89084c77a0983de0730f731a", "fn": "senders(uint256)"}
    found: 0x9977c78a present
- [ok] sel-setsafe: the safe-mode switch
    {"selector": "0x2cc81b80a293408a89084c77a0983de0730f731a", "fn": "setSafeMode()"}
    found: 0x959f9114 present
- [ok] no1271a: the code never asks a signer's account through ERC-1271
    {"selector": "0x2cc81b80a293408a89084c77a0983de0730f731a", "fn": "isValidSignature(bytes32,bytes)", "absent": true}
    found: 0x1626ba7e absent
- [ok] no1271b: nor through the legacy ERC-1271 selector
    {"selector": "0x2cc81b80a293408a89084c77a0983de0730f731a", "fn": "isValidSignature(bytes,bytes)", "absent": true}
    found: 0x20c13b0b absent
- [ok] n-signers: the signer list holds five addresses
    {"storage": "0x2cc81b80a293408a89084c77a0983de0730f731a", "slot": 0, "is": 5}
    found: 0x0000000000000000000000000000000000000000000000000000000000000005
- [ok] n-senders: the sender list holds eleven entries
    {"storage": "0x2cc81b80a293408a89084c77a0983de0730f731a", "slot": 1, "is": 11}
    found: 0x000000000000000000000000000000000000000000000000000000000000000b
- [ok] n-needed: three signatures are required
    {"storage": "0x2cc81b80a293408a89084c77a0983de0730f731a", "slot": 3, "is": 3}
    found: 0x0000000000000000000000000000000000000000000000000000000000000003
- [ok] safe-off: safe mode is off
    {"storage": "0x2cc81b80a293408a89084c77a0983de0730f731a", "slot": 4, "is": 0}
    found: 0x0000000000000000000000000000000000000000000000000000000000000000
- [ok] no-proxy: the EIP-1967 implementation slot is empty
    {"storage": "0x2cc81b80a293408a89084c77a0983de0730f731a", "slot": "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc", "is": 0}
    found: 0x0000000000000000000000000000000000000000000000000000000000000000
- [ok] balance: the wallet holds 26,588.05 ETH
    {"call": "0xca11bde05977b3631167028862be2a173976ca11", "fn": "getEthBalance(address)(uint256)", "args": ["0x2cc81b80a293408a89084c77a0983de0730f731a"], "is": "26588050000061000000000"}
    found: 26588050000061000000000
- [ok] deposit: a 2,590 ETH deposit to the wallet succeeded at block 26,404,393
    {"tx": "0x0ea1a66a9efdf88e1a38c124946c989f77ea33dc576bc232587ad4bef51dbb37", "to": "0x2cc81b80a293408a89084c77a0983de0730f731a", "ok": true}
    found: block 26,404,393, to 0x2cc81b80a293408a89084c77a0983de0730f731a, succeeded
- [ok] seq-7: sequence id 3 is used: at least three signed sends ran
    {"storage": "0x2cc81b80a293408a89084c77a0983de0730f731a", "slot": 7, "is": 3}
    found: 0x0000000000000000000000000000000000000000000000000000000000000003
- [ok] signer-0: signer 0 of the five
    {"call": "0x2cc81b80a293408a89084c77a0983de0730f731a", "fn": "signers(uint256)(address)", "args": [0], "is": "0xcac178f2fed6a02208dcf8057cf76632d8a39065"}
    found: 0xcac178f2fed6a02208dcf8057cf76632d8a39065
- [ok] plain-0: signer 0 has no code
    {"code": "0xcac178f2fed6a02208dcf8057cf76632d8a39065", "is": "empty"}
    found: empty, 0 bytes
- [ok] nonce-0: signer 0 has sent 0 transactions
    {"nonce": "0xcac178f2fed6a02208dcf8057cf76632d8a39065", "is": 0}
    found: 0
- [ok] signer-1: signer 1 of the five
    {"call": "0x2cc81b80a293408a89084c77a0983de0730f731a", "fn": "signers(uint256)(address)", "args": [1], "is": "0xed90af46e440f83fff0a9270c6e09402a2a92e6c"}
    found: 0xed90af46e440f83fff0a9270c6e09402a2a92e6c
- [ok] plain-1: signer 1 has no code
    {"code": "0xed90af46e440f83fff0a9270c6e09402a2a92e6c", "is": "empty"}
    found: empty, 0 bytes
- [ok] nonce-1: signer 1 has sent 0 transactions
    {"nonce": "0xed90af46e440f83fff0a9270c6e09402a2a92e6c", "is": 0}
    found: 0
- [ok] signer-2: signer 2 of the five
    {"call": "0x2cc81b80a293408a89084c77a0983de0730f731a", "fn": "signers(uint256)(address)", "args": [2], "is": "0xfbe8233b91234e8ee5a5e6a793d81cc9505f08d6"}
    found: 0xfbe8233b91234e8ee5a5e6a793d81cc9505f08d6
- [ok] plain-2: signer 2 has no code
    {"code": "0xfbe8233b91234e8ee5a5e6a793d81cc9505f08d6", "is": "empty"}
    found: empty, 0 bytes
- [ok] nonce-2: signer 2 has sent 0 transactions
    {"nonce": "0xfbe8233b91234e8ee5a5e6a793d81cc9505f08d6", "is": 0}
    found: 0
- [ok] signer-3: signer 3 of the five
    {"call": "0x2cc81b80a293408a89084c77a0983de0730f731a", "fn": "signers(uint256)(address)", "args": [3], "is": "0x7e9445753f67662d49d78d8beb37951b51cec080"}
    found: 0x7e9445753f67662d49d78d8beb37951b51cec080
- [ok] plain-3: signer 3 has no code
    {"code": "0x7e9445753f67662d49d78d8beb37951b51cec080", "is": "empty"}
    found: empty, 0 bytes
- [ok] nonce-3: signer 3 has sent 0 transactions
    {"nonce": "0x7e9445753f67662d49d78d8beb37951b51cec080", "is": 0}
    found: 0
- [ok] signer-4: signer 4 of the five
    {"call": "0x2cc81b80a293408a89084c77a0983de0730f731a", "fn": "signers(uint256)(address)", "args": [4], "is": "0x21fa44ac18448b6f4fda577579f02e597a436929"}
    found: 0x21fa44ac18448b6f4fda577579f02e597a436929
- [ok] plain-4: signer 4 has no code
    {"code": "0x21fa44ac18448b6f4fda577579f02e597a436929", "is": "empty"}
    found: empty, 0 bytes
- [ok] nonce-4: signer 4 has sent 4 transactions
    {"nonce": "0x21fa44ac18448b6f4fda577579f02e597a436929", "is": 4}
    found: 4
- [ok] sender-0: sender entry 0 is signer 0
    {"call": "0x2cc81b80a293408a89084c77a0983de0730f731a", "fn": "senders(uint256)(address)", "args": [0], "is": "0xcac178f2fed6a02208dcf8057cf76632d8a39065"}
    found: 0xcac178f2fed6a02208dcf8057cf76632d8a39065
- [ok] sender-1: sender entry 1 is signer 1
    {"call": "0x2cc81b80a293408a89084c77a0983de0730f731a", "fn": "senders(uint256)(address)", "args": [1], "is": "0xed90af46e440f83fff0a9270c6e09402a2a92e6c"}
    found: 0xed90af46e440f83fff0a9270c6e09402a2a92e6c
- [ok] sender-2: sender entry 2 is signer 2
    {"call": "0x2cc81b80a293408a89084c77a0983de0730f731a", "fn": "senders(uint256)(address)", "args": [2], "is": "0xfbe8233b91234e8ee5a5e6a793d81cc9505f08d6"}
    found: 0xfbe8233b91234e8ee5a5e6a793d81cc9505f08d6
- [ok] sender-3: sender entry 3 is signer 3
    {"call": "0x2cc81b80a293408a89084c77a0983de0730f731a", "fn": "senders(uint256)(address)", "args": [3], "is": "0x7e9445753f67662d49d78d8beb37951b51cec080"}
    found: 0x7e9445753f67662d49d78d8beb37951b51cec080
- [ok] sender-4: sender entry 4 is signer 4
    {"call": "0x2cc81b80a293408a89084c77a0983de0730f731a", "fn": "senders(uint256)(address)", "args": [4], "is": "0x21fa44ac18448b6f4fda577579f02e597a436929"}
    found: 0x21fa44ac18448b6f4fda577579f02e597a436929
- [ok] sender-5: sender entry 5 is signer 0
    {"call": "0x2cc81b80a293408a89084c77a0983de0730f731a", "fn": "senders(uint256)(address)", "args": [5], "is": "0xcac178f2fed6a02208dcf8057cf76632d8a39065"}
    found: 0xcac178f2fed6a02208dcf8057cf76632d8a39065
- [ok] sender-6: sender entry 6 is signer 1
    {"call": "0x2cc81b80a293408a89084c77a0983de0730f731a", "fn": "senders(uint256)(address)", "args": [6], "is": "0xed90af46e440f83fff0a9270c6e09402a2a92e6c"}
    found: 0xed90af46e440f83fff0a9270c6e09402a2a92e6c
- [ok] sender-7: sender entry 7 is signer 2
    {"call": "0x2cc81b80a293408a89084c77a0983de0730f731a", "fn": "senders(uint256)(address)", "args": [7], "is": "0xfbe8233b91234e8ee5a5e6a793d81cc9505f08d6"}
    found: 0xfbe8233b91234e8ee5a5e6a793d81cc9505f08d6
- [ok] sender-8: sender entry 8 is signer 3
    {"call": "0x2cc81b80a293408a89084c77a0983de0730f731a", "fn": "senders(uint256)(address)", "args": [8], "is": "0x7e9445753f67662d49d78d8beb37951b51cec080"}
    found: 0x7e9445753f67662d49d78d8beb37951b51cec080
- [ok] sender-9: sender entry 9 is signer 4
    {"call": "0x2cc81b80a293408a89084c77a0983de0730f731a", "fn": "senders(uint256)(address)", "args": [9], "is": "0x21fa44ac18448b6f4fda577579f02e597a436929"}
    found: 0x21fa44ac18448b6f4fda577579f02e597a436929
- [ok] sender-10: sender entry 10 is signer 4
    {"call": "0x2cc81b80a293408a89084c77a0983de0730f731a", "fn": "senders(uint256)(address)", "args": [10], "is": "0x21fa44ac18448b6f4fda577579f02e597a436929"}
    found: 0x21fa44ac18448b6f4fda577579f02e597a436929

# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · candidate  (as of 2026-11-18)
BitGo wallet locks funds only once all three fixed signers get real code

Contract: unnamed 0x6e52681fe40fb0778b387e5d75646afcf0e9496c
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $2,485, whose funds not established
Activity: 0 transactions in 90 days
Upgradeable: no
Code: decompiled (code/0x6402b30062ebab7219e5ca08153b78bba7b62963519fcc65ae06d8e4ce70acdb.sol)

Why this severity: A real-code signer still approves by calling the wallet; funds lock only once all three signers have real code.

What happens: This wallet pays out when a fixed signer calls it and a second signer's ECDSA signature approves. A signer with real code can still call, but its signature no longer recovers; a delegation keeps working. Its 0.455 ETH locks only once all three signers have real code.

What the team can do: Have a signer move the funds to a wallet with replaceable signers before the last of the three signer accounts takes real code.

Evidence:
- [The wallet's code](https://etherscan.io/address/0x6e52681fe40fb0778b387e5d75646afcf0e9496c#code) requires a signer as caller, recovers a second signer with ECDSA and requires it to differ from the caller.
- [A signed payout](https://etherscan.io/tx/0x67c4d5e1fbd131e9408483e6c5c88e7f38e635516402705a771911f8c4e512cd) succeeded; the three signers hold no code at the block.

# Sentences of What happens

- what-1: This wallet pays out when a fixed signer calls it and a second signer's ECDSA signature approves.  (checks: callergate, ecrec, issigner, notself, fixedsigners, dispatch)
- what-2: A signer with real code can still call, but its signature no longer recovers; a delegation keeps working.  (checks: callergate, ecrec, no1271a, no1271b)
- what-3: Its 0.455 ETH locks only once all three signers have real code.  (checks: bal, callergate, notself)

# Other parts and their checks

- evidence-1: checks callergate, ecrec, issigner, notself
- evidence-2: checks payout, c0, c1, c2, n0
- justification: checks callergate, ecrec, issigner, notself, fixedsigners
- action: checks s0, s1, s2, s3, fixedsigners, dispatch
- pattern PQ-17, severity INFORMATIONAL, impact funds-locked, evidence level bytecode

# The author's checks, as run

- [ok] dispatch: the dispatcher lists nine functions; none sets signers
    {"bytecode": "0x6e52681fe40fb0778b387e5d75646afcf0e9496c", "has": "60806040526004361061008a5760003560e01c8063a0b7967b11610059578063a0b7967b14610425578063a68a76cc1461044c578063abe3219c14610454578063c210737014610469578063fc0f392d1461063957610112565b80632079fb9a146101175780632da034091461015d578063305d405f146101985780637df73e27146103de57"}
    found: present in 6,884 bytes
- [ok] callergate: a send function passes msg.sender to the isSigner routine and reverts unless it is a signer
    {"bytecode": "0x6e52681fe40fb0778b387e5d75646afcf0e9496c", "has": "7f33610b45565b6110c757"}
    found: present in 6,884 bytes
- [ok] ecrec: the second signature is recovered by a STATICCALL to the precompile forwarding all remaining gas
    {"bytecode": "0x6e52681fe40fb0778b387e5d75646afcf0e9496c", "has": "20604051602081039080840390855afa15801561106157"}
    found: present in 6,884 bytes
- [ok] issigner: after recovering the second signature, the code checks the recovered address is a signer too
    {"bytecode": "0x6e52681fe40fb0778b387e5d75646afcf0e9496c", "has": "610f5781610b4556"}
    found: present in 6,884 bytes
- [ok] notself: the recovered address is compared with msg.sender and must differ
    {"bytecode": "0x6e52681fe40fb0778b387e5d75646afcf0e9496c", "has": "600160a01b038116331415610f7657600080"}
    found: present in 6,884 bytes
- [ok] no1271a: the code never asks a signer through ERC-1271
    {"selector": "0x6e52681fe40fb0778b387e5d75646afcf0e9496c", "fn": "isValidSignature(bytes32,bytes)", "absent": true}
    found: 0x1626ba7e absent
- [ok] no1271b: nor through the legacy ERC-1271 selector
    {"selector": "0x6e52681fe40fb0778b387e5d75646afcf0e9496c", "fn": "isValidSignature(bytes,bytes)", "absent": true}
    found: 0x20c13b0b absent
- [ok] fixedsigners: the signers array holds three entries
    {"storage": "0x6e52681fe40fb0778b387e5d75646afcf0e9496c", "slot": "0x0000000000000000000000000000000000000000000000000000000000000000", "is": "0x0000000000000000000000000000000000000000000000000000000000000003"}
    found: 0x0000000000000000000000000000000000000000000000000000000000000003
- [ok] s0: signer 0 at the block
    {"call": "0x6e52681fe40fb0778b387e5d75646afcf0e9496c", "fn": "signers(uint256)(address)", "args": [0], "is": "0xe6e433e1f4f252b4825efb296b91c6c12f4827e1"}
    found: 0xe6e433e1f4f252b4825efb296b91c6c12f4827e1
- [ok] s1: signer 1 at the block
    {"call": "0x6e52681fe40fb0778b387e5d75646afcf0e9496c", "fn": "signers(uint256)(address)", "args": [1], "is": "0xee25cb1ca07dd9e75b9fe095b055be7416fcb67e"}
    found: 0xee25cb1ca07dd9e75b9fe095b055be7416fcb67e
- [ok] s2: signer 2 at the block
    {"call": "0x6e52681fe40fb0778b387e5d75646afcf0e9496c", "fn": "signers(uint256)(address)", "args": [2], "is": "0xabcba492b8abc560eef7c508875462322f7b4ac4"}
    found: 0xabcba492b8abc560eef7c508875462322f7b4ac4
- [ok] s3: there is no fourth signer
    {"call": "0x6e52681fe40fb0778b387e5d75646afcf0e9496c", "fn": "signers(uint256)(address)", "args": [3], "reverts": true}
    found: reverted (eth_call: {'code': -32003, 'message': 'EVM error: InvalidFEOpcode'})
- [ok] c0: signer 0 has no code
    {"code": "0xe6e433e1f4f252b4825efb296b91c6c12f4827e1", "is": "empty"}
    found: empty, 0 bytes
- [ok] c1: signer 1 has no code
    {"code": "0xee25cb1ca07dd9e75b9fe095b055be7416fcb67e", "is": "empty"}
    found: empty, 0 bytes
- [ok] c2: signer 2 has no code
    {"code": "0xabcba492b8abc560eef7c508875462322f7b4ac4", "is": "empty"}
    found: empty, 0 bytes
- [ok] n0: signer 0 has sent 71 transactions
    {"nonce": "0xe6e433e1f4f252b4825efb296b91c6c12f4827e1", "is": 71}
    found: 71
- [ok] payout: a signed send on this wallet succeeded
    {"tx": "0x67c4d5e1fbd131e9408483e6c5c88e7f38e635516402705a771911f8c4e512cd", "to": "0x6e52681fe40fb0778b387e5d75646afcf0e9496c", "ok": true}
    found: block 11,360,504, to 0x6e52681fe40fb0778b387e5d75646afcf0e9496c, succeeded
- [ok] bal: the wallet holds 0.455 ETH
    {"call": "0xca11bde05977b3631167028862be2a173976ca11", "fn": "getEthBalance(address)(uint256)", "args": ["0x6e52681fe40fb0778b387e5d75646afcf0e9496c"], "is": "455170100000000000"}
    found: 455170100000000000

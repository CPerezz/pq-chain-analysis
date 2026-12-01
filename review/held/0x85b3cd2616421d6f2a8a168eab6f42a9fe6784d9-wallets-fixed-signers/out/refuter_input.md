# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · candidate  (as of 2026-11-18)
BitGo-style wallet proxy locks its ETH if all three signers take real code

Contract: unnamed 0x85b3cd2616421d6f2a8a168eab6f42a9fe6784d9
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $148, whose funds not established (this address)
Activity: 0 transactions in 90 days
Upgradeable: not established
Code: decompiled (code/0xb6dbc907b2e694d145e031137bed3963ab0924131bcce5665c1e959069829c06.sol)

Why this severity: A signer with real code can still call; funds lock only once all three signers have real code.

What happens: This wallet pays out when one of three fixed signers calls it and a second, different signer's ECDSA signature approves. A signer whose account takes real code can still call but no longer signs; an EIP-7702 delegation keeps working.

What the team can do: Have two signers move the funds to a wallet with replaceable signers before all three signer accounts take real code.

Evidence:
- [The wallet's code](https://etherscan.io/address/0x4a94d2a45374e3c071df1db39c9d206b45412be1) requires the caller to be a signer and recovers a second signer's ECDSA signature, which must differ from the caller.
- [The three signers](https://etherscan.io/address/0x85b3cd2616421d6f2a8a168eab6f42a9fe6784d9) hold no code; two have sent 789 and 1,299 transactions. The wallet holds 0.082 ETH.

# Sentences of What happens

- what-1: This wallet pays out when one of three fixed signers calls it and a second, different signer's ECDSA signature approves.  (checks: callergate, loop, ecrec, notself, fixedsigners, proxy, noinit, inited)
- what-2: A signer whose account takes real code can still call but no longer signs; an EIP-7702 delegation keeps working.  (checks: callergate, loop, ecrec, no1271a, no1271b)

# Other parts and their checks

- evidence-1: checks callergate, ecrec, notself
- evidence-2: checks s0, s1, s2, c0, c1, c2, fixedsigners, bal, n0, n1, n2
- justification: checks callergate, loop, ecrec, notself, fixedsigners, proxy
- action: checks s0, s1, s2, c0, c1, c2, fixedsigners, noinit
- pattern PQ-17, severity INFORMATIONAL, impact funds-locked, evidence level bytecode

# The author's checks, as run

- [ok] callergate: the paying functions require the caller to be a stored signer
    {"bytecode": "0x4a94d2a45374e3c071df1db39c9d206b45412be1", "has": "61078933610fef565b151561079457600080fd"}
    found: present in 6,438 bytes
- [ok] loop: the signer test loops over the signers array in slot 0 and compares plain addresses
    {"bytecode": "0x4a94d2a45374e3c071df1db39c9d206b45412be1", "has": "600080549050811015611087578273ffffffffffffffffffffffffffffffffffffffff16600082815481101515"}
    found: present in 6,438 bytes
- [ok] ecrec: the second signature is recovered by a call to the precompile forwarding the remaining gas
    {"bytecode": "0x4a94d2a45374e3c071df1db39c9d206b45412be1", "has": "60206040516020810390808403906000865af1"}
    found: present in 6,438 bytes
- [ok] notself: the recovered address must be a signer and must differ from the caller
    {"bytecode": "0x4a94d2a45374e3c071df1db39c9d206b45412be1", "has": "61163881610fef565b151561164357600080fd5b3373ffffffffffffffffffffffffffffffffffffffff168173ffffffffffffffffffffffffffffffffffffffff16141561167c57600080fd"}
    found: present in 6,438 bytes
- [ok] fixedsigners: the signers array holds 3 entries
    {"storage": "0x85b3cd2616421d6f2a8a168eab6f42a9fe6784d9", "slot": "0x0", "is": "0x0000000000000000000000000000000000000000000000000000000000000003"}
    found: 0x0000000000000000000000000000000000000000000000000000000000000003
- [ok] no1271a: isValidSignature(bytes32,bytes) is not in the code
    {"selector": "0x4a94d2a45374e3c071df1db39c9d206b45412be1", "fn": "isValidSignature(bytes32,bytes)", "absent": true}
    found: 0x1626ba7e absent
- [ok] no1271b: isValidSignature(bytes,bytes) is not in the code
    {"selector": "0x4a94d2a45374e3c071df1db39c9d206b45412be1", "fn": "isValidSignature(bytes,bytes)", "absent": true}
    found: 0x20c13b0b absent
- [ok] nosetter: setSigners(address[]) is not in the code
    {"selector": "0x4a94d2a45374e3c071df1db39c9d206b45412be1", "fn": "setSigners(address[])", "absent": true}
    found: 0xa3772662 absent
- [ok] s0: signer 0 at the block
    {"call": "0x85b3cd2616421d6f2a8a168eab6f42a9fe6784d9", "fn": "signers(uint256)(address)", "args": [0], "is": "0x33b35c665496ba8e71b22373843376740401f106"}
    found: 0x33b35c665496ba8e71b22373843376740401f106
- [ok] c0: signer 0 has no code
    {"code": "0x33b35c665496ba8e71b22373843376740401f106", "is": "empty"}
    found: empty, 0 bytes
- [ok] n0: signer 0 has sent 789 transactions
    {"nonce": "0x33b35c665496ba8e71b22373843376740401f106", "is": 789}
    found: 789
- [ok] s1: signer 1 at the block
    {"call": "0x85b3cd2616421d6f2a8a168eab6f42a9fe6784d9", "fn": "signers(uint256)(address)", "args": [1], "is": "0x5b8fce37cd787e8a55dfc8db87e732aab119eb2a"}
    found: 0x5b8fce37cd787e8a55dfc8db87e732aab119eb2a
- [ok] c1: signer 1 has no code
    {"code": "0x5b8fce37cd787e8a55dfc8db87e732aab119eb2a", "is": "empty"}
    found: empty, 0 bytes
- [ok] n1: signer 1 has sent 2 transactions
    {"nonce": "0x5b8fce37cd787e8a55dfc8db87e732aab119eb2a", "is": 2}
    found: 2
- [ok] s2: signer 2 at the block
    {"call": "0x85b3cd2616421d6f2a8a168eab6f42a9fe6784d9", "fn": "signers(uint256)(address)", "args": [2], "is": "0xe3c4e792d77066a09886e035b3e6c967bab62a36"}
    found: 0xe3c4e792d77066a09886e035b3e6c967bab62a36
- [ok] c2: signer 2 has no code
    {"code": "0xe3c4e792d77066a09886e035b3e6c967bab62a36", "is": "empty"}
    found: empty, 0 bytes
- [ok] n2: signer 2 has sent 1299 transactions
    {"nonce": "0xe3c4e792d77066a09886e035b3e6c967bab62a36", "is": 1299}
    found: 1299
- [ok] bal: the wallet holds 0.082 ETH
    {"call": "0xca11bde05977b3631167028862be2a173976ca11", "fn": "getEthBalance(address)(uint256)", "args": ["0x85b3cd2616421d6f2a8a168eab6f42a9fe6784d9"], "is": "82000000000000000"}
    found: 82000000000000000
- [ok] proxy: the proxy delegatecalls a fixed implementation address
    {"bytecode": "0x85b3cd2616421d6f2a8a168eab6f42a9fe6784d9", "has": "734a94d2a45374e3c071df1db39c9d206b45412be15af4"}
    found: present in 58 bytes
- [ok] noinit: an outside account cannot re-initialise the signers
    {"call": "0x85b3cd2616421d6f2a8a168eab6f42a9fe6784d9", "fn": "initialize(address[3],address,address,address)", "args": [["0x0000000000000000000000000000000000000001", "0x0000000000000000000000000000000000000002", "0x0000000000000000000000000000000000000003"], "0x0000000000000000000000000000000000000004", "0x0000000000000000000000000000000000000005", "0x0000000000000000000000000000000000000006"], "from": "0x0000000000000000000000000000000000000009", "reverts": true}
    found: reverted (eth_call: {'code': -32003, 'message': 'EVM error: InvalidJump'})
- [ok] inited: the wallet is initialised
    {"call": "0x85b3cd2616421d6f2a8a168eab6f42a9fe6784d9", "fn": "initialized()(bool)", "is": true}
    found: True

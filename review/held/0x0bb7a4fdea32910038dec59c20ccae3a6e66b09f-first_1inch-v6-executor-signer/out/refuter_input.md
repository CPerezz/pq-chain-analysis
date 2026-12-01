# The card, as a reader sees it

[LOW] Forgeable by a quantum computer · candidate  (as of 2026-11-18)
1inch swap executor trusts a fixed ECDSA route signer; it holds only dust

Contract: unnamed 0x0bb7a4fdea32910038dec59c20ccae3a6e66b09f
Found by: top-callers-classification · Trusts one operator's signing key to move value; a quantum computer could forge that key.
Holds in ETH and priced tokens: $0, the operator's own
Activity: 2 transactions in 90 days
Upgradeable: no
Code: bytecode (https://etherscan.io/address/0x0bb7a4fdea32910038dec59c20ccae3a6e66b09f#code)

Why this severity: A forged key reaches only the executor's own balance, which is dust; users approve the router, not it.

What happens: The 1inch router calls this executor's execute during a swap; it accepts a route only if an ECDSA signature recovers to a key fixed in its code. A quantum attacker who forges that key can run any route through it, but the executor holds only dust between swaps.

What the team can do: Deploy executors with a post-quantum route check or no signature gate, and route 1inch swaps through them.

Evidence:
- The [runtime code](https://etherscan.io/address/0x0bb7a4fdea32910038dec59c20ccae3a6e66b09f#code) holds the signer 0x4447696e7878c0fa2c581768f04c3871a9a57b76 as a constant and has no owner().
- The [signer](https://etherscan.io/address/0x4447696e7878c0fa2c581768f04c3871a9a57b76) has sent no transaction; it signs routes off chain.

# Sentences of What happens

- what-1: The 1inch router calls this executor's execute during a swap; it accepts a route only if an ECDSA signature recovers to a key fixed in its code.  (checks: sel-execute, signer-const)
- what-2: A quantum attacker who forges that key can run any route through it, but the executor holds only dust between swaps.  (checks: eth, signer-const)

# Other parts and their checks

- evidence-1: checks signer-const, no-owner
- evidence-2: checks signer-nonce
- justification: checks eth, signer-const, sel-execute
- action: checks signer-const, no-owner
- whose (operator): checks eth
- pattern PQ-4, severity LOW, impact funds-loss, evidence level bytecode

# The author's checks, as run

- [ok] sel-execute: the executor's execute entry is in its code
    {"selector": "0x0bb7a4fdea32910038dec59c20ccae3a6e66b09f", "fn": "execute(address)"}
    found: 0x4b64e492 present
- [ok] signer-const: the route signer is a constant pushed by the code
    {"bytecode": "0x0bb7a4fdea32910038dec59c20ccae3a6e66b09f", "has": "7f0000000000000000000000004447696e7878c0fa2c581768f04c3871a9a57b76"}
    found: present in 19,207 bytes
- [ok] no-owner: the code has no owner() function
    {"selector": "0x0bb7a4fdea32910038dec59c20ccae3a6e66b09f", "fn": "owner()", "absent": true}
    found: 0x8da5cb5b absent
- [ok] signer-nonce: the signer has sent no transaction
    {"nonce": "0x4447696e7878c0fa2c581768f04c3871a9a57b76", "is": 0}
    found: 0
- [ok] eth: the executor holds 1 wei of ETH
    {"call": "0xca11bde05977b3631167028862be2a173976ca11", "fn": "getEthBalance(address)(uint256)", "args": ["0x0bb7a4fdea32910038dec59c20ccae3a6e66b09f"], "is": "1"}
    found: 1

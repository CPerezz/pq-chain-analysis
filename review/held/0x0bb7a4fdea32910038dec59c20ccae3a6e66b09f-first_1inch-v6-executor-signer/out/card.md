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

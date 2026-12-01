[INFORMATIONAL] Check before you migrate · candidate  (as of 2026-11-18)
PrimaBlock pool: its operator key is set once by the factory

Contract: unnamed 0xd4001a2bee20bcad4775d47499a3fc3516e93a08
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $2,637, the operator's own (this address)
Activity: 0 transactions in 90 days
Upgradeable: not established
Code: bytecode (https://etherscan.io/address/0xd4001a2bee20bcad4775d47499a3fc3516e93a08#code)

Why this severity: Breaks only if key 0xaa0afc85 takes real code; only the factory sets it, at creation.

What happens: This PrimaBlock pool (state 2) holds 1.46 ETH; signed transfers and an admin call need key 0xaa0afc85, set only by the factory. If that key takes real code its signed steps stop (an EIP-7702 delegation keeps working); it still moves the recorded ETH directly; payouts need no signature.

What the team can do: Holder of 0xaa0afc85: sign any needed pool transfers or admin calls before moving that account to real code.

Evidence:
- [Pool](https://etherscan.io/address/0xd4001a2bee20bcad4775d47499a3fc3516e93a08#code): stores key 0xaa0afc85 in slot 0x14; only the key runs 0x12d7e533 directly.
- [Deposit](https://etherscan.io/tx/0x3218fb6bc1f4d863e277a5201c2f486c62feaf39fbded3789c5e2ca5ee921c96): an investor paid in with a key-signed call.

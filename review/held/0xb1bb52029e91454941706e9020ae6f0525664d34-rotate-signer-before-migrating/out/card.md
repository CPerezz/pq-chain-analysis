[INFORMATIONAL] Check before you migrate · candidate  (as of 2026-11-18)
RAMP bridge validators must be replaced before they move to real code

Contract: EternalStorageProxy 0xb1bb52029e91454941706e9020ae6f0525664d34
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0, users' funds
Activity: not established
Upgradeable: yes
Code: bytecode (https://etherscan.io/address/0xb1bb52029e91454941706e9020ae6f0525664d34#code)

Why this severity: Works until a validator moves to real code; the validator contract's owner can replace a validator first.

What happens: This bridge releases locked RAMP when two of its two validators sign the withdrawal with ECDSA. If a validator moves its account to real code, withdrawals stop until the owner replaces it; an EIP-7702 delegation keeps working.

What the team can do: Replace a validator with addValidator and removeValidator before its account moves to real code.

Evidence:
- [executeSignatures](https://etherscan.io/address/0x13bb76fe2d6f25776a11ee9fd0e5beb55652b97e#code), the same code as this bridge's, recovers each signature with ecrecover and requires a listed validator.
- [addValidator and removeValidator](https://etherscan.io/address/0x08aa27d9530699a40327a1257be7ad15dc43888e#code) let the validator contract's owner replace a validator.

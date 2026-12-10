[INFORMATIONAL] Check before you migrate · candidate  (as of 2026-11-18)
USDT bridge validator must be replaced before it moves to real code

Contract: EternalStorageProxy 0xf208fdab10503295e74c877a4d6b1d840deb8e4f
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $2, users' funds
Activity: not established
Upgradeable: yes
Code: bytecode (https://etherscan.io/address/0xf208fdab10503295e74c877a4d6b1d840deb8e4f#code)

Why this severity: Works until its one validator moves to real code; the validator contract's owner can replace it first.

What happens: This bridge releases locked USDT when its one listed validator signs the withdrawal with ECDSA. If that validator moves its account to real code, withdrawals stop until the owner replaces it; an EIP-7702 delegation keeps working.

What the team can do: Replace the validator with addValidator and removeValidator before its account moves to real code.

Evidence:
- [executeSignatures](https://etherscan.io/address/0x13bb76fe2d6f25776a11ee9fd0e5beb55652b97e#code), the same code as this bridge's, recovers each signature with ecrecover and requires a listed validator.
- [addValidator and removeValidator](https://etherscan.io/address/0x08aa27d9530699a40327a1257be7ad15dc43888e#code), the same code as this bridge's validator contract's, let its owner replace a validator.

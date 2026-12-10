[INFORMATIONAL] Check before you migrate · candidate  (as of 2026-11-18)
Four-signature wallet cannot replace a signer whose account takes real code

Contract: unnamed 0x01d5c5dd546f10af4c3199578a52c7141f6ea017
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0 (this address)
Activity: not established
Upgradeable: no
Code: bytecode (https://etherscan.io/address/0x01d5c5dd546f10af4c3199578a52c7141f6ea017#code)

Why this severity: Works until a signer moves to real code; the wallet has no function to replace that signer.

What happens: This wallet runs a call only when four different signers from its stored list sign it with ECDSA. Its one function cannot change the list, so a signer whose account takes real code stops counting for good. It holds no ETH and has run one call.

What the team can do: Signers: move anything sent to this wallet to one with replaceable signers before moving your accounts to real code.

Evidence:
- The [wallet's code](https://etherscan.io/address/0x01d5c5dd546f10af4c3199578a52c7141f6ea017#code) checks four ECDSA signatures against a stored signer list and has no function to change it.

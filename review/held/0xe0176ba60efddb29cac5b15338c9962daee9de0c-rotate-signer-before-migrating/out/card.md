[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
PREMINT Collector's mint signer must be replaced before it takes real code

Contract: PREMINTCollector 0xe0176ba60efddb29cac5b15338c9962daee9de0c
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0
Activity: 775 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0xe0176ba60efddb29cac5b15338c9962daee9de0c#code)

Why this severity: Minting is sold out; a live owner can reopen it and replace the signer key before it moves to real code.

What happens: Signed mints need an ECDSA signature from a key in the owner's signer set. All 10,000 tokens are sold, so minting is closed until the owner raises the inventory. A signer whose account takes real code stops counting until the owner adds a new key; an EIP-7702 delegation keeps working.

What the team can do: Before the signer's account moves to real code, add a new key with addSigner and drop the old one with removeSigner.

Evidence:
- The [mint function](https://etherscan.io/address/0xe0176ba60efddb29cac5b15338c9962daee9de0c#code) accepts a signature only when ECDSA recovers a key in the signer set, which holds one key without code.
- All 10,000 tokens are sold. The [owner](https://etherscan.io/address/0x092120633b0dfa03265df824e12ebe8a26810921) can raise the inventory with setSellerConfig and change signers with addSigner and removeSigner.
- A [signed mint](https://etherscan.io/tx/0x705d55e4bd0a683a84f9814aba1d6feb5d4032c3fa9e65bf3a0418604ca1eda0) went through in 2022.

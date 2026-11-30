[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
Threshold multisig wallet whose fixed signers lock it if two take real code

Contract: MultisigWallet 0x979594ce68c551f98e72a43adfb4b419b6fdd5d3
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0, users' funds (this address)
Activity: 0 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0x6688494d143b740709fcd4ae01b9f63e4cae1fed#code)

Why this severity: A signer moving to real code stops counting; nothing can replace a signer.

What happens: This 2-of-3 wallet pays out only when two of its signers sign with ECDSA; a signer must also send the call. A signer that moves its account to real code stops counting (an EIP-7702 delegation keeps working); the signer set cannot be changed, so two such signers lock it. It holds about 0.00016 ETH.

What the team can do: Withdraw the wallet's assets to a signer before a second signer moves its account to real code.

Evidence:
- [_validateSignatures](https://etherscan.io/address/0x6688494d143b740709fcd4ae01b9f63e4cae1fed#code) recovers each signature with ECDSA and counts those of registered signers up to the threshold.

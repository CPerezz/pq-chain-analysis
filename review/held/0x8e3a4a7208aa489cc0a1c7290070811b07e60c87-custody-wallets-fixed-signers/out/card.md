[INFORMATIONAL] Check before you migrate · candidate  (as of 2026-11-18)
Wallet with fixed signers locks funds if all three move to real code

Contract: unnamed 0x8e3a4a7208aa489cc0a1c7290070811b07e60c87
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $9,675,269, whose funds not established (this address)
Activity: 0 transactions in 90 days
Upgradeable: no
Code: bytecode (https://etherscan.io/address/0x8e3a4a7208aa489cc0a1c7290070811b07e60c87#code)

Why this severity: Breaks only if signers move their accounts to real code; two signers can first move the funds out.

What happens: This wallet sends ETH or tokens when one of its three signers calls it with another signer's ECDSA signature. No function changes the signers. A signer whose account takes real code can still send but not sign; once all three have real code, the funds lock. An EIP-7702 delegation keeps working.

What the team can do: Before all signers move to real code, have one signer send the funds, with another's signature, to a wallet whose signers can change.

Evidence:
- [The wallet's code](https://etherscan.io/address/0x8e3a4a7208aa489cc0a1c7290070811b07e60c87#code) requires the caller to be a signer and recovers a second signer with ECDSA.
- [A send in December 2020](https://etherscan.io/tx/0x3df7d18fe222b0e5914012f187449f355bf8adf0106b7b26f309dd9d0682fe1e) succeeded; the three signers have no code at the block.

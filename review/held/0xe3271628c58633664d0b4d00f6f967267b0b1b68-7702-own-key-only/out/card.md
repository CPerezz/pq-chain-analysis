[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
Account's delegated transfer logic accepts only its own key, not real code

Contract: unnamed 0xe3271628c58633664d0b4d00f6f967267b0b1b68
Found by: eip-8151-impact · An account's own logic accepts only its own key; once the account has real code, those signatures stop counting.
Holds in ETH and priced tokens: $4, users' funds (this address)
Activity: 0 transactions in 90 days
Upgradeable: not established
Code: verified (https://etherscan.io/address/0xf67b710f95eb8aa07a3180f0addd469fe6e6bde0#code)

Why this severity: Works while the account keeps its EIP-7702 delegation; with real code its own key stops counting here.

What happens: This account delegates to CTOCDelegate, whose executeTransfer sends tokens from the account when the account's own key signs the request. An EIP-7702 delegation keeps working. If the account takes real code, its key no longer counts here; it holds about 0.002 ETH.

What the team can do: Keep the EIP-7702 delegation, or move the account's funds out, before giving this account real code.

Evidence:
- [executeTransfer](https://etherscan.io/address/0xf67b710f95eb8aa07a3180f0addd469fe6e6bde0#code) recovers the signer and reverts unless it is the account itself.
- [The account](https://etherscan.io/address/0xe3271628c58633664d0b4d00f6f967267b0b1b68) holds an EIP-7702 delegation to that code.

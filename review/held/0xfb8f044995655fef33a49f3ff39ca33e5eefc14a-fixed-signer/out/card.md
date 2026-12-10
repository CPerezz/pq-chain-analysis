[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
NVDA price adapter stops updating if three RedStone signers take real code

Contract: RedstoneCoreOracle 0xfb8f044995655fef33a49f3ff39ca33e5eefc14a · project euler
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0 (this address)
Activity: not established
Upgradeable: no
Code: verified (https://etherscan.io/address/0xfb8f044995655fef33a49f3ff39ca33e5eefc14a#code)

Why this severity: Breaks only if three of five fixed signer keys move to real code; then only a new deployment restores prices.

What happens: This Euler adapter prices NVIDIA (Ondo Tokenized) in USD from RedStone data that three of five signer keys fixed in its code must sign. If three of them move to real code, price updates fail. It has never stored a price, so it gives none today.

What the team can do: Deploy a new adapter with RedStone's current signer keys before three of these five keys move to real code.

Evidence:
- The [verified source](https://etherscan.io/address/0xfb8f044995655fef33a49f3ff39ca33e5eefc14a#code) recovers each package's signer with ECDSA, accepts only five fixed addresses and needs three of them.
- Its stored price and timestamp are zero, so [quotes](https://etherscan.io/address/0xfb8f044995655fef33a49f3ff39ca33e5eefc14a#readContract) revert as stale until someone posts signed data.

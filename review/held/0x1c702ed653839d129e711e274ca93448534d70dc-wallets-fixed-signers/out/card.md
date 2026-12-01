[INFORMATIONAL] Check before you migrate · candidate  (as of 2026-11-18)
BitGo-pattern wallet locks its USDC once all its fixed signers take real code

Contract: unnamed 0x1c702ed653839d129e711e274ca93448534d70dc
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $21,642, whose funds not established (this address)
Activity: 0 transactions in 90 days
Upgradeable: no
Code: decompiled (code/0xee8c7977e2173988e6865da1e56baff5f11fce552a57a07f2b98698da108e44d.sol)

Why this severity: A signer with real code still approves by calling; funds lock only once every stored signer has real code.

What happens: This wallet pays out when a fixed signer calls directly and a different signer's ECDSA signature is recovered. Calling only checks a stored flag, unaffected by the change; the other signer's signature fails once migrated, though a delegation still counts. Funds lock once every signer has real code.

What the team can do: Move the USDC to a wallet with changeable signers before every signer's account has taken real code.

Evidence:
- [The wallet's code](https://etherscan.io/address/0x1c702ed653839d129e711e274ca93448534d70dc#code) reverts a relayed spend from a non-signer caller, naming the caller in its own revert data.
- [The wallet](https://etherscan.io/address/0x1c702ed653839d129e711e274ca93448534d70dc) holds 21,647.68 USDC and no ETH.

[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
RedStone oracle must rotate a signer before it takes real code

Contract: RedStonePullOracle 0x470139efeee7c481d08eb0898af87ee9a8b0a0ea · project tokemak
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0 (this address)
Activity: 107 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0x470139efeee7c481d08eb0898af87ee9a8b0a0ea#code)

Why this severity: Breaks only once signers take real code; the manager can replace them first.

What happens: This adapter sets Tokemak's custom oracle prices from RedStone packages signed with ECDSA by at least 3 of its 5 stored signers. A signer whose account takes real code stops counting; an EIP-7702 delegation keeps working. Once three of the five take real code, price updates fail.

What the team can do: Before a RedStone signer moves its account to real code, have the oracle manager replace it with registerAuthorizedSigners.

Evidence:
- [getAuthorisedSignerIndex](https://etherscan.io/address/0x470139efeee7c481d08eb0898af87ee9a8b0a0ea#code) rejects any recovered address not in the stored list; registerAuthorizedSigners replaces the list for the oracle manager.

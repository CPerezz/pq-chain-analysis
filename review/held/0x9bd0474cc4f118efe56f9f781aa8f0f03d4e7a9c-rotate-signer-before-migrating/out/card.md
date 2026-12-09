[INFORMATIONAL] Check before you migrate · candidate  (as of 2026-11-18)
Room share contract's signer key must rotate before taking real code

Contract: unnamed 0x9bd0474cc4f118efe56f9f781aa8f0f03d4e7a9c
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $3,187, whose funds not established (this address)
Activity: 0 transactions in 90 days
Upgradeable: yes
Code: bytecode (https://etherscan.io/address/0x9bd0474cc4f118efe56f9f781aa8f0f03d4e7a9c#code)

Why this severity: New rooms stop if the signer's account takes real code; the owner can replace the key first.

What happens: This contract needs a signature from one stored signer key to create a new room; buying shares in an existing room needs none. If that key's account takes real code, its signatures stop counting; an EIP-7702 delegation keeps working. The owner can replace the key with setSigner.

What the team can do: Replace the signer key with setSigner before that key's account moves to real code.

Evidence:
- [A user's call](https://etherscan.io/tx/0xae82935def3160c17a49a5cf09dbc8be9018ae278d103e52c483f8497a56632d) carries a signature that recovers to the stored signer.
- The [code](https://etherscan.io/address/0x67e68c27ba24c8bff087ea1d578ef755abba70c4#code) has setSigner, callable by the owner, which replaces the stored signer.

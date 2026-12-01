[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
Custodian’s fixed 2-of-3 signer set has no way to replace a migrated signer

Contract: unnamed 0x9f42a800c80c18646a9e9e475e6451196e16888e
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0 (this address)
Activity: 33 transactions in 90 days
Upgradeable: no
Code: decompiled (code/0x8d063c670c8bbb934e7275ad68627a24357d7bcc409365b52ac404499a3dd90c.sol)

Why this severity: Two of three signers recover a valid signature in completeUnlock; the set has no setter, ever.

What happens: completeUnlock recovers two ECDSA signatures and checks each against a set of three signers fixed at construction, with no setter. It stays live after one signer moves to real code, but locks once two of the three have real code; an EIP-7702 delegation still signs.

What the team can do: Move the vault funds to a custodian with a replaceable signer set before two of the three signers take real code.

Evidence:
- A [real completeUnlock call](https://etherscan.io/tx/0x0d667b2e4db07f70321113bed69608e6ab8035686f626bf80a0403add67f38f6) fails once a signer's account has real code, and still succeeds with a delegation.
- The [custodian releases the vault](https://etherscan.io/address/0xd69b0089d9ca950640f5dc9931a41a5965f00303), which holds 10,547 ETH.
- [signerSet(address)](https://etherscan.io/address/0x9f42a800c80c18646a9e9e475e6451196e16888e#code) is a view; no function writes it.

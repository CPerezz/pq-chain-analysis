[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
Old BitGo-style wallet locks its ETH if all three signers move to real code

Contract: WalletSimple 0x0d5f8a079042d5071220498fa0f0d7fd2c5fffbe
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $5,107, users' funds (this address)
Activity: 0 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0x0d5f8a079042d5071220498fa0f0d7fd2c5fffbe#code)

Why this severity: A migrated signer still approves by calling directly; funds lock only once all three signers have real code.

What happens: This wallet holds 2.82 ETH and pays out when one of three fixed signers calls directly and a second signer's ECDSA signature approves. A migrated signer still calls directly as msg.sender; funds lock only once all three signer accounts take real code. An EIP-7702 delegation still works.

What the team can do: Have a signer move the wallet's funds to a wallet with changeable signers before all three signer accounts take real code.

Evidence:
- [sendMultiSig](https://etherscan.io/address/0x0d5f8a079042d5071220498fa0f0d7fd2c5fffbe#code) requires msg.sender to be a signer and recovers a second signer with ecrecover.

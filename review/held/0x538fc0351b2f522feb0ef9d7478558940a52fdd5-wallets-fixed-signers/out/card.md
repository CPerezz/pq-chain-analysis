[INFORMATIONAL] Check before you migrate · candidate  (as of 2026-11-18)
BitGo-style wallet clone locks its ETH if all three signers move to real code

Contract: unnamed 0x538fc0351b2f522feb0ef9d7478558940a52fdd5
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $978, users' funds (this address)
Activity: 0 transactions in 90 days
Upgradeable: not established
Code: decompiled (code/0x36601edc19bf2bf6090c07d715a097a7526356289d4d4fabd01efc6ee0151b5d.sol)

Why this severity: A migrated signer still approves by calling directly; funds lock only once all three signers have real code.

What happens: This proxy forwards calls to a fixed BitGo-style wallet holding 0.542 ETH, paid out when one of three signers calls directly and a second signs with ECDSA. A migrated signer still calls directly; funds lock only once all three signers take real code. A 7702 delegation still works.

What the team can do: Have a signer move the wallet's ETH to a wallet with changeable signers before all three signer accounts take real code.

Evidence:
- [The proxy's code](https://etherscan.io/address/0x538fc0351b2f522feb0ef9d7478558940a52fdd5#code) delegatecalls a fixed implementation that requires isSigner(msg.sender) and recovers a second signer with ecrecover.

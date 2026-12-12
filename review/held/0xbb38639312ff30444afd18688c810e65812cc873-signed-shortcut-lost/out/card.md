[INFORMATIONAL] Check before you migrate · candidate  (as of 2026-11-18)
Vault recovery stops once the recovery key's account takes real code

Contract: unnamed 0xbb38639312ff30444afd18688c810e65812cc873
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0
Activity: 0 transactions in 90 days
Upgradeable: no
Code: bytecode (https://etherscan.io/address/0xbb38639312ff30444afd18688c810e65812cc873#code)

Why this severity: Recovery works until the recovery key takes real code; a recovery to a new owner can install another key first.

What happens: This contract moves a user's vaults to a new owner when the user's stored recovery key signs the request and the request reveals the recovery secret. If that key's account takes real code, the signature stops counting and recovery fails; an EIP-7702 delegation keeps working.

What the team can do: Before the recovery key's account takes real code, recover the vault to a new owner registered with another key.

Evidence:
- [The recovery](https://etherscan.io/address/0xbb38639312ff30444afd18688c810e65812cc873#code) recovers the signer with ECDSA and reverts with "Invalid signature" unless it is the user's stored key.
- [The factory's one vault](https://etherscan.io/tx/0x04a25329d7745f83752c201dd8097e742777697186e06deb60da15be6ad8a911) holds 0.025 ETH; its owner's stored recovery key has no code and has sent nothing.

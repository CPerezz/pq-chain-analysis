[INFORMATIONAL] Check before you migrate · candidate  (as of 2026-11-18)
Betting contract refuses new bets once its secret signer moves to real code

Contract: unnamed 0x1487b7645553085b3cef8a8ae81b93011989f3c0
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $7, whose funds not established
Activity: 0 transactions in 90 days
Upgradeable: no
Code: bytecode (https://etherscan.io/address/0x1487b7645553085b3cef8a8ae81b93011989f3c0#code)

Why this severity: Bets stop only if the signer key's account takes real code; the owner can install a new key first.

What happens: Bets here need an ECDSA signature from a stored secret signer key, which the owner can replace. It holds less than its pending bets and jackpot, so ordinary bets fail until it is funded, which anyone can do. New bets then stop if the signer moves to real code; an EIP-7702 delegation still works.

What the team can do: Replace the secret signer with setSecretSigner before moving that key's account to real code.

Evidence:
- [Bytecode](https://etherscan.io/address/0x1487b7645553085b3cef8a8ae81b93011989f3c0#code): placeBet recovers the signer and reverts with "ECDSA signature is not valid." unless it is the stored key.
- [secretSigner](https://etherscan.io/address/0x1487b7645553085b3cef8a8ae81b93011989f3c0#readContract) is an account without code; setSecretSigner lets the owner, also without code, replace it.

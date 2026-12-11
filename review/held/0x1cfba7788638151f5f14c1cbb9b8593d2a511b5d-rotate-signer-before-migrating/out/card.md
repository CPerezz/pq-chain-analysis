[INFORMATIONAL] Check before you migrate · candidate  (as of 2026-11-18)
Bridge wallet must set a new key before its account takes real code

Contract: unnamed 0x1cfba7788638151f5f14c1cbb9b8593d2a511b5d
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $7, whose funds not established (this address)
Activity: 0 transactions in 90 days
Upgradeable: yes
Code: bytecode (https://etherscan.io/address/0x1cfba7788638151f5f14c1cbb9b8593d2a511b5d#code)

Why this severity: Claims stop if the bridge wallet's account takes real code; the wallet can still set a new key by a direct call.

What happens: This bridge mints wrapped tokens on a claim signed with ECDSA by one stored key, the bridge wallet. If that account takes real code, claims fail until the wallet sets a new key by a direct call; an EIP-7702 delegation keeps working.

What the team can do: Replace the bridge wallet key with setBridgeWallet before moving that account to real code.

Evidence:
- The [bridge code](https://etherscan.io/address/0xfb9777e2931f5d1218856f8c7f2a4576b990b42e#code) recovers the claim signer with ECDSA and reverts unless it is the stored bridge wallet, a plain key account.

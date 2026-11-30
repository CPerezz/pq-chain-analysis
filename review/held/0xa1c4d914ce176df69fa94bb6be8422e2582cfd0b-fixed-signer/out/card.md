[INFORMATIONAL] Check before you migrate · candidate  (as of 2026-11-18)
StakingManager holding 20,100 USDT locks once its fixed signer takes real code

Contract: StakingManager 0xa1c4d914ce176df69fa94bb6be8422e2582cfd0b
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $20,080, whose funds not established
Activity: 0 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0xa1c4d914ce176df69fa94bb6be8422e2582cfd0b#code)

Why this severity: Nothing breaks unless the signer migrates; the signer is fixed, so payouts must finish first.

What happens: Withdrawals pay out this contract's tokens only with an ECDSA signature from signOwner_, a key set at deployment. If that key's account takes real code (an EIP-7702 delegation still works), withdrawals stop and the 20,100 USDT held lock.

What the team can do: Before 0xb76ccb35c7bf6526966c65ec248930d8efed0db2 takes real code, sign withdrawals for every balance owed.

Evidence:
- [withdraw](https://etherscan.io/address/0xa1c4d914ce176df69fa94bb6be8422e2582cfd0b#code) recovers one ECDSA signature and requires signOwner_ before paying the caller.
- [The contract](https://etherscan.io/address/0xa1c4d914ce176df69fa94bb6be8422e2582cfd0b) holds 20,100 USDT; its signer holds no code.

[INFORMATIONAL] Check before you migrate · candidate  (as of 2026-11-18)
EthBridge holding 8,921 USDT stops paying in once its canister key takes code

Contract: EthBridge 0xd40ffe9bfcc977051029c01f0fd4c93f10ed6413
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $9,238, users' and the operator's (this address)
Activity: 15 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0xd40ffe9bfcc977051029c01f0fd4c93f10ed6413#code)

Why this severity: Nothing breaks unless the canister migrates; the key is immutable, so the pool must move first.

What happens: Bridge-ins pay out pooled tokens only on a voucher signed with ECDSA by CANISTER, an ICP canister key fixed at deployment. If that account takes real code (an EIP-7702 delegation still works), bridge-ins stop and the pool locks; only fees and discount-token deposits have other exits.

What the team can do: Before 0x0cd939706e49d8efe297cafc365f1d4a6d9622ca takes real code, redeem vouchers and move the pool to a new bridge.

Evidence:
- [bridgeIn](https://etherscan.io/address/0xd40ffe9bfcc977051029c01f0fd4c93f10ed6413#code) recovers the voucher's ECDSA signature and reverts unless it is CANISTER.
- [A real bridge-in](https://etherscan.io/tx/0x16c9a5d30f025f2393d565084d877efe89797ab5ab22a0c7ae8dd690d83fe72c) succeeded; CANISTER holds no code and has never sent a transaction.
- [The bridge](https://etherscan.io/address/0xd40ffe9bfcc977051029c01f0fd4c93f10ed6413) holds 8,920.93 USDT, of which 2,359.87 USDT are fees.

[INFORMATIONAL] Check before you migrate · candidate  (as of 2026-11-18)
Two-of-two fixed-owner wallet locks once one owner moves to real code

Contract: unnamed 0x5fc5f72abf73abd13c125b7fb233af2555c48b14
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0 (this address)
Activity: 0 transactions in 90 days
Upgradeable: no
Code: decompiled (code/0xef15435eebe47dcd943061ebb421b13489318b982050136e3a3e1b8e1ad29165.sol)

Why this severity: Breaks only if an owner moves its account to real code; before that, both owners can sign the dust out.

What happens: This wallet spends ETH or tokens, or runs mint/redeem actions, only when both its two fixed owners sign with ECDSA; nothing changes them. An owner whose account takes real code can no longer sign; a 7702 delegation still works. Neither owner has sent a transaction, and no spend has gone through.

What the team can do: Before either owner moves its account to real code, have both owners sign a transfer of the held USDT to an account whose key can change.

Evidence:
- [The wallet's code](https://etherscan.io/address/0x5fc5f72abf73abd13c125b7fb233af2555c48b14#code) recovers each signature with ecrecover and checks the recovered addresses against the two stored owners.

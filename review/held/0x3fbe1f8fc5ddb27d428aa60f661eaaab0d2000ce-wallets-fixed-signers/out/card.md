[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
Old 2-of-3 wallet locks its ETH if all three owners move to real code

Contract: WalletSimple 0x3fbe1f8fc5ddb27d428aa60f661eaaab0d2000ce · Bithumb: Contract 1
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $29,943, whose funds not established (this address)
Activity: 0 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0x3fbe1f8fc5ddb27d428aa60f661eaaab0d2000ce#code)

Why this severity: A migrated owner still approves by calling directly; funds lock only once all three have real code.

What happens: This wallet pays out when one owner calls it directly and a second owner's ECDSA signature approves. The three owners are fixed at deployment. An owner whose account takes real code can still call, but its signature is no longer recovered; an EIP-7702 delegation keeps working.

What the team can do: Have any owner move the funds to a wallet with changeable owners before all three owner accounts take real code.

Evidence:
- [The wallet's code](https://etherscan.io/address/0x3fbe1f8fc5ddb27d428aa60f661eaaab0d2000ce#code) lets a listed owner call directly and checks a second owner's signature with ECDSA.
- [The three owners](https://etherscan.io/address/0x8fa8af91c675452200e49b4683a33ca2e1a34e42) hold no code; one has sent 43,381 transactions; the wallet holds 16.59 ETH.

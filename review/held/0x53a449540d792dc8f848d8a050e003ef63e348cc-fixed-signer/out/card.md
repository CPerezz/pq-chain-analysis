[INFORMATIONAL] Check before you migrate · candidate  (as of 2026-11-18)
Signed ETH payouts stop if the fixed signing key moves to real code

Contract: unnamed 0x53a449540d792dc8f848d8a050e003ef63e348cc
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $7,353, the operator's own
Activity: 0 transactions in 90 days
Upgradeable: not established
Code: bytecode (https://etherscan.io/address/0x53a449540d792dc8f848d8a050e003ef63e348cc#code)

Why this severity: Breaks only if the key holder moves its own account to real code; its direct withdrawal keeps working.

What happens: This contract pays a caller the ETH amount in a message signed by one key fixed in its code, before a deadline block. If that key's account takes real code, signed payouts stop; an EIP-7702 delegation keeps working. The same key withdraws the 4.07 ETH by a direct call.

What the team can do: Deploy a payout contract with a replaceable signer before moving 0x0000db5c…0000 to real code; it can withdraw this balance at any time.

Evidence:
- [The contract's code](https://etherscan.io/address/0x53a449540d792dc8f848d8a050e003ef63e348cc#code) compares the recovered address with the constant 0x0000db5c…0000.
- [The bytecode](https://etherscan.io/address/0x53a449540d792dc8f848d8a050e003ef63e348cc#code) lets that address alone withdraw the whole balance with a full-gas call.

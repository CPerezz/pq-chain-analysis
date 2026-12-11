[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
Rescue account logic stops accepting its own key once run as real code

Contract: testclaim 0x5773303a580ebb18179aae36dc36d29d4604469c
Found by: eip-8151-impact · An account's own logic accepts only its own key; once the account has real code, those signatures stop counting.
Holds in ETH and priced tokens: $0, users' funds
Activity: 36 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0x5773303a580ebb18179aae36dc36d29d4604469c#code)

Why this severity: Breaks only if an account runs this logic as real code; an EIP-7702 delegation keeps working.

What happens: This EIP-7702 account logic lets a relay sweep a compromised account's tokens to a safe wallet on the account's own signature. Its ERC-1271 check accepts only signatures that recover to the account itself, so an account running it as real code gets none accepted.

What the team can do: Tell users to finish rescues and keep their EIP-7702 delegation before their accounts take real code.

Evidence:
- [isValidSignature](https://etherscan.io/address/0x5773303a580ebb18179aae36dc36d29d4604469c#code) answers valid only when the signature recovers to the account the code runs at.
- [The relay](https://etherscan.io/address/0x5773303a580ebb18179aae36dc36d29d4604469c#code) serves only accounts whose code is an EIP-7702 delegation to this contract, which still recover.
- [A real rescue](https://etherscan.io/tx/0xf5c32d99558327c68a61ac84315a917383e1524bcf3ea3d393c4bec957e58e50) through this relay succeeded on the account's own signature.

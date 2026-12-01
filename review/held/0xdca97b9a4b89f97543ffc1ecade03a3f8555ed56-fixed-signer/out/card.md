[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
Trading account locks if its fixed signer key takes real code

Contract: unnamed 0xdca97b9a4b89f97543ffc1ecade03a3f8555ed56
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0, the operator's own
Activity: 6 transactions in 90 days
Upgradeable: no
Code: decompiled (code/0xba46787405b59860e91d770e27209999eae32ebcc9e8173d66d16fc557c9ea78.sol)

Why this severity: Locks only if the signer moves its own key to real code, and the key cannot be replaced.

What happens: This ERC-4337 account accepts an operation only if it is signed by one key fixed in its code. Its fund-moving functions answer only EntryPoint, never a direct call. If the signer's account takes real code, its deposit and holdings lock; an EIP-7702 delegation keeps working.

What the team can do: Withdraw the EntryPoint deposit and any assets with a signed operation before the signer key's account takes real code.

Evidence:
- [Operation](https://etherscan.io/tx/0x180099f05238080219960b3225e62f8f6e4d37ba289a815662094cc81cd7cc7c) of this account through EntryPoint; replayed with real code at the signer, it reverts.
- [Bytecode](https://etherscan.io/address/0xdca97b9a4b89f97543ffc1ecade03a3f8555ed56#code) holds the signer as a constant and checks the caller against EntryPoint.

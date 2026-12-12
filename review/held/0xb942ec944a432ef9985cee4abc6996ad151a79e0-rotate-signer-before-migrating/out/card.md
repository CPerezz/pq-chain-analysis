[INFORMATIONAL] Check before you migrate · candidate  (as of 2026-11-18)
A paymaster's signers must be replaced before their accounts take real code

Contract: MixinPaymaster 0xb942ec944a432ef9985cee4abc6996ad151a79e0
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0, the operator's own (this address)
Activity: 0 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0xb942ec944a432ef9985cee4abc6996ad151a79e0#code)

Why this severity: Works until a signer moves to real code; the admin or manager can install another signer first.

What happens: Sponsors an ERC-4337 operation only when the paymaster signature recovers to a key in its signer set. If a signer's account takes real code, its signature stops counting; an EIP-7702 delegation keeps working. The admin or manager can add another key first. It has no EntryPoint deposit at the block.

What the team can do: Add a new signer with addSigner and remove each old one with removeSigner before a signer's account takes real code.

Evidence:
- [The code](https://etherscan.io/address/0xb942ec944a432ef9985cee4abc6996ad151a79e0#code) checks the recovered address against its signer map; addSigner and removeSigner are admin- or manager-only.
- [The address](https://etherscan.io/address/0xb942ec944a432ef9985cee4abc6996ad151a79e0#code) has signers 0xD32d..., 0x7EC8... and 0xa6F2...; 0xD32d... is the admin and 0x7EC8... the manager.
- [The address](https://etherscan.io/address/0xb942ec944a432ef9985cee4abc6996ad151a79e0#code) has no EntryPoint deposit at the block.

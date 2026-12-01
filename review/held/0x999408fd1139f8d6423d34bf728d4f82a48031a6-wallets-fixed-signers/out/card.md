[INFORMATIONAL] Check before you migrate · candidate  (as of 2026-11-18)
Single-owner relay account must rotate its key before migrating

Contract: unnamed 0x999408fd1139f8d6423d34bf728d4f82a48031a6
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $984, users' funds (this address)
Activity: 0 transactions in 90 days
Upgradeable: not established
Code: decompiled (code/0x93799dc0a4c2bb65a643ef6f2d1d392e5c9caf40df2afe4e83b533f83a0124ba.sol)

Why this severity: Nothing breaks unless the owner migrates unprepared; a signed forward can first rotate the owner itself.

What happens: This account runs a call only with its one owner's ECDSA signature; anyone may relay it. An owner whose account takes real code stops counting; an EIP-7702 delegation still works. A signed forward can delegatecall code that overwrites the owner; only an unprepared migration locks the 0.545 ETH.

What the team can do: Before taking real code, rotate the owner with a signed callType-1 forward to code that overwrites slot 1, or move the ETH out.

Evidence:
- [The account](https://etherscan.io/address/0x999408fd1139f8d6423d34bf728d4f82a48031a6) is a minimal clone of unverified code and holds 0.5453 ETH.
- [Its code](https://etherscan.io/address/0x55b6be9e60f56fbca38b7a029e7d8cb9d04f3d8d#code) reverts "Owner did not sign this meta-transaction" unless the recovered address is the owner.
- [The same code](https://etherscan.io/address/0x55b6be9e60f56fbca38b7a029e7d8cb9d04f3d8d#code) delegatecalls an owner-named target and data once the owner signs callType 1, instead of calling it.

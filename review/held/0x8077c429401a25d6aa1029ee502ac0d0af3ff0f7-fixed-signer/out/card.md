[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
Vault owner loses its signed handover once it takes real code

Contract: HolderOptimized 0x8077c429401a25d6aa1029ee502ac0d0af3ff0f7
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $5,414, users' funds
Activity: 0 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0x8077c429401a25d6aa1029ee502ac0d0af3ff0f7#code)

Why this severity: Breaks only if the owner moves its own account to real code; its withdrawals and rescue stay direct calls.

What happens: This time-lock vault holds 3 ETH for one owner and changes owner only by setNewOwner, which needs the owner's ECDSA signature and a password. Once the owner's account takes real code, the handover is lost; withdrawing after the lock or rescuing with the password still works by direct call.

What the team can do: Hand the vault over with setNewOwner before moving the owner account to real code, if a handover is ever wanted.

Evidence:
- [setNewOwner](https://etherscan.io/address/0x8077c429401a25d6aa1029ee502ac0d0af3ff0f7#code) recovers the signature with ECDSA and requires it to be the current owner.

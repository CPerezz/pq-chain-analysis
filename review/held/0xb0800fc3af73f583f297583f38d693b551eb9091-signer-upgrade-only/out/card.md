[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
A Biconomy-style smart account's owner must act before taking real code

Contract: unnamed 0xb0800fc3af73f583f297583f38d693b551eb9091
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $418, users' funds (this address)
Activity: 0 transactions in 90 days
Upgradeable: yes
Code: verified (https://etherscan.io/address/0xac78f1101883a68babcfbaccccaadc7d55e657ba#code)

Why this severity: Breaks only if the owner's account takes real code; before that it can self-call updateImplement to replace the check.

What happens: This ERC-4337 smart account accepts an operation only when its single stored owner signed it, recovered with ECDSA. If the owner's account takes real code every signed op fails; a 7702 delegation still works. Only a prior self-call changes the check.

What the team can do: Before 0xc2be…1fc6 takes real code, self-call updateImplement to a controllable singleton, or move the wallet's funds out.

Evidence:
- [_validateSignature](https://etherscan.io/address/0xac78f1101883a68babcfbaccccaadc7d55e657ba#code) recovers the signer with ECDSA and fails validation unless it equals the stored owner.
- [updateImplement](https://etherscan.io/address/0xac78f1101883a68babcfbaccccaadc7d55e657ba#code) replaces the whole singleton, but only the account itself can call it (a self-call the owner must sign).
- The proxy's own storage names [0xac78…57ba](https://etherscan.io/address/0xac78f1101883a68babcfbaccccaadc7d55e657ba#code) as the code it runs; the [owner](https://etherscan.io/address/0xc2beeeda75bbd3fcf7297b76d960d95539da1fc6) has no code.

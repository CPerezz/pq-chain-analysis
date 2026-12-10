[INFORMATIONAL] Check before you migrate · candidate  (as of 2026-11-18)
Signed reward claims fail once the admin key's account takes real code

Contract: Staker 0x00346845fb86aec9d627109ff70cf4a27a6525fe · project house-of-panda
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $95, whose funds not established
Activity: 0 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0x00346845fb86aec9d627109ff70cf4a27a6525fe#code)

Why this severity: Nothing breaks unless the admin key holder moves that account to real code, and the owner can install another key first.

What happens: One claim path pays a staker's rewards on a signature from the stored admin key. If that key's account takes real code, its signature stops counting and the path fails until the owner installs another key. The contract is not paused at the block, and stakers can also collect by calling it directly.

What the team can do: Replace the admin key with changeAdmin before that account moves to real code; an EIP-7702 delegation keeps working.

Evidence:
- The [verified source](https://etherscan.io/address/0x00346845fb86aec9d627109ff70cf4a27a6525fe#code) recovers the claim's signature with bare ecrecover and compares it with the stored admin key.
- Only the [owner](https://etherscan.io/address/0x75a056b587113bc5a6017cb9e8d90af439fe21f8) can replace that key, with changeAdmin.
- At the block the admin key is [0x331119be…49adf4](https://etherscan.io/address/0x331119be9fe1e34ca823e221192fd8847849adf4), an account without code.

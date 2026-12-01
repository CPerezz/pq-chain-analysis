[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
Two-of-three fixed-owner wallet locks once two owners move to real code

Contract: SimpleMultisig 0x0aa8799e517c6f95771ae455f8bfed41b0146567
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0 (this address)
Activity: 0 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0x0aa8799e517c6f95771ae455f8bfed41b0146567#code)

Why this severity: Breaks only if owners move their accounts to real code; before that, two owners can sign the funds out.

What happens: This wallet runs a call only when two of its three fixed owners sign with ECDSA and its executor sends it; the sender never counts as an owner. An owner whose account takes real code can no longer sign; an EIP-7702 delegation still works. Once two owners take real code, nothing can leave the wallet.

What the team can do: Before a second owner moves to real code, have two owners sign and the executor send funds to a wallet whose owners can change.

Evidence:
- [execute](https://etherscan.io/address/0x0aa8799e517c6f95771ae455f8bfed41b0146567#code) recovers each signature with ecrecover and requires threshold owners in increasing order.
- [A signed execute](https://etherscan.io/tx/0xb48e923865946b65c170025a1b5ac9d961b3a2978c8b750854bc4256ec6bd4be) succeeded; its three owners hold no code.

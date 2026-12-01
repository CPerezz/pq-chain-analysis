[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
Multisig owners' signed confirmations stop counting once they take real code

Contract: MultiSigWallet 0x7da82c7ab4771ff031b66538d2fb9b0b047f6cf9 · Golem: Multisig
Found by: eip-8151-impact · A signed shortcut (a permit, a signed order, a relayed call) stops working for an account with real code; the direct call still works.
Holds in ETH and priced tokens: $17,205,296, whose funds not established (this address)
Activity: 0 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0x7da82c7ab4771ff031b66538d2fb9b0b047f6cf9#code)

Why this severity: An owner with real code loses only its signed confirmation; it still confirms by its own call, and can be replaced.

What happens: This wallet holds 9,534 ETH and runs a transaction once 3 of its 7 owners confirm it, by direct call or by ECDSA signature. An owner whose account takes real code can no longer sign, and a signed batch including it fails; it still confirms by its own call. An EIP-7702 delegation keeps working.

What the team can do: Have an owner confirm by calling confirmTransaction, or replace it (removeOwner, addOwner), before its account moves to real code.

Evidence:
- [confirmTransactionWithSignatures](https://etherscan.io/address/0x7da82c7ab4771ff031b66538d2fb9b0b047f6cf9#code) counts ECDSA signatures and throws if any does not recover to an owner.
- [confirmTransaction](https://etherscan.io/address/0x7da82c7ab4771ff031b66538d2fb9b0b047f6cf9#code) counts an owner's own call with no signature; owners change only by a wallet transaction.
